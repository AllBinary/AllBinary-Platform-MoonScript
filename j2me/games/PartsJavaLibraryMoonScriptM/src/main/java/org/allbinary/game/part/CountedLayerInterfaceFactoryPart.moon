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
CountedLayerInterfaceFactoryPart.__index = CountedLayerInterfaceFactoryPart
CountedLayerInterfaceFactoryPart.className = 'CountedLayerInterfaceFactoryPart'
CountedLayerInterfaceFactoryPart.javaClassName = 'org.allbinary.game.part.CountedLayerInterfaceFactoryPart'
CountedLayerInterfaceFactoryPart.java_implements = ' PartInterface UpdateMyFontInterface '
CountedLayerInterfaceFactoryPart.java_interfaces = ->
  return {PartInterface, UpdateMyFontInterface}
CountedLayerInterfaceFactoryPart._init_fields = =>
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  self.animationInterface = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  if self.total == nil
    self.total = 0
  self.totalString = NullUtil.getInstance().NULL_CHAR_ARRAY
  if self.xOffset == nil
    self.xOffset = 0
  self.countedPickedUpLayerInterfaceFactory = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY
  if self.primitiveLongUtil == nil
    self.primitiveLongUtil = nil
  return
CountedLayerInterfaceFactoryPart._jinit = (self, total, countedPickedUpLayerInterfaceFactory) ->
  CountedLayerInterfaceFactoryPart._init_fields(self)
  self.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(1000)
  self\init(total, countedPickedUpLayerInterfaceFactory)
  return self
CountedLayerInterfaceFactoryPart.new = (...) ->
  self = setmetatable({}, CountedLayerInterfaceFactoryPart)
  CountedLayerInterfaceFactoryPart._jinit(self, ...)
  return self
CountedLayerInterfaceFactoryPart.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self\setXOffset(font\charsWidth(self.totalString, 0, self.primitiveLongUtil\getCurrentTotalDigits()) + (((font\getSize()) // (1 << (1)))))
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
CountedLayerInterfaceFactoryPart.init = (total, countedPickedUpLayerInterfaceFactory) =>
  self\setCountedPickedUpLayerInterfaceFactory(countedPickedUpLayerInterfaceFactory)
  self.total = total
  return
CountedLayerInterfaceFactoryPart.getInstance = (hashtable, x, y, z) =>
  if self.total > 0
    self\setTotal(self.total - 1)
    return self\getCountedPickedUpLayerInterfaceFactory()\getNextInstance(hashtable, x, y, z)
  else
    error(require('java.lang.Exception').new('No more left. Could use a listener to automatically remove'), 0)
  return
CountedLayerInterfaceFactoryPart.getTotal = =>
  return self.total
CountedLayerInterfaceFactoryPart.setTotal = (total) =>
  self.total = total
  self.totalString = self.primitiveLongUtil\getCharArray(total)
  self.myFontProcessor = self.updateMyFontProcessor
  return
CountedLayerInterfaceFactoryPart.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  return
CountedLayerInterfaceFactoryPart.paintThreed = (graphics) =>
  return
CountedLayerInterfaceFactoryPart.getAnimationInterface = =>
  return self.animationInterface
CountedLayerInterfaceFactoryPart.setAnimationInterface = (animationInterface) =>
  self.animationInterface = animationInterface
  return
CountedLayerInterfaceFactoryPart.getXOffset = =>
  return self.xOffset
CountedLayerInterfaceFactoryPart.setXOffset = (totalStringWidth) =>
  self.xOffset = totalStringWidth
  return
CountedLayerInterfaceFactoryPart.getTotalString = =>
  return self.totalString
CountedLayerInterfaceFactoryPart.getCountedPickedUpLayerInterfaceFactory = =>
  return self.countedPickedUpLayerInterfaceFactory
CountedLayerInterfaceFactoryPart.setCountedPickedUpLayerInterfaceFactory = (countedPickedUpLayerInterfaceFactory) =>
  self.countedPickedUpLayerInterfaceFactory = countedPickedUpLayerInterfaceFactory
  return
CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY = CountedLayerInterfaceFactoryPart.new(0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY)
return CountedLayerInterfaceFactoryPart

