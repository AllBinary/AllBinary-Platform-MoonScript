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
-- package org.allbinary.media.image
ImageModifierUtil = {}
package.loaded['org.allbinary.media.image.ImageModifierUtil'] = ImageModifierUtil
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
Anchor = java_lazy('org.allbinary.graphics.Anchor')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PlaynImage = java_lazy('org.microemu.device.playn.PlaynImage')
ResourceCallbackStrings = java_lazy('org.microemu.device.ResourceCallbackStrings')
CoreCanvas = java_lazy('playn.core.CoreCanvas')
CanvasImage = java_lazy('playn.core.CanvasImage')
Callback = java_lazy('playn.core.util.Callback')
CoreImage = java_lazy('playn.core.CoreImage')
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
ImageModifierUtil.__index = ImageModifierUtil
ImageModifierUtil.className = 'ImageModifierUtil'
ImageModifierUtil.javaClassName = 'org.allbinary.media.image.ImageModifierUtil'
ImageModifierUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImageModifierUtil = CommonStrings.getInstance()
  self.resourceCallbackStrings_pImageModifierUtil = ResourceCallbackStrings.getInstance()
  if self.alphaArray_pImageModifierUtil == nil
    self.alphaArray_pImageModifierUtil = nil
  return
ImageModifierUtil._jinit = (self) ->
  ImageModifierUtil._init_fields(self)
  return self
ImageModifierUtil.new = ->
  return ImageModifierUtil._jinit(setmetatable({}, ImageModifierUtil))
ImageModifierUtil.getInstanceOrCreate = ->
  return ImageModifierUtil.new()
ImageModifierUtil.setColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  return
ImageModifierUtil.changeColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  return
ImageModifierUtil.setAlpha = (originalImage, image, imageIndex, alpha) =>
  alphaF = (alpha + 0.0)
  alphaFloat = alphaF / 255.0
  self\setAlphaF(originalImage, image, imageIndex, alphaFloat)
  return
ImageModifierUtil.setAlphaF = (originalImage, image, imageIndex, alpha) =>
  alpha = alpha + 0.0
  if self.alphaArray_pImageModifierUtil[imageIndex + 1]
    self.alphaArray_pImageModifierUtil[imageIndex + 1] = false
    self\setAlpha2(originalImage, image, imageIndex, alpha)
  return
ImageModifierUtil.setAlpha2 = (originalImage, image, imageIndex, alpha) =>
  alpha = alpha + 0.0
  htmlImage = image
  canvasImage = htmlImage\getImage()
  originalPlaynImage = (originalImage)\getImage()
  canvas = canvasImage\canvas()
  canvas\clear()
  canvas\setAlpha(alpha)
  canvas\drawImage(originalPlaynImage, 0, 0)
  return
ImageModifierUtil.setAlpha3 = (image, alpha) =>
  alpha = alpha + 0.0
  alphaF = alpha
  alphaFloat = alphaF / 255.0
  htmlImage = image
  canvasImage = htmlImage\getImage()
  canvas = canvasImage\canvas()
  canvas\setAlpha(alphaFloat)
  return
ImageModifierUtil.getImageArray = (originalImageArray) =>
  size = (originalImageArray.n or (#originalImageArray))
  self.alphaArray_pImageModifierUtil = java_new_array(false, size)
  imageArray = java_new_array(nil, size)
  for index = 0, size - 1
    imageArray[index + 1] = originalImageArray[index + 1]
    self\handleImage(imageArray, index, originalImageArray[index + 1])
  return imageArray
ImageModifierUtil.handleImage = (imageArray, index, image) =>
  image3 = (image)\getImage()
  if not rawequal(image3, nil)
    if image3\isReady() or image3\width() + image3\height() <= 0.0 or rawequal(image\getName(), self.resourceCallbackStrings_pImageModifierUtil.FROM_DATA)
      self\copy(imageArray, index, image, image3)
    else
      jm_fn_3 = ->
        java_outer_self = self
        o = Callback.new and Callback.new() or setmetatable({}, {__index: Callback})
        o.onSuccess = (resource) =>
          logUtil = LogUtil.getInstance()
          logUtil\putF(require('allbinary_java').to_string(java_outer_self.resourceCallbackStrings_pImageModifierUtil.DONE) .. require('allbinary_java').to_string(image\getName()), self, java_outer_self.resourceCallbackStrings_pImageModifierUtil.HANDLE_IMAGE)
          (self.copy and self or java_outer_self)\copy(imageArray, index, image, image3)
          return
        java_overload(o, 'onSuccess', 1, nil, 'ClassOrInterfaceType:Any')
        o.onFailure = (e) =>
          logUtil = LogUtil.getInstance()
          logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(java_outer_self.commonStrings_pImageModifierUtil.EXCEPTION_LABEL)\append(java_outer_self.resourceCallbackStrings_pImageModifierUtil.ERROR)\append(image\getName())), self, java_outer_self.resourceCallbackStrings_pImageModifierUtil.HANDLE_IMAGE)
          return
        jm_fn_4 = (java_a1) ->
          return true and (java_a1 == nil or java_is(java_a1, 'Throwable'))
        java_overload(o, 'onFailure', 1, jm_fn_4, 'ClassOrInterfaceType:Throwable')
        return o
      callback = (jm_fn_3)()
      image3\addCallback(callback)
  else
    self.logUtil\putF(self.resourceCallbackStrings_pImageModifierUtil.NULL + image\isMutable(), self, self.resourceCallbackStrings_pImageModifierUtil.HANDLE_IMAGE)
  return
ImageModifierUtil.copy = (imageArray, index, image, image3) =>
  jm_fn_5 = ->
    image2 = Image.createImageWH(image3\width(), image3\height())
    graphics = image2\getGraphics()
    graphics\drawImage(image, 0, 0, Anchor.TOP_LEFT)
    imageArray[index + 1] = image2
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\putF(self.commonStrings_pImageModifierUtil.EXCEPTION_LABEL + self.resourceCallbackStrings_pImageModifierUtil.DONE, self, self.resourceCallbackStrings_pImageModifierUtil.HANDLE_IMAGE)
  if not try_ok
    error(try_error, 0)
  return
ImageModifierUtil.reset = =>
  size = (self.alphaArray_pImageModifierUtil.n or (#self.alphaArray_pImageModifierUtil))
  for index = 0, size - 1
    self.alphaArray_pImageModifierUtil[index + 1] = true
  return
return ImageModifierUtil

