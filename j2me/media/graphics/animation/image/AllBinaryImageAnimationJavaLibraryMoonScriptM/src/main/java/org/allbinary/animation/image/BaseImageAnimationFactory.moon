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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
BaseImageAnimationFactory.__index = BaseImageAnimationFactory
BaseImageAnimationFactory.className = 'BaseImageAnimationFactory'
BaseImageAnimationFactory.javaClassName = 'org.allbinary.animation.image.BaseImageAnimationFactory'
BaseImageAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
BaseImageAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
BaseImageAnimationFactory._init_fields = =>
  self.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil.getInstance()
  if self.image_pBaseImageAnimationFactory == nil
    self.image_pBaseImageAnimationFactory = nil
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  if self.sequenceArray_pBaseImageAnimationFactory == nil
    self.sequenceArray_pBaseImageAnimationFactory = nil
  if self.animationFactoryInitializationVisitor == nil
    self.animationFactoryInitializationVisitor = nil
  self.scaleProperties = ScaleProperties.instance_f
  return
BaseImageAnimationFactory.createFactoryBase = (image, sequenceArray, width, height, animationBehaviorFactory) ->
  return BaseImageAnimationFactory.new(image, sequenceArray, width, height, 0, 0, animationBehaviorFactory)
BaseImageAnimationFactory._jinit = (self, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory) ->
  BaseImageAnimationFactory._init_fields(self)
  self.animationFactoryInitializationVisitor = AnimationFactoryInitializationVisitor.new()
  self.image_pBaseImageAnimationFactory = image
  self.animationFactoryInitializationVisitor.width = width
  self.animationFactoryInitializationVisitor.height = height
  self.animationBehaviorFactory = animationBehaviorFactory
  self.sequenceArray_pBaseImageAnimationFactory = sequenceArray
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
  return self.image_pBaseImageAnimationFactory
BaseImageAnimationFactory.getSequenceArray = =>
  return self.sequenceArray_pBaseImageAnimationFactory
BaseImageAnimationFactory.setInitialScale = (scaleProperties) =>
  self.scaleProperties = scaleProperties
  if self.scaleProperties.shouldScale
    self.scaleProperties.scaleWidth = java_int(((self.animationFactoryInitializationVisitor.width + 0.0) * self.scaleProperties.scaleX))
    self.scaleProperties.scaleHeight = java_int(((self.animationFactoryInitializationVisitor.height + 0.0) * self.scaleProperties.scaleY))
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
  stringBuffer\appendint(self.image_pBaseImageAnimationFactory\getHeight())
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(require('allbinary_java').to_string(self.animationFactoryInitializationVisitor))
  return require('allbinary_java').to_string(stringBuffer)
BaseImageAnimationFactory.__tostring = (self) ->
  return self\toString()
return BaseImageAnimationFactory

