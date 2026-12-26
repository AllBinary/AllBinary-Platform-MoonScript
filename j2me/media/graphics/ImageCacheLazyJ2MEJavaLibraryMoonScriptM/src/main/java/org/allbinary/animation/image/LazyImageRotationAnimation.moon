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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
  if self.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation == nil
    self.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation = nil
  if self.animation_pLazyImageRotationAnimation == nil
    self.animation_pLazyImageRotationAnimation = nil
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
  self.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation = NullRotationAnimationFactory.getFactoryInstance()\getInstance(0)
  ActualRotationAnimation = {}
  ActualRotationAnimation.__index = ActualRotationAnimation
  ActualRotationAnimation.className = 'ActualRotationAnimation'
  ActualRotationAnimation.javaClassName = 'org.allbinary.animation.image.LazyImageRotationAnimation$ActualRotationAnimation'
  setmetatable(ActualRotationAnimation, {__index: RotationAnimation})
  ActualRotationAnimation._init_fields = =>
    if self.lazyImageRotationAnimation_pActualRotationAnimation == nil
      self.lazyImageRotationAnimation_pActualRotationAnimation = nil
    if self.index_pActualRotationAnimation == nil
      self.index_pActualRotationAnimation = 0
    return
  ActualRotationAnimation._jinit = (self, lazyImageRotationAnimation) ->
    java_super_init(RotationAnimation, self, AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior)
    ActualRotationAnimation._init_fields(self)
    self.lazyImageRotationAnimation_pActualRotationAnimation = lazyImageRotationAnimation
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
    self.index_pActualRotationAnimation = index
    return
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ActualRotationAnimation, 'setFrame', 1, jm_fn_5, 'INT:')
  ActualRotationAnimation.getFrame = =>
    return self.index_pActualRotationAnimation
  java_overload(ActualRotationAnimation, 'getFrame', 0, nil, '')
  ActualRotationAnimation.paintXY = (graphics, x, y) =>
    jm_fn_6 = ->
      ImageCacheFactory.getInstance()\insertFirst(self.__javaOuter)
      self.lazyImageRotationAnimation_pActualRotationAnimation.animation_pLazyImageRotationAnimation = self.lazyImageRotationAnimation_pActualRotationAnimation.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation
      return
    try_ok, try_error, try_value = pcall(jm_fn_6)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        logUtil = LogUtil.getInstance()
        logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
    if not try_ok
      error(try_error, 0)
    return
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(ActualRotationAnimation, 'paintXY', 3, jm_fn_7, 'ClassOrInterfaceType:Graphics,INT:,INT:')
  ActualRotationAnimation.paintThreedXYZ = (graphics, x, y, z) =>
    jm_fn_8 = ->
      ImageCacheFactory.getInstance()\insertFirst(self.__javaOuter)
      self.lazyImageRotationAnimation_pActualRotationAnimation.animation_pLazyImageRotationAnimation = self.lazyImageRotationAnimation_pActualRotationAnimation.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation
      return
    try_ok, try_error, try_value = pcall(jm_fn_8)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        logUtil = LogUtil.getInstance()
        logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
    if not try_ok
      error(try_error, 0)
    return
  jm_fn_9 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ActualRotationAnimation, 'paintThreedXYZ', 4, jm_fn_9, 'ClassOrInterfaceType:Graphics,INT:,INT:,INT:')
  self.animation_pLazyImageRotationAnimation = ActualRotationAnimation.newEnclosed(self, self)
  return self
LazyImageRotationAnimation.new = (...) ->
  self = setmetatable({}, LazyImageRotationAnimation)
  LazyImageRotationAnimation._jinit(self, ...)
  return self
LazyImageRotationAnimation.setRealAnimation = =>
  jm_fn_10 = ->
    animation = self.animation_pLazyImageRotationAnimation
    self.animationInterfaceFactoryInterface\setInitialScale(self.scaleProperties)
    loaded = self.animationInterfaceFactoryInterface\getInstance(self.instanceId)
    frame = animation\getFrame()
    size = loaded\getSize()
    if size > 0 and frame >= size
      loaded\setFrame(java_irem(frame, size))
      loaded\setDx(animation\getDx())
      loaded\setDy(animation\getDy())
    else
      loaded\setState(animation)
    self.animation_pLazyImageRotationAnimation = loaded
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, LazyImageRotationAnimation.SET_REAL_ANIMATION, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(LazyImageRotationAnimation, 'setRealAnimation', 0, nil, '')
LazyImageRotationAnimation.setScale = (scaleX, scaleY) =>
  scaleX = scaleX + 0.0
  scaleY = scaleY + 0.0
  self.animation_pLazyImageRotationAnimation\setScale(scaleX, scaleY)
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(LazyImageRotationAnimation, 'setScale', 2, jm_fn_11, 'FLOAT:,FLOAT:')
LazyImageRotationAnimation.getAnimationBehavior = =>
  return self.animation_pLazyImageRotationAnimation\getAnimationBehavior()
