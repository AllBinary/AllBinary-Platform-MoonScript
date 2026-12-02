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
-- package org.allbinary.animation.compound
CompoundIndexedAnimation = {}
package.loaded['org.allbinary.animation.compound.CompoundIndexedAnimation'] = CompoundIndexedAnimation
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
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
CompoundAnimationInterface = require('org.allbinary.animation.compound.CompoundAnimationInterface')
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
CompoundIndexedAnimation.__index = CompoundIndexedAnimation
CompoundIndexedAnimation.className = 'CompoundIndexedAnimation'
CompoundIndexedAnimation.javaClassName = 'org.allbinary.animation.compound.CompoundIndexedAnimation'
setmetatable(CompoundIndexedAnimation, {__index: IndexedAnimation})
CompoundIndexedAnimation.java_implements = ' CompoundAnimationInterface '
CompoundIndexedAnimation.java_interfaces = ->
  return {CompoundAnimationInterface}
CompoundIndexedAnimation._init_fields = =>
  if self.circularIndexUtil == nil
    self.circularIndexUtil = nil
  if self.animationInterfaceArray == nil
    self.animationInterfaceArray = nil
  return
CompoundIndexedAnimation._jinit = (self, animationInterfaceArray, animationBehavior) ->
  java_super_init(IndexedAnimation, self, animationBehavior)
  CompoundIndexedAnimation._init_fields(self)
  self.animationInterfaceArray = animationInterfaceArray
  self.circularIndexUtil = CircularIndexUtil.createInstance((self.animationInterfaceArray.n or (#self.animationInterfaceArray)))
  return self
CompoundIndexedAnimation.new = (...) ->
  self = setmetatable({}, CompoundIndexedAnimation)
  CompoundIndexedAnimation._jinit(self, ...)
  return self
CompoundIndexedAnimation.setFrame = (index) =>
  indexedAnimation = self.animationInterfaceArray[self.circularIndexUtil\getIndex() + 1]
  indexedAnimation\setFrame(index)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CompoundIndexedAnimation, 'setFrame', 1, jm_fn_3)
CompoundIndexedAnimation.getFrame = =>
  indexedAnimation = self.animationInterfaceArray[self.circularIndexUtil\getIndex() + 1]
  return indexedAnimation\getFrame()
java_overload(CompoundIndexedAnimation, 'getFrame', 0)
CompoundIndexedAnimation.getSize = =>
  indexedAnimation = self.animationInterfaceArray[self.circularIndexUtil\getIndex() + 1]
  return indexedAnimation\getSize()
java_overload(CompoundIndexedAnimation, 'getSize', 0)
CompoundIndexedAnimation.previousFrame = =>
  indexedAnimation = self.animationInterfaceArray[self.circularIndexUtil\getIndex() + 1]
  indexedAnimation\previousFrame()
  return
java_overload(CompoundIndexedAnimation, 'previousFrame', 0)
CompoundIndexedAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(CompoundIndexedAnimation, 'setSequence', 1, jm_fn_4)
CompoundIndexedAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(CompoundIndexedAnimation, 'getSequence', 0)
CompoundIndexedAnimation.nextFrame = =>
  self.animationInterfaceArray[self.circularIndexUtil\getIndex() + 1]\nextFrame()
  return
java_overload(CompoundIndexedAnimation, 'nextFrame', 0)
CompoundIndexedAnimation.paintXY = (graphics, x, y) =>
  self.animationInterfaceArray[self.circularIndexUtil\getIndex() + 1]\paintXY(graphics, x, y)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CompoundIndexedAnimation, 'paintXY', 3, jm_fn_5)
CompoundIndexedAnimation.paintThreedXYZ = (graphics, x, y, z) =>
  self.animationInterfaceArray[self.circularIndexUtil\getIndex() + 1]\paintThreedXYZ(graphics, x, y, z)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(CompoundIndexedAnimation, 'paintThreedXYZ', 4, jm_fn_6)
CompoundIndexedAnimation.getCurrentAnimation = =>
  return self.animationInterfaceArray[self.circularIndexUtil\getIndex() + 1]
java_overload(CompoundIndexedAnimation, 'getCurrentAnimation', 0)
CompoundIndexedAnimation.nextAnimation = =>
  frame = self\getFrame()
  self.circularIndexUtil\next()
  self\setFrame(frame)
  return
java_overload(CompoundIndexedAnimation, 'nextAnimation', 0)
CompoundIndexedAnimation.previousAnimation = =>
  frame = self\getFrame()
  self.circularIndexUtil\previous()
  self\setFrame(frame)
  return
java_overload(CompoundIndexedAnimation, 'previousAnimation', 0)
CompoundIndexedAnimation.setAnimation = (index) =>
  frame = self\getFrame()
  self.circularIndexUtil\setIndex(index)
  self\setFrame(frame)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CompoundIndexedAnimation, 'setAnimation', 1, jm_fn_7)
CompoundIndexedAnimation.getAnimationInterfaceArray = =>
  return self.animationInterfaceArray
java_overload(CompoundIndexedAnimation, 'getAnimationInterfaceArray', 0)
CompoundIndexedAnimation.setAnimationInterfaceArray = (animationInterfaceArray) =>
  self.animationInterfaceArray = animationInterfaceArray
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(CompoundIndexedAnimation, 'setAnimationInterfaceArray', 1, jm_fn_8)
CompoundIndexedAnimation.set = (gl) =>
  do
    index = (self.animationInterfaceArray.n or (#self.animationInterfaceArray))
    jm_fn_9 = ->
      index = index - 1
      return index
    while (jm_fn_9)() >= 0
      self.animationInterfaceArray[index + 1]\set(gl)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(CompoundIndexedAnimation, 'set', 1, jm_fn_10)
return CompoundIndexedAnimation

