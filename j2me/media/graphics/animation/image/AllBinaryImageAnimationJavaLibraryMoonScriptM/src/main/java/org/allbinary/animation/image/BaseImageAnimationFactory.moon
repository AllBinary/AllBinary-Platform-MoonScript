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
BaseImageAnimationFactory = {}
package.loaded['org.allbinary.animation.image.BaseImageAnimationFactory'] = BaseImageAnimationFactory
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
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
AnimationFactoryImageScaleUtil = java_lazy('org.allbinary.image.AnimationFactoryImageScaleUtil')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
AnimationFactoryInitializationVisitor = java_lazy('org.allbinary.animation.image.AnimationFactoryInitializationVisitor')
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
BaseImageAnimationFactory.__index = BaseImageAnimationFactory
BaseImageAnimationFactory.className = 'BaseImageAnimationFactory'
BaseImageAnimationFactory.javaClassName = 'org.allbinary.animation.image.BaseImageAnimationFactory'
BaseImageAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
BaseImageAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
BaseImageAnimationFactory._init_fields = =>
  self.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil.getInstance()
  if self.image == nil
    self.image = nil
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  if self.sequenceArray == nil
    self.sequenceArray = nil
  if self.animationFactoryInitializationVisitor == nil
    self.animationFactoryInitializationVisitor = nil
  self.scaleProperties = ScaleProperties.instance_f
  return
BaseImageAnimationFactory.createFactoryBase = (image, sequenceArray, width, height, animationBehaviorFactory) ->
  return BaseImageAnimationFactory.new(image, sequenceArray, width, height, 0, 0, animationBehaviorFactory)
BaseImageAnimationFactory._jinit = (self, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory) ->
  BaseImageAnimationFactory._init_fields(self)
  self.animationFactoryInitializationVisitor = AnimationFactoryInitializationVisitor.new()
  self.image = image
  self.animationFactoryInitializationVisitor.width = width
  self.animationFactoryInitializationVisitor.height = height
  self.animationBehaviorFactory = animationBehaviorFactory
  self.sequenceArray = sequenceArray
  self.animationFactoryInitializationVisitor.dx = dx
  self.animationFactoryInitializationVisitor.dy = dy
  return self
BaseImageAnimationFactory.new = (...) ->
  self = setmetatable({}, BaseImageAnimationFactory)
  BaseImageAnimationFactory._jinit(self, ...)
  return self
BaseImageAnimationFactory.getInstance = (instanceId) =>
  return NullAnimationFactory.getFactoryInstance()\getInstance(instanceId)
BaseImageAnimationFactory.getImage = =>
  return self.image
BaseImageAnimationFactory.getSequenceArray = =>
  return self.sequenceArray
BaseImageAnimationFactory.setInitialScale = (scaleProperties) =>
  self.scaleProperties = scaleProperties
  if self.scaleProperties.shouldScale
    self.scaleProperties.scaleWidth = java_int((self.animationFactoryInitializationVisitor.width * self.scaleProperties.scaleX))
    self.scaleProperties.scaleHeight = java_int((self.animationFactoryInitializationVisitor.height * self.scaleProperties.scaleY))
  else
    nil
  return
BaseImageAnimationFactory.getAnimationFactoryInitializationVisitorP = =>
  return self.animationFactoryInitializationVisitor
BaseImageAnimationFactory.getScalePropertiesP = =>
  return self.scaleProperties
BaseImageAnimationFactory.toString = =>
  commonSeps = CommonSeps.getInstance()
  commonLabels = CommonLabels.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.className)
  stringBuffer\append(commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(java_int(self.image\getHeight()))
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(tostring(self.animationFactoryInitializationVisitor))
  return tostring(stringBuffer)
BaseImageAnimationFactory.__tostring = (self) ->
  return self\toString()
return BaseImageAnimationFactory

