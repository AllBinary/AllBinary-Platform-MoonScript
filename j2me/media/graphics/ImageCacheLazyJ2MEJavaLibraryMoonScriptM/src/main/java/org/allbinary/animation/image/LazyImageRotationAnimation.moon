-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
LazyImageRotationAnimation = {}
package.loaded['org.allbinary.animation.image.LazyImageRotationAnimation'] = LazyImageRotationAnimation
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
Image = java_lazy('javax.microedition.lcdui.Image')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
NullRotationAnimationFactory = java_lazy('org.allbinary.animation.NullRotationAnimationFactory')
RotationAnimation = require('org.allbinary.animation.RotationAnimation')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
ImageCacheFactory = java_lazy('org.allbinary.image.ImageCacheFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
BaseImageAnimationFactory = java_lazy('org.allbinary.animation.image.BaseImageAnimationFactory')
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
LazyImageRotationAnimation.__index = LazyImageRotationAnimation
LazyImageRotationAnimation.className = 'LazyImageRotationAnimation'
LazyImageRotationAnimation.javaClassName = 'org.allbinary.animation.image.LazyImageRotationAnimation'
setmetatable(LazyImageRotationAnimation, {__index: RotationAnimation})
LazyImageRotationAnimation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.layoutIndex == nil
    self.layoutIndex = 0
  if self.instanceId == nil
    self.instanceId = 0
  if self.animationInterfaceFactoryInterface == nil
    self.animationInterfaceFactoryInterface = nil
  if self.NULL_INDEX_ANIMATION == nil
    self.NULL_INDEX_ANIMATION = nil
  if self.animation == nil
    self.animation = nil
  self.scaleProperties = ScaleProperties.instance_f
  return
LazyImageRotationAnimation._jinit = (self, layoutIndex, instanceId, scaleProperties, animationInterfaceFactoryInterface, animationBehavior) ->
  java_super_init(RotationAnimation, self, AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior)
  LazyImageRotationAnimation._init_fields(self)
  self.layoutIndex = layoutIndex
  self.instanceId = instanceId
  self.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
  imageCache = ImageCacheFactory.getInstance()
  imageCache\add(self)
  self.scaleProperties = scaleProperties
  self.NULL_INDEX_ANIMATION = NullRotationAnimationFactory.getFactoryInstance()\getInstance(0)
  ActualRotationAnimation = {}
  ActualRotationAnimation.__index = ActualRotationAnimation
  ActualRotationAnimation.className = 'ActualRotationAnimation'
  ActualRotationAnimation.javaClassName = 'org.allbinary.animation.image.LazyImageRotationAnimation$ActualRotationAnimation'
  setmetatable(ActualRotationAnimation, {__index: RotationAnimation})
  ActualRotationAnimation._init_fields = =>
    if self.lazyImageRotationAnimation == nil
      self.lazyImageRotationAnimation = nil
    if self.index == nil
      self.index = 0
    return
  ActualRotationAnimation._jinit = (self, lazyImageRotationAnimation) ->
    java_super_init(RotationAnimation, self, AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), self.animationBehavior)
    ActualRotationAnimation._init_fields(self)
    self.lazyImageRotationAnimation = lazyImageRotationAnimation
    return self
  ActualRotationAnimation.new = (...) ->
    self_jm3 = setmetatable({}, ActualRotationAnimation)
    ActualRotationAnimation._jinit(self_jm3, ...)
    return self_jm3
  ActualRotationAnimation.newEnclosed = (outer, ...) ->
    self_jm4 = setmetatable({__javaOuter: outer}, ActualRotationAnimation)
    ActualRotationAnimation._jinit(self_jm4, ...)
    return self_jm4
  ActualRotationAnimation.setFrame = (index) =>
    self.index = index
    return
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ActualRotationAnimation, 'setFrame', 1, jm_fn_5)
  ActualRotationAnimation.getFrame = =>
    return self.index
  java_overload(ActualRotationAnimation, 'getFrame', 0)
  ActualRotationAnimation.paintXY = (graphics, x, y) =>
    jm_fn_6 = ->
      ImageCacheFactory.getInstance()\insertFirst(self)
      self.lazyImageRotationAnimation.animation = self.lazyImageRotationAnimation.NULL_INDEX_ANIMATION
      return
    try_ok, try_error, try_value = pcall(jm_fn_6)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      logUtil = LogUtil.getInstance()
      logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
    return
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(ActualRotationAnimation, 'paintXY', 3, jm_fn_7)
  ActualRotationAnimation.paintThreedXYZ = (graphics, x, y, z) =>
    jm_fn_8 = ->
      ImageCacheFactory.getInstance()\insertFirst(self)
      self.lazyImageRotationAnimation.animation = self.lazyImageRotationAnimation.NULL_INDEX_ANIMATION
      return
    try_ok, try_error, try_value = pcall(jm_fn_8)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      logUtil = LogUtil.getInstance()
      logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
    return
  jm_fn_9 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ActualRotationAnimation, 'paintThreedXYZ', 4, jm_fn_9)
  self.animation = ActualRotationAnimation.newEnclosed(self, self)
  return self
