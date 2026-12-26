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
AllBinaryFlickerAndroidImageRotationAnimation = {}
package.loaded['org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation'] = AllBinaryFlickerAndroidImageRotationAnimation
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
Matrix = java_lazy('android.graphics.Matrix')
Image = java_lazy('javax.microedition.lcdui.Image')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
AndroidImageUtil = java_lazy('org.allbinary.media.image.AndroidImageUtil')
ImageModifierUtil = java_lazy('org.allbinary.media.image.ImageModifierUtil')
ImageBaseRotationAnimation = require('org.allbinary.animation.image.ImageBaseRotationAnimation')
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
AllBinaryFlickerAndroidImageRotationAnimation.__index = AllBinaryFlickerAndroidImageRotationAnimation
AllBinaryFlickerAndroidImageRotationAnimation.className = 'AllBinaryFlickerAndroidImageRotationAnimation'
AllBinaryFlickerAndroidImageRotationAnimation.javaClassName = 'org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation'
setmetatable(AllBinaryFlickerAndroidImageRotationAnimation, {__index: ImageBaseRotationAnimation})
AllBinaryFlickerAndroidImageRotationAnimation._init_fields = =>
  self.imageModifierUtil_pAllBinaryFlickerAndroidImageRotationAnimation = ImageModifierUtil.getInstanceOrCreate()
  self.androidImageUtil_pAllBinaryFlickerAndroidImageRotationAnimation = AndroidImageUtil.getInstance()
  self.matrix_pAllBinaryFlickerAndroidImageRotationAnimation = Matrix.new()
  if self.halfWidth_pAllBinaryFlickerAndroidImageRotationAnimation == nil
    self.halfWidth_pAllBinaryFlickerAndroidImageRotationAnimation = 0
  if self.halfHeight_pAllBinaryFlickerAndroidImageRotationAnimation == nil
    self.halfHeight_pAllBinaryFlickerAndroidImageRotationAnimation = 0
  if self.increment_pAllBinaryFlickerAndroidImageRotationAnimation == nil
    self.increment_pAllBinaryFlickerAndroidImageRotationAnimation = 0
  if self.originalImage_pAllBinaryFlickerAndroidImageRotationAnimation == nil
    self.originalImage_pAllBinaryFlickerAndroidImageRotationAnimation = nil
  return
