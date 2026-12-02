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
VectorAnimation = {}
package.loaded['org.allbinary.animation.VectorAnimation'] = VectorAnimation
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
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
VectorAnimationInterface = require('org.allbinary.animation.VectorAnimationInterface')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
VectorAnimation.__index = VectorAnimation
VectorAnimation.className = 'VectorAnimation'
VectorAnimation.javaClassName = 'org.allbinary.animation.VectorAnimation'
setmetatable(VectorAnimation, {__index: IndexedAnimation})
VectorAnimation.java_implements = ' VectorAnimationInterface '
VectorAnimation.java_interfaces = ->
  return {VectorAnimationInterface}
VectorAnimation._init_fields = =>
  self.currentPoints = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
  self.circularIndexUtil = CircularIndexUtil.createInstance(0)
  return
VectorAnimation.createVectorAnimation = (currentPoints2, basicColor, animationBehavior) ->
  currentPoints = java_new_array(0, 1, (currentPoints2.n or (#currentPoints2)), 2)
  size = (currentPoints2.n or (#currentPoints2))
  for index = 0, size - 1
    currentPoints[1][index + 1][1] = currentPoints2[index + 1][1]
    currentPoints[1][index + 1][2] = currentPoints2[index + 1][2]
  return VectorAnimation.new(currentPoints, basicColor, animationBehavior)
VectorAnimation._jinit = (self, currentPoints, basicColor, animationBehavior) ->
  java_super_init(IndexedAnimation, self, animationBehavior)
  VectorAnimation._init_fields(self)
  self\setPoints(currentPoints)
  self\setBasicColorP(basicColor)
  return self
VectorAnimation.new = (...) ->
  self = setmetatable({}, VectorAnimation)
  VectorAnimation._jinit(self, ...)
  return self
VectorAnimation.setBasicColorP = (basicColor) =>
  changed = false
  if rawequal(self\getBasicColorP(), nil) or (not rawequal(require('allbinary_java').number_value(self\getBasicColorP(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(IndexedAnimation, 'setBasicColorP', 1)(self, basicColor)
  if changed
    self\updateModifiers()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(VectorAnimation, 'setBasicColorP', 1, jm_fn_3)
VectorAnimation.changeBasicColor = (basicColor) =>
  changed = false
  if rawequal(self\getChangeBasicColor(), nil) or (not rawequal(require('allbinary_java').number_value(self\getChangeBasicColor(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(IndexedAnimation, 'changeBasicColor', 1)(self, basicColor)
  if changed
    self\updateModifiers()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(VectorAnimation, 'changeBasicColor', 1, jm_fn_4)
VectorAnimation.setAlpha = (alpha) =>
  changed = false
  if not rawequal(self.alphaP, alpha)
    changed = true
  java_super(IndexedAnimation, 'setAlpha', 1)(self, alpha)
  if changed
    self\updateModifiers()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VectorAnimation, 'setAlpha', 1, jm_fn_5)
VectorAnimation.setScale = (scaleX, scaleY) =>
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(VectorAnimation, 'setScale', 2, jm_fn_6)
VectorAnimation.setMaxScale = (maxScaleX, maxScaleY) =>
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(VectorAnimation, 'setMaxScale', 2, jm_fn_7)
VectorAnimation.updateModifiers = =>
  return
java_overload(VectorAnimation, 'updateModifiers', 0)
VectorAnimation.getAnimationSize = =>
  return self\getSize()
java_overload(VectorAnimation, 'getAnimationSize', 0)
VectorAnimation.getSize = =>
  return (self.currentPoints.n or (#self.currentPoints))
java_overload(VectorAnimation, 'getSize', 0)
VectorAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(VectorAnimation, 'setSequence', 1, jm_fn_8)
VectorAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(VectorAnimation, 'getSequence', 0)
VectorAnimation.nextFrame = =>
  self.circularIndexUtil\next()
  return
java_overload(VectorAnimation, 'nextFrame', 0)
VectorAnimation.previousFrame = =>
  self.circularIndexUtil\previous()
  return
java_overload(VectorAnimation, 'previousFrame', 0)
VectorAnimation.paintVectors = (graphics, x, y) =>
  jm_fn_9 = ->
    nextPointX = 0
    nextPointY = 0
    nextPoint = nil
    point = nil
    currentPointsFrame = self.currentPoints[self.circularIndexUtil\getIndex() + 1]
    size = (currentPointsFrame.n or (#currentPointsFrame))
    index = size - 2
    jm_fn_10 = ->
      index = index - 1
      return index
    while (jm_fn_10)() >= 0
      nextPoint = currentPointsFrame[index + 1]
      point = currentPointsFrame[index + 1 + 1]
      nextPointX = nextPoint[1]
      nextPointY = nextPoint[2]
      if not rawequal(nextPointX, 1000)
        graphics\drawLine(point[1] + x, point[2] + y, nextPointX + x, nextPointY + y)
      else
        index = index - 1
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'paintVectors', e)
  return
do
  jm_fn_11 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(VectorAnimation, 'paintVectors', 3, jm_fn_11)
VectorAnimation.paintXY = (graphics, x, y) =>
  self.basicSetColorUtil\setBasicColorP(graphics, self.basicColor)
  self\paintVectors(graphics, x, y)
  return
do
  jm_fn_12 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(VectorAnimation, 'paintXY', 3, jm_fn_12)
VectorAnimation.getFrame = =>
  return self.circularIndexUtil\getIndex()
java_overload(VectorAnimation, 'getFrame', 0)
VectorAnimation.setFrame = (index) =>
  self.circularIndexUtil\setIndex(index)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VectorAnimation, 'setFrame', 1, jm_fn_13)
VectorAnimation.getPoints = (frame) =>
  return self.currentPoints[frame + 1]
do
  jm_fn_14 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VectorAnimation, 'getPoints', 1, jm_fn_14)
VectorAnimation.setPoints = (currentPoints) =>
  self.currentPoints = currentPoints
  self.circularIndexUtil = CircularIndexUtil.createInstance((currentPoints.n or (#currentPoints)))
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(VectorAnimation, 'setPoints', 1, jm_fn_15)
VectorAnimation.getBasicColorP = =>
  return java_super(IndexedAnimation, 'getBasicColorP', 0)(self)
java_overload(VectorAnimation, 'getBasicColorP', 0)
return VectorAnimation

