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
-- package org.allbinary.game.layer
AllBinaryGameLayer = {}
package.loaded['org.allbinary.game.layer.AllBinaryGameLayer'] = AllBinaryGameLayer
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
GL = java_lazy('javax.microedition.khronos.opengles.GL')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BasicColorSetUtil = java_lazy('org.allbinary.graphics.color.BasicColorSetUtil')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
OpenGLSurfaceChangedInterface = java_lazy('org.allbinary.image.opengles.OpenGLSurfaceChangedInterface')
AllBinaryLayer = require('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
ViewPositionEvent = java_lazy('org.allbinary.view.event.ViewPositionEvent')
ViewPositionEventListenerInterface = java_lazy('org.allbinary.view.event.ViewPositionEventListenerInterface')
GameLayerUtil = java_lazy('org.allbinary.game.layer.GameLayerUtil')
SWTBlackPaintable = java_lazy('org.allbinary.game.layer.SWTBlackPaintable')
SWTUtil = java_lazy('org.allbinary.game.layer.SWTUtil')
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
AllBinaryGameLayer.__index = AllBinaryGameLayer
AllBinaryGameLayer.className = 'AllBinaryGameLayer'
AllBinaryGameLayer.javaClassName = 'org.allbinary.game.layer.AllBinaryGameLayer'
setmetatable(AllBinaryGameLayer, {__index: AllBinaryLayer})
AllBinaryGameLayer.java_implements = ' ViewPositionEventListenerInterface OpenGLSurfaceChangedInterface '
AllBinaryGameLayer.java_interfaces = ->
  return {ViewPositionEventListenerInterface, OpenGLSurfaceChangedInterface}
AllBinaryGameLayer._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.basicSetColorUtil = BasicColorSetUtil.getInstance()
  self.RED = BasicColorFactory.getInstance().RED
  self.paintable = AllBinaryGameLayer.createPaintable()
  self.gameKeyEventList = BasicArrayListD.new()
  return
AllBinaryGameLayer.createPaintable = ->
  if SWTUtil.isSWT
    return SWTBlackPaintable.new()
  return NullPaintable.getInstance()
AllBinaryGameLayer._jinit = (self, name, layerInfo, viewPosition) ->
  java_super_init(AllBinaryLayer, self, name, layerInfo, viewPosition)
  AllBinaryGameLayer._init_fields(self)
  return self
AllBinaryGameLayer.new = (...) ->
  self = setmetatable({}, AllBinaryGameLayer)
  AllBinaryGameLayer._jinit(self, ...)
  return self
AllBinaryGameLayer.set = (gl) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(AllBinaryGameLayer, 'set', 1, jm_fn_4)
AllBinaryGameLayer.move = =>
  return
java_overload(AllBinaryGameLayer, 'move', 0)
AllBinaryGameLayer.getGameKeyEventList = =>
  return self.gameKeyEventList
java_overload(AllBinaryGameLayer, 'getGameKeyEventList', 0)
AllBinaryGameLayer.processInput = (allBinaryLayerManager) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(AllBinaryGameLayer, 'processInput', 1, jm_fn_5)
AllBinaryGameLayer.processTick = (allBinaryLayerManager) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(AllBinaryGameLayer, 'processTick', 1, jm_fn_6)
AllBinaryGameLayer.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(AllBinaryGameLayer, 'onEvent', 1, jm_fn_7)
AllBinaryGameLayer.onViewPositionChangeEvent = =>
  self\onChangeEvent(self.viewPositionEvent)
  return
java_overload(AllBinaryGameLayer, 'onViewPositionChangeEvent', 0)
AllBinaryGameLayer.onChangeEvent = (layerManagerEvent) =>
  if GameLayerUtil.isOnScreen(self)
    self\setVisible(true)
  else
    self\setVisible(false)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ViewPositionEvent'))
  java_overload(AllBinaryGameLayer, 'onChangeEvent', 1, jm_fn_8)
AllBinaryGameLayer.paintFirst = (graphics) =>
  self.paintable\paint(graphics)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameLayer, 'paintFirst', 1, jm_fn_9)
AllBinaryGameLayer.paintDebug = (graphics) =>
  viewPosition = self\getViewPosition()
  viewX = viewPosition\getX()
  viewY = viewPosition\getY()
  self.basicSetColorUtil\setBasicColorP(graphics, self.RED)
  graphics\drawRect(viewX, viewY, self\getWidth(), self\getHeight())
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameLayer, 'paintDebug', 1, jm_fn_10)
AllBinaryGameLayer.setWidth = (width) =>
  java_super(AllBinaryLayer, 'setLayerWidth', 1)(self, width)
  self\setHalfWidth(((width) // (1 << (1))))
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameLayer, 'setWidth', 1, jm_fn_11)
AllBinaryGameLayer.setHeight = (height) =>
  java_super(AllBinaryLayer, 'setLayerHeight', 1)(self, height)
  self\setHalfHeight(((height) // (1 << (1))))
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameLayer, 'setHeight', 1, jm_fn_12)
return AllBinaryGameLayer