AllBinaryFlickerAndroidImageRotationAnimation._jinit = (self, originalImage, image, angleInfo, totalAngle, animationBehavior) ->
  java_super_init(ImageBaseRotationAnimation, self, image, angleInfo, totalAngle, animationBehavior)
  AllBinaryFlickerAndroidImageRotationAnimation._init_fields(self)
  self.originalImage_pAllBinaryFlickerAndroidImageRotationAnimation = originalImage
  self.halfWidth_pAllBinaryFlickerAndroidImageRotationAnimation = (((image\getWidth()) // (1 << ((1) & 31))))
  self.halfHeight_pAllBinaryFlickerAndroidImageRotationAnimation = (((image\getHeight()) // (1 << ((1) & 31))))
  self.increment_pAllBinaryFlickerAndroidImageRotationAnimation = (self.angleInfo\getAngleIncrementInfo()\getAngleIncrement())
  return self
AllBinaryFlickerAndroidImageRotationAnimation.new = (...) ->
  self = setmetatable({}, AllBinaryFlickerAndroidImageRotationAnimation)
  AllBinaryFlickerAndroidImageRotationAnimation._jinit(self, ...)
  return self
AllBinaryFlickerAndroidImageRotationAnimation.setBasicColorP = (basicColor) =>
  changed = false
  if rawequal(self\getBasicColorP(), nil) or (not rawequal(require('allbinary_java').number_value(self\getBasicColorP(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    self.imageModifierUtil_pAllBinaryFlickerAndroidImageRotationAnimation\setColor(self.originalImage_pAllBinaryFlickerAndroidImageRotationAnimation, self\getImage(), 0, basicColor)
    changed = true
  java_super(ImageBaseRotationAnimation, 'setBasicColorP', 1)(self, basicColor)
  if changed
    self.matrix_pAllBinaryFlickerAndroidImageRotationAnimation\setRotate(0.0, (self.halfWidth_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0), (self.halfHeight_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0))
    self\updateImage()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryFlickerAndroidImageRotationAnimation, 'setBasicColorP', 1, jm_fn_3, 'ClassOrInterfaceType:BasicColor')
AllBinaryFlickerAndroidImageRotationAnimation.changeBasicColor = (basicColor) =>
  self\setBasicColorP(basicColor)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryFlickerAndroidImageRotationAnimation, 'changeBasicColor', 1, jm_fn_4, 'ClassOrInterfaceType:BasicColor')
AllBinaryFlickerAndroidImageRotationAnimation.setAlpha = (alpha) =>
  changed = false
  if not rawequal(self.alphaP, alpha)
    changed = true
  java_super(ImageBaseRotationAnimation, 'setAlpha', 1)(self, alpha)
  self.imageModifierUtil_pAllBinaryFlickerAndroidImageRotationAnimation\setAlpha(self.originalImage_pAllBinaryFlickerAndroidImageRotationAnimation, self\getImage(), 0, self.alphaP)
  if changed
    self.matrix_pAllBinaryFlickerAndroidImageRotationAnimation\setRotate(0.0, (self.halfWidth_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0), (self.halfHeight_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0))
    self\updateImage()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryFlickerAndroidImageRotationAnimation, 'setAlpha', 1, jm_fn_5, 'INT:')
AllBinaryFlickerAndroidImageRotationAnimation.nextRotation = =>
  java_super(ImageBaseRotationAnimation, 'nextRotation', 0)(self)
  self.matrix_pAllBinaryFlickerAndroidImageRotationAnimation\setRotate((self.increment_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0), (self.halfWidth_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0), (self.halfHeight_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0))
  self\updateImage()
  return
java_overload(AllBinaryFlickerAndroidImageRotationAnimation, 'nextRotation', 0, nil, '')
AllBinaryFlickerAndroidImageRotationAnimation.previousRotation = =>
  java_super(ImageBaseRotationAnimation, 'previousRotation', 0)(self)
  self.matrix_pAllBinaryFlickerAndroidImageRotationAnimation\setRotate(((-(self.increment_pAllBinaryFlickerAndroidImageRotationAnimation)) + 0.0), (self.halfWidth_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0), (self.halfHeight_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0))
  self\updateImage()
  return
java_overload(AllBinaryFlickerAndroidImageRotationAnimation, 'previousRotation', 0, nil, '')
AllBinaryFlickerAndroidImageRotationAnimation.updateImage = =>
  self.androidImageUtil_pAllBinaryFlickerAndroidImageRotationAnimation\rotate(self\getImage(), self.originalImage_pAllBinaryFlickerAndroidImageRotationAnimation, self.matrix_pAllBinaryFlickerAndroidImageRotationAnimation, self.imageModifierUtil_pAllBinaryFlickerAndroidImageRotationAnimation.paint)
  return
java_overload(AllBinaryFlickerAndroidImageRotationAnimation, 'updateImage', 0, nil, '')
AllBinaryFlickerAndroidImageRotationAnimation.setFrame = (index) =>
  currentFrame = self.circularIndexUtil\getIndex()
  self.circularIndexUtil\setIndex(index)
  newFrame = self.circularIndexUtil\getIndex()
  self.angleInfo\adjustAngle(newFrame)
  self.matrix_pAllBinaryFlickerAndroidImageRotationAnimation\setRotate((((((newFrame - currentFrame) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * (self.increment_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0), (self.halfWidth_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0), (self.halfHeight_pAllBinaryFlickerAndroidImageRotationAnimation + 0.0))
  self\updateImage()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryFlickerAndroidImageRotationAnimation, 'setFrame', 1, jm_fn_6, 'INT:')
return AllBinaryFlickerAndroidImageRotationAnimation

