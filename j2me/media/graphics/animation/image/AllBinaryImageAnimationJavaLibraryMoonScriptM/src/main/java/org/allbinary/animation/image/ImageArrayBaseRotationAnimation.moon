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
-- package org.allbinary.animation.image
ImageArrayBaseRotationAnimation = {}
package.loaded['org.allbinary.animation.image.ImageArrayBaseRotationAnimation'] = ImageArrayBaseRotationAnimation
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
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
DisposalUtil = java_lazy('org.allbinary.DisposalUtil')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
RotationAnimation = require('org.allbinary.animation.RotationAnimation')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
ImageModifierUtil = java_lazy('org.allbinary.media.image.ImageModifierUtil')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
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
ImageArrayBaseRotationAnimation.__index = ImageArrayBaseRotationAnimation
ImageArrayBaseRotationAnimation.className = 'ImageArrayBaseRotationAnimation'
ImageArrayBaseRotationAnimation.javaClassName = 'org.allbinary.animation.image.ImageArrayBaseRotationAnimation'
setmetatable(ImageArrayBaseRotationAnimation, {__index: RotationAnimation})
ImageArrayBaseRotationAnimation._init_fields = =>
  self.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate()
  if self.originalImageArray == nil
    self.originalImageArray = nil
  self.imageArray = NullImage.NULL_IMAGE_ARRAY
  if self.currentImage == nil
    self.currentImage = nil
  if self.totalFrames == nil
    self.totalFrames = 0
  self.anchor = Anchor.TOP_LEFT
  return
ImageArrayBaseRotationAnimation._jinit = (self, originalImageArray, angleInfo, animationBehavior) ->
  java_super_init(RotationAnimation, self, angleInfo, CircularIndexUtil.createInstance(360 / angleInfo\getAngleIncrementInfo()\getAngleIncrement()), animationBehavior)
  ImageArrayBaseRotationAnimation._init_fields(self)
  self.originalImageArray = originalImageArray
  self\setImageArray(self.imageModifierUtil\getImageArray(originalImageArray))
  self.currentImage = self.imageArray[self.circularIndexUtil\getIndex() + 1]
  return self
ImageArrayBaseRotationAnimation.new = (...) ->
  self = setmetatable({}, ImageArrayBaseRotationAnimation)
  ImageArrayBaseRotationAnimation._jinit(self, ...)
  return self
ImageArrayBaseRotationAnimation.getAnimationSize = =>
  return self\getSize()
java_overload(ImageArrayBaseRotationAnimation, 'getAnimationSize', 0)
ImageArrayBaseRotationAnimation.setAlpha = (alpha) =>
  if not rawequal(self.alphaP, alpha)
    java_super(RotationAnimation, 'setAlpha', 1)(self, alpha)
    self.imageModifierUtil\reset()
    index = self.circularIndexUtil\getIndex()
    self.imageModifierUtil\setAlpha(self.originalImageArray[index + 1], self.imageArray[index + 1], index, self.alphaP)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ImageArrayBaseRotationAnimation, 'setAlpha', 1, jm_fn_3)
ImageArrayBaseRotationAnimation.nextRotation = =>
  java_super(RotationAnimation, 'nextRotation', 0)(self)
  index = self.circularIndexUtil\getIndex()
  self.imageModifierUtil\setAlpha(self.originalImageArray[index + 1], self.imageArray[index + 1], index, self.alphaP)
  self.currentImage = self.imageArray[index + 1]
  return
java_overload(ImageArrayBaseRotationAnimation, 'nextRotation', 0)
ImageArrayBaseRotationAnimation.previousRotation = =>
  java_super(RotationAnimation, 'previousRotation', 0)(self)
  index = self.circularIndexUtil\getIndex()
  self.imageModifierUtil\setAlpha(self.originalImageArray[index + 1], self.imageArray[index + 1], index, self.alphaP)
  self.currentImage = self.imageArray[index + 1]
  return
java_overload(ImageArrayBaseRotationAnimation, 'previousRotation', 0)
ImageArrayBaseRotationAnimation.setFrame = (index2) =>
  java_super(RotationAnimation, 'setFrame', 1)(self, index2)
  index = self.circularIndexUtil\getIndex()
  self.imageModifierUtil\setAlpha(self.originalImageArray[index + 1], self.imageArray[index + 1], index, self.alphaP)
  self.currentImage = self.imageArray[index + 1]
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ImageArrayBaseRotationAnimation, 'setFrame', 1, jm_fn_4)
ImageArrayBaseRotationAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(ImageArrayBaseRotationAnimation, 'setSequence', 1, jm_fn_5)
ImageArrayBaseRotationAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(ImageArrayBaseRotationAnimation, 'getSequence', 0)
ImageArrayBaseRotationAnimation.setImageArray = (imageArray) =>
  self.imageArray = imageArray
  self.totalFrames = (imageArray.n or (#imageArray))
  self.circularIndexUtil = CircularIndexUtil.createInstance(self.totalFrames)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(ImageArrayBaseRotationAnimation, 'setImageArray', 1, jm_fn_6)
ImageArrayBaseRotationAnimation.paintXY = (graphics, x, y) =>
  graphics\drawImage(self.currentImage, x, y, self.anchor)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(ImageArrayBaseRotationAnimation, 'paintXY', 3, jm_fn_7)
ImageArrayBaseRotationAnimation.close = =>
  disposalUtil = DisposalUtil.getInstance()
  size2 = (self.imageArray.n or (#self.imageArray))
  for index = 0, size2 - 1
    disposalUtil\disposeImage(self.imageArray[index + 1])
  size = (self.originalImageArray.n or (#self.originalImageArray))
  for index = 0, size - 1
    disposalUtil\disposeImage(self.originalImageArray[index + 1])
  disposalUtil\disposeImage(self.currentImage)
  return
java_overload(ImageArrayBaseRotationAnimation, 'close', 0)
ImageArrayBaseRotationAnimation.finalize = =>
  disposalUtil = DisposalUtil.getInstance()
  size2 = (self.imageArray.n or (#self.imageArray))
  for index = 0, size2 - 1
    disposalUtil\disposeImage(self.imageArray[index + 1])
  size = (self.originalImageArray.n or (#self.originalImageArray))
  for index = 0, size - 1
    disposalUtil\disposeImage(self.originalImageArray[index + 1])
  disposalUtil\disposeImage(self.currentImage)
  return
java_overload(ImageArrayBaseRotationAnimation, 'finalize', 0)
return ImageArrayBaseRotationAnimation

