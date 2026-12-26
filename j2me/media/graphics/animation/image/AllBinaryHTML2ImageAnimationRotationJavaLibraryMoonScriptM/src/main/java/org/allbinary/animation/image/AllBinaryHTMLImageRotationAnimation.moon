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
AllBinaryHTMLImageRotationAnimation = {}
package.loaded['org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimation'] = AllBinaryHTMLImageRotationAnimation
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
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
ImageCopyUtil = java_lazy('org.allbinary.media.image.ImageCopyUtil')
ImageModifierUtil = java_lazy('org.allbinary.media.image.ImageModifierUtil')
ImageRotationUtil = java_lazy('org.allbinary.media.image.ImageRotationUtil')
PlaynMutableImage = java_lazy('org.microemu.device.playn.PlaynMutableImage')
CoreCanvas = java_lazy('playn.core.CoreCanvas')
ImageImpl = java_lazy('playn.core.ImageImpl')
PlayN = java_lazy('playn.core.PlayN')
HtmlGraphics = java_lazy('playn.html.HtmlGraphics')
HtmlImage = java_lazy('playn.html.HtmlImage')
ImageBaseRotationAnimation = require('org.allbinary.animation.image.ImageBaseRotationAnimation')
AlphaBaseProcessor = java_lazy('org.allbinary.animation.image.AlphaBaseProcessor')
AlphaProcessor = java_lazy('org.allbinary.animation.image.AlphaProcessor')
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
AllBinaryHTMLImageRotationAnimation.__index = AllBinaryHTMLImageRotationAnimation
AllBinaryHTMLImageRotationAnimation.className = 'AllBinaryHTMLImageRotationAnimation'
AllBinaryHTMLImageRotationAnimation.javaClassName = 'org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimation'
setmetatable(AllBinaryHTMLImageRotationAnimation, {__index: ImageBaseRotationAnimation})
AllBinaryHTMLImageRotationAnimation._init_fields = =>
  self.imageRotationUtil_pAllBinaryHTMLImageRotationAnimation = ImageRotationUtil.getInstance()
  self.imageModifierUtil_pAllBinaryHTMLImageRotationAnimation = ImageModifierUtil.getInstanceOrCreate()
  if self.originalImage_pAllBinaryHTMLImageRotationAnimation == nil
    self.originalImage_pAllBinaryHTMLImageRotationAnimation = nil
  self.twoImages_pAllBinaryHTMLImageRotationAnimation = java_new_array(nil, 2)
  self.canvasSurfaceArray_pAllBinaryHTMLImageRotationAnimation = java_new_array(nil, 2)
  if self.imageToShow_pAllBinaryHTMLImageRotationAnimation == nil
    self.imageToShow_pAllBinaryHTMLImageRotationAnimation = nil
  if self.bufferedImageIndex_pAllBinaryHTMLImageRotationAnimation == nil
    self.bufferedImageIndex_pAllBinaryHTMLImageRotationAnimation = 0
  self.alphaProcessor_pAllBinaryHTMLImageRotationAnimation = AlphaBaseProcessor.getInstance()
  return
AllBinaryHTMLImageRotationAnimation._jinit = (self, originalImage, image, angleInfo, totalAngle, animationBehavior) ->
  java_super_init(ImageBaseRotationAnimation, self, image, angleInfo, totalAngle, animationBehavior)
  AllBinaryHTMLImageRotationAnimation._init_fields(self)
  self.originalImage_pAllBinaryHTMLImageRotationAnimation = originalImage
  self.imageToShow_pAllBinaryHTMLImageRotationAnimation = image
  self.twoImages_pAllBinaryHTMLImageRotationAnimation[1] = image
  self.twoImages_pAllBinaryHTMLImageRotationAnimation[2] = ImageCopyUtil.getInstance()\createImage(image)
  self.canvasSurfaceArray_pAllBinaryHTMLImageRotationAnimation[1] = self\getCanvasSurface(self.twoImages_pAllBinaryHTMLImageRotationAnimation[1])
  self.canvasSurfaceArray_pAllBinaryHTMLImageRotationAnimation[2] = self\getCanvasSurface(self.twoImages_pAllBinaryHTMLImageRotationAnimation[2])
  return self
AllBinaryHTMLImageRotationAnimation.new = (...) ->
  self = setmetatable({}, AllBinaryHTMLImageRotationAnimation)
  AllBinaryHTMLImageRotationAnimation._jinit(self, ...)
  return self
AllBinaryHTMLImageRotationAnimation.getCanvasSurface = (image) =>
  htmlImage = image
  canvasImage = htmlImage\getImage()
  playN = PlayN.getInstance()
  htmlGraphics = playN\graphics()
  canvas = htmlGraphics\get(canvasImage)
  canvas\translate(java_idiv(self.originalImage_pAllBinaryHTMLImageRotationAnimation\getWidth(), 2), java_idiv(self.originalImage_pAllBinaryHTMLImageRotationAnimation\getHeight(), 2))
  return canvas
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Image'))
  java_overload(AllBinaryHTMLImageRotationAnimation, 'getCanvasSurface', 1, jm_fn_3, 'ClassOrInterfaceType:Image')
