-- Turns a PNG with 8 bits a channel into a JPEG. Runs in a coroutine that yields after every few rows,
-- so that the game does not stop: jpeg(png, quality) gives the JPEG, or nil and a reason.
local byte, char, sub, unpack = string.byte, string.char, string.sub, string.unpack
local floor = math.floor

local ZIGZAG = {1, 2, 9, 17, 10, 3, 4, 11, 18, 25, 33, 26, 19, 12, 5, 6, 13, 20, 27, 34, 41, 49, 42, 35, 28, 21, 14, 7, 8, 15, 22, 29,
                36, 43, 50, 57, 58, 51, 44, 37, 30, 23, 16, 24, 31, 38, 45, 52, 59, 60, 53, 46, 39, 32, 40, 47, 54, 61, 62, 55, 48, 56, 63, 64}
local LIGHT = {16, 11, 10, 16, 24, 40, 51, 61, 12, 12, 14, 19, 26, 58, 60, 55, 14, 13, 16, 24, 40, 57, 69, 56, 14, 17, 22, 29, 51, 87, 80, 62,
               18, 22, 37, 56, 68, 109, 103, 77, 24, 35, 55, 64, 81, 104, 113, 92, 49, 64, 78, 87, 103, 121, 120, 101, 72, 92, 95, 98, 112, 100, 103, 99}
local COLOR = {17, 18, 24, 47, 99, 99, 99, 99, 18, 21, 26, 66, 99, 99, 99, 99, 24, 26, 56, 99, 99, 99, 99, 99, 47, 66, 99, 99, 99, 99, 99, 99}
for i = 33, 64 do COLOR[i] = 99 end
-- The usual Huffman tables: how many codes of each length, then the symbols (hexadecimal)
local CODES = {
  {0x00, "00010501010101010100000000000000", "000102030405060708090a0b"},
  {0x10, "0002010303020403050504040000017d", "01020300041105122131410613516107227114328191a1082342b1c11552d1f02433627282090a161718191a25262728292a3435363738393a434445464748494a535455565758595a636465666768696a737475767778797a838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae1e2e3e4e5e6e7e8e9eaf1f2f3f4f5f6f7f8f9fa"},
  {0x01, "00030101010101010101010000000000", "000102030405060708090a0b"},
  {0x11, "00020102040403040705040400010277", "0001020311040521310612415107617113223281081442" .. "91a1b1c109233352f0156272d10a162434e125f11718191a262728292a35363738393a434445464748494a535455565758595a636465666768696a737475767778797a82838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae2e3e4e5e6e7e8e9eaf2f3f4f5f6f7f8f9fa"},
}
local function unhex(s) return (s:gsub("..", function(two) return char(tonumber(two, 16)) end)) end
local function codes(lengths, symbols)      -- symbol -> code and length
  local code, size, n, k = {}, {}, 0, 0
  for bits = 1, 16 do
    for _ = 1, byte(lengths, bits) do
      k = k + 1
      local symbol = byte(symbols, k)
      code[symbol], size[symbol] = n, bits
      n = n + 1
    end
    n = n << 1
  end
  return code, size
end

