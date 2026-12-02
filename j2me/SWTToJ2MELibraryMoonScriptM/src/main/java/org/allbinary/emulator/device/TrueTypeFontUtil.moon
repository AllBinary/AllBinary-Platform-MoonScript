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
-- package org.allbinary.emulator.device
TrueTypeFontUtil = {}
package.loaded['org.allbinary.emulator.device.TrueTypeFontUtil'] = TrueTypeFontUtil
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
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Image = java_lazy('javax.microedition.lcdui.Image')
SWT = java_lazy('org.eclipse.swt.SWT')
ImageData = java_lazy('org.eclipse.swt.graphics.ImageData')
ImageLoader = java_lazy('org.eclipse.swt.graphics.ImageLoader')
PaletteData = java_lazy('org.eclipse.swt.graphics.PaletteData')
AvianUtil = java_lazy('org.allbinary.AvianUtil')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
OpenGLCapabilities = java_lazy('org.allbinary.graphics.opengles.OpenGLCapabilities')
PreResourceImageUtil = java_lazy('org.allbinary.image.PreResourceImageUtil')
OpenGLESImage = java_lazy('org.allbinary.image.opengles.OpenGLESImage')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TrueTypeFontUtilBase = require('org.allbinary.emulator.device.TrueTypeFontUtilBase')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
TrueTypeFontUtil.__index = TrueTypeFontUtil
TrueTypeFontUtil.className = 'TrueTypeFontUtil'
TrueTypeFontUtil.javaClassName = 'org.allbinary.emulator.device.TrueTypeFontUtil'
setmetatable(TrueTypeFontUtil, {__index: TrueTypeFontUtilBase})
TrueTypeFontUtil._init_fields = =>
  self.preResourceImageUtil = PreResourceImageUtil.getInstance()
  if self.widthFloatArray == nil
    self.widthFloatArray = nil
  self.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE
  if self.widthScale == nil
    self.widthScale = 0.0
  return
TrueTypeFontUtil.getInstance = ->
  return TrueTypeFontUtil.instance_f
TrueTypeFontUtil._jinit = (self) ->
  java_super_init(TrueTypeFontUtilBase, self, 2)
  TrueTypeFontUtil._init_fields(self)
  if AvianUtil.isAvian()
    self.widthFloatArray = {jt: 'F', 1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0}
  else
    self.widthFloatArray = {jt: 'F', 1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0}
  jm_fn_4 = ->
    if (rawequal(self.scale, 2))
      return 1.2
    else
      return 1.0
    return
  self.widthScale = (jm_fn_4)()
  return self
TrueTypeFontUtil.new = (...) ->
  self = setmetatable({}, TrueTypeFontUtil)
  TrueTypeFontUtil._jinit(self, ...)
  return self
