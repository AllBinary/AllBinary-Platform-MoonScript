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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Image = java_lazy('javax.microedition.lcdui.Image')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PlaynImage = java_lazy('org.microemu.device.playn.PlaynImage')
ResourceCallbackStrings = java_lazy('org.microemu.device.ResourceCallbackStrings')
Canvas = java_lazy('playn.core.Canvas')
CanvasImage = java_lazy('playn.core.CanvasImage')
Callback = java_lazy('playn.core.util.Callback')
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
ImageModifierUtil.__index = ImageModifierUtil
ImageModifierUtil.className = 'ImageModifierUtil'
ImageModifierUtil.javaClassName = 'org.allbinary.media.image.ImageModifierUtil'
ImageModifierUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.resourceCallbackStrings = ResourceCallbackStrings.getInstance()
  if self.alphaArray == nil
    self.alphaArray = nil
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
  if self.alphaArray[imageIndex + 1]
    self.alphaArray[imageIndex + 1] = false
    self\setAlpha2(originalImage, image, imageIndex, alpha)
  return
ImageModifierUtil.setAlpha2 = (originalImage, image, imageIndex, alpha) =>
  htmlImage = image
  canvasImage = htmlImage\getImage()
  originalPlaynImage = (originalImage)\getImage()
  canvas = canvasImage\canvas()
  canvas\clear()
  canvas\setAlpha(alpha)
  canvas\drawImage(originalPlaynImage, 0, 0)
  return
ImageModifierUtil.setAlpha3 = (image, alpha) =>
  alphaF = alpha
  alphaFloat = alphaF / 255.0
  htmlImage = image
  canvasImage = htmlImage\getImage()
  canvas = canvasImage\canvas()
  canvas\setAlpha(alphaFloat)
  return
ImageModifierUtil.getImageArray = (originalImageArray) =>
  size = (originalImageArray.n or (#originalImageArray))
  self.alphaArray = java_new_array(false, size)
  imageArray = java_new_array(nil, size)
  for index = 0, size - 1
    imageArray[index + 1] = originalImageArray[index + 1]
    self\handleImage(imageArray, index, originalImageArray[index + 1])
  return imageArray
ImageModifierUtil.handleImage = (imageArray, index, image) =>
  image3 = (image)\getImage()
  if not rawequal(image3, nil)
    if image3\isReady() or image3\width() + image3\height() <= 0 or rawequal(image\getName(), self.resourceCallbackStrings.FROM_DATA)
      self\copy(imageArray, index, image, image3)
    else
      jm_fn_3 = ->
        java_outer_self = self
        o = Callback.new and Callback.new() or setmetatable({}, {__index: Callback})
        o.onSuccess = (resource) =>
          logUtil = LogUtil.getInstance()
          logUtil\putF(require('allbinary_java').to_string(java_outer_self.resourceCallbackStrings.DONE) .. require('allbinary_java').to_string(image\getName()), self, java_outer_self.resourceCallbackStrings.HANDLE_IMAGE)
          (self.copy and self or java_outer_self)\copy(imageArray, index, image, image3)
          return
        java_overload(o, 'onSuccess', 1)
        o.onFailure = (e) =>
          logUtil = LogUtil.getInstance()
          logUtil\putF(tostring(StringMaker.new()\append(java_outer_self.commonStrings.EXCEPTION_LABEL)\append(java_outer_self.resourceCallbackStrings.ERROR)\append(image\getName())), self, java_outer_self.resourceCallbackStrings.HANDLE_IMAGE)
          return
        jm_fn_4 = (java_a1) ->
          return true and (java_a1 == nil or java_is(java_a1, 'Throwable'))
        java_overload(o, 'onFailure', 1, jm_fn_4)
        return o
      callback = (jm_fn_3)()
      image3\addCallback(callback)
  else
    self.logUtil\putF(self.resourceCallbackStrings.NULL + image\isMutable(), self, self.resourceCallbackStrings.HANDLE_IMAGE)
  return
ImageModifierUtil.copy = (imageArray, index, image, image3) =>
  jm_fn_5 = ->
    image2 = Image.createImage(image3\width(), image3\height())
    graphics = image2\getGraphics()
    graphics\drawImage(image, 0, 0, Anchor.TOP_LEFT)
    imageArray[index + 1] = image2
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF(self.commonStrings.EXCEPTION_LABEL + self.resourceCallbackStrings.DONE, self, self.resourceCallbackStrings.HANDLE_IMAGE)
  return
ImageModifierUtil.reset = =>
  size = (self.alphaArray.n or (#self.alphaArray))
  for index = 0, size - 1
    self.alphaArray[index + 1] = true
  return
return ImageModifierUtil

