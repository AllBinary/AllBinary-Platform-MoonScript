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
-- package org.allbinary.input.motion.button
TouchButtonsPaintableComposite = {}
package.loaded['org.allbinary.input.motion.button.TouchButtonsPaintableComposite'] = TouchButtonsPaintableComposite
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
CompleteMotionGestureInputEvent = java_lazy('org.allbinary.game.input.CompleteMotionGestureInputEvent')
CompleteMotionGestureInputEventHandler = java_lazy('org.allbinary.game.input.CompleteMotionGestureInputEventHandler')
CompleteMotionGestureInputEventListenerInterface = java_lazy('org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface')
GameKey = java_lazy('org.allbinary.game.input.GameKey')
InputMappingInterface = java_lazy('org.allbinary.game.input.mapping.InputMappingInterface')
GameKeyCompleteMotionGestureInputEvent = java_lazy('org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
ProcessPaintable = require('org.allbinary.graphics.paint.ProcessPaintable')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
TouchButtonsMappingPaintable = java_lazy('org.allbinary.input.motion.button.TouchButtonsMappingPaintable')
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
TouchButtonsPaintableComposite.__index = TouchButtonsPaintableComposite
TouchButtonsPaintableComposite.className = 'TouchButtonsPaintableComposite'
TouchButtonsPaintableComposite.javaClassName = 'org.allbinary.input.motion.button.TouchButtonsPaintableComposite'
setmetatable(TouchButtonsPaintableComposite, {__index: ProcessPaintable})
TouchButtonsPaintableComposite.java_implements = ' CompleteMotionGestureInputEventListenerInterface '
TouchButtonsPaintableComposite.java_interfaces = ->
  return {CompleteMotionGestureInputEventListenerInterface}
TouchButtonsPaintableComposite._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.inputMappingInterface == nil
    self.inputMappingInterface = nil
  if self.touchButtonsPaintable == nil
    self.touchButtonsPaintable = nil
  self.timeHelper = TimeDelayHelper.new(250)
  self.released = true
  self.METHOD_NAME = 'onCompleteMotionGestureInputEvent'
  self.RELEASE = 'Ignoring: MotionGestureInput Release'
  self.FAST_REPEAT = 'Ignoring: MotionGestureInput Repeated To Quickly'
  self.IGNORE = 'Ignoring: Until Released'
  return
TouchButtonsPaintableComposite._jinit = (self, inputMappingInterface, basicColor) ->
  java_super_init(ProcessPaintable, self)
  TouchButtonsPaintableComposite._init_fields(self)
  self.inputMappingInterface = inputMappingInterface
  CompleteMotionGestureInputEventHandler.getInstance()\addListenerInterface(self)
  self.touchButtonsPaintable = TouchButtonsMappingPaintable.new(basicColor)
  return self
TouchButtonsPaintableComposite.new = (...) ->
  self = setmetatable({}, TouchButtonsPaintableComposite)
  TouchButtonsPaintableComposite._jinit(self, ...)
  return self
TouchButtonsPaintableComposite.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(TouchButtonsPaintableComposite, 'onEvent', 1, jm_fn_3)
TouchButtonsPaintableComposite.onCompleteMotionGestureInputEvent = (completeMotionGestureInputEvent) =>
  jm_fn_4 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onCompleteMotionGestureInputEvent')
    touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
    gameKeyCompleteMotionGestureInputEvent = completeMotionGestureInputEvent
    gameKey = gameKeyCompleteMotionGestureInputEvent\getGameKey()
    motionGestureInput = completeMotionGestureInputEvent\getMotionGestureInput()
    if rawequal(motionGestureInput, touchMotionGestureFactory.RELEASED)
      self.logUtil\putF(self.RELEASE, self, self.METHOD_NAME)
      self.released = true
      do
        return '__jreturn'
    if rawequal(motionGestureInput, TouchMotionGestureFactory.getInstance().NO_MOTION) and (not (self.timeHelper\isTimeTNT()))
      self.logUtil\putF(self.FAST_REPEAT, self, self.METHOD_NAME)
      do
        return '__jreturn'
    if not (self.released)
      self.logUtil\putF(self.IGNORE, self, self.METHOD_NAME)
      do
        return '__jreturn'
    self.released = false
    self.logUtil\putF(tostring(StringMaker.new()\append('GameKey: ')\append(StringUtil.getInstance()\toString(gameKey))\append(' MotionGestureInput: ')\append(StringUtil.getInstance()\toString(motionGestureInput))), self, self.METHOD_NAME)
    self.inputMappingInterface\processInputMapping(gameKey, motionGestureInput)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.METHOD_NAME, e)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CompleteMotionGestureInputEvent'))
  java_overload(TouchButtonsPaintableComposite, 'onCompleteMotionGestureInputEvent', 1, jm_fn_5)
TouchButtonsPaintableComposite.process = =>
  CompleteMotionGestureInputEventHandler.getInstance()\removeListener(self)
  return
java_overload(TouchButtonsPaintableComposite, 'process', 0)
return TouchButtonsPaintableComposite