TrueTypeFontUtil.getFontBitmapGL = (gl, filename, cellSize, basicColor) =>
  jm_fn_5 = ->
    if rawequal(self.fontImage, OpenGLESImage.NULL_OPENGL_IMAGE)
      canvasStrings = CanvasStrings.getInstance()
      openGLCapabilities = OpenGLCapabilities.getInstance()
      if openGLCapabilities\isTextureSizeValid(1024) and rawequal(self.scale, 2)
        FONT_ATLAS_1024 = '/font_1024.png'
        image = Image.createImageFromInputStream(ResourceUtil.getInstance()\getResourceAsStream(FONT_ATLAS_1024))
        image\setName(canvasStrings.FONT_ATLAS)
        self.fontImage = self.preResourceImageUtil\encapsulate(image)
      elseif openGLCapabilities\isTextureSizeValid(512)
        FONT_ATLAS_512 = '/font_512.png'
        image = Image.createImageFromInputStream(ResourceUtil.getInstance()\getResourceAsStream(FONT_ATLAS_512))
        image\setName(canvasStrings.FONT_ATLAS)
        self.fontImage = self.preResourceImageUtil\encapsulate(image)
      else
        FONT_ATLAS_512 = '/font_512.png'
        image = Image.createImageFromInputStream(ResourceUtil.getInstance()\getResourceAsStream(FONT_ATLAS_512))
        image\setName(canvasStrings.FONT_ATLAS)
        self.fontImage = self.preResourceImageUtil\encapsulate(image)
      do
        return '__jreturn', self.fontImage
    else
      do
        return '__jreturn', self.fontImage
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, self, commonStrings.EXCEPTION, e)
    error(require('java.lang.RuntimeException').new(), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number' and (java_a4 == nil or java_is(java_a4, 'BasicColor'))
  java_overload(TrueTypeFontUtil, 'getFontBitmapGL', 4, jm_fn_6)
TrueTypeFontUtil.saveFontAtlasAsFile = =>
  image = self\getFontBitmap(nil, self.cellSize, BasicColorFactory.getInstance().WHITE)
  imageLoader = ImageLoader.new()
  width = image\getWidth()
  height = image\getHeight()
  pixels = java_typed_array('I', java_new_array(0, width * height))
  image\getRGB(pixels, 0, width, 0, 0, width, height)
  imageData = ImageData.new(width, height, 32, PaletteData.new(0xFF0000, 0xFF00, 0xFF))
  for index = 0, (pixels.n or (#pixels)) - 1
    pixels[index + 1] = pixels[index + 1] & (0xFFFFFF)
  for row = 0, height - 1
    imageData\setPixels(0, row, width, pixels, row * width)
  imageData.transparentPixel = imageData\getPixel(0, 0)
  imageLoader.data = {imageData}
  imageLoader\save(CommonSeps.getInstance().PERIOD + CanvasStrings.getInstance().FONT_ATLAS, SWT.IMAGE_PNG)
  return
java_overload(TrueTypeFontUtil, 'saveFontAtlasAsFile', 0)
TrueTypeFontUtil.getFontBitmap = (filename, cellSize, basicColor) =>
  cellsPerRow2 = self.CELLS_PER_ROW * 2
  cellsPerRow3 = self.CELLS_PER_ROW * 3
  cellsPerRow4 = self.CELLS_PER_ROW * 4
  cellsPerRow5 = self.CELLS_PER_ROW * 5
  cellsPerRow6 = self.CELLS_PER_ROW * 6
  cellsPerRow7 = self.CELLS_PER_ROW * 7
  image = Image.createImage(self.textureSize, self.textureSize)
  graphics = image\getGraphics()
  graphics\setColor(require('allbinary_java').number_value(basicColor, 'intValue'))
  biggestHeight = 0
  bounds = Rectangle.new(PointFactory.getInstance()\createXY(0, 0), cellSize, cellSize)
  x = 0
  y = 0
  for index = 0, self.size_f - 1
    self.characterArray[1] = self.pattern\charAt(index)
    self._characterWidth[index + 1] = bounds\getMaxX()
    if bounds\getMaxY() - bounds\getPoint()\getX() > biggestHeight
      biggestHeight = bounds\getMaxY() - bounds\getPoint()\getX()
    x = (index % self.CELLS_PER_ROW) * cellSize
    x = x + ((((cellSize) // (1 << (1)))))
    x = x - ((((self._characterWidth[index + 1]) // (1 << (1)))))
    y = -((cellSize) // (1 << (1)))
    if index >= self.CELLS_PER_ROW
      y = y + (cellSize)
    if index >= cellsPerRow2
      y = y + (cellSize)
    if index >= cellsPerRow3
      y = y + (cellSize)
    if index >= cellsPerRow4
      y = y + (cellSize)
    if index >= cellsPerRow5
      y = y + (cellSize)
    if index >= cellsPerRow6
      y = y + (cellSize)
    if index >= cellsPerRow7
      y = y + (cellSize)
    y = y + (cellSize)
    y = y - ((((cellSize) // (1 << (2)))))
    graphics\drawChar(self.characterArray[1], x, y, 0)
  return image
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'BasicColor'))
  java_overload(TrueTypeFontUtil, 'getFontBitmap', 3, jm_fn_7)
TrueTypeFontUtil.getFontWidths = (filename, fontSize) =>
  commonStrings = CommonStrings.getInstance()
  for index = 0, self.size_f - 1
    self.characterArray[1] = self.pattern\charAt(index)
    if rawequal(self.characterArray[1], ' ')
      self._characterWidth[index + 1] = (java_idiv(fontSize, 4))
    else
      shortPatternIndex = self.shortPattern\indexOf(self.characterArray[1])
      w = java_int((self.widthFloatArray[shortPatternIndex + 1] / 75.0)) + 19
      self._characterWidth[index + 1] = w
      if rawequal(self.characterArray[1], '.') or rawequal(self.characterArray[1], '1')
        self._characterWidth[index + 1] = self._characterWidth[index + 1] + (4)
      if self.characterArray[1] >= 'a' and self.characterArray[1] < 'k'
        self._characterWidth[index + 1] = self._characterWidth[index + 1] - (2)
      if self.characterArray[1] >= 'k' and self.characterArray[1] < 'v'
        self._characterWidth[index + 1] = self._characterWidth[index + 1] - (4)
      if self.characterArray[1] >= 'v' and self.characterArray[1] < 'z'
        self._characterWidth[index + 1] = self._characterWidth[index + 1] - (8)
      if rawequal(self.characterArray[1], 'D')
        self._characterWidth[index + 1] = self._characterWidth[index + 1] - (4)
      if self.characterArray[1] >= 'A' and self.characterArray[1] <= 'Z'
        self._characterWidth[index + 1] = self._characterWidth[index + 1] - (2)
    self._characterWidth[index + 1] = java_int((self._characterWidth[index + 1] * self.widthScale))
  return self._characterWidth
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number'
  java_overload(TrueTypeFontUtil, 'getFontWidths', 2, jm_fn_8)
TrueTypeFontUtil.instance_f = TrueTypeFontUtil.new()
return TrueTypeFontUtil

