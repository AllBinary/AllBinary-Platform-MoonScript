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
AllBinaryJ2SEImageRotationAnimation = {}
package.loaded['org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation'] = AllBinaryJ2SEImageRotationAnimation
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
ImageCopyUtil = java_lazy('org.allbinary.media.image.ImageCopyUtil')
ImageModifierUtil = java_lazy('org.allbinary.media.image.ImageModifierUtil')
ImageRotationUtil = java_lazy('org.allbinary.media.image.ImageRotationUtil')
ImageBaseRotationAnimation = require('org.allbinary.animation.image.ImageBaseRotationAnimation')
AlphaProcessor = java_lazy('org.allbinary.animation.image.AlphaProcessor')
ChangeColorProcessor = java_lazy('org.allbinary.animation.image.ChangeColorProcessor')
ModifierBaseProcessor = java_lazy('org.allbinary.animation.image.ModifierBaseProcessor')
ScaleBaseProcessor = java_lazy('org.allbinary.animation.image.ScaleBaseProcessor')
ScaleProcessor = java_lazy('org.allbinary.animation.image.ScaleProcessor')
SetColorProcessor = java_lazy('org.allbinary.animation.image.SetColorProcessor')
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
AllBinaryJ2SEImageRotationAnimation.__index = AllBinaryJ2SEImageRotationAnimation
AllBinaryJ2SEImageRotationAnimation.className = 'AllBinaryJ2SEImageRotationAnimation'
AllBinaryJ2SEImageRotationAnimation.javaClassName = 'org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation'
setmetatable(AllBinaryJ2SEImageRotationAnimation, {__index: ImageBaseRotationAnimation})
AllBinaryJ2SEImageRotationAnimation._init_fields = =>
  self.imageRotationUtil = ImageRotationUtil.getInstance()
  self.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate()
  if self.realOriginalImage == nil
    self.realOriginalImage = nil
  self.originalImageArray = java_new_array(nil, 1)
  self.twoImages = java_new_array(nil, 2)
  if self.imageToShow == nil
    self.imageToShow = nil
  if self.bufferedImageIndex == nil
    self.bufferedImageIndex = 0
  self.lastScaleX = 1.0
  self.lastScaleY = 1.0
  self.scaleX = 1.0
  self.scaleY = 1.0
  if self.maxScaleX == nil
    self.maxScaleX = 0.0
  if self.maxScaleY == nil
    self.maxScaleY = 0.0
  self.alphaProcessor = ModifierBaseProcessor.getInstance()
  self.setColorProcessor = ModifierBaseProcessor.getInstance()
  self.changeColorProcessor = ModifierBaseProcessor.getInstance()
  self.scaleProcessor = ScaleProcessor.getInstance()
  return
AllBinaryJ2SEImageRotationAnimation._jinit = (self, originalImage, image, angleInfo, totalAngle, animationBehavior) ->
  java_super_init(ImageBaseRotationAnimation, self, image, angleInfo, totalAngle, animationBehavior)
  AllBinaryJ2SEImageRotationAnimation._init_fields(self)
  self.realOriginalImage = originalImage
  self.originalImageArray[1] = originalImage
  self.imageToShow = image
  self.twoImages[1] = image
  self.twoImages[2] = ImageCopyUtil.getInstance()\createImageForRotation(image)
  return self
AllBinaryJ2SEImageRotationAnimation.new = (...) ->
  self = setmetatable({}, AllBinaryJ2SEImageRotationAnimation)
  AllBinaryJ2SEImageRotationAnimation._jinit(self, ...)
  return self
