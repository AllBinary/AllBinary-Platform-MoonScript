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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
AllBinaryJ2SEImageRotationAnimation.__index = AllBinaryJ2SEImageRotationAnimation
AllBinaryJ2SEImageRotationAnimation.className = 'AllBinaryJ2SEImageRotationAnimation'
AllBinaryJ2SEImageRotationAnimation.javaClassName = 'org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation'
setmetatable(AllBinaryJ2SEImageRotationAnimation, {__index: ImageBaseRotationAnimation})
AllBinaryJ2SEImageRotationAnimation._init_fields = =>
  self.imageRotationUtil_pAllBinaryJ2SEImageRotationAnimation = ImageRotationUtil.getInstance()
  self.imageModifierUtil_pAllBinaryJ2SEImageRotationAnimation = ImageModifierUtil.getInstanceOrCreate()
  if self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation == nil
    self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation = nil
  self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation = java_new_array(nil, 1)
  self.twoImages_pAllBinaryJ2SEImageRotationAnimation = java_new_array(nil, 2)
  if self.imageToShow_pAllBinaryJ2SEImageRotationAnimation == nil
    self.imageToShow_pAllBinaryJ2SEImageRotationAnimation = nil
  if self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation == nil
    self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation = 0
  self.lastScaleX_pAllBinaryJ2SEImageRotationAnimation = 1.0
  self.lastScaleY_pAllBinaryJ2SEImageRotationAnimation = 1.0
  self.scaleX_pAllBinaryJ2SEImageRotationAnimation = 1.0
  self.scaleY_pAllBinaryJ2SEImageRotationAnimation = 1.0
  if self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation == nil
    self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation = 0.0
  if self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation == nil
    self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation = 0.0
  self.alphaProcessor_pAllBinaryJ2SEImageRotationAnimation = ModifierBaseProcessor.getInstance()
  self.setColorProcessor_pAllBinaryJ2SEImageRotationAnimation = ModifierBaseProcessor.getInstance()
  self.changeColorProcessor_pAllBinaryJ2SEImageRotationAnimation = ModifierBaseProcessor.getInstance()
  self.scaleProcessor_pAllBinaryJ2SEImageRotationAnimation = ScaleProcessor.getInstance()
  return
AllBinaryJ2SEImageRotationAnimation._jinit = (self, originalImage, image, angleInfo, totalAngle, animationBehavior) ->
  java_super_init(ImageBaseRotationAnimation, self, image, angleInfo, totalAngle, animationBehavior)
  AllBinaryJ2SEImageRotationAnimation._init_fields(self)
  self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation = originalImage
  self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation[1] = originalImage
  self.imageToShow_pAllBinaryJ2SEImageRotationAnimation = image
  self.twoImages_pAllBinaryJ2SEImageRotationAnimation[1] = image
  self.twoImages_pAllBinaryJ2SEImageRotationAnimation[2] = ImageCopyUtil.getInstance()\createImageForRotation(image)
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
    self.setColorProcessor_pAllBinaryJ2SEImageRotationAnimation = SetColorProcessor.getInstance()
    self\updateImage()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setBasicColorP', 1, jm_fn_3, 'ClassOrInterfaceType:BasicColor')
