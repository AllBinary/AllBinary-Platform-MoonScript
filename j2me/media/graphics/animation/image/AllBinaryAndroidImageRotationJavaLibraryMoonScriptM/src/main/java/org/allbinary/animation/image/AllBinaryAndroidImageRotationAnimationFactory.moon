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
AllBinaryAndroidImageRotationAnimationFactory = {}
package.loaded['org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory'] = AllBinaryAndroidImageRotationAnimationFactory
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
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
ImageCopyUtil = java_lazy('org.allbinary.media.image.ImageCopyUtil')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
BaseImageAnimationFactory = require('org.allbinary.animation.image.BaseImageAnimationFactory')
AllBinaryAdjustedAndroidImageRotationAnimation = java_lazy('org.allbinary.animation.image.AllBinaryAdjustedAndroidImageRotationAnimation')
AllBinaryFlickerAndroidImageRotationAnimation = java_lazy('org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation')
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
AllBinaryAndroidImageRotationAnimationFactory.__index = AllBinaryAndroidImageRotationAnimationFactory
AllBinaryAndroidImageRotationAnimationFactory.className = 'AllBinaryAndroidImageRotationAnimationFactory'
AllBinaryAndroidImageRotationAnimationFactory.javaClassName = 'org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory'
setmetatable(AllBinaryAndroidImageRotationAnimationFactory, {__index: BaseImageAnimationFactory})
AllBinaryAndroidImageRotationAnimationFactory._init_fields = =>
  if self.angleIncrement == nil
    self.angleIncrement = 0
  if self.resizeCanvasForRotation == nil
    self.resizeCanvasForRotation = false
  return
AllBinaryAndroidImageRotationAnimationFactory.createFactory = (image, width, height, animationBehaviorFactory) ->
  return AllBinaryAndroidImageRotationAnimationFactory.new(image, width, height, java_int((AngleFactory.getInstance().TOTAL_ANGLE / GameConfigurationCentral.getInstance()\getGameControlFidelity())), animationBehaviorFactory, false)
AllBinaryAndroidImageRotationAnimationFactory.createFactoryA = (image, width, height, angleIncrement, animationBehaviorFactory) ->
  return AllBinaryAndroidImageRotationAnimationFactory.new(image, width, height, angleIncrement, animationBehaviorFactory, false)
AllBinaryAndroidImageRotationAnimationFactory.createFactoryU = (image, animationBehaviorFactory) ->
  androidImageRotationAnimationFactory = AllBinaryAndroidImageRotationAnimationFactory.new(image, image\getWidth(), image\getHeight(), java_int((AngleFactory.getInstance().TOTAL_ANGLE / GameConfigurationCentral.getInstance()\getGameControlFidelity())), animationBehaviorFactory, false)
  androidImageRotationAnimationFactory\init(-((image\getWidth()) // (1 << (2))), -((image\getHeight()) // (1 << (2))))
  return androidImageRotationAnimationFactory
AllBinaryAndroidImageRotationAnimationFactory.createFactoryDXYU = (image, dx, dy, animationBehaviorFactory) ->
  androidImageRotationAnimationFactory = AllBinaryAndroidImageRotationAnimationFactory.new(image, image\getWidth(), image\getHeight(), java_int((AngleFactory.getInstance().TOTAL_ANGLE / GameConfigurationCentral.getInstance()\getGameControlFidelity())), animationBehaviorFactory, false)
  androidImageRotationAnimationFactory\init(dx, dy)
  return androidImageRotationAnimationFactory
AllBinaryAndroidImageRotationAnimationFactory.createFactoryADXY = (image, width, height, dx, dy, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) ->
  androidImageRotationAnimationFactory = AllBinaryAndroidImageRotationAnimationFactory.new(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)
  androidImageRotationAnimationFactory\init(dx, dy)
  return androidImageRotationAnimationFactory
AllBinaryAndroidImageRotationAnimationFactory.init = (dx, dy) =>
  self.animationFactoryInitializationVisitor.dx = dx
  self.animationFactoryInitializationVisitor.dy = dy
  self.animationFactoryInitializationVisitor.originalDx = dx
  self.animationFactoryInitializationVisitor.originalDy = dy
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryAndroidImageRotationAnimationFactory, 'init', 2, jm_fn_3)
AllBinaryAndroidImageRotationAnimationFactory._jinit = (self, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) ->
  java_super_init(BaseImageAnimationFactory, self, image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
  AllBinaryAndroidImageRotationAnimationFactory._init_fields(self)
  self.angleIncrement = angleIncrement
  self.resizeCanvasForRotation = resizeCanvasForRotation
  return self
AllBinaryAndroidImageRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, AllBinaryAndroidImageRotationAnimationFactory)
  AllBinaryAndroidImageRotationAnimationFactory._jinit(self, ...)
  return self
AllBinaryAndroidImageRotationAnimationFactory.getCanvasImage = =>
  features = Features.getInstance()
  if self.resizeCanvasForRotation and (not (features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)))
    return ImageCopyUtil.getInstance()\createImageScale(self\getImage(), 1.44, false)
  else
    return self\getImage()
  return
java_overload(AllBinaryAndroidImageRotationAnimationFactory, 'getCanvasImage', 0)
AllBinaryAndroidImageRotationAnimationFactory.getInstance = (instanceId) =>
  canvasImage = self\getCanvasImage()
  scaledImage = self.animationFactoryImageScaleUtil\createImage(canvasImage, self.animationFactoryInitializationVisitor.width, self.animationFactoryInitializationVisitor.height, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
  copyOfScaledImage = ImageCopyUtil.getInstance()\createImage(scaledImage)
  if (not rawequal(self.animationFactoryInitializationVisitor.dx, 0)) or (not rawequal(self.animationFactoryInitializationVisitor.dy, 0))
    self.animationFactoryImageScaleUtil\processAdjust(self)
    return AllBinaryAdjustedAndroidImageRotationAnimation.new(scaledImage, copyOfScaledImage, AngleInfo.getInstance(self.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, self.animationFactoryInitializationVisitor.dx, self.animationFactoryInitializationVisitor.dy, self.animationBehaviorFactory\getOrCreateInstance())
  else
    return AllBinaryFlickerAndroidImageRotationAnimation.new(scaledImage, copyOfScaledImage, AngleInfo.getInstance(self.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, self.animationBehaviorFactory\getOrCreateInstance())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryAndroidImageRotationAnimationFactory, 'getInstance', 1, jm_fn_4)
return AllBinaryAndroidImageRotationAnimationFactory