AllBinaryJ2SEImageRotationAnimation.setBasicColorP = (basicColor) =>
  changed = false
  if rawequal(self\getBasicColorP(), nil) or (not rawequal(require('allbinary_java').number_value(self\getBasicColorP(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(ImageBaseRotationAnimation, 'setBasicColorP', 1)(self, basicColor)
  if changed
    self.setColorProcessor = SetColorProcessor.getInstance()
    self\updateImage()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setBasicColorP', 1, jm_fn_3)
AllBinaryJ2SEImageRotationAnimation.changeBasicColor = (basicColor) =>
  changed = false
  if rawequal(self\getChangeBasicColor(), nil) or (not rawequal(require('allbinary_java').number_value(self\getChangeBasicColor(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(ImageBaseRotationAnimation, 'changeBasicColor', 1)(self, basicColor)
  if changed
    self.changeColorProcessor = ChangeColorProcessor.getInstance()
    self\updateImage()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'changeBasicColor', 1, jm_fn_4)
AllBinaryJ2SEImageRotationAnimation.setAlpha = (alpha) =>
  changed = false
  if not rawequal(self.alphaP, alpha)
    changed = true
  java_super(ImageBaseRotationAnimation, 'setAlpha', 1)(self, alpha)
  if changed
    self.alphaProcessor = AlphaProcessor.getInstance()
    self\updateImage()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setAlpha', 1, jm_fn_5)
AllBinaryJ2SEImageRotationAnimation.setScale = (scaleX, scaleY) =>
  self.scaleX = scaleX
  self.scaleY = scaleY
  if (not rawequal(self.scaleX, self.lastScaleX)) or (not rawequal(self.scaleY, self.lastScaleY))
    self.scaleProcessor\update(self.realOriginalImage, self.originalImageArray, self.twoImages, self.bufferedImageIndex, self.scaleX, self.scaleY, self.maxScaleX, self.maxScaleY)
    self\updateImage()
  self.lastScaleX = self.scaleX
  self.lastScaleY = self.scaleY
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setScale', 2, jm_fn_6)
AllBinaryJ2SEImageRotationAnimation.setMaxScale = (maxScaleX, maxScaleY) =>
  self.maxScaleX = maxScaleX
  self.maxScaleY = maxScaleY
  self.scaleProcessor\update(self.realOriginalImage, self.originalImageArray, self.twoImages, self.bufferedImageIndex, self.scaleX, self.scaleY, self.maxScaleX, self.maxScaleY)
  self\updateImage()
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setMaxScale', 2, jm_fn_7)
AllBinaryJ2SEImageRotationAnimation.nextRotation = =>
  java_super(ImageBaseRotationAnimation, 'nextRotation', 0)(self)
  self\updateImage()
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'nextRotation', 0)
AllBinaryJ2SEImageRotationAnimation.previousRotation = =>
  java_super(ImageBaseRotationAnimation, 'previousRotation', 0)(self)
  self\updateImage()
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'previousRotation', 0)
AllBinaryJ2SEImageRotationAnimation.updateImage = =>
  self.imageRotationUtil\rotateImage(self.originalImageArray[1], self.twoImages[self.bufferedImageIndex + 1], self.angleInfo\getAngle() + 90)
  self.alphaProcessor\updateAlpha(self.imageModifierUtil, NullImage.NULL_IMAGE, self.twoImages[self.bufferedImageIndex + 1], 0, self.alphaP)
  self.setColorProcessor\updateColor(self.imageModifierUtil, NullImage.NULL_IMAGE, self.twoImages[self.bufferedImageIndex + 1], 0, self.basicColor)
  self.changeColorProcessor\updateColor(self.imageModifierUtil, NullImage.NULL_IMAGE, self.twoImages[self.bufferedImageIndex + 1], 0, self.changeBasicColorP)
  self\swap()
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'updateImage', 0)
AllBinaryJ2SEImageRotationAnimation.setFrame = (index) =>
  java_super(ImageBaseRotationAnimation, 'setFrame', 1)(self, index)
  self\updateImage()
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setFrame', 1, jm_fn_8)
AllBinaryJ2SEImageRotationAnimation.swap = =>
  self.imageToShow = self.twoImages[self.bufferedImageIndex + 1]
  if rawequal(self.bufferedImageIndex, 0)
    self.bufferedImageIndex = 1
  else
    self.bufferedImageIndex = 0
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'swap', 0)
AllBinaryJ2SEImageRotationAnimation.paintXY = (graphics, x, y) =>
  graphics\drawImage(self.imageToShow, x, y, self.anchor)
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'paintXY', 3, jm_fn_9)
AllBinaryJ2SEImageRotationAnimation.close = =>
  java_super(ImageBaseRotationAnimation, 'close', 0)(self)
  disposalUtil = DisposalUtil.getInstance()
  size2 = (self.twoImages.n or (#self.twoImages))
  for index = 0, size2 - 1
    disposalUtil\disposeImage(self.twoImages[index + 1])
  size = (self.originalImageArray.n or (#self.originalImageArray))
  for index = 0, size - 1
    disposalUtil\disposeImage(self.originalImageArray[index + 1])
  disposalUtil\disposeImage(self.realOriginalImage)
  disposalUtil\disposeImage(self.imageToShow)
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'close', 0)
AllBinaryJ2SEImageRotationAnimation.finalize = =>
  java_super(ImageBaseRotationAnimation, 'finalize', 0)(self)
  disposalUtil = DisposalUtil.getInstance()
  size2 = (self.twoImages.n or (#self.twoImages))
  for index = 0, size2 - 1
    disposalUtil\disposeImage(self.twoImages[index + 1])
  size = (self.originalImageArray.n or (#self.originalImageArray))
  for index = 0, size - 1
    disposalUtil\disposeImage(self.originalImageArray[index + 1])
  disposalUtil\disposeImage(self.realOriginalImage)
  disposalUtil\disposeImage(self.imageToShow)
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'finalize', 0)
return AllBinaryJ2SEImageRotationAnimation