AllBinaryJ2SEImageRotationAnimation.changeBasicColor = (basicColor) =>
  changed = false
  if rawequal(self\getChangeBasicColor(), nil) or (not rawequal(require('allbinary_java').number_value(self\getChangeBasicColor(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(ImageBaseRotationAnimation, 'changeBasicColor', 1)(self, basicColor)
  if changed
    self.changeColorProcessor_pAllBinaryJ2SEImageRotationAnimation = ChangeColorProcessor.getInstance()
    self\updateImage()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'changeBasicColor', 1, jm_fn_4, 'ClassOrInterfaceType:BasicColor')
AllBinaryJ2SEImageRotationAnimation.setAlpha = (alpha) =>
  changed = false
  if not rawequal(self.alphaP, alpha)
    changed = true
  java_super(ImageBaseRotationAnimation, 'setAlpha', 1)(self, alpha)
  if changed
    self.alphaProcessor_pAllBinaryJ2SEImageRotationAnimation = AlphaProcessor.getInstance()
    self\updateImage()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setAlpha', 1, jm_fn_5, 'INT:')
AllBinaryJ2SEImageRotationAnimation.setScale = (scaleX, scaleY) =>
  scaleX = scaleX + 0.0
  scaleY = scaleY + 0.0
  self.scaleX_pAllBinaryJ2SEImageRotationAnimation = scaleX
  self.scaleY_pAllBinaryJ2SEImageRotationAnimation = scaleY
  if (not rawequal(self.scaleX_pAllBinaryJ2SEImageRotationAnimation, self.lastScaleX_pAllBinaryJ2SEImageRotationAnimation)) or (not rawequal(self.scaleY_pAllBinaryJ2SEImageRotationAnimation, self.lastScaleY_pAllBinaryJ2SEImageRotationAnimation))
    self.scaleProcessor_pAllBinaryJ2SEImageRotationAnimation\update(self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation, self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation, self.twoImages_pAllBinaryJ2SEImageRotationAnimation, self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation, self.scaleX_pAllBinaryJ2SEImageRotationAnimation, self.scaleY_pAllBinaryJ2SEImageRotationAnimation, self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation, self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation)
    self\updateImage()
  self.lastScaleX_pAllBinaryJ2SEImageRotationAnimation = self.scaleX_pAllBinaryJ2SEImageRotationAnimation
  self.lastScaleY_pAllBinaryJ2SEImageRotationAnimation = self.scaleY_pAllBinaryJ2SEImageRotationAnimation
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setScale', 2, jm_fn_6, 'FLOAT:,FLOAT:')
AllBinaryJ2SEImageRotationAnimation.setMaxScale = (maxScaleX, maxScaleY) =>
  maxScaleX = maxScaleX + 0.0
  maxScaleY = maxScaleY + 0.0
  self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation = maxScaleX
  self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation = maxScaleY
  self.scaleProcessor_pAllBinaryJ2SEImageRotationAnimation\update(self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation, self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation, self.twoImages_pAllBinaryJ2SEImageRotationAnimation, self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation, self.scaleX_pAllBinaryJ2SEImageRotationAnimation, self.scaleY_pAllBinaryJ2SEImageRotationAnimation, self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation, self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation)
  self\updateImage()
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setMaxScale', 2, jm_fn_7, 'FLOAT:,FLOAT:')
AllBinaryJ2SEImageRotationAnimation.nextRotation = =>
  java_super(ImageBaseRotationAnimation, 'nextRotation', 0)(self)
  self\updateImage()
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'nextRotation', 0, nil, '')
AllBinaryJ2SEImageRotationAnimation.previousRotation = =>
  java_super(ImageBaseRotationAnimation, 'previousRotation', 0)(self)
  self\updateImage()
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'previousRotation', 0, nil, '')
AllBinaryJ2SEImageRotationAnimation.updateImage = =>
  self.imageRotationUtil_pAllBinaryJ2SEImageRotationAnimation\rotateImage(self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation[1], self.twoImages_pAllBinaryJ2SEImageRotationAnimation[self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation + 1], self.angleInfo\getAngle() + 90)
  self.alphaProcessor_pAllBinaryJ2SEImageRotationAnimation\updateAlpha(self.imageModifierUtil_pAllBinaryJ2SEImageRotationAnimation, NullImage.NULL_IMAGE, self.twoImages_pAllBinaryJ2SEImageRotationAnimation[self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation + 1], 0, self.alphaP)
  self.setColorProcessor_pAllBinaryJ2SEImageRotationAnimation\updateColor(self.imageModifierUtil_pAllBinaryJ2SEImageRotationAnimation, NullImage.NULL_IMAGE, self.twoImages_pAllBinaryJ2SEImageRotationAnimation[self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation + 1], 0, self.basicColor)
  self.changeColorProcessor_pAllBinaryJ2SEImageRotationAnimation\updateColor(self.imageModifierUtil_pAllBinaryJ2SEImageRotationAnimation, NullImage.NULL_IMAGE, self.twoImages_pAllBinaryJ2SEImageRotationAnimation[self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation + 1], 0, self.changeBasicColorP)
  self\swap()
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'updateImage', 0, nil, '')
AllBinaryJ2SEImageRotationAnimation.setFrame = (index) =>
  java_super(ImageBaseRotationAnimation, 'setFrame', 1)(self, index)
  self\updateImage()
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'setFrame', 1, jm_fn_8, 'INT:')
AllBinaryJ2SEImageRotationAnimation.swap = =>
  self.imageToShow_pAllBinaryJ2SEImageRotationAnimation = self.twoImages_pAllBinaryJ2SEImageRotationAnimation[self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation + 1]
  if rawequal(self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation, 0)
    self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation = 1
  else
    self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation = 0
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'swap', 0, nil, '')
AllBinaryJ2SEImageRotationAnimation.paintXY = (graphics, x, y) =>
  graphics\drawImage(self.imageToShow_pAllBinaryJ2SEImageRotationAnimation, x, y, self.anchor)
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryJ2SEImageRotationAnimation, 'paintXY', 3, jm_fn_9, 'ClassOrInterfaceType:Graphics,INT:,INT:')
AllBinaryJ2SEImageRotationAnimation.close = =>
  java_super(ImageBaseRotationAnimation, 'close', 0)(self)
  disposalUtil = DisposalUtil.getInstance()
  size2 = (self.twoImages_pAllBinaryJ2SEImageRotationAnimation.n or (#self.twoImages_pAllBinaryJ2SEImageRotationAnimation))
  for index = 0, size2 - 1
    disposalUtil\disposeImage(self.twoImages_pAllBinaryJ2SEImageRotationAnimation[index + 1])
  size = (self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation.n or (#self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation))
  for index = 0, size - 1
    disposalUtil\disposeImage(self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation[index + 1])
  disposalUtil\disposeImage(self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation)
  disposalUtil\disposeImage(self.imageToShow_pAllBinaryJ2SEImageRotationAnimation)
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'close', 0, nil, '')
AllBinaryJ2SEImageRotationAnimation.finalize = =>
  java_super(ImageBaseRotationAnimation, 'finalize', 0)(self)
  disposalUtil = DisposalUtil.getInstance()
  size2 = (self.twoImages_pAllBinaryJ2SEImageRotationAnimation.n or (#self.twoImages_pAllBinaryJ2SEImageRotationAnimation))
  for index = 0, size2 - 1
    disposalUtil\disposeImage(self.twoImages_pAllBinaryJ2SEImageRotationAnimation[index + 1])
  size = (self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation.n or (#self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation))
  for index = 0, size - 1
    disposalUtil\disposeImage(self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation[index + 1])
  disposalUtil\disposeImage(self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation)
  disposalUtil\disposeImage(self.imageToShow_pAllBinaryJ2SEImageRotationAnimation)
  return
java_overload(AllBinaryJ2SEImageRotationAnimation, 'finalize', 0, nil, '')
return AllBinaryJ2SEImageRotationAnimation

