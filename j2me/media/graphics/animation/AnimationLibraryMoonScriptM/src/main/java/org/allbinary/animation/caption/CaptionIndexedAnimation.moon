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
-- package org.allbinary.animation.caption
CaptionIndexedAnimation = {}
package.loaded['org.allbinary.animation.caption.CaptionIndexedAnimation'] = CaptionIndexedAnimation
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
Player = java_lazy('javax.microedition.media.Player')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
AnimationEventHandler = java_lazy('org.allbinary.animation.AnimationEventHandler')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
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
CaptionIndexedAnimation.__index = CaptionIndexedAnimation
CaptionIndexedAnimation.className = 'CaptionIndexedAnimation'
CaptionIndexedAnimation.javaClassName = 'org.allbinary.animation.caption.CaptionIndexedAnimation'
setmetatable(CaptionIndexedAnimation, {__index: IndexedAnimation})
CaptionIndexedAnimation._init_fields = =>
  if self.animationInterface == nil
    self.animationInterface = nil
  if self.movieIndexedAnimationInterface == nil
    self.movieIndexedAnimationInterface = nil
  if self.captionDx == nil
    self.captionDx = 0
  if self.captionDy == nil
    self.captionDy = 0
  if self.dx == nil
    self.dx = 0
  if self.dy == nil
    self.dy = 0
  if self.time == nil
    self.time = 0
  if self.END_EVENT == nil
    self.END_EVENT = nil
  if self.timeDelayHelper == nil
    self.timeDelayHelper = nil
  if self.player == nil
    self.player = nil
  return
CaptionIndexedAnimation._jinit = (self, animationInterface, movieIndexedAnimationInterface, player, captionDx, captionDy, dx, dy, time, animationBehavior) ->
  java_super_init(IndexedAnimation, self, animationBehavior)
  CaptionIndexedAnimation._init_fields(self)
  self.animationInterface = animationInterface
  self.movieIndexedAnimationInterface = movieIndexedAnimationInterface
  self.captionDx = captionDx
  self.captionDy = captionDy
  self.dx = dx
  self.dy = dy
  self.time = time
  self.END_EVENT = AllBinaryEventObject.new(self)
  timePerFrame = java_idiv(self.time, self\getSize())
  self.timeDelayHelper = TimeDelayHelper.new(timePerFrame)
  self.player = player
  self.player\start()
  return self
CaptionIndexedAnimation.new = (...) ->
  self = setmetatable({}, CaptionIndexedAnimation)
  CaptionIndexedAnimation._jinit(self, ...)
  return self
CaptionIndexedAnimation.nextFrame = =>
  if self.timeDelayHelper\isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)
    self.movieIndexedAnimationInterface\nextFrame()
  if self\isLastFrame()
    AnimationEventHandler.getInstance()\fireEvent(self.END_EVENT)
  return
java_overload(CaptionIndexedAnimation, 'nextFrame', 0)
CaptionIndexedAnimation.isLastFrame = =>
  if rawequal(self.movieIndexedAnimationInterface\getFrame(), self\getSize() - 1)
    return true
  else
    return false
  return
java_overload(CaptionIndexedAnimation, 'isLastFrame', 0)
CaptionIndexedAnimation.previousFrame = =>
  self.movieIndexedAnimationInterface\previousFrame()
  return
java_overload(CaptionIndexedAnimation, 'previousFrame', 0)
CaptionIndexedAnimation.setFrame = (index) =>
  self.movieIndexedAnimationInterface\setFrame(index)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CaptionIndexedAnimation, 'setFrame', 1, jm_fn_3)
CaptionIndexedAnimation.getFrame = =>
  return self.movieIndexedAnimationInterface\getFrame()
java_overload(CaptionIndexedAnimation, 'getFrame', 0)
CaptionIndexedAnimation.getSize = =>
  return self.movieIndexedAnimationInterface\getSize()
java_overload(CaptionIndexedAnimation, 'getSize', 0)
CaptionIndexedAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(CaptionIndexedAnimation, 'setSequence', 1, jm_fn_4)
CaptionIndexedAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(CaptionIndexedAnimation, 'getSequence', 0)
CaptionIndexedAnimation.paintXY = (graphics, x, y) =>
  self.animationInterface\paintXY(graphics, x + self.captionDx, y + self.captionDy)
  self.movieIndexedAnimationInterface\paintXY(graphics, x + self.captionDx + self.dx, y + self.captionDy + self.dy)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CaptionIndexedAnimation, 'paintXY', 3, jm_fn_5)
CaptionIndexedAnimation.paintThreedXYZ = (graphics, x, y, z) =>
  self.animationInterface\paintThreedXYZ(graphics, x + self.captionDx, y + self.captionDy, z)
  self.movieIndexedAnimationInterface\paintThreedXYZ(graphics, x + self.captionDx + self.dx, y + self.captionDy + self.dy, z)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(CaptionIndexedAnimation, 'paintThreedXYZ', 4, jm_fn_6)
return CaptionIndexedAnimation