java_overload(LazyImageRotationAnimation, 'getAnimationBehavior', 0, nil, '')
LazyImageRotationAnimation.set = (gl) =>
  self.animation_pLazyImageRotationAnimation\set(gl)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(LazyImageRotationAnimation, 'set', 1, jm_fn_12, 'ClassOrInterfaceType:GL')
LazyImageRotationAnimation.setAlpha = (alpha) =>
  self.animation_pLazyImageRotationAnimation\setAlpha(alpha)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(LazyImageRotationAnimation, 'setAlpha', 1, jm_fn_13, 'INT:')
LazyImageRotationAnimation.setDx = (dx) =>
  self.animation_pLazyImageRotationAnimation\setDx(dx)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(LazyImageRotationAnimation, 'setDx', 1, jm_fn_14, 'INT:')
LazyImageRotationAnimation.setDy = (dy) =>
  self.animation_pLazyImageRotationAnimation\setDy(dy)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(LazyImageRotationAnimation, 'setDy', 1, jm_fn_15, 'INT:')
LazyImageRotationAnimation.setMaxScale = (maxScaleX, maxScaleY) =>
  maxScaleX = maxScaleX + 0.0
  maxScaleY = maxScaleY + 0.0
  self.animation_pLazyImageRotationAnimation\setMaxScale(maxScaleX, maxScaleY)
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(LazyImageRotationAnimation, 'setMaxScale', 2, jm_fn_16, 'FLOAT:,FLOAT:')
LazyImageRotationAnimation.nextRotation = =>
  rotationAnimation = (self.animation_pLazyImageRotationAnimation)
  rotationAnimation\nextRotation()
  return
java_overload(LazyImageRotationAnimation, 'nextRotation', 0, nil, '')
LazyImageRotationAnimation.previousRotation = =>
  rotationAnimation = (self.animation_pLazyImageRotationAnimation)
  rotationAnimation\previousRotation()
  return
java_overload(LazyImageRotationAnimation, 'previousRotation', 0, nil, '')
LazyImageRotationAnimation.nextRotationX = =>
  rotationAnimation = (self.animation_pLazyImageRotationAnimation)
  rotationAnimation\nextRotationX()
  return
java_overload(LazyImageRotationAnimation, 'nextRotationX', 0, nil, '')
LazyImageRotationAnimation.previousRotationX = =>
  rotationAnimation = (self.animation_pLazyImageRotationAnimation)
  rotationAnimation\previousRotationX()
  return
java_overload(LazyImageRotationAnimation, 'previousRotationX', 0, nil, '')
LazyImageRotationAnimation.nextRotationZ = =>
  rotationAnimation = (self.animation_pLazyImageRotationAnimation)
  rotationAnimation\nextRotationZ()
  return
java_overload(LazyImageRotationAnimation, 'nextRotationZ', 0, nil, '')
LazyImageRotationAnimation.previousRotationZ = =>
  rotationAnimation = (self.animation_pLazyImageRotationAnimation)
  rotationAnimation\previousRotationZ()
  return
java_overload(LazyImageRotationAnimation, 'previousRotationZ', 0, nil, '')
LazyImageRotationAnimation.changeBasicColor = (basicColor) =>
  self.animation_pLazyImageRotationAnimation\changeBasicColor(basicColor)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(LazyImageRotationAnimation, 'changeBasicColor', 1, jm_fn_17, 'ClassOrInterfaceType:BasicColor')
LazyImageRotationAnimation.getBasicColorP = =>
  return self.animation_pLazyImageRotationAnimation\getBasicColorP()
java_overload(LazyImageRotationAnimation, 'getBasicColorP', 0, nil, '')
LazyImageRotationAnimation.getChangeBasicColor = =>
  return self.animation_pLazyImageRotationAnimation\getChangeBasicColor()
java_overload(LazyImageRotationAnimation, 'getChangeBasicColor', 0, nil, '')
LazyImageRotationAnimation.getChangeColor = =>
  return self.animation_pLazyImageRotationAnimation\getChangeColor()
java_overload(LazyImageRotationAnimation, 'getChangeColor', 0, nil, '')
LazyImageRotationAnimation.getColor = =>
  return self.animation_pLazyImageRotationAnimation\getColor()
