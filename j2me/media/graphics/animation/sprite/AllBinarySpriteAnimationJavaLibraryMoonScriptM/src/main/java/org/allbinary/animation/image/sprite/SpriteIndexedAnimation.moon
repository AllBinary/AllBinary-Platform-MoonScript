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
-- package org.allbinary.animation.image.sprite
SpriteIndexedAnimation = {}
package.loaded['org.allbinary.animation.image.sprite.SpriteIndexedAnimation'] = SpriteIndexedAnimation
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
Image = java_lazy('javax.microedition.lcdui.Image')
Sprite = java_lazy('javax.microedition.lcdui.game.Sprite')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
ColorCompositeInterface = java_lazy('org.allbinary.graphics.color.ColorCompositeInterface')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
SpriteIndexedAnimation.__index = SpriteIndexedAnimation
SpriteIndexedAnimation.className = 'SpriteIndexedAnimation'
SpriteIndexedAnimation.javaClassName = 'org.allbinary.animation.image.sprite.SpriteIndexedAnimation'
setmetatable(SpriteIndexedAnimation, {__index: IndexedAnimation})
SpriteIndexedAnimation.java_implements = ' ColorCompositeInterface '
SpriteIndexedAnimation.java_interfaces = ->
  return {ColorCompositeInterface}
SpriteIndexedAnimation._init_fields = =>
  if self.sprite == nil
    self.sprite = nil
  if self.image == nil
    self.image = nil
  if self.basicColorArray == nil
    self.basicColorArray = nil
  return
SpriteIndexedAnimation._jinit = (self, sprite, image, basicColorArray, animationBehavior) ->
  java_super_init(IndexedAnimation, self, animationBehavior)
  SpriteIndexedAnimation._init_fields(self)
  self.sprite = sprite
  self.image = image
  self.basicColorArray = basicColorArray
  if (not rawequal((self.basicColorArray.n or (#self.basicColorArray)), 0)) and (not rawequal(self\getSize(), (self.basicColorArray.n or (#self.basicColorArray))))
    error(require('java.lang.Exception').new(tostring(StringMaker.new()\append(CommonLabels.getInstance().TOTAL_LABEL)\appendint(self\getSize())\append('!=')\appendint((self.basicColorArray.n or (#self.basicColorArray))))), 0)
  return self
SpriteIndexedAnimation.new = (...) ->
  self = setmetatable({}, SpriteIndexedAnimation)
  SpriteIndexedAnimation._jinit(self, ...)
  return self
SpriteIndexedAnimation.getAnimationSize = =>
  return self\getSize()
java_overload(SpriteIndexedAnimation, 'getAnimationSize', 0)
SpriteIndexedAnimation.setBasicColorP = (basicColor) =>
  for index = 0, (self.basicColorArray.n or (#self.basicColorArray)) - 1
    if rawequal(basicColor, self.basicColorArray[index + 1])
      self\setFrame(index)
      break
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(SpriteIndexedAnimation, 'setBasicColorP', 1, jm_fn_4)
SpriteIndexedAnimation.getBasicColorP = =>
  if (self.basicColorArray.n or (#self.basicColorArray)) < self\getFrame()
    return self.basicColorArray[self\getFrame() + 1]
  else
    return BasicColorFactory.getInstance().WHITE
  return
java_overload(SpriteIndexedAnimation, 'getBasicColorP', 0)
SpriteIndexedAnimation.paintFrame = (graphics, frame, x, y) =>
  self\setFrame(frame)
  self.sprite\setPosition(x, y)
  self.sprite\paint(graphics)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(SpriteIndexedAnimation, 'paintFrame', 4, jm_fn_5)
SpriteIndexedAnimation.paintXY = (graphics, x, y) =>
  self.sprite\setPosition(x, y)
  self.sprite\paint(graphics)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(SpriteIndexedAnimation, 'paintXY', 3, jm_fn_6)
SpriteIndexedAnimation.paint = (graphics) =>
  self.sprite\paint(graphics)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(SpriteIndexedAnimation, 'paint', 1, jm_fn_7)
SpriteIndexedAnimation.nextFrame = =>
  self.sprite\nextFrame()
  return
java_overload(SpriteIndexedAnimation, 'nextFrame', 0)
SpriteIndexedAnimation.previousFrame = =>
  self.sprite\prevFrame()
  return
java_overload(SpriteIndexedAnimation, 'previousFrame', 0)
SpriteIndexedAnimation.getSize = =>
  return self.sprite\getRawFrameCount()
java_overload(SpriteIndexedAnimation, 'getSize', 0)
SpriteIndexedAnimation.setFrame = (frame) =>
  self.sprite\setFrame(frame)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SpriteIndexedAnimation, 'setFrame', 1, jm_fn_8)
SpriteIndexedAnimation.getFrame = =>
  return self.sprite\getFrame()
java_overload(SpriteIndexedAnimation, 'getFrame', 0)
SpriteIndexedAnimation.isLastFrame = =>
  if rawequal(self.sprite\getFrame(), self\getSize() - 1)
    return true
  else
    return false
  return
java_overload(SpriteIndexedAnimation, 'isLastFrame', 0)
SpriteIndexedAnimation.getLastFrame = =>
  return self\getSize()
java_overload(SpriteIndexedAnimation, 'getLastFrame', 0)
SpriteIndexedAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(SpriteIndexedAnimation, 'setSequence', 1, jm_fn_9)
SpriteIndexedAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(SpriteIndexedAnimation, 'getSequence', 0)
SpriteIndexedAnimation.close = =>
  return
java_overload(SpriteIndexedAnimation, 'close', 0)
SpriteIndexedAnimation.finalize = =>
  return
java_overload(SpriteIndexedAnimation, 'finalize', 0)
return SpriteIndexedAnimation

