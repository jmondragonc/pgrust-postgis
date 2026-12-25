//! Subconjunto de FlatBuffers usado por FlatGeobuf: el constructor reproduce
//! byte a byte a `flatbuffers::FlatBufferBuilder` (Apache 2.0, Google) y el
//! lector comprueba cada desplazamiento contra el tamaño del búfer.

/// Constructor que crece hacia atrás: `rev` guarda los bytes en orden inverso,
/// así que un desplazamiento (tamaño al terminar un objeto) es un índice.
pub struct Builder {
    rev: Vec<u8>,
    minalign: usize,
    /// Campos de la tabla abierta: (desplazamiento, id de vtable).
    fields: Vec<(u32, u16)>,
    vtables: Vec<u32>,
}

impl Builder {
    /// Con el `TrackMinAlign(8)` de `flatgeobuf_c.cpp`.
    pub fn new() -> Builder {
        Builder { rev: Vec::new(), minalign: 8, fields: Vec::new(), vtables: Vec::new() }
    }

    fn size(&self) -> u32 {
        self.rev.len() as u32
    }

    fn zeros(&mut self, n: usize) {
        self.rev.resize(self.rev.len() + n, 0);
    }

    fn pad(len: usize, align: usize) -> usize {
        (!len).wrapping_add(1) & (align - 1)
    }

    fn align(&mut self, a: usize) {
        self.minalign = self.minalign.max(a);
        self.zeros(Self::pad(self.rev.len(), a));
    }

    fn pre_align(&mut self, len: usize, a: usize) {
        if len == 0 {
            return;
        }
        self.minalign = self.minalign.max(a);
        self.zeros(Self::pad(self.rev.len() + len, a));
    }

    fn bytes(&mut self, b: &[u8]) {
        self.rev.extend(b.iter().rev());
    }

    fn scalar<const N: usize>(&mut self, le: [u8; N]) -> u32 {
        self.align(N);
        self.bytes(&le);
        self.size()
    }

    fn refer_to(&mut self, off: u32) -> u32 {
        self.align(4);
        self.size() - off + 4
    }

    fn offset_element(&mut self, off: u32) -> u32 {
        let r = self.refer_to(off);
        self.scalar(r.to_le_bytes())
    }

    pub fn string(&mut self, s: &[u8]) -> u32 {
        self.pre_align(s.len() + 1, 4);
        self.zeros(1);
        self.bytes(s);
        self.scalar((s.len() as u32).to_le_bytes())
    }

    fn start_vector(&mut self, len: usize, elem: usize) {
        self.pre_align(len * elem, 4);
        self.pre_align(len * elem, elem);
    }

    pub fn vec_bytes(&mut self, v: &[u8]) -> u32 {
        self.start_vector(v.len(), 1);
        self.bytes(v);
        self.scalar((v.len() as u32).to_le_bytes())
    }

    pub fn vec_u32(&mut self, v: &[u32]) -> u32 {
        self.start_vector(v.len(), 4);
        for x in v.iter().rev() {
            self.bytes(&x.to_le_bytes());
        }
        self.scalar((v.len() as u32).to_le_bytes())
    }

    pub fn vec_f64(&mut self, v: &[f64]) -> u32 {
        self.start_vector(v.len(), 8);
        for x in v.iter().rev() {
            self.bytes(&x.to_le_bytes());
        }
        self.scalar((v.len() as u32).to_le_bytes())
    }

    pub fn vec_offsets(&mut self, v: &[u32]) -> u32 {
        self.start_vector(v.len(), 4);
        for &o in v.iter().rev() {
            self.offset_element(o);
        }
        self.scalar((v.len() as u32).to_le_bytes())
    }

    pub fn start_table(&mut self) -> u32 {
        self.size()
    }

    /// `AddElement`: los valores iguales al de por defecto no se escriben.
    pub fn add<const N: usize>(&mut self, id: u16, le: [u8; N], default: [u8; N]) {
        if le != default {
            let off = self.scalar(le);
            self.fields.push((off, id));
        }
    }

    pub fn add_offset(&mut self, id: u16, off: u32) {
        if off != 0 {
            let r = self.refer_to(off);
            self.add(id, r.to_le_bytes(), [0; 4]);
        }
    }

    fn put_at(&mut self, off: u32, b: &[u8]) {
        for (i, &x) in b.iter().enumerate() {
            self.rev[off as usize - 1 - i] = x;
        }
    }

    pub fn end_table(&mut self, start: u32) -> u32 {
        let loc = self.scalar(0i32.to_le_bytes());
        let max = self.fields.iter().map(|f| f.1).max().unwrap_or(0);
        let vsize = (max + 2).max(4);
        self.zeros(vsize as usize);
        let top = self.size();
        self.put_at(top - 2, &((loc - start) as u16).to_le_bytes());
        self.put_at(top, &vsize.to_le_bytes());
        for (off, id) in std::mem::take(&mut self.fields) {
            self.put_at(top - id as u32, &((loc - off) as u16).to_le_bytes());
        }
        // Reutiliza una vtable idéntica ya escrita.
        let n = vsize as usize;
        let cur = &self.rev[top as usize - n..top as usize];
        let found = self.vtables.iter().copied().find(|&v| {
            let v = v as usize;
            v >= n && &self.rev[v - n..v] == cur
        });
        let vt = match found {
            Some(v) => {
                self.rev.truncate(loc as usize);
                v
            }
            None => {
                self.vtables.push(top);
                top
            }
        };
        self.put_at(loc, &((vt as i32) - (loc as i32)).to_le_bytes());
        loc
    }

