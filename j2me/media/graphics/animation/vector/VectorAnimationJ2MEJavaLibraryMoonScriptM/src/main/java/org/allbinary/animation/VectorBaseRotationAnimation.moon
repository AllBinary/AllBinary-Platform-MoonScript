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
-- package org.allbinary.animation
VectorBaseRotationAnimation = {}
package.loaded['org.allbinary.animation.VectorBaseRotationAnimation'] = VectorBaseRotationAnimation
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
RotationAnimation = require('org.allbinary.animation.RotationAnimation')
VectorAnimationInterface = require('org.allbinary.animation.VectorAnimationInterface')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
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
VectorBaseRotationAnimation.__index = VectorBaseRotationAnimation
VectorBaseRotationAnimation.className = 'VectorBaseRotationAnimation'
VectorBaseRotationAnimation.javaClassName = 'org.allbinary.animation.VectorBaseRotationAnimation'
setmetatable(VectorBaseRotationAnimation, {__index: RotationAnimation})
VectorBaseRotationAnimation.java_implements = ' VectorAnimationInterface '
VectorBaseRotationAnimation.java_interfaces = ->
  return {VectorAnimationInterface}
VectorBaseRotationAnimation._init_fields = =>
  self.currentPoints = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
  return
VectorBaseRotationAnimation._jinit = (self, angleInfo, currentPoints, basicColor, animationBehavior) ->
  java_super_init(RotationAnimation, self, angleInfo, CircularIndexUtil.createInstance(360 / angleInfo\getAngleIncrementInfo()\getAngleIncrement()), animationBehavior)
  VectorBaseRotationAnimation._init_fields(self)
  self\setPoints(currentPoints)
  self\setBasicColorP(basicColor)
  return self
VectorBaseRotationAnimation.new = (...) ->
  self = setmetatable({}, VectorBaseRotationAnimation)
  VectorBaseRotationAnimation._jinit(self, ...)
  return self
VectorBaseRotationAnimation.getAnimationSize = =>
  return self\getSize()
java_overload(VectorBaseRotationAnimation, 'getAnimationSize', 0)
VectorBaseRotationAnimation.getFrame = =>
  return self.circularIndexUtil\getIndex()
java_overload(VectorBaseRotationAnimation, 'getFrame', 0)
VectorBaseRotationAnimation.setFrame = (index) =>
  self.circularIndexUtil\setIndex(index)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VectorBaseRotationAnimation, 'setFrame', 1, jm_fn_3)
VectorBaseRotationAnimation.nextFrame = =>
  self.circularIndexUtil\next()
  return
java_overload(VectorBaseRotationAnimation, 'nextFrame', 0)
VectorBaseRotationAnimation.previousFrame = =>
  self.circularIndexUtil\previous()
  return
java_overload(VectorBaseRotationAnimation, 'previousFrame', 0)
VectorBaseRotationAnimation.getSize = =>
  return (self.currentPoints.n or (#self.currentPoints))
java_overload(VectorBaseRotationAnimation, 'getSize', 0)
VectorBaseRotationAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(VectorBaseRotationAnimation, 'setSequence', 1, jm_fn_4)
VectorBaseRotationAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(VectorBaseRotationAnimation, 'getSequence', 0)
VectorBaseRotationAnimation.paintXY = (graphics, x, y) =>
  self.basicSetColorUtil\setBasicColorP(graphics, self.basicColor)
  jm_fn_5 = ->
    nextPointX = 0
    nextPointY = 0
    nextPoint = nil
    point = nil
    currentPointsFrame = self.currentPoints[self.circularIndexUtil\getIndex() + 1]
    size = (currentPointsFrame.n or (#currentPointsFrame))
    index = size - 2
    jm_fn_6 = ->
      index = index - 1
      return index
    while (jm_fn_6)() >= 0
      nextPoint = currentPointsFrame[index + 1]
      point = currentPointsFrame[index + 1 + 1]
      nextPointX = nextPoint[1]
      nextPointY = nextPoint[2]
      if not rawequal(nextPointX, 1000)
        graphics\drawLine(point[1] + x, point[2] + y, nextPointX + x, nextPointY + y)
      else
        index = index - 1
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'paintVectors', e)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(VectorBaseRotationAnimation, 'paintXY', 3, jm_fn_7)
VectorBaseRotationAnimation.getPoints = (frame) =>
  return self.currentPoints[frame + 1]
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VectorBaseRotationAnimation, 'getPoints', 1, jm_fn_8)
VectorBaseRotationAnimation.setPoints = (currentPoints) =>
  self.currentPoints = currentPoints
  self.circularIndexUtil = CircularIndexUtil.createInstance((self.currentPoints.n or (#self.currentPoints)))
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(VectorBaseRotationAnimation, 'setPoints', 1, jm_fn_9)
VectorBaseRotationAnimation.getBasicColorP = =>
  return java_super(RotationAnimation, 'getBasicColorP', 0)(self)
java_overload(VectorBaseRotationAnimation, 'getBasicColorP', 0)
VectorBaseRotationAnimation.setBasicColorP = (basicColor) =>
  java_super(RotationAnimation, 'setBasicColorP', 1)(self, basicColor)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(VectorBaseRotationAnimation, 'setBasicColorP', 1, jm_fn_10)
return VectorBaseRotationAnimation

