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
AllBinaryArrayImageRotationAnimationFactory = {}
package.loaded['org.allbinary.animation.image.AllBinaryArrayImageRotationAnimationFactory'] = AllBinaryArrayImageRotationAnimationFactory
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
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
ImageToRotationImageArrayUtil = java_lazy('org.allbinary.media.image.ImageToRotationImageArrayUtil')
BaseImageAnimationFactory = require('org.allbinary.animation.image.BaseImageAnimationFactory')
AdjustedImageArrayRotationAnimation = java_lazy('org.allbinary.animation.image.AdjustedImageArrayRotationAnimation')
ImageArrayRotationAnimation = java_lazy('org.allbinary.animation.image.ImageArrayRotationAnimation')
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
AllBinaryArrayImageRotationAnimationFactory.__index = AllBinaryArrayImageRotationAnimationFactory
AllBinaryArrayImageRotationAnimationFactory.className = 'AllBinaryArrayImageRotationAnimationFactory'
AllBinaryArrayImageRotationAnimationFactory.javaClassName = 'org.allbinary.animation.image.AllBinaryArrayImageRotationAnimationFactory'
setmetatable(AllBinaryArrayImageRotationAnimationFactory, {__index: BaseImageAnimationFactory})
AllBinaryArrayImageRotationAnimationFactory._init_fields = =>
  self.imageArray = NullImage.NULL_IMAGE_ARRAY
  if self.angleIncrement == nil
    self.angleIncrement = 0
  return
AllBinaryArrayImageRotationAnimationFactory.createFactory = (image, dx, dy) ->
  arrayImageRotationAnimationFactory = AllBinaryArrayImageRotationAnimationFactory.new(image, image\getWidth(), image\getHeight(), AngleFactory.getInstance().TOTAL_ANGLE / GameConfigurationCentral.getInstance()\getGameControlFidelity(), AnimationBehaviorFactory.getInstance())
  arrayImageRotationAnimationFactory\initDXY(dx, dy)
  return arrayImageRotationAnimationFactory
AllBinaryArrayImageRotationAnimationFactory.createFactoryA = (image, dx, dy, angleIncrement) ->
  arrayImageRotationAnimationFactory = AllBinaryArrayImageRotationAnimationFactory.new(image, image\getWidth(), image\getHeight(), angleIncrement, AnimationBehaviorFactory.getInstance())
  arrayImageRotationAnimationFactory\initDXY(dx, dy)
  return arrayImageRotationAnimationFactory
AllBinaryArrayImageRotationAnimationFactory._jinit = (self, image, width, height, angleIncrement, animationBehaviorFactory) ->
  java_super_init(BaseImageAnimationFactory, self, image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
  AllBinaryArrayImageRotationAnimationFactory._init_fields(self)
  self.angleIncrement = angleIncrement
  self\init()
  return self
AllBinaryArrayImageRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, AllBinaryArrayImageRotationAnimationFactory)
  AllBinaryArrayImageRotationAnimationFactory._jinit(self, ...)
  return self
AllBinaryArrayImageRotationAnimationFactory.init = =>
  self\setImageArray(ImageToRotationImageArrayUtil.getInstance()\generate(self\getImage(), self\getAngleIncrement(), java_int(AngleFactory.getInstance().TOTAL_ANGLE)))
  return
java_overload(AllBinaryArrayImageRotationAnimationFactory, 'init', 0)
AllBinaryArrayImageRotationAnimationFactory.initDXY = (dx, dy) =>
  self.animationFactoryInitializationVisitor.dx = dx
  self.animationFactoryInitializationVisitor.dy = dy
  self.animationFactoryInitializationVisitor.originalDx = dx
  self.animationFactoryInitializationVisitor.originalDy = dy
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryArrayImageRotationAnimationFactory, 'initDXY', 2, jm_fn_3)
AllBinaryArrayImageRotationAnimationFactory.getInstance = (instanceId) =>
  scaledImageArray = java_new_array(nil, (self.imageArray.n or (#self.imageArray)))
  size = (scaledImageArray.n or (#scaledImageArray))
  image = self\getImage()
  for index = 0, size - 1
    scaledImageArray[index + 1] = self.animationFactoryImageScaleUtil\createImage(image, image\getWidth(), image\getHeight(), self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
  if (not rawequal(self.animationFactoryInitializationVisitor.dx, 0)) or (not rawequal(self.animationFactoryInitializationVisitor.dy, 0))
    self.animationFactoryImageScaleUtil\processAdjust(self)
    return AdjustedImageArrayRotationAnimation.new(scaledImageArray, AngleInfo.getInstance(self\getAngleIncrement()), java_int(AngleFactory.getInstance().TOTAL_ANGLE), self.animationFactoryInitializationVisitor.dx, self.animationFactoryInitializationVisitor.dy, self.animationBehaviorFactory\getOrCreateInstance())
  else
    return ImageArrayRotationAnimation.new(scaledImageArray, AngleInfo.getInstance(self\getAngleIncrement()), java_int(AngleFactory.getInstance().TOTAL_ANGLE), self.animationBehaviorFactory\getOrCreateInstance())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryArrayImageRotationAnimationFactory, 'getInstance', 1, jm_fn_4)
AllBinaryArrayImageRotationAnimationFactory.setImageArray = (imageArray) =>
  self.imageArray = imageArray
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(AllBinaryArrayImageRotationAnimationFactory, 'setImageArray', 1, jm_fn_5)
AllBinaryArrayImageRotationAnimationFactory.getAngleIncrement = =>
  return self.angleIncrement
java_overload(AllBinaryArrayImageRotationAnimationFactory, 'getAngleIncrement', 0)
return AllBinaryArrayImageRotationAnimationFactory

