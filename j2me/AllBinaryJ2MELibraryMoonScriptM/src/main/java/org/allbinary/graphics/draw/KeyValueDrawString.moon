-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.graphics.draw
KeyValueDrawString = {}
package.loaded['org.allbinary.graphics.draw.KeyValueDrawString'] = KeyValueDrawString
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
KeyValueDrawString.__index = KeyValueDrawString
KeyValueDrawString.className = 'KeyValueDrawString'
KeyValueDrawString.javaClassName = 'org.allbinary.graphics.draw.KeyValueDrawString'
KeyValueDrawString.java_implements = ' UpdateMyFontInterface '
KeyValueDrawString.java_interfaces = ->
  return {UpdateMyFontInterface}
KeyValueDrawString._init_fields = =>
  self.myFontProcessor_pKeyValueDrawString = UpdateMyFontProcessor.new(self)
  if self.LABEL_pKeyValueDrawString == nil
    self.LABEL_pKeyValueDrawString = nil
  if self.labelX_pKeyValueDrawString == nil
    self.labelX_pKeyValueDrawString = 0
  if self.valueX_pKeyValueDrawString == nil
    self.valueX_pKeyValueDrawString = 0
  self.value_pKeyValueDrawString = StringUtil.getInstance().EMPTY_STRING
  return
KeyValueDrawString._jinit = (self, label, x) ->
  KeyValueDrawString._init_fields(self)
  self.LABEL_pKeyValueDrawString = label
  self.labelX_pKeyValueDrawString = x
  return self
KeyValueDrawString.new = (...) ->
  self = setmetatable({}, KeyValueDrawString)
  KeyValueDrawString._jinit(self, ...)
  return self
KeyValueDrawString.updateMeasurement = (graphics) =>
  labelWidth = (((graphics\getFont()\stringWidth(self.LABEL_pKeyValueDrawString) - (#self.LABEL_pKeyValueDrawString)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.valueX_pKeyValueDrawString = (((labelWidth + self.labelX_pKeyValueDrawString) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.myFontProcessor_pKeyValueDrawString = MyFontProcessor.getInstance()
  return
KeyValueDrawString.paint = (graphics, y) =>
  self.myFontProcessor_pKeyValueDrawString\process(graphics)
  graphics\drawString(self.LABEL_pKeyValueDrawString, self.labelX_pKeyValueDrawString, y, 0)
  graphics\drawString(self.value_pKeyValueDrawString, self.valueX_pKeyValueDrawString, y, 0)
  return
KeyValueDrawString.update = (value) =>
  self.value_pKeyValueDrawString = value
  return
return KeyValueDrawString

