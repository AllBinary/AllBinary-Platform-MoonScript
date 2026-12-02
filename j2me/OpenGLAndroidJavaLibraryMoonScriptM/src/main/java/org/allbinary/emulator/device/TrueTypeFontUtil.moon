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
File = java_lazy('java.io.File')
FileOutputStream = java_lazy('java.io.FileOutputStream')
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
Image = java_lazy('javax.microedition.lcdui.Image')
Bitmap = java_lazy('android.graphics.Bitmap')
Canvas = java_lazy('android.graphics.Canvas')
Paint = java_lazy('android.graphics.Paint')
Rect = java_lazy('android.graphics.Rect')
Typeface = java_lazy('android.graphics.Typeface')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
PreResourceImageUtil = java_lazy('org.allbinary.image.PreResourceImageUtil')
OpenGLESImage = java_lazy('org.allbinary.image.opengles.OpenGLESImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AndroidImageInterface = java_lazy('org.microemu.android.device.AndroidImageInterface')
AndroidImmutableImage = java_lazy('org.microemu.android.device.AndroidImmutableImage')
TrueTypeFontUtilBase = require('org.allbinary.emulator.device.TrueTypeFontUtilBase')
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
  self.logUtil = LogUtil.getInstance()
  self.preResourceImageUtil = PreResourceImageUtil.getInstance()
  self.realFontSize = 18
  self.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE
  return
TrueTypeFontUtil.getInstance = ->
  return TrueTypeFontUtil.instance_f
TrueTypeFontUtil._jinit = (self) ->
  java_super_init(TrueTypeFontUtilBase, self, 1)
  TrueTypeFontUtil._init_fields(self)
  return self
TrueTypeFontUtil.new = (...) ->
  self = setmetatable({}, TrueTypeFontUtil)
  TrueTypeFontUtil._jinit(self, ...)
  return self
TrueTypeFontUtil.saveFontAtlasAsFile = =>
  jm_fn_3 = ->
    commonStrings = CommonStrings.getInstance()
    file = ResourceUtil.getInstance()\getContext()\getFilesDir()
    path = file\getAbsolutePath() + CanvasStrings.getInstance().FONT_ATLAS
    self.logUtil\putF(path, self, commonStrings.CONSTRUCTOR)
    fos = FileOutputStream.new(path)
    bitmap = (self.fontImage.openGLBitmap\getImage())\getBitmap()
    bitmap\compress(Bitmap.CompressFormat.PNG, 100, fos)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, self, commonStrings.EXCEPTION, e)
  return