local function scaled(table, quality)
  local by, out = quality < 50 and 5000 // quality or 200 - 2 * quality, {}
  for i = 1, 64 do out[i] = math.max(1, math.min(255, (table[i] * by + 50) // 100)) end
  return out
end

-- The rows of a PNG, one after another: each a table of its bytes
local function rows(png, inflate)
  if sub(png, 1, 8) ~= "\137PNG\r\n\26\n" then return nil, "not a PNG" end
  local at, data, w, h, depth, kind, lace = 9, {}, nil, nil, nil, nil, nil
  while at + 8 <= #png do
    local size, name = unpack(">I4c4", png, at)
    if name == "IHDR" then w, h, depth, kind, _, _, lace = unpack(">I4I4BBBBB", png, at + 8)
    elseif name == "IDAT" then data[#data + 1] = sub(png, at + 8, at + 7 + size)
    elseif name == "IEND" then break end
    at = at + 12 + size
  end
  local n = kind == 2 and 3 or kind == 6 and 4
  if not n or depth ~= 8 or lace ~= 0 then return nil, "unknown kind of PNG" end
  local long = w * n
  local raw = inflate(table.concat(data), "zlib", (long + 1) * h)
  if not raw or #raw < (long + 1) * h then return nil, "damaged or too large" end
  local before, y = {}, 0
  for i = 1, long do before[i] = 0 end
  local function next_row()
    local from = y * (long + 1) + 1
    y = y + 1
    local filter = byte(raw, from)
    local row = {}
    for a = from + 1, from + long, 4096 do table.move({byte(raw, a, math.min(a + 4095, from + long))}, 1, 4096, a - from, row) end
    if filter == 1 then
      for c = 1, 3 do
        local left = 0
        for i = c, long, n do left = row[i] + left & 255 row[i] = left end
      end
    elseif filter == 2 then
      for i = 1, long do row[i] = row[i] + before[i] & 255 end
    elseif filter == 3 then
      for c = 1, 3 do
        local left = 0
        for i = c, long, n do left = row[i] + (left + before[i] >> 1) & 255 row[i] = left end
      end
    elseif filter == 4 then
      for c = 1, 3 do
        local a, corner = 0, 0
        for i = c, long, n do
          local b = before[i]
          local pa, pb = b - corner, a - corner
          local pc = pa + pb
          if pa < 0 then pa = -pa end
          if pb < 0 then pb = -pb end
          if pc < 0 then pc = -pc end
          if pa <= pb and pa <= pc then a = row[i] + a & 255
          elseif pb <= pc then a = row[i] + b & 255
          else a = row[i] + corner & 255 end
          row[i], corner = a, b
        end
      end
    end
    before = row
    return row
  end
  return next_row, w, h, n
end

return function(png, quality, inflate, yield)
  local next_row, w, h, n = rows(png, inflate)
  if not next_row then return nil, w end
  local out, tables = {}, {}
  for i, one in ipairs(CODES) do
    local lengths, symbols = unhex(one[2]), unhex(one[3])
    tables[i] = {codes(lengths, symbols)}
    out[i] = "\xff\xc4" .. string.pack(">I2B", 19 + #symbols, one[1]) .. lengths .. symbols
  end
  local huffman = table.concat(out)
  local light, color = scaled(LIGHT, quality), scaled(COLOR, quality)
  local function quants(id, q)
    local s = {}
    for i = 1, 64 do s[i] = char(q[ZIGZAG[i]]) end
    return "\xff\xdb\0\x43" .. char(id) .. table.concat(s)
  end
  out = {"\xff\xd8\xff\xe0\0\x10JFIF\0\1\1\0\0\1\0\1\0\0", quants(0, light), quants(1, color),
         "\xff\xc0\0\x11\8" .. string.pack(">I2I2", h, w) .. "\3\1\x22\0\2\x11\1\3\x11\1", huffman, "\xff\xda\0\x0c\3\1\0\2\x11\3\x11\0\x3f\0"}

  -- the factors of the fast DCT (Arai, Agui and Nakajima) are part of the quantisation
  local AAN = {1, 1.387039845, 1.306562965, 1.175875602, 1, 0.785694958, 0.541196100, 0.275899379}
  local function factors(q)
    local f = {}
    for i = 0, 63 do f[i + 1] = 1 / (q[i + 1] * AAN[i // 8 + 1] * AAN[i % 8 + 1] * 8) end
    return f
  end
  local lights, colors = factors(light), factors(color)

  local bits, held = 0, 0          -- bits not written yet
  local buffer, used = {}, 0
  local function flush()           -- whole bytes, with a zero after each 255
    while held >= 8 do
      held = held - 8
      local one = bits >> held & 255
      used = used + 1
      buffer[used] = one
      if one == 255 then used = used + 1 buffer[used] = 0 end
    end
    bits = bits & (1 << held) - 1
    if used >= 4000 then out[#out + 1] = char(table.unpack(buffer, 1, used)) used = 0 end
  end

  local z = {}
  local function block(from, at, wide, f, before, dc_code, dc_size, ac_code, ac_size)
    local b = z
    for row = 0, 7 do              -- rows
      local i = at + row * wide
      local a0, a1, a2, a3, a4, a5, a6, a7 = from[i], from[i + 1], from[i + 2], from[i + 3], from[i + 4], from[i + 5], from[i + 6], from[i + 7]
      local t0, t7, t1, t6, t2, t5, t3, t4 = a0 + a7, a0 - a7, a1 + a6, a1 - a6, a2 + a5, a2 - a5, a3 + a4, a3 - a4
      local u0, u3, u1, u2 = t0 + t3, t0 - t3, t1 + t2, t1 - t2
      local o = row * 8
      b[o + 1], b[o + 5] = u0 + u1, u0 - u1
      local z1 = (u2 + u3) * 0.707106781
      b[o + 3], b[o + 7] = u3 + z1, u3 - z1
      u0, u1, u2 = t4 + t5, t5 + t6, t6 + t7
      local z5 = (u0 - u2) * 0.382683433
      local z2, z4, z3 = 0.541196100 * u0 + z5, 1.306562965 * u2 + z5, u1 * 0.707106781
      local z11, z13 = t7 + z3, t7 - z3
      b[o + 6], b[o + 4], b[o + 2], b[o + 8] = z13 + z2, z13 - z2, z11 + z4, z11 - z4
    end
    for o = 1, 8 do                -- columns
      local a0, a1, a2, a3, a4, a5, a6, a7 = b[o], b[o + 8], b[o + 16], b[o + 24], b[o + 32], b[o + 40], b[o + 48], b[o + 56]
      local t0, t7, t1, t6, t2, t5, t3, t4 = a0 + a7, a0 - a7, a1 + a6, a1 - a6, a2 + a5, a2 - a5, a3 + a4, a3 - a4
      local u0, u3, u1, u2 = t0 + t3, t0 - t3, t1 + t2, t1 - t2
      b[o], b[o + 32] = u0 + u1, u0 - u1
      local z1 = (u2 + u3) * 0.707106781
      b[o + 16], b[o + 48] = u3 + z1, u3 - z1
      u0, u1, u2 = t4 + t5, t5 + t6, t6 + t7
      local z5 = (u0 - u2) * 0.382683433
      local z2, z4, z3 = 0.541196100 * u0 + z5, 1.306562965 * u2 + z5, u1 * 0.707106781
      local z11, z13 = t7 + z3, t7 - z3
      b[o + 40], b[o + 24], b[o + 8], b[o + 56] = z13 + z2, z13 - z2, z11 + z4, z11 - z4
    end
    local dc = floor(b[1] * f[1] + 0.5)
    local d = dc - before
    local size, m = 0, d < 0 and -d or d
    while m > 0 do size = size + 1 m = m >> 1 end
    bits, held = bits << dc_size[size] | dc_code[size], held + dc_size[size]
    if size > 0 then bits, held = bits << size | (d < 0 and d + (1 << size) - 1 or d), held + size end
    local zeros = 0
    for k = 2, 64 do
      local i = ZIGZAG[k]
      local v = b[i] * f[i]
      if v > -0.5 and v < 0.5 then zeros = zeros + 1
      else
        v = floor(v + 0.5)
        if v == 0 then zeros = zeros + 1
        else
          while zeros > 15 do bits, held, zeros = bits << ac_size[0xf0] | ac_code[0xf0], held + ac_size[0xf0], zeros - 16 end
          size, m = 0, v < 0 and -v or v
          while m > 0 do size = size + 1 m = m >> 1 end
          local symbol = zeros << 4 | size
          local long = ac_size[symbol]
          bits = (bits << long | ac_code[symbol]) << size | (v < 0 and v + (1 << size) - 1 or v)
          held, zeros = held + long + size, 0
          if held > 24 then flush() end
        end
      end
    end
    if zeros > 0 then bits, held = bits << ac_size[0] | ac_code[0], held + ac_size[0] end
    flush()
    return dc
  end

  local wide, half = (w + 15) // 16 * 16, (w + 15) // 16 * 8
  local ys, cbs, crs = {}, {}, {}
  local y0, cb0, cr0 = 0, 0, 0
  local dc1, ds1, ac1, as1 = tables[1][1], tables[1][2], tables[2][1], tables[2][2]
  local dc2, ds2, ac2, as2 = tables[3][1], tables[3][2], tables[4][1], tables[4][2]
  local upper, lower
  for top = 0, h - 1, 16 do
    for y = 0, 15, 2 do            -- two rows at a time: the colours are kept at half the size
      if top + y < h then upper = next_row() else upper = lower end
      lower = top + y + 1 < h and next_row() or upper
      local o1, o2, c = y * wide, (y + 1) * wide, (y >> 1) * half
      local i, last = 1, (w - 1) * n + 1
      for x = 1, wide, 2 do
        local j = i < last and i + n or i
        local r1, g1, b1, r2, g2, b2 = upper[i], upper[i + 1], upper[i + 2], upper[j], upper[j + 1], upper[j + 2]
        local r3, g3, b3, r4, g4, b4 = lower[i], lower[i + 1], lower[i + 2], lower[j], lower[j + 1], lower[j + 2]
        ys[o1 + x], ys[o1 + x + 1] = 0.299 * r1 + 0.587 * g1 + 0.114 * b1 - 128, 0.299 * r2 + 0.587 * g2 + 0.114 * b2 - 128
        ys[o2 + x], ys[o2 + x + 1] = 0.299 * r3 + 0.587 * g3 + 0.114 * b3 - 128, 0.299 * r4 + 0.587 * g4 + 0.114 * b4 - 128
        local r, g, b = r1 + r2 + r3 + r4, g1 + g2 + g3 + g4, b1 + b2 + b3 + b4
        c = c + 1
        cbs[c], crs[c] = -0.042184 * r - 0.082816 * g + 0.125 * b, 0.125 * r - 0.104672 * g - 0.020328 * b
        if i + n + n <= last then i = i + n + n else i = last end
      end
      yield()
    end
    for x = 1, wide, 16 do
      y0 = block(ys, x, wide, lights, y0, dc1, ds1, ac1, as1)
      y0 = block(ys, x + 8, wide, lights, y0, dc1, ds1, ac1, as1)
      y0 = block(ys, x + 8 * wide, wide, lights, y0, dc1, ds1, ac1, as1)
      y0 = block(ys, x + 8 * wide + 8, wide, lights, y0, dc1, ds1, ac1, as1)
      local c = (x >> 1) + 1
      cb0 = block(cbs, c, half, colors, cb0, dc2, ds2, ac2, as2)
      cr0 = block(crs, c, half, colors, cr0, dc2, ds2, ac2, as2)
      if x & 63 == 1 then yield() end
    end
  end
  if held > 0 then bits, held = bits << 8 - held | (1 << 8 - held) - 1, 8 flush() end
  out[#out + 1] = char(table.unpack(buffer, 1, used))
  out[#out + 1] = "\xff\xd9"
  return table.concat(out)
end