LazyImageRotationAnimation.new = (...) ->
  self = setmetatable({}, LazyImageRotationAnimation)
  LazyImageRotationAnimation._jinit(self, ...)
  return self
LazyImageRotationAnimation.setRealAnimation = =>
  jm_fn_10 = ->
    animation = self.animation
    self.animationInterfaceFactoryInterface\setInitialScale(self.scaleProperties)
    self.animation = self.animationInterfaceFactoryInterface\getInstance(self.instanceId)
    self.animation\setState(animation)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, LazyImageRotationAnimation.SET_REAL_ANIMATION, e)
  return
java_overload(LazyImageRotationAnimation, 'setRealAnimation', 0)
LazyImageRotationAnimation.setScale = (scaleX, scaleY) =>
  self.animation\setScale(scaleX, scaleY)
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(LazyImageRotationAnimation, 'setScale', 2, jm_fn_11)
LazyImageRotationAnimation.getAnimationBehavior = =>
  return self.animation\getAnimationBehavior()
java_overload(LazyImageRotationAnimation, 'getAnimationBehavior', 0)
LazyImageRotationAnimation.set = (gl) =>
  self.animation\set(gl)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(LazyImageRotationAnimation, 'set', 1, jm_fn_12)
LazyImageRotationAnimation.setAlpha = (alpha) =>
  self.animation\setAlpha(alpha)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(LazyImageRotationAnimation, 'setAlpha', 1, jm_fn_13)
LazyImageRotationAnimation.setDx = (dx) =>
  self.animation\setDx(dx)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(LazyImageRotationAnimation, 'setDx', 1, jm_fn_14)
LazyImageRotationAnimation.setDy = (dy) =>
  self.animation\setDy(dy)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(LazyImageRotationAnimation, 'setDy', 1, jm_fn_15)
LazyImageRotationAnimation.setMaxScale = (maxScaleX, maxScaleY) =>
  self.animation\setMaxScale(maxScaleX, maxScaleY)
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(LazyImageRotationAnimation, 'setMaxScale', 2, jm_fn_16)
LazyImageRotationAnimation.nextRotation = =>
  rotationAnimation = (self.animation)
  rotationAnimation\nextRotation()
  return
java_overload(LazyImageRotationAnimation, 'nextRotation', 0)
LazyImageRotationAnimation.previousRotation = =>
  rotationAnimation = (self.animation)
  rotationAnimation\previousRotation()
  return
java_overload(LazyImageRotationAnimation, 'previousRotation', 0)
LazyImageRotationAnimation.nextRotationX = =>
  rotationAnimation = (self.animation)
  rotationAnimation\nextRotationX()
  return
java_overload(LazyImageRotationAnimation, 'nextRotationX', 0)
LazyImageRotationAnimation.previousRotationX = =>
  rotationAnimation = (self.animation)
  rotationAnimation\previousRotationX()
  return
java_overload(LazyImageRotationAnimation, 'previousRotationX', 0)
LazyImageRotationAnimation.nextRotationZ = =>
  rotationAnimation = (self.animation)
  rotationAnimation\nextRotationZ()
  return
java_overload(LazyImageRotationAnimation, 'nextRotationZ', 0)
LazyImageRotationAnimation.previousRotationZ = =>
  rotationAnimation = (self.animation)
  rotationAnimation\previousRotationZ()
  return
java_overload(LazyImageRotationAnimation, 'previousRotationZ', 0)
LazyImageRotationAnimation.changeBasicColor = (basicColor) =>
  self.animation\changeBasicColor(basicColor)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(LazyImageRotationAnimation, 'changeBasicColor', 1, jm_fn_17)
LazyImageRotationAnimation.getBasicColorP = =>
  return self.animation\getBasicColorP()
