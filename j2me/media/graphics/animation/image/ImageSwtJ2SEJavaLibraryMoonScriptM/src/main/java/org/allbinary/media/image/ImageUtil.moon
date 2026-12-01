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
-- package org.allbinary.media.image
ImageUtil = {}
package.loaded['org.allbinary.media.image.ImageUtil'] = ImageUtil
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
SWT = java_lazy('org.eclipse.swt.SWT')
Canvas = java_lazy('org.eclipse.swt.widgets.Canvas')
Composite = java_lazy('org.eclipse.swt.widgets.Composite')
GC = java_lazy('org.eclipse.swt.graphics.GC')
ImageData = java_lazy('org.eclipse.swt.graphics.ImageData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
PaintEvent = java_lazy('org.eclipse.swt.events.PaintEvent')
PaintListener = java_lazy('org.eclipse.swt.events.PaintListener')
Transform = java_lazy('org.eclipse.swt.graphics.Transform')
Display = java_lazy('org.eclipse.swt.widgets.Display')
BareMain = java_lazy('org.microemu.app.BareMain')
Image = java_lazy('org.eclipse.swt.graphics.Image')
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
ImageUtil.__index = ImageUtil
ImageUtil.className = 'ImageUtil'
ImageUtil.javaClassName = 'org.allbinary.media.image.ImageUtil'
ImageUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.IIOIMAGE_POOL_NAME = 'IIOIMAGE_POOL_NAME'
  self.CREATE_BUFFERED_IMAGE = 'createBufferedImage'
  return
ImageUtil.getInstance = ->
  return ImageUtil.instance_f
ImageUtil._jinit = (self) ->
  ImageUtil._init_fields(self)
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
  return self
ImageUtil.new = (...) ->
  self = setmetatable({}, ImageUtil)
  ImageUtil._jinit(self, ...)
  return self
ImageUtil.create = (width, height) =>
  display = BareMain.shell\getDisplay()
  return Image.new(display, width, height)
ImageUtil.createBufferedImage = (bufferedImageArray, percent, scale) =>
  size = (bufferedImageArray.n or (#bufferedImageArray))
  scaledBufferedImageArray = java_new_array(nil, size)
  bufferedImage = nil
  imageData = nil
  for index = 0, size - 1
    bufferedImage = bufferedImageArray[index + 1]
    imageData = bufferedImage\getImageData()
    newWidth = java_int((imageData.width * percent / 100))
    newHeight = java_int((imageData.height * percent / 100))
    scaledBufferedImageArray[index + 1] = self\createBufferedImage5(bufferedImage, newWidth, newHeight, scale)
  return scaledBufferedImageArray
ImageUtil.createBufferedImage2 = (bufferedImageArray, percent, scale) =>
  size = (bufferedImageArray.n or (#bufferedImageArray))
  scaledBufferedImageArray = java_new_array(nil, size)
  bufferedImage = nil
  imageData = nil
  for index = 0, size - 1
    bufferedImage = bufferedImageArray[index + 1]
    imageData = bufferedImage\getImageData()
    newWidth = java_int((imageData.width * percent))
    newHeight = java_int((imageData.height * percent))
    scaledBufferedImageArray[index + 1] = self\createBufferedImage5(bufferedImage, newWidth, newHeight, scale)
  return scaledBufferedImageArray
ImageUtil.createBufferedImage3 = (bufferedImageArray, width, height, scale) =>
  size = (bufferedImageArray.n or (#bufferedImageArray))
  scaledBufferedImageArray = java_new_array(nil, size)
  for index = 0, size - 1
    scaledBufferedImageArray[index + 1] = self\createBufferedImage5(bufferedImageArray[index + 1], width, height, scale)
  return scaledBufferedImageArray
ImageUtil.createBufferedImage4 = (bufferedImage, newWidth, newHeight) =>
  return self\createBufferedImage5(bufferedImage, newWidth, newHeight, true)
ImageUtil.createBufferedImage5 = (bufferedImage, newWidth, newHeight, scale) =>
  return self\createBufferedImage6(bufferedImage, newWidth, newHeight, scale, false)
ImageUtil.createBufferedImage6 = (bufferedImage, newWidth, newHeight, scale, allowTranslate) =>
  imageData = bufferedImage\getImageData()
  width = imageData.width
  height = imageData.height
  d_newWidth = (newWidth + 0.0)
  d_newHeight = (newHeight + 0.0)
  widthRatio = d_newWidth / width
  heightRatio = d_newHeight / height
  ratioX = 1.0
  ratioY = 1.0
  if scale
    ratioX = widthRatio
    ratioY = heightRatio
  self.logUtil\putF(tostring(StringMaker.new()\appendfloat(width)\append(self.commonSeps.FORWARD_SLASH)\appendfloat(height)\append(self.commonSeps.COLON)\appendint(newWidth)\append(self.commonSeps.FORWARD_SLASH)\appendint(newHeight)\append(self.commonSeps.COLON)\appendfloat(widthRatio)\append(self.commonSeps.FORWARD_SLASH)\appendfloat(heightRatio)), self, self.CREATE_BUFFERED_IMAGE)
  dx = 0.0
  dy = 0.0
  if (not (scale)) and allowTranslate
    dx = ((newWidth + 0.0) - width) / 2.0
    dy = ((newHeight + 0.0) - height) / 2.0
    self.logUtil\putF(tostring(StringMaker.new()\append('Translate dx: ')\appendfloat(dx)\append(' dy: ')\appendfloat(dy)), self, self.CREATE_BUFFERED_IMAGE)
  newBufferedImage = Image.new(BareMain.shell\getDisplay(), newWidth, newHeight)
  gc = GC.new(newBufferedImage)
  affineTransform = Transform.new(gc\getDevice())
  affineTransform\scale(ratioX, ratioY)
  affineTransform\translate(dx, dy)
  gc\setTransform(affineTransform)
  gc\setAntialias(SWT.ON)
  gc\setInterpolation(SWT.HIGH)
  gc\drawImage(bufferedImage, 0, 0, bufferedImage\getBounds().width, bufferedImage\getBounds().height, 0, 0, newWidth, newHeight)
  gc\dispose()
  return newBufferedImage
ImageUtil.drawTransformedImage = (image, parent, dx, dy, width, height) =>
  imageCanvas = Canvas.new(parent, SWT.NONE)
  jm_fn_4 = ->
    o = PaintListener.new and PaintListener.new() or setmetatable({}, {__index: PaintListener})
    o.paintControl = (event) =>
      gc = event.gc
      affineTransform = Transform.new(gc\getDevice())
      affineTransform\translate(dx, dy)
      gc\setAntialias(SWT.ON)
      gc\setInterpolation(SWT.HIGH)
      gc\drawImage(image, 0, 0, image\getBounds().width, image\getBounds().height, 0, 0, width, height)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'PaintEvent'))
    java_overload(o, 'paintControl', 1, jm_fn_5)
    return o
  imageCanvas\addPaintListener((jm_fn_4)())
  return imageCanvas
ImageUtil.toString = (bufferedImage) =>
  commonLabels = CommonLabels.getInstance()
  stringBuffer = StringMaker.new()
  imageData = bufferedImage\getImageData()
  stringBuffer\append(' org.eclipse.swt.graphics.Image: ')
  stringBuffer\append(commonLabels.WIDTH_LABEL)
  stringBuffer\appendint(java_int(imageData.width))
  stringBuffer\append(commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(java_int(imageData.height))
  stringBuffer\append(' Type: ')
  stringBuffer\appendint(java_int(imageData.type))
  return tostring(stringBuffer)
ImageUtil.instance_f = ImageUtil.new()
return ImageUtil