java_overload(TrueTypeFontUtil, 'saveFontAtlasAsFile', 0)
TrueTypeFontUtil.getFontBitmapGL = (gl, filename, cellSize, basicColor) =>
  if rawequal(self.fontImage, OpenGLESImage.NULL_OPENGL_IMAGE)
    cellsPerRow2 = self.CELLS_PER_ROW * 2
    cellsPerRow3 = self.CELLS_PER_ROW * 3
    cellsPerRow4 = self.CELLS_PER_ROW * 4
    cellsPerRow5 = self.CELLS_PER_ROW * 5
    cellsPerRow6 = self.CELLS_PER_ROW * 6
    cellsPerRow7 = self.CELLS_PER_ROW * 7
    typeface = Typeface.DEFAULT
    textureSize = self\getAsTextureSize(self.CELLS_PER_ROW * cellSize)
    bitmap = Bitmap.createBitmap(textureSize, textureSize, Bitmap.Config.ARGB_8888)
    canvas = Canvas.new(bitmap)
    paint = Paint.new()
    paint\setTypeface(typeface)
    paint\setTextSize((self.realFontSize + 0.0))
    paint\setAlpha(java_int(basicColor.alpha))
    paint\setColor(require('allbinary_java').number_value(basicColor, 'intValue'))
    biggestHeight = 0
    bounds = Rect.new()
    x = 0
    y = 0
    for index = 0, self.size_f - 1
      self.characterArray[1] = self.pattern\charAt(index)
      paint\getTextBounds(self.characterArray, 0, 1, bounds)
      self._characterWidth[index + 1] = bounds.right
      if bounds.bottom - bounds.top > biggestHeight
        biggestHeight = bounds.bottom - bounds.top
      x = (index % self.CELLS_PER_ROW) * cellSize
      x = x + ((((cellSize) // (1 << (1)))))
      x = x - ((((self._characterWidth[index + 1]) // (1 << (1)))))
      y = 0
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
      canvas\drawText(self.characterArray, 0, 1, (x + 0.0) - 3.0, (y + 0.0) - 6.0, paint)
    canvas\save()
    image = AndroidImmutableImage.create(bitmap)
    self.fontImage = self.preResourceImageUtil\encapsulate(image)
    return self.fontImage
  else
    return self.fontImage
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number' and (java_a4 == nil or java_is(java_a4, 'BasicColor'))
  java_overload(TrueTypeFontUtil, 'getFontBitmapGL', 4, jm_fn_4)
TrueTypeFontUtil.getFontWidths = (filename, fontSize) =>
  typeface = Typeface.DEFAULT
  paint = Paint.new()
  paint\setTypeface(typeface)
  paint\setTextSize((fontSize + 0.0))
  paint\setARGB(255, 255, 255, 255)
  bounds = Rect.new()
  for index = 0, self.size_f - 1
    self.characterArray[1] = self.pattern\charAt(index)
    paint\getTextBounds(self.characterArray, 0, 1, bounds)
    if index < self.lastCapIndex
      if rawequal(self.characterArray[1], '1')
        self._characterWidth[index + 1] = bounds.right + 3
      elseif rawequal(self.characterArray[1], 'J') or rawequal(self.characterArray[1], 'V') or rawequal(self.characterArray[1], '2') or rawequal(self.characterArray[1], '9') or rawequal(self.characterArray[1], 'I') or rawequal(self.characterArray[1], 'N') or rawequal(self.characterArray[1], 'U')
        self._characterWidth[index + 1] = bounds.right + 1
      elseif rawequal(self.characterArray[1], '4') or rawequal(self.characterArray[1], 'C') or rawequal(self.characterArray[1], 'E') or rawequal(self.characterArray[1], 'O')
        self._characterWidth[index + 1] = bounds.right - 2
      elseif rawequal(self.characterArray[1], 'B') or rawequal(self.characterArray[1], 'D') or rawequal(self.characterArray[1], 'G') or rawequal(self.characterArray[1], 'H') or rawequal(self.characterArray[1], 'T') or rawequal(self.characterArray[1], 'W')
        self._characterWidth[index + 1] = bounds.right - 3
      elseif rawequal(self.characterArray[1], 'A') or rawequal(self.characterArray[1], 'Q') or rawequal(self.characterArray[1], 'R')
        self._characterWidth[index + 1] = bounds.right - 5
      elseif rawequal(self.characterArray[1], 'M')
        self._characterWidth[index + 1] = bounds.right - 6
      elseif rawequal(self.characterArray[1], 'm')
        self._characterWidth[index + 1] = bounds.right - 8
      else
        self._characterWidth[index + 1] = bounds.right
    else
      if rawequal(self.characterArray[1], ' ')
        self._characterWidth[index + 1] = bounds.right + 10
      elseif rawequal(self.characterArray[1], 'l') or rawequal(self.characterArray[1], 'i') or rawequal(self.characterArray[1], 'j') or rawequal(self.characterArray[1], '.') or rawequal(self.characterArray[1], '!') or rawequal(self.characterArray[1], '|')
        self._characterWidth[index + 1] = bounds.right + 6
      elseif rawequal(self.characterArray[1], 'f') or rawequal(self.characterArray[1], 't') or rawequal(self.characterArray[1], 'u') or rawequal(self.characterArray[1], 'v')
        self._characterWidth[index + 1] = bounds.right + 1
      elseif rawequal(self.characterArray[1], 'r')
        self._characterWidth[index + 1] = bounds.right + 2
      elseif rawequal(self.characterArray[1], 'a') or rawequal(self.characterArray[1], 'b') or rawequal(self.characterArray[1], 'g') or rawequal(self.characterArray[1], 'u')
        self._characterWidth[index + 1] = bounds.right - 1
      elseif rawequal(self.characterArray[1], 'o') or rawequal(self.characterArray[1], 'e')
        self._characterWidth[index + 1] = bounds.right - 2
      elseif rawequal(self.characterArray[1], 'm')
        self._characterWidth[index + 1] = bounds.right - 7
      else
        self._characterWidth[index + 1] = bounds.right
  self._characterWidth[1] = (((fontSize) // (1 << (1)))) - 2
  return self._characterWidth
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number'
  java_overload(TrueTypeFontUtil, 'getFontWidths', 2, jm_fn_5)
TrueTypeFontUtil.instance_f = TrueTypeFontUtil.new()
return TrueTypeFontUtil