    /// `FinishSizePrefixed`.
    pub fn finish(mut self, root: u32) -> Vec<u8> {
        self.pre_align(8, self.minalign);
        self.offset_element(root);
        let n = self.size();
        self.scalar(n.to_le_bytes());
        self.rev.reverse();
        self.rev
    }
}

/// Lectura comprobada; `None` significa datos corruptos.
#[derive(Clone, Copy)]
pub struct Table<'a> {
    buf: &'a [u8],
    pos: usize,
    vtable: usize,
    vsize: usize,
}

fn get<const N: usize>(buf: &[u8], pos: usize) -> Option<[u8; N]> {
    buf.get(pos..pos.checked_add(N)?)?.try_into().ok()
}

fn u32_at(buf: &[u8], pos: usize) -> Option<usize> {
    Some(u32::from_le_bytes(get(buf, pos)?) as usize)
}

impl<'a> Table<'a> {
    fn at(buf: &'a [u8], pos: usize) -> Option<Table<'a>> {
        let so = i32::from_le_bytes(get(buf, pos)?) as i64;
        let vtable = usize::try_from(pos as i64 - so).ok()?;
        let vsize = u16::from_le_bytes(get(buf, vtable)?) as usize;
        Some(Table { buf, pos, vtable, vsize })
    }

    /// Raíz de un búfer sin el prefijo de tamaño.
    pub fn root(buf: &'a [u8]) -> Option<Table<'a>> {
        Table::at(buf, u32_at(buf, 0)?)
    }

    /// Posición del campo `id`; `Some(None)` si está ausente.
    fn field(&self, id: usize) -> Option<Option<usize>> {
        if id + 2 > self.vsize {
            return Some(None);
        }
        let off = u16::from_le_bytes(get(self.buf, self.vtable + id)?) as usize;
        Some((off != 0).then(|| self.pos + off))
    }

    pub fn scalar<const N: usize>(&self, id: usize) -> Option<Option<[u8; N]>> {
        match self.field(id)? {
            Some(p) => Some(Some(get(self.buf, p)?)),
            None => Some(None),
        }
    }

    fn indirect(&self, id: usize) -> Option<Option<usize>> {
        match self.field(id)? {
            Some(p) => Some(Some(p.checked_add(u32_at(self.buf, p)?)?)),
            None => Some(None),
        }
    }

    pub fn table(&self, id: usize) -> Option<Option<Table<'a>>> {
        match self.indirect(id)? {
            Some(p) => Some(Some(Table::at(self.buf, p)?)),
            None => Some(None),
        }
    }

    /// Vector de elementos de `size` bytes: sus bytes, ya comprobados.
    pub fn vector(&self, id: usize, size: usize) -> Option<Option<&'a [u8]>> {
        match self.indirect(id)? {
            Some(p) => {
                let n = u32_at(self.buf, p)?.checked_mul(size)?;
                let start = p.checked_add(4)?;
                Some(Some(self.buf.get(start..start.checked_add(n)?)?))
            }
            None => Some(None),
        }
    }

    /// Vector de tablas: número de elementos y acceso por índice.
    pub fn tables(&self, id: usize) -> Option<Option<Tables<'a>>> {
        match self.indirect(id)? {
            Some(p) => {
                let len = u32_at(self.buf, p)?;
                self.buf.get(p + 4..(p + 4).checked_add(len.checked_mul(4)?)?)?;
                Some(Some(Tables { buf: self.buf, start: p + 4, len }))
            }
            None => Some(None),
        }
    }
}

#[derive(Clone, Copy)]
pub struct Tables<'a> {
    buf: &'a [u8],
    start: usize,
    pub len: usize,
}

impl<'a> Tables<'a> {
    pub fn get(&self, i: usize) -> Option<Table<'a>> {
        let p = self.start + 4 * i;
        Table::at(self.buf, p.checked_add(u32_at(self.buf, p)?)?)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn sample() -> Vec<u8> {
        let mut b = Builder::new();
        let name = b.string(b"nombre");
        let v = b.vec_f64(&[1.0, 2.0]);
        let t = b.start_table();
        b.add_offset(4, name);
        b.add_offset(6, v);
        b.add(8, [7u8], [0]);
        let root = b.end_table(t);
        b.finish(root)
    }

    #[test]
    fn ida_y_vuelta() {
        let buf = sample();
        let t = Table::root(&buf[4..]).unwrap();
        assert_eq!(t.vector(4, 1).unwrap().unwrap(), b"nombre");
        assert_eq!(t.vector(6, 8).unwrap().unwrap().len(), 16);
        assert_eq!(t.scalar::<1>(8).unwrap(), Some([7]));
        assert_eq!(t.scalar::<1>(40).unwrap(), None);
    }

    #[test]
    fn corrupto_no_lee_fuera() {
        let buf = sample()[4..].to_vec();
        let probe = |b: &[u8]| {
            if let Some(t) = Table::root(b) {
                for id in [4, 6, 8, 10] {
                    let _ = (t.vector(id, 8), t.vector(id, 1), t.table(id), t.scalar::<8>(id));
                    if let Some(Some(ts)) = t.tables(id) {
                        (0..ts.len.min(100)).for_each(|i| drop(ts.get(i).map(|_| ())));
                    }
                }
            }
        };
        for n in 0..buf.len() {
            probe(&buf[..n]);
            for x in [0u8, 1, 0x7f, 0x80, 0xff] {
                let mut c = buf.clone();
                c[n] = x;
                probe(&c);
            }
        }
    }
}
