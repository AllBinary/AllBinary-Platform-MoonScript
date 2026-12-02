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
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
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
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
TrueTypeFontUtilBase.__index = TrueTypeFontUtilBase
TrueTypeFontUtilBase.className = 'TrueTypeFontUtilBase'
TrueTypeFontUtilBase.javaClassName = 'org.allbinary.emulator.device.TrueTypeFontUtilBase'
TrueTypeFontUtilBase._init_fields = =>
  if self.shortPattern == nil
    self.shortPattern = nil
  self.patternAsBytes = {jt: 'B', 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, -62, -84, -62, -84, 34, -62, -93, -62, -93, 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, -62, -82, -62, -82, -62, -87, -62, -87}
  jm_fn_3 = (value) ->
    parts = {}
    for index = 1, value.n or (#value)
      parts[index] = string.char(value[index] & 0xFF)
    return table.concat(parts)
  self.pattern = (jm_fn_3)(self.patternAsBytes)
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
    shortPatterAsByteArray = {jt: 'B', 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, -62, -84, -62, -84, 34, -62, -93, -62, -93, 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, -62, -82, -62, -82, -62, -87, -62, -87}
    jm_fn_4 = (value) ->
      parts = {}
      for index = 1, value.n or (#value)
        parts[index] = string.char(value[index] & 0xFF)
      return table.concat(parts)
    shortPattern = (jm_fn_4)(shortPatterAsByteArray)
  else
    shortPatterAsByteArray = {jt: 'B', 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, -62, -84, 34, -62, -93, 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, -62, -82, -62, -87}
    jm_fn_5 = (value) ->
      parts = {}
      for index = 1, value.n or (#value)
        parts[index] = string.char(value[index] & 0xFF)
      return table.concat(parts)
    shortPattern = (jm_fn_5)(shortPatterAsByteArray)
  self.shortPattern = shortPattern
  self.scale = scale
  self.CELLS_PER_ROW = 16
  self.fontSize = (20 + 6) * self.scale
  self.baseCharWidth = self.fontSize + (6 * self.scale)
  self.cellSize = self.fontSize + (6 * self.scale)
  self.textureSize = self\getAsTextureSize(self.CELLS_PER_ROW * self.cellSize)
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
  return ((self.scale - 1) * self.cellSize)
return TrueTypeFontUtilBase

