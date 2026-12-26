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
ImageUtil.__index = ImageUtil
ImageUtil.className = 'ImageUtil'
ImageUtil.javaClassName = 'org.allbinary.media.image.ImageUtil'
ImageUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImageUtil = CommonStrings.getInstance()
  self.commonSeps_pImageUtil = CommonSeps.getInstance()
  self.IIOIMAGE_POOL_NAME_pImageUtil = 'IIOIMAGE_POOL_NAME'
  self.CREATE_BUFFERED_IMAGE_pImageUtil = 'createBufferedImage'
  return
ImageUtil.getInstance = ->
  return ImageUtil.instance_f
ImageUtil._jinit = (self) ->
  ImageUtil._init_fields(self)
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings_pImageUtil.START, self, self.commonStrings_pImageUtil.CONSTRUCTOR)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageUtil.EXCEPTION, self, self.commonStrings_pImageUtil.CONSTRUCTOR, e)
  if not try_ok
    error(try_error, 0)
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
    newWidth = (java_idiv((((imageData.width * percent) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 100))
    newHeight = (java_idiv((((imageData.height * percent) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 100))
    scaledBufferedImageArray[index + 1] = self\createBufferedImage5(bufferedImage, newWidth, newHeight, scale)
  return scaledBufferedImageArray
ImageUtil.createBufferedImage2 = (bufferedImageArray, percent, scale) =>
  percent = percent + 0.0
  size = (bufferedImageArray.n or (#bufferedImageArray))
  scaledBufferedImageArray = java_new_array(nil, size)
  bufferedImage = nil
  imageData = nil
  for index = 0, size - 1
    bufferedImage = bufferedImageArray[index + 1]
    imageData = bufferedImage\getImageData()
    newWidth = java_int(((imageData.width + 0.0) * percent))
    newHeight = java_int(((imageData.height + 0.0) * percent))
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
  width = (imageData.width + 0.0)
  height = (imageData.height + 0.0)
  d_newWidth = (newWidth + 0.0)
  d_newHeight = (newHeight + 0.0)
  widthRatio = d_newWidth / width
  heightRatio = d_newHeight / height
  ratioX = 1.0
  ratioY = 1.0
  if scale
    ratioX = widthRatio
    ratioY = heightRatio
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\appendfloat(width)\append(self.commonSeps_pImageUtil.FORWARD_SLASH)\appendfloat(height)\append(self.commonSeps_pImageUtil.COLON)\appendint(newWidth)\append(self.commonSeps_pImageUtil.FORWARD_SLASH)\appendint(newHeight)\append(self.commonSeps_pImageUtil.COLON)\appendfloat(widthRatio)\append(self.commonSeps_pImageUtil.FORWARD_SLASH)\appendfloat(heightRatio)), self, self.CREATE_BUFFERED_IMAGE_pImageUtil)
  dx = 0.0
  dy = 0.0
  if (not (scale)) and allowTranslate
    dx = ((newWidth + 0.0) - width) / 2.0
    dy = ((newHeight + 0.0) - height) / 2.0
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Translate dx: ')\appendfloat(dx)\append(' dy: ')\appendfloat(dy)), self, self.CREATE_BUFFERED_IMAGE_pImageUtil)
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
    java_overload(o, 'paintControl', 1, jm_fn_5, 'ClassOrInterfaceType:PaintEvent')
    return o
  imageCanvas\addPaintListener((jm_fn_4)())
  return imageCanvas
ImageUtil.toString = (bufferedImage) =>
  commonLabels = CommonLabels.getInstance()
  stringBuffer = StringMaker.new()
  imageData = bufferedImage\getImageData()
  stringBuffer\append(' org.eclipse.swt.graphics.Image: ')
  stringBuffer\append(commonLabels.WIDTH_LABEL)
  stringBuffer\appendint(imageData.width)
  stringBuffer\append(commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(imageData.height)
  stringBuffer\append(' Type: ')
  stringBuffer\appendint(imageData.type)
  return require('allbinary_java').to_string(stringBuffer)
ImageUtil.instance_f = ImageUtil.new()
return ImageUtil

