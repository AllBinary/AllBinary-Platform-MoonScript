-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.emulator.device
TrueTypeFontUtilBase = {}
package.loaded['org.allbinary.emulator.device.TrueTypeFontUtilBase'] = TrueTypeFontUtilBase
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
Font = java_lazy('javax.microedition.lcdui.Font')
AvianUtil = java_lazy('org.allbinary.AvianUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
TrueTypeFontUtilBase.__index = TrueTypeFontUtilBase
TrueTypeFontUtilBase.className = 'TrueTypeFontUtilBase'
TrueTypeFontUtilBase.javaClassName = 'org.allbinary.emulator.device.TrueTypeFontUtilBase'
TrueTypeFontUtilBase._init_fields = =>
  if self.shortPattern == nil
    self.shortPattern = nil
  self.patternAsBytes_pTrueTypeFontUtilBase = {jt: 'B', 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(84)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(84)) + 0x80 & 0xFF) - 0x80), 34, (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(93)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(93)) + 0x80 & 0xFF) - 0x80), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(82)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(82)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(87)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(87)) + 0x80 & 0xFF) - 0x80)}
  jm_fn_3 = (value) ->
    parts = {}
    for index = 1, value.n or (#value)
      parts[index] = string.char(value[index] & 0xFF)
    return table.concat(parts)
  self.pattern = (jm_fn_3)(self.patternAsBytes_pTrueTypeFontUtilBase)
  self.charArray = {jt: 'S', 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x6f, 0x50, 0x56, 0x6b, 0x51, 0x52, 0x5a, 0x6a, 0x5c, 0x60, 0x5b, 0x62, 0x72, 0x63, 0x4b, 0x73, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8, 0x9, 0xa, 0x6c, 0x69, 0x74, 0x64, 0x75, 0x4c, 0x70, 0xb, 0xc, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2a, 0x65, 0x76, 0x66, 0x59, 0x61, 0x53, 0x2b, 0x2c, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x67, 0x77, 0x68, 0x71, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x58, 0x0, 0x0, 0x0, 0x0, 0x0, 0x7b, 0x0, 0x0, 0x55, 0x0, 0x79, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0}
  self._characterWidth = java_typed_array('I', java_new_array(0, #self.pattern))
  self.characterArray = java_new_array('\0', 1)
  self.size_f = #self.pattern
  self.lastCapIndex = ((string.find(self.pattern, 'Z', 1, true) or 0) - 1)
  self.currentFont = Font.getDefaultFont()
  if self.scale == nil
    self.scale = 0
  if self.CELLS_PER_ROW == nil
    self.CELLS_PER_ROW = 0
  if self.fontSize == nil
    self.fontSize = 0
  if self.baseCharWidth == nil
    self.baseCharWidth = 0
  if self.cellSize == nil
    self.cellSize = 0
  if self.textureSize == nil
    self.textureSize = 0
  if self.actualCellsPerRow == nil
    self.actualCellsPerRow = 0
  return
TrueTypeFontUtilBase._jinit = (self, scale) ->
  TrueTypeFontUtilBase._init_fields(self)
  shortPattern = StringUtil.getInstance().EMPTY_STRING
  if AvianUtil.isAvian()
    shortPatterAsByteArray = {jt: 'B', 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(84)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(84)) + 0x80 & 0xFF) - 0x80), 34, (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(93)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(93)) + 0x80 & 0xFF) - 0x80), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(82)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(82)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(87)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(87)) + 0x80 & 0xFF) - 0x80)}
    jm_fn_4 = (value) ->
      parts = {}
      for index = 1, value.n or (#value)
        parts[index] = string.char(value[index] & 0xFF)
      return table.concat(parts)
    shortPattern = (jm_fn_4)(shortPatterAsByteArray)
  else
    shortPatterAsByteArray = {jt: 'B', 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(84)) + 0x80 & 0xFF) - 0x80), 34, (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(93)) + 0x80 & 0xFF) - 0x80), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(82)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(87)) + 0x80 & 0xFF) - 0x80)}
    jm_fn_5 = (value) ->
      parts = {}
      for index = 1, value.n or (#value)
        parts[index] = string.char(value[index] & 0xFF)
      return table.concat(parts)
    shortPattern = (jm_fn_5)(shortPatterAsByteArray)
  self.shortPattern = shortPattern
  self.scale = scale
  self.CELLS_PER_ROW = 16
  self.fontSize = ((((20 + 6) * self.scale) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.baseCharWidth = (((self.fontSize + (6 * self.scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.cellSize = (((self.fontSize + (6 * self.scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.textureSize = self\getAsTextureSize((((self.CELLS_PER_ROW * self.cellSize) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.actualCellsPerRow = java_idiv(self.textureSize, self.cellSize)
  return self
TrueTypeFontUtilBase.new = (...) ->
  self = setmetatable({}, TrueTypeFontUtilBase)
  TrueTypeFontUtilBase._jinit(self, ...)
  return self
TrueTypeFontUtilBase.getAsTextureSize = (textureSize) =>
  if textureSize <= 64
    textureSize = 64
  elseif textureSize <= 128
    textureSize = 128
  elseif textureSize <= 256
    textureSize = 256
  elseif textureSize <= 512
    textureSize = 512
  elseif textureSize <= 1024
    textureSize = 1024
  return textureSize
TrueTypeFontUtilBase.getCellSize = (cellSize) =>
  if cellSize <= 16
    cellSize = 16
  elseif cellSize <= 32
    cellSize = 32
  elseif cellSize <= 64
    cellSize = 64
  elseif cellSize <= 128
    cellSize = 128
  elseif cellSize <= 256
    cellSize = 256
  return cellSize
TrueTypeFontUtilBase.getYOffset = =>
  return (((((self.scale - 1) * self.cellSize) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
return TrueTypeFontUtilBase