java_overload(LazyImageRotationAnimation, 'getColor', 0, nil, '')
LazyImageRotationAnimation.getDx = =>
  return self.animation_pLazyImageRotationAnimation\getDx()
java_overload(LazyImageRotationAnimation, 'getDx', 0, nil, '')
LazyImageRotationAnimation.getDy = =>
  return self.animation_pLazyImageRotationAnimation\getDy()
java_overload(LazyImageRotationAnimation, 'getDy', 0, nil, '')
LazyImageRotationAnimation.isThreed = =>
  return self.animation_pLazyImageRotationAnimation\isThreed()
java_overload(LazyImageRotationAnimation, 'isThreed', 0, nil, '')
LazyImageRotationAnimation.nextFrame = =>
  self.animation_pLazyImageRotationAnimation\nextFrame()
  return
java_overload(LazyImageRotationAnimation, 'nextFrame', 0, nil, '')
LazyImageRotationAnimation.reset = =>
  self.animation_pLazyImageRotationAnimation\reset()
  return
java_overload(LazyImageRotationAnimation, 'reset', 0, nil, '')
LazyImageRotationAnimation.setFrame = (index) =>
  self.animation_pLazyImageRotationAnimation\setFrame(index)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(LazyImageRotationAnimation, 'setFrame', 1, jm_fn_18, 'INT:')
LazyImageRotationAnimation.getFrame = =>
  return self.animation_pLazyImageRotationAnimation\getFrame()
java_overload(LazyImageRotationAnimation, 'getFrame', 0, nil, '')
LazyImageRotationAnimation.getAnimationSize = =>
  return self.animation_pLazyImageRotationAnimation\getAnimationSize()
java_overload(LazyImageRotationAnimation, 'getAnimationSize', 0, nil, '')
LazyImageRotationAnimation.getSize = =>
  return self.animation_pLazyImageRotationAnimation\getSize()
java_overload(LazyImageRotationAnimation, 'getSize', 0, nil, '')
LazyImageRotationAnimation.previousFrame = =>
  self.animation_pLazyImageRotationAnimation\previousFrame()
  return
java_overload(LazyImageRotationAnimation, 'previousFrame', 0, nil, '')
LazyImageRotationAnimation.isLastFrame = =>
  return self.animation_pLazyImageRotationAnimation\isLastFrame()
java_overload(LazyImageRotationAnimation, 'isLastFrame', 0, nil, '')
LazyImageRotationAnimation.setSequence = (sequence) =>
  self.animation_pLazyImageRotationAnimation\setSequence(sequence)
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(LazyImageRotationAnimation, 'setSequence', 1, jm_fn_19, 'ArrayType:[INT:')
LazyImageRotationAnimation.getSequence = =>
  return self.animation_pLazyImageRotationAnimation\getSequence()
java_overload(LazyImageRotationAnimation, 'getSequence', 0, nil, '')
LazyImageRotationAnimation.getWidth = =>
  return self.animation_pLazyImageRotationAnimation\getWidth()
java_overload(LazyImageRotationAnimation, 'getWidth', 0, nil, '')
LazyImageRotationAnimation.paintXY = (graphics, x, y) =>
  jm_fn_20 = ->
    self.animation_pLazyImageRotationAnimation\paintXY(graphics, x, y)
    return
  try_ok, try_error, try_value = pcall(jm_fn_20)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_21 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(LazyImageRotationAnimation, 'paintXY', 3, jm_fn_21, 'ClassOrInterfaceType:Graphics,INT:,INT:')
LazyImageRotationAnimation.paintThreedXYZ = (graphics, x, y, z) =>
  jm_fn_22 = ->
    self.animation_pLazyImageRotationAnimation\paintThreedXYZ(graphics, x, y, z)
    return
  try_ok, try_error, try_value = pcall(jm_fn_22)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_23 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(LazyImageRotationAnimation, 'paintThreedXYZ', 4, jm_fn_23, 'ClassOrInterfaceType:Graphics,INT:,INT:,INT:')
LazyImageRotationAnimation.toString = =>
  commonSeps = CommonSeps.getInstance()
  image = self.animationInterfaceFactoryInterface\getImage()
  return require('allbinary_java').to_string(StringMaker.new()\append(tostring(RotationAnimation))\append(commonSeps.SPACE)\append(image\getName())\append(commonSeps.SPACE)\appendint(image\getWidth())\append(commonSeps.SPACE)\appendint(image\getHeight()))
java_overload(LazyImageRotationAnimation, 'toString', 0, nil, '')
LazyImageRotationAnimation.__tostring = (self) ->
  return self\toString()
LazyImageRotationAnimation.SET_REAL_ANIMATION = 'setRealAnimation'
return LazyImageRotationAnimation

