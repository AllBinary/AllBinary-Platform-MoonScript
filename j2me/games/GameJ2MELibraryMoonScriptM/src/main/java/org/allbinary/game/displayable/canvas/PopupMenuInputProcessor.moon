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
-- package org.allbinary.game.displayable.canvas
PopupMenuInputProcessor = {}
package.loaded['org.allbinary.game.displayable.canvas.PopupMenuInputProcessor'] = PopupMenuInputProcessor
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
GameInputStrings = java_lazy('org.allbinary.game.input.GameInputStrings')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
MyCanvas = java_lazy('org.allbinary.graphics.displayable.MyCanvas')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
MotionGestureEvent = java_lazy('org.allbinary.input.motion.gesture.observer.MotionGestureEvent')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
RectangleCollisionUtil = java_lazy('org.allbinary.math.RectangleCollisionUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicMenuInputProcessor = require('org.allbinary.game.displayable.canvas.BasicMenuInputProcessor')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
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
PopupMenuInputProcessor.__index = PopupMenuInputProcessor
PopupMenuInputProcessor.className = 'PopupMenuInputProcessor'
PopupMenuInputProcessor.javaClassName = 'org.allbinary.game.displayable.canvas.PopupMenuInputProcessor'
setmetatable(PopupMenuInputProcessor, {__index: BasicMenuInputProcessor})
PopupMenuInputProcessor._init_fields = =>
  self.rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
  self.CLICK_DELAY = 120
  self.clickTimeHelper = TimeDelayHelper.new(self.CLICK_DELAY)
  if self.rectangle == nil
    self.rectangle = nil
  return
PopupMenuInputProcessor._jinit = (self, gameKeyEventList, playerInputId, gameCanvas, rectangle) ->
  java_super_init(BasicMenuInputProcessor, self, gameKeyEventList, playerInputId, gameCanvas)
  PopupMenuInputProcessor._init_fields(self)
  self.rectangle = rectangle
  return self
PopupMenuInputProcessor.new = (...) ->
  self = setmetatable({}, PopupMenuInputProcessor)
  PopupMenuInputProcessor._jinit(self, ...)
  return self
PopupMenuInputProcessor.init = (rectangle) =>
  self.rectangle = rectangle
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle'))
  java_overload(PopupMenuInputProcessor, 'init', 1, jm_fn_3)
PopupMenuInputProcessor.processInput = (key) =>
  if rawequal(key, Canvas.KEY_STAR)
    gameCanvas = self\getCanvas()
    gameCanvas\toggleMenu()
    return 1
  return 0
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(PopupMenuInputProcessor, 'processInput', 1, jm_fn_4)
PopupMenuInputProcessor.processInputList = =>
  jm_fn_5 = ->
    motionInputsIndex = self\processMotionInputs()
    list = self\getGameKeyEventList()
    size = list\size()
    key = 0
    gameKeyEvent = nil
    for index = 0, size - 1
      gameKeyEvent = list.objectArray[index + 1]
      if not rawequal(gameKeyEvent, nil)
        key = gameKeyEvent\getKey()
        if rawequal(self\processInput(key), 1)
          break
    self\clear()
    if size > 0 or motionInputsIndex >= 0
      do
        return '__jreturn', 1
    else
      do
        return '__jreturn', -1
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, GameInputStrings.getInstance().PROCESS_INPUT, e)
    return -1
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PopupMenuInputProcessor, 'processInputList', 0)
PopupMenuInputProcessor.processMotionInputs = =>
  lastIndex = self.motionGestureEventList\size() - 1
  if lastIndex >= 0
    motionGestureEvent = self.motionGestureEventList.objectArray[lastIndex + 1]
    self\processMotionInput(motionGestureEvent)
  self.motionGestureEventList\clear()
  return lastIndex
java_overload(PopupMenuInputProcessor, 'processMotionInputs', 0)
PopupMenuInputProcessor.processMotionInput = (motionGestureEvent) =>
  if rawequal(motionGestureEvent, nil)
    self.logUtil\putF('Exception: Bug', self, self.gameInputStrings.PROCESS_MOTION_INPUT)
    return
  touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
  motionGestureInput = motionGestureEvent\getMotionGesture()
  if rawequal(motionGestureInput, touchMotionGestureFactory.RELEASED)
    point = motionGestureEvent\getCurrentPoint()
    rectPoint = self.rectangle\getPoint()
    if self.rectangleCollisionUtil\isInside(rectPoint\getX(), rectPoint\getY(), self.rectangle\getMaxX() + 20, self.rectangle\getMaxY(), point\getX(), point\getY())
      if self.clickTimeHelper\isTimeTNT()
        gameCanvas = self\getCanvas()
        gameCanvas\toggleMenu()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionGestureEvent'))
  java_overload(PopupMenuInputProcessor, 'processMotionInput', 1, jm_fn_6)
return PopupMenuInputProcessor