AllBinaryHTMLImageRotationAnimation.setBasicColorP = (basicColor) =>
  changed = false
  if rawequal(self\getBasicColorP(), nil) or (not rawequal(require('allbinary_java').number_value(self\getBasicColorP(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(ImageBaseRotationAnimation, 'setBasicColorP', 1)(self, basicColor)
  if changed
    self\updateImage()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryHTMLImageRotationAnimation, 'setBasicColorP', 1, jm_fn_4, 'ClassOrInterfaceType:BasicColor')
AllBinaryHTMLImageRotationAnimation.setAlpha = (alpha) =>
  changed = false
  if not rawequal(self.alphaP, alpha)
    changed = true
  java_super(ImageBaseRotationAnimation, 'setAlpha', 1)(self, alpha)
  if changed
    self.alphaProcessor_pAllBinaryHTMLImageRotationAnimation = AlphaProcessor.getInstance()
    self\updateImage()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryHTMLImageRotationAnimation, 'setAlpha', 1, jm_fn_5, 'INT:')
AllBinaryHTMLImageRotationAnimation.nextRotation = =>
  java_super(ImageBaseRotationAnimation, 'nextRotation', 0)(self)
  self\updateImage()
  return
java_overload(AllBinaryHTMLImageRotationAnimation, 'nextRotation', 0, nil, '')
AllBinaryHTMLImageRotationAnimation.previousRotation = =>
  java_super(ImageBaseRotationAnimation, 'previousRotation', 0)(self)
  self\updateImage()
  return
java_overload(AllBinaryHTMLImageRotationAnimation, 'previousRotation', 0, nil, '')
AllBinaryHTMLImageRotationAnimation.updateImage = =>
  canvasSurface = self.canvasSurfaceArray_pAllBinaryHTMLImageRotationAnimation[self.bufferedImageIndex_pAllBinaryHTMLImageRotationAnimation + 1]
  canvasSurface\save()
  self.imageRotationUtil_pAllBinaryHTMLImageRotationAnimation\rotateImageCanvasSurfaceClear(self.originalImage_pAllBinaryHTMLImageRotationAnimation, self.twoImages_pAllBinaryHTMLImageRotationAnimation[self.bufferedImageIndex_pAllBinaryHTMLImageRotationAnimation + 1], canvasSurface, self.angleInfo\getAngle() + 90)
  self.alphaProcessor_pAllBinaryHTMLImageRotationAnimation\setAlpha(self.imageModifierUtil_pAllBinaryHTMLImageRotationAnimation, self.originalImage_pAllBinaryHTMLImageRotationAnimation, self.twoImages_pAllBinaryHTMLImageRotationAnimation[self.bufferedImageIndex_pAllBinaryHTMLImageRotationAnimation + 1], self.alphaP)
  self.imageRotationUtil_pAllBinaryHTMLImageRotationAnimation\drawImage(self.originalImage_pAllBinaryHTMLImageRotationAnimation, self.imageToShow_pAllBinaryHTMLImageRotationAnimation, canvasSurface)
  canvasSurface\restore()
  self\swap()
  return
java_overload(AllBinaryHTMLImageRotationAnimation, 'updateImage', 0, nil, '')
AllBinaryHTMLImageRotationAnimation.setFrame = (index) =>
  java_super(ImageBaseRotationAnimation, 'setFrame', 1)(self, index)
  self\updateImage()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryHTMLImageRotationAnimation, 'setFrame', 1, jm_fn_6, 'INT:')
AllBinaryHTMLImageRotationAnimation.swap = =>
  self.imageToShow_pAllBinaryHTMLImageRotationAnimation = self.twoImages_pAllBinaryHTMLImageRotationAnimation[self.bufferedImageIndex_pAllBinaryHTMLImageRotationAnimation + 1]
  if rawequal(self.bufferedImageIndex_pAllBinaryHTMLImageRotationAnimation, 0)
    self.bufferedImageIndex_pAllBinaryHTMLImageRotationAnimation = 1
  else
    self.bufferedImageIndex_pAllBinaryHTMLImageRotationAnimation = 0
  return
java_overload(AllBinaryHTMLImageRotationAnimation, 'swap', 0, nil, '')
AllBinaryHTMLImageRotationAnimation.paintXY = (graphics, x, y) =>
  graphics\drawImage(self.imageToShow_pAllBinaryHTMLImageRotationAnimation, x, y, self.anchor)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryHTMLImageRotationAnimation, 'paintXY', 3, jm_fn_7, 'ClassOrInterfaceType:Graphics,INT:,INT:')
return AllBinaryHTMLImageRotationAnimation

