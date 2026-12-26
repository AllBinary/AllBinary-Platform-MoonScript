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
-- package org.allbinary.game.part
CountedLayerInterfaceFactoryPart = {}
package.loaded['org.allbinary.game.part.CountedLayerInterfaceFactoryPart'] = CountedLayerInterfaceFactoryPart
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Animation = java_lazy('org.allbinary.animation.Animation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
CountedPickedUpLayerInterfaceFactory = java_lazy('org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PrimitiveLongUtil = java_lazy('org.allbinary.logic.math.PrimitiveLongUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
PartInterface = require('org.allbinary.game.part.PartInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
CountedLayerInterfaceFactoryPart.__index = CountedLayerInterfaceFactoryPart
CountedLayerInterfaceFactoryPart.className = 'CountedLayerInterfaceFactoryPart'
CountedLayerInterfaceFactoryPart.javaClassName = 'org.allbinary.game.part.CountedLayerInterfaceFactoryPart'
CountedLayerInterfaceFactoryPart.java_implements = ' PartInterface UpdateMyFontInterface '
CountedLayerInterfaceFactoryPart.java_interfaces = ->
  return {PartInterface, UpdateMyFontInterface}
CountedLayerInterfaceFactoryPart._init_fields = =>
  self.updateMyFontProcessor_pCountedLayerInterfaceFactoryPart = UpdateMyFontProcessor.new(self)
  self.myFontProcessor_pCountedLayerInterfaceFactoryPart = self.updateMyFontProcessor_pCountedLayerInterfaceFactoryPart
  self.animationInterface_pCountedLayerInterfaceFactoryPart = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  if self.total_pCountedLayerInterfaceFactoryPart == nil
    self.total_pCountedLayerInterfaceFactoryPart = 0
  self.totalString_pCountedLayerInterfaceFactoryPart = NullUtil.getInstance().NULL_CHAR_ARRAY
  if self.xOffset_pCountedLayerInterfaceFactoryPart == nil
    self.xOffset_pCountedLayerInterfaceFactoryPart = 0
  self.countedPickedUpLayerInterfaceFactory_pCountedLayerInterfaceFactoryPart = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY
  if self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart == nil
    self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart = nil
  return
CountedLayerInterfaceFactoryPart._jinit = (self, total, countedPickedUpLayerInterfaceFactory) ->
  CountedLayerInterfaceFactoryPart._init_fields(self)
  self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart = PrimitiveLongUtil.createPowerOfTen(1000)
  self\init(total, countedPickedUpLayerInterfaceFactory)
  return self
CountedLayerInterfaceFactoryPart.new = (...) ->
  self = setmetatable({}, CountedLayerInterfaceFactoryPart)
  CountedLayerInterfaceFactoryPart._jinit(self, ...)
  return self
CountedLayerInterfaceFactoryPart.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self\setXOffset((((font\charsWidth(self.totalString_pCountedLayerInterfaceFactoryPart, 0, self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart\getCurrentTotalDigits()) + (((font\getSize()) // (1 << ((1) & 31))))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.myFontProcessor_pCountedLayerInterfaceFactoryPart = MyFontProcessor.getInstance()
  return
CountedLayerInterfaceFactoryPart.init = (total, countedPickedUpLayerInterfaceFactory) =>
  self\setCountedPickedUpLayerInterfaceFactory(countedPickedUpLayerInterfaceFactory)
  self.total_pCountedLayerInterfaceFactoryPart = total
  return
CountedLayerInterfaceFactoryPart.getInstance = (hashtable, x, y, z) =>
  if self.total_pCountedLayerInterfaceFactoryPart > 0
    self\setTotal((((self.total_pCountedLayerInterfaceFactoryPart - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    return self\getCountedPickedUpLayerInterfaceFactory()\getNextInstance(hashtable, x, y, z)
  else
    error(require('java.lang.Exception').new('No more left. Could use a listener to automatically remove'), 0)
  return
CountedLayerInterfaceFactoryPart.getTotal = =>
  return self.total_pCountedLayerInterfaceFactoryPart
CountedLayerInterfaceFactoryPart.setTotal = (total) =>
  self.total_pCountedLayerInterfaceFactoryPart = total
  self.totalString_pCountedLayerInterfaceFactoryPart = self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart\getCharArray(total)
  self.myFontProcessor_pCountedLayerInterfaceFactoryPart = self.updateMyFontProcessor_pCountedLayerInterfaceFactoryPart
  return
CountedLayerInterfaceFactoryPart.paint = (graphics) =>
  self.myFontProcessor_pCountedLayerInterfaceFactoryPart\process(graphics)
  return
CountedLayerInterfaceFactoryPart.paintThreed = (graphics) =>
  return
CountedLayerInterfaceFactoryPart.getAnimationInterface = =>
  return self.animationInterface_pCountedLayerInterfaceFactoryPart
CountedLayerInterfaceFactoryPart.setAnimationInterface = (animationInterface) =>
  self.animationInterface_pCountedLayerInterfaceFactoryPart = animationInterface
  return
CountedLayerInterfaceFactoryPart.getXOffset = =>
  return self.xOffset_pCountedLayerInterfaceFactoryPart
CountedLayerInterfaceFactoryPart.setXOffset = (totalStringWidth) =>
  self.xOffset_pCountedLayerInterfaceFactoryPart = totalStringWidth
  return
CountedLayerInterfaceFactoryPart.getTotalString = =>
  return self.totalString_pCountedLayerInterfaceFactoryPart
CountedLayerInterfaceFactoryPart.getCountedPickedUpLayerInterfaceFactory = =>
  return self.countedPickedUpLayerInterfaceFactory_pCountedLayerInterfaceFactoryPart
CountedLayerInterfaceFactoryPart.setCountedPickedUpLayerInterfaceFactory = (countedPickedUpLayerInterfaceFactory) =>
  self.countedPickedUpLayerInterfaceFactory_pCountedLayerInterfaceFactoryPart = countedPickedUpLayerInterfaceFactory
  return
CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY = CountedLayerInterfaceFactoryPart.new(0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY)
return CountedLayerInterfaceFactoryPart

