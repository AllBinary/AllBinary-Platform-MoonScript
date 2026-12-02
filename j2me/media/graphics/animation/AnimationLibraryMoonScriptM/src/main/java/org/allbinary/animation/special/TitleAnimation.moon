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
-- package org.allbinary.animation.special
TitleAnimation = {}
package.loaded['org.allbinary.animation.special.TitleAnimation'] = TitleAnimation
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
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
IndexedAnimationBehavior = java_lazy('org.allbinary.animation.IndexedAnimationBehavior')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
ABSystemWrapper = java_lazy('org.allbinary.logic.ABSystemWrapper')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
SpecialAnimation = require('org.allbinary.animation.special.SpecialAnimation')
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
TitleAnimation.__index = TitleAnimation
TitleAnimation.className = 'TitleAnimation'
TitleAnimation.javaClassName = 'org.allbinary.animation.special.TitleAnimation'
setmetatable(TitleAnimation, {__index: SpecialAnimation})
TitleAnimation._init_fields = =>
  self.systemWrapper = ABSystemWrapper.getInstance()
  if self.deltaX == nil
    self.deltaX = 0.0
  if self.deltaY == nil
    self.deltaY = 0.0
  if self.deltaZ == nil
    self.deltaZ = 0.0
  if self.basicColorArray == nil
    self.basicColorArray = nil
  if self.dxArray == nil
    self.dxArray = nil
  if self.dyArray == nil
    self.dyArray = nil
  if self.widthP == nil
    self.widthP = 0
  if self.animationInterfaceArray == nil
    self.animationInterfaceArray = nil
  if self.sizeP == nil
    self.sizeP = 0
  if self.y == nil
    self.y = 0
  if self.lastFrameStartTime == nil
    self.lastFrameStartTime = 0
  self.displayInfoSingleton = DisplayInfoSingleton.getInstance()
  self.CLEAR_COLOR = BasicColorFactory.getInstance().CLEAR_COLOR
  return
TitleAnimation.createAnimation = (animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width) ->
  return TitleAnimation.new(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, IndexedAnimationBehavior.new(1, 250))
TitleAnimation._jinit = (self, animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, animationBehavior) ->
  java_super_init(SpecialAnimation, self, animationBehavior)
  TitleAnimation._init_fields(self)
  self.lastFrameStartTime = self.systemWrapper\currentTimeMillis()
  self.animationInterfaceArray = animationInterfaceArray
  self.sizeP = (self.animationInterfaceArray.n or (#self.animationInterfaceArray))
  self.basicColorArray = basicColorArray
  self.dxArray = dxArray
  self.dyArray = dyArray
  self.y = y
  self.widthP = width
  self\reset()
  return self
TitleAnimation.new = (...) ->
  self = setmetatable({}, TitleAnimation)
  TitleAnimation._jinit(self, ...)
  return self
TitleAnimation.nextFrame = =>
  currentTime = self.systemWrapper\currentTimeMillis()
  totalTimeElapsed = currentTime - self.lastFrameStartTime
  indexedAnimationBehavior = self\getAnimationBehavior()
  if totalTimeElapsed > indexedAnimationBehavior.frameDelayTime
    self\previousFrame()
    self.lastFrameStartTime = currentTime
  if rawequal(self.animationInterfaceArray[1]\getFrame(), 0)
    indexedAnimationBehavior.loopIndex = indexedAnimationBehavior.loopIndex + 1
  return
java_overload(TitleAnimation, 'nextFrame', 0)
TitleAnimation.isComplete = =>
  indexedAnimationBehavior = self\getAnimationBehavior()
  if rawequal(indexedAnimationBehavior.loopTotal, -1) or indexedAnimationBehavior.loopIndex < indexedAnimationBehavior.loopTotal or (not rawequal(self\getFrame(), 0))
    return false
  else
    return true
  return
java_overload(TitleAnimation, 'isComplete', 0)
TitleAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(TitleAnimation, 'setSequence', 1, jm_fn_3)
TitleAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(TitleAnimation, 'getSequence', 0)
TitleAnimation.getSize = =>
  return self.animationInterfaceArray[1]\getSize()
java_overload(TitleAnimation, 'getSize', 0)
TitleAnimation.getFrame = =>
  return self.animationInterfaceArray[1]\getFrame()
java_overload(TitleAnimation, 'getFrame', 0)
TitleAnimation.setFrame = (frame) =>
  for index = 0, self.sizeP - 1
    self.animationInterfaceArray[index + 1]\setFrame(frame)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(TitleAnimation, 'setFrame', 1, jm_fn_4)
TitleAnimation.setLastFrame = =>
  self\setFrame(self\getSize() - 1)
  return
java_overload(TitleAnimation, 'setLastFrame', 0)
TitleAnimation.reset = =>
  self\setLastFrame()
  indexedAnimationBehavior = (self\getAnimationBehavior())
  indexedAnimationBehavior\reset()
  return
java_overload(TitleAnimation, 'reset', 0)
TitleAnimation.previousFrame = =>
  for index = 0, self.sizeP - 1
    self.animationInterfaceArray[index + 1]\previousFrame()
  return
java_overload(TitleAnimation, 'previousFrame', 0)
TitleAnimation.paintFrameXY = (graphics, frame, x, y) =>
  self\setFrame(frame)
  self\paintXY(graphics, x, y)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(TitleAnimation, 'paintFrameXY', 4, jm_fn_5)
TitleAnimation.paintXY = (graphics, ax, ay) =>
  x = 0
  if not rawequal(self.widthP, require('java.lang.Integer').MIN_VALUE)
    x = ((self.displayInfoSingleton\getLastWidth() - self.widthP) / 2)
  deltaX = 0
  deltaY = 0
  for index = 0, self.sizeP - 1
    deltaX = self.dxArray[index + 1] + x
    deltaY = self.dyArray[index + 1] + self.y
    if not rawequal(self.basicColorArray[index + 1], self.CLEAR_COLOR)
      self.basicSetColorUtil\setBasicColorP(graphics, self.basicColorArray[index + 1])
    self.animationInterfaceArray[index + 1]\paintXY(graphics, deltaX, deltaY)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(TitleAnimation, 'paintXY', 3, jm_fn_6)
return TitleAnimation

