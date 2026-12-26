-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package javax.microedition.lcdui
ChoiceGroupImageFactory = {}
package.loaded['javax.microedition.lcdui.ChoiceGroupImageFactory'] = ChoiceGroupImageFactory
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
MIDPUtil = java_lazy('org.allbinary.MIDPUtil')
Image = java_lazy('javax.microedition.lcdui.Image')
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
ChoiceGroupImageFactory.__index = ChoiceGroupImageFactory
ChoiceGroupImageFactory.className = 'ChoiceGroupImageFactory'
ChoiceGroupImageFactory.javaClassName = 'javax.microedition.lcdui.ChoiceGroupImageFactory'
ChoiceGroupImageFactory._init_fields = =>
  self.multiOff = {jt: 'B', (((-(119)) + 0x80 & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, (((-(12)) + 0x80 & 0xFF) - 0x80), (((-(117)) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 6, 80, 76, 84, 69, (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), (((-(57)) + 0x80 & 0xFF) - 0x80), 75, (((-(33)) + 0x80 & 0xFF) - 0x80), (((-(8)) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 30, 73, 68, 65, 84, 120, (((-(38)) + 0x80 & 0xFF) - 0x80), 99, 96, 96, 96, 96, 12, 101, (((-(8)) + 0x80 & 0xFF) - 0x80), (((-(51)) + 0x80 & 0xFF) - 0x80), (((-(32)) + 0x80 & 0xFF) - 0x80), (((-(64)) + 0x80 & 0xFF) - 0x80), 32, (((-(64)) + 0x80 & 0xFF) - 0x80), (((-(60)) + 0x80 & 0xFF) - 0x80), (((-(64)) + 0x80 & 0xFF) - 0x80), (((-(64)) + 0x80 & 0xFF) - 0x80), (((-(128)) + 0x80 & 0xFF) - 0x80), 11, 51, (((-(122)) + 0x80 & 0xFF) - 0x80), 50, (((-(4)) + 0x80 & 0xFF) - 0x80), 6, 0, 63, 116, 3, 1, 53, (((-(108)) + 0x80 & 0xFF) - 0x80), 39, (((-(26)) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 0, 73, 69, 78, 68, (((-(82)) + 0x80 & 0xFF) - 0x80), 66, 96, (((-(126)) + 0x80 & 0xFF) - 0x80)}
  self.multiOn = {jt: 'B', (((-(119)) + 0x80 & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, (((-(12)) + 0x80 & 0xFF) - 0x80), (((-(117)) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 12, 80, 76, 84, 69, (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), 106, 106, 106, 2, 2, 2, 106, (((-(103)) + 0x80 & 0xFF) - 0x80), 14, (((-(47)) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 53, 73, 68, 65, 84, 120, (((-(38)) + 0x80 & 0xFF) - 0x80), 99, 96, 96, 124, (((-(64)) + 0x80 & 0xFF) - 0x80), (((-(16)) + 0x80 & 0xFF) - 0x80), (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(77)) + 0x80 & 0xFF) - 0x80), 3, (((-(45)) + 0x80 & 0xFF) - 0x80), 65, (((-(111)) + 0x80 & 0xFF) - 0x80), 15, 76, 12, 108, 12, 76, 12, (((-(4)) + 0x80 & 0xFF) - 0x80), 12, 76, 12, 18, 12, 76, (((-(68)) + 0x80 & 0xFF) - 0x80), 127, 24, (((-(104)) + 0x80 & 0xFF) - 0x80), 126, 45, 96, 96, (((-(7)) + 0x80 & 0xFF) - 0x80), (((-(11)) + 0x80 & 0xFF) - 0x80), (((-(109)) + 0x80 & 0xFF) - 0x80), (((-(127)) + 0x80 & 0xFF) - 0x80), (((-(23)) + 0x80 & 0xFF) - 0x80), (((-(65)) + 0x80 & 0xFF) - 0x80), 3, 3, (((-(29)) + 0x80 & 0xFF) - 0x80), 127, (((-(122)) + 0x80 & 0xFF) - 0x80), (((-(113)) + 0x80 & 0xFF) - 0x80), 0, 5, 37, 12, (((-(34)) + 0x80 & 0xFF) - 0x80), 1, (((-(99)) + 0x80 & 0xFF) - 0x80), (((-(83)) + 0x80 & 0xFF) - 0x80), 100, 0, 0, 0, 0, 73, 69, 78, 68, (((-(82)) + 0x80 & 0xFF) - 0x80), 66, 96, (((-(126)) + 0x80 & 0xFF) - 0x80)}
  self.radioOff = {jt: 'B', (((-(119)) + 0x80 & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, (((-(44)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(97)) + 0x80 & 0xFF) - 0x80), (((-(75)) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 9, 80, 76, 84, 69, (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), 106, 106, 106, (((-(44)) + 0x80 & 0xFF) - 0x80), 13, (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(24)) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 42, 73, 68, 65, 84, 120, (((-(38)) + 0x80 & 0xFF) - 0x80), 99, 96, 90, (((-(59)) + 0x80 & 0xFF) - 0x80), (((-(64)) + 0x80 & 0xFF) - 0x80), 32, (((-(63)) + 0x80 & 0xFF) - 0x80), 48, (((-(127)) + 0x80 & 0xFF) - 0x80), 65, (((-(127)) + 0x80 & 0xFF) - 0x80), 65, (((-(127)) + 0x80 & 0xFF) - 0x80), 41, (((-(127)) + 0x80 & 0xFF) - 0x80), (((-(31)) + 0x80 & 0xFF) - 0x80), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, (((-(6)) + 0x80 & 0xFF) - 0x80), (((-(63)) + 0x80 & 0xFF) - 0x80), 80, (((-(64)) + 0x80 & 0xFF) - 0x80), (((-(64)) + 0x80 & 0xFF) - 0x80), (((-(76)) + 0x80 & 0xFF) - 0x80), (((-(118)) + 0x80 & 0xFF) - 0x80), 1, 0, 113, 24, 5, 61, 73, (((-(68)) + 0x80 & 0xFF) - 0x80), (((-(100)) + 0x80 & 0xFF) - 0x80), 98, 0, 0, 0, 0, 73, 69, 78, 68, (((-(82)) + 0x80 & 0xFF) - 0x80), 66, 96, (((-(126)) + 0x80 & 0xFF) - 0x80)}
  self.radioOn = {jt: 'B', (((-(119)) + 0x80 & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, (((-(44)) + 0x80 & 0xFF) - 0x80), (((-(62)) + 0x80 & 0xFF) - 0x80), (((-(97)) + 0x80 & 0xFF) - 0x80), (((-(75)) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 12, 80, 76, 84, 69, (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(1)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), (((-(69)) + 0x80 & 0xFF) - 0x80), 106, 106, 106, 2, 2, 2, 106, (((-(103)) + 0x80 & 0xFF) - 0x80), 14, (((-(47)) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 50, 73, 68, 65, 84, 120, (((-(38)) + 0x80 & 0xFF) - 0x80), 5, (((-(63)) + 0x80 & 0xFF) - 0x80), 65, 13, 0, 32, 12, 4, (((-(63)) + 0x80 & 0xFF) - 0x80), (((-(19)) + 0x80 & 0xFF) - 0x80), (((-(11)) + 0x80 & 0xFF) - 0x80), (((-(117)) + 0x80 & 0xFF) - 0x80), 1, 18, 68, (((-(100)) + 0x80 & 0xFF) - 0x80), 10, 52, 19, 94, 72, 64, 17, 101, (((-(122)) + 0x80 & 0xFF) - 0x80), 44, (((-(44)) + 0x80 & 0xFF) - 0x80), (((-(29)) + 0x80 & 0xFF) - 0x80), 98, (((-(52)) + 0x80 & 0xFF) - 0x80), 89, 77, (((-(102)) + 0x80 & 0xFF) - 0x80), 40, 2, 85, (((-(95)) + 0x80 & 0xFF) - 0x80), (((-(73)) + 0x80 & 0xFF) - 0x80), (((-(63)) + 0x80 & 0xFF) - 0x80), (((-(104)) + 0x80 & 0xFF) - 0x80), (((-(63)) + 0x80 & 0xFF) - 0x80), 37, (((-(117)) + 0x80 & 0xFF) - 0x80), 15, (((-(40)) + 0x80 & 0xFF) - 0x80), 119, 10, 41, 78, 26, (((-(79)) + 0x80 & 0xFF) - 0x80), 59, 0, 0, 0, 0, 73, 69, 78, 68, (((-(82)) + 0x80 & 0xFF) - 0x80), 66, 96, (((-(126)) + 0x80 & 0xFF) - 0x80)}
  self.midpUtil = MIDPUtil.getInstance()
  self.imgMultiOffO = self.midpUtil\createImageFromByteArray(self.multiOff, 0, (self.multiOff.n or (#self.multiOff)))
  self.imgMultiOnO = self.midpUtil\createImageFromByteArray(self.multiOn, 0, (self.multiOn.n or (#self.multiOn)))
  self.imgRadioOffO = self.midpUtil\createImageFromByteArray(self.radioOff, 0, (self.radioOff.n or (#self.radioOff)))
  self.imgRadioOnO = self.midpUtil\createImageFromByteArray(self.radioOn, 0, (self.radioOn.n or (#self.radioOn)))
  self.imgMultiOff = self.imgMultiOffO
  self.imgMultiOn = self.imgMultiOnO
  self.imgRadioOff = self.imgRadioOffO
  self.imgRadioOn = self.imgRadioOnO
  self.imageArray = {self.imgMultiOff, self.imgMultiOn, self.imgRadioOff, self.imgRadioOn}
  return
ChoiceGroupImageFactory._jinit = (self) ->
  ChoiceGroupImageFactory._init_fields(self)
  return self
ChoiceGroupImageFactory.new = ->
  return ChoiceGroupImageFactory._jinit(setmetatable({}, ChoiceGroupImageFactory))
ChoiceGroupImageFactory.getInstance = ->
  return ChoiceGroupImageFactory.instance_f
ChoiceGroupImageFactory.getImageArray = =>
  return self.imageArray
ChoiceGroupImageFactory.init = (imageArray) =>
  self.imgMultiOff = imageArray[1]
  self.imageArray[1] = self.imgMultiOff
  self.imgMultiOn = imageArray[2]
  self.imageArray[2] = self.imgMultiOn
  self.imgRadioOff = imageArray[3]
  self.imageArray[3] = self.imgRadioOff
  self.imgRadioOn = imageArray[4]
  self.imageArray[4] = self.imgRadioOn
  return
ChoiceGroupImageFactory.instance_f = ChoiceGroupImageFactory.new()
return ChoiceGroupImageFactory

