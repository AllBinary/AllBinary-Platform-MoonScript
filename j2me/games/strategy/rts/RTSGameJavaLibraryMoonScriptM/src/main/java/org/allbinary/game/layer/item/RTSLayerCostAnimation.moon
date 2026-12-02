-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
-- package org.allbinary.game.layer.item
RTSLayerCostAnimation = {}
package.loaded['org.allbinary.game.layer.item.RTSLayerCostAnimation'] = RTSLayerCostAnimation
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
Image = java_lazy('javax.microedition.lcdui.Image')
CostLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.CostLayerInterfaceFactoryInterface')
TechEventListenerInterface = java_lazy('org.allbinary.game.rts.technology.event.TechEventListenerInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Animation = require('org.allbinary.animation.Animation')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
PrimitiveLongUtil = java_lazy('org.allbinary.logic.math.PrimitiveLongUtil')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
RTSLayerCostAnimation.__index = RTSLayerCostAnimation
RTSLayerCostAnimation.className = 'RTSLayerCostAnimation'
RTSLayerCostAnimation.javaClassName = 'org.allbinary.game.layer.item.RTSLayerCostAnimation'
setmetatable(RTSLayerCostAnimation, {__index: Animation})
RTSLayerCostAnimation.java_implements = ' TechEventListenerInterface UpdateMyFontInterface '
RTSLayerCostAnimation.java_interfaces = ->
  return {TechEventListenerInterface, UpdateMyFontInterface}
RTSLayerCostAnimation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000)
  self.DOLLAR = '$'
  if self.image == nil
    self.image = nil
  if self.layerInterfaceFactoryInterface == nil
    self.layerInterfaceFactoryInterface = nil
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  self.costString = NullUtil.getInstance().NULL_CHAR_ARRAY
  if self.len == nil
    self.len = 0
  if self.adjustedCostX == nil
    self.adjustedCostX = 0
  self.fontHeight = 0
  return
RTSLayerCostAnimation._jinit = (self, image, layerInterfaceFactoryInterface) ->
  java_super_init(Animation, self)
  RTSLayerCostAnimation._init_fields(self)
  self.image = image
  self.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface
  self\update()
  return self
RTSLayerCostAnimation.new = (...) ->
  self = setmetatable({}, RTSLayerCostAnimation)
  RTSLayerCostAnimation._jinit(self, ...)
  return self
RTSLayerCostAnimation.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.fontHeight = font\getHeight()
  self.adjustedCostX = font\stringWidth(self.DOLLAR)
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(RTSLayerCostAnimation, 'updateMeasurement', 1, jm_fn_3)
RTSLayerCostAnimation.onEvent = (event) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(RTSLayerCostAnimation, 'onEvent', 1, jm_fn_4)
RTSLayerCostAnimation.onTechEvent = (event) =>
  jm_fn_5 = ->
    self\update()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'onTechEvent', e)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(RTSLayerCostAnimation, 'onTechEvent', 1, jm_fn_6)
RTSLayerCostAnimation.update = =>
  self.len = 0
  self.costString = self.primitiveLongUtil\getCharArray(self.layerInterfaceFactoryInterface\getCost())
  self.len = self.primitiveLongUtil\getCurrentTotalDigits()
  return
java_overload(RTSLayerCostAnimation, 'update', 0)
RTSLayerCostAnimation.paintXY = (graphics, x, y) =>
  self.myFontProcessor\process(graphics)
  java_super(Animation, 'paintXY', 3)(self, graphics, x, y)
  adjustedCostY = self.image\getHeight() - self.fontHeight
  xa = x + 2
  graphics\drawString(self.DOLLAR, xa, y + adjustedCostY, 0)
  graphics\drawChars(self.costString, 0, self.len, x + self.adjustedCostX, y + adjustedCostY, 0)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(RTSLayerCostAnimation, 'paintXY', 3, jm_fn_7)
return RTSLayerCostAnimation

