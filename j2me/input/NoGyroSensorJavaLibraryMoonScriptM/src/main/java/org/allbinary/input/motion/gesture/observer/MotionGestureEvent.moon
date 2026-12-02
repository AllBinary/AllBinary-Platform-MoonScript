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
-- package org.allbinary.input.motion.gesture.observer
MotionGestureEvent = {}
package.loaded['org.allbinary.input.motion.gesture.observer.MotionGestureEvent'] = MotionGestureEvent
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
TsUtil = java_lazy('org.allbinary.TsUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryEventObject = require('org.allbinary.logic.util.event.AllBinaryEventObject')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
MotionGestureEvent.__index = MotionGestureEvent
MotionGestureEvent.className = 'MotionGestureEvent'
MotionGestureEvent.javaClassName = 'org.allbinary.input.motion.gesture.observer.MotionGestureEvent'
setmetatable(MotionGestureEvent, {__index: AllBinaryEventObject})
MotionGestureEvent._init_fields = =>
  self.motionGesture = TouchMotionGestureFactory.getInstance().NO_MOTION
  if self.id == nil
    self.id = 0
  self.previousPoint = PointFactory.getInstance().ZERO_ZERO
  self.currentPoint = PointFactory.getInstance().ZERO_ZERO
  self.commonLabels = CommonLabels.getInstance()
  return
MotionGestureEvent._jinit = (self, source, id, motionGesture) ->
  java_super_init(AllBinaryEventObject, self, source)
  MotionGestureEvent._init_fields(self)
  self.id = id
  self\setMotionGesture(motionGesture)
  return self
MotionGestureEvent.new = (...) ->
  self = setmetatable({}, MotionGestureEvent)
  MotionGestureEvent._jinit(self, ...)
  return self
MotionGestureEvent.getMotionGesture = =>
  return self.motionGesture
java_overload(MotionGestureEvent, 'getMotionGesture', 0)
MotionGestureEvent.setMotionGesture = (motionGesture) =>
  self.motionGesture = motionGesture
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionGestureInput'))
  java_overload(MotionGestureEvent, 'setMotionGesture', 1, jm_fn_3)
MotionGestureEvent.getPreviousPoint = =>
  return self.previousPoint
java_overload(MotionGestureEvent, 'getPreviousPoint', 0)
MotionGestureEvent.setPreviousPoint = (previousPoint) =>
  self.previousPoint = previousPoint
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GPoint'))
  java_overload(MotionGestureEvent, 'setPreviousPoint', 1, jm_fn_4)
MotionGestureEvent.getCurrentPoint = =>
  return self.currentPoint
java_overload(MotionGestureEvent, 'getCurrentPoint', 0)
MotionGestureEvent.setCurrentPoint = (currentPoint) =>
  self.currentPoint = currentPoint
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GPoint'))
  java_overload(MotionGestureEvent, 'setCurrentPoint', 1, jm_fn_5)
MotionGestureEvent.toString = =>
  stringBuffer = StringMaker.new()
  stringUtil = StringUtil.getInstance()
  stringBuffer\append(stringUtil\toString(self.motionGesture))
  stringBuffer\append(self.commonLabels.CURRENT)
  stringBuffer\append(stringUtil\toString(self.currentPoint))
  stringBuffer\append(MotionGestureEvent.PREVIOUS)
  stringBuffer\append(stringUtil\toString(self.previousPoint))
  stringBuffer\append(MotionGestureEvent.HASHCODE)
  stringBuffer\appendint(java_int(TsUtil.getInstance()\hashCode(self)))
  return tostring(stringBuffer)
java_overload(MotionGestureEvent, 'toString', 0)
MotionGestureEvent.__tostring = (self) ->
  return self\toString()
MotionGestureEvent.getId = =>
  return self.id
java_overload(MotionGestureEvent, 'getId', 0)
MotionGestureEvent.PREVIOUS = ' Previous: '
MotionGestureEvent.HASHCODE = ' hashcode: '
return MotionGestureEvent