java_overload(LazyImageRotationAnimation, 'getBasicColorP', 0)
LazyImageRotationAnimation.getChangeBasicColor = =>
  return self.animation\getChangeBasicColor()
java_overload(LazyImageRotationAnimation, 'getChangeBasicColor', 0)
LazyImageRotationAnimation.getChangeColor = =>
  return self.animation\getChangeColor()
java_overload(LazyImageRotationAnimation, 'getChangeColor', 0)
LazyImageRotationAnimation.getColor = =>
  return self.animation\getColor()
java_overload(LazyImageRotationAnimation, 'getColor', 0)
LazyImageRotationAnimation.getDx = =>
  return self.animation\getDx()
java_overload(LazyImageRotationAnimation, 'getDx', 0)
LazyImageRotationAnimation.getDy = =>
  return self.animation\getDy()
java_overload(LazyImageRotationAnimation, 'getDy', 0)
LazyImageRotationAnimation.isThreed = =>
  return self.animation\isThreed()
java_overload(LazyImageRotationAnimation, 'isThreed', 0)
LazyImageRotationAnimation.nextFrame = =>
  self.animation\nextFrame()
  return
java_overload(LazyImageRotationAnimation, 'nextFrame', 0)
LazyImageRotationAnimation.reset = =>
  self.animation\reset()
  return
java_overload(LazyImageRotationAnimation, 'reset', 0)
LazyImageRotationAnimation.setFrame = (index) =>
  self.animation\setFrame(index)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(LazyImageRotationAnimation, 'setFrame', 1, jm_fn_18)
LazyImageRotationAnimation.getFrame = =>
  return self.animation\getFrame()
java_overload(LazyImageRotationAnimation, 'getFrame', 0)
LazyImageRotationAnimation.getAnimationSize = =>
  return self.animation\getAnimationSize()
java_overload(LazyImageRotationAnimation, 'getAnimationSize', 0)
LazyImageRotationAnimation.getSize = =>
  return self.animation\getSize()
java_overload(LazyImageRotationAnimation, 'getSize', 0)
LazyImageRotationAnimation.previousFrame = =>
  self.animation\previousFrame()
  return
java_overload(LazyImageRotationAnimation, 'previousFrame', 0)
LazyImageRotationAnimation.isLastFrame = =>
  return self.animation\isLastFrame()
java_overload(LazyImageRotationAnimation, 'isLastFrame', 0)
LazyImageRotationAnimation.setSequence = (sequence) =>
  self.animation\setSequence(sequence)
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(LazyImageRotationAnimation, 'setSequence', 1, jm_fn_19)
LazyImageRotationAnimation.getSequence = =>
  return self.animation\getSequence()
java_overload(LazyImageRotationAnimation, 'getSequence', 0)
LazyImageRotationAnimation.getWidth = =>
  return self.animation\getWidth()
java_overload(LazyImageRotationAnimation, 'getWidth', 0)
LazyImageRotationAnimation.paintXY = (graphics, x, y) =>
  jm_fn_20 = ->
    self.animation\paintXY(graphics, x, y)
    return
  try_ok, try_error, try_value = pcall(jm_fn_20)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
  return
do
  jm_fn_21 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(LazyImageRotationAnimation, 'paintXY', 3, jm_fn_21)
LazyImageRotationAnimation.paintThreedXYZ = (graphics, x, y, z) =>
  jm_fn_22 = ->
    self.animation\paintThreedXYZ(graphics, x, y, z)
    return
  try_ok, try_error, try_value = pcall(jm_fn_22)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
  return
do
  jm_fn_23 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(LazyImageRotationAnimation, 'paintThreedXYZ', 4, jm_fn_23)
LazyImageRotationAnimation.toString = =>
  commonSeps = CommonSeps.getInstance()
  image = self.animationInterfaceFactoryInterface\getImage()
  return tostring(StringMaker.new()\append(tostring(RotationAnimation))\append(commonSeps.SPACE)\append(image\getName())\append(commonSeps.SPACE)\appendint(java_int(image\getWidth()))\append(commonSeps.SPACE)\appendint(java_int(image\getHeight())))
java_overload(LazyImageRotationAnimation, 'toString', 0)
LazyImageRotationAnimation.__tostring = (self) ->
  return self\toString()
LazyImageRotationAnimation.SET_REAL_ANIMATION = 'setRealAnimation'
return LazyImageRotationAnimation

