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
SpriteSplitterUtil = {}
package.loaded['org.allbinary.media.image.SpriteSplitterUtil'] = SpriteSplitterUtil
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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ImageProcessedVisitor = java_lazy('org.allbinary.media.image.ImageProcessedVisitor')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageUnifierCell = java_lazy('org.allbinary.media.image.ImageUnifierCell')
ImageUnifierProperties = java_lazy('org.allbinary.media.image.ImageUnifierProperties')
ImageUnifierUtil = java_lazy('org.allbinary.media.image.ImageUnifierUtil')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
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
SpriteSplitterUtil.__index = SpriteSplitterUtil
SpriteSplitterUtil.className = 'SpriteSplitterUtil'
SpriteSplitterUtil.javaClassName = 'org.allbinary.media.image.SpriteSplitterUtil'
SpriteSplitterUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonSeps_pSpriteSplitterUtil = CommonSeps.getInstance()
  self.commonStrings_pSpriteSplitterUtil = CommonStrings.getInstance()
  self.ANIMATIONS_LABELS = {'Row Total:', 'Column Total:', 'Column Total:', 'Row Total:', 'Column Total:', 'Row Total:'}
  self.DIRECTIONAL_ANIMATIONS = 'Directional DLRU'
  self.HORIZONTAL_ANIMATIONS = 'Horizontal Animations'
  self.HORIZONTAL_SPRITE = 'Horizontal A=R=Y F=C=X'
  self.ROW_NAME_pSpriteSplitterUtil = {'idle', 'walk', 'attack', 'defeat'}
  self._ROW_pSpriteSplitterUtil = '_row'
  return
SpriteSplitterUtil._jinit = (self) ->
  SpriteSplitterUtil._init_fields(self)
  return self
SpriteSplitterUtil.new = ->
  return SpriteSplitterUtil._jinit(setmetatable({}, SpriteSplitterUtil))
SpriteSplitterUtil.getInstance = ->
  return SpriteSplitterUtil.instance_f
SpriteSplitterUtil.process = (imageProcessorInput, totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, visitor) =>
  bufferedImage = nil
  generatedBufferedImageArray = nil
  bufferedImageArray = imageProcessorInput\getBufferedImageArray()
  for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
    bufferedImage = bufferedImageArray[index + 1]
    self.logUtil\putF(spriteType, self, self.commonStrings_pSpriteSplitterUtil.RUN)
    if rawequal(spriteType, self.HORIZONTAL_SPRITE)
      cellHeight = java_ldiv(bufferedImage\getHeight(), totalAnimations)
      cellWidth = java_ldiv(bufferedImage\getWidth(), totalFrames)
      columns = totalFrames
      rows = totalAnimations
      generatedBufferedImageArray = java_new_array(nil, rows, columns)
      self.logUtil\putF('Processing Individual Cells columns: ' .. require('allbinary_java').to_string(columns) .. ' rows: ' .. require('allbinary_java').to_string(rows), self, self.commonStrings_pSpriteSplitterUtil.RUN)
      self.logUtil\putF('Processing Individual Cells cellHeight: ' .. require('allbinary_java').to_string(cellHeight) .. ' cellWidth: ' .. require('allbinary_java').to_string(cellWidth), self, self.commonStrings_pSpriteSplitterUtil.RUN)
      imageUtil = ImageUtil.getInstance()
      nameEnding = nil
      x = 0
      y = 0
      for index2 = 0, rows - 1
        y = (((cellHeight * index2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        for index3 = 0, columns - 1
          x = (((cellWidth * index3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          generatedBufferedImageArray[index2 + 1][index3 + 1] = bufferedImage\getSubimage((((x + widthReduction) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + heightReduction) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((cellWidth - (widthReduction * 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((cellHeight - (heightReduction * 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
          if (not rawequal(increaseWidth, 0)) or (not rawequal(increaseHeight, 0))
            generatedBufferedImageArray[index2 + 1][index3 + 1] = imageUtil\createBufferedImageAllowTranslate(generatedBufferedImageArray[index2 + 1][index3 + 1], (((cellWidth + increaseWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((cellHeight + increaseHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), false, true)
          nameEnding = require('allbinary_java').to_string(StringMaker.new()\appendint(index2)\append(self.commonSeps_pSpriteSplitterUtil.UNDERSCORE)\appendint(index3))
          visitor\visit(generatedBufferedImageArray[index2 + 1][index3 + 1], nameEnding, index)
      self.logUtil\putF('Processing Rows from Cells', self, self.commonStrings_pSpriteSplitterUtil.RUN)
      imageUnifierProperties = ImageUnifierProperties.new()
      imageUnifierProperties\setRows(require('java.lang.Integer').valueOf(1))
      imageUnifierProperties\setColumns(require('java.lang.Integer').valueOf(columns))
      imageUnifierCell = ImageUnifierCell.new(require('java.lang.Integer').valueOf((((cellWidth - (2 * widthReduction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), require('java.lang.Integer').valueOf((((cellHeight - (2 * heightReduction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
      imageUnifierProperties\setImageUnifierCell(imageUnifierCell)
      for index2 = 0, rows - 1
        y = (((cellHeight * index2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        tempBufferedImageArray = java_new_array(nil, columns)
        for index3 = 0, columns - 1
          tempBufferedImageArray[index3 + 1] = generatedBufferedImageArray[index2 + 1][index3 + 1]
          nameEnding = require('allbinary_java').to_string(StringMaker.new()\appendint(index2)\append(self.commonSeps_pSpriteSplitterUtil.UNDERSCORE)\appendint(1)\append(self._ROW_pSpriteSplitterUtil))
        generatedBufferedImage = ImageUnifierUtil.getInstance()\getImage(tempBufferedImageArray, imageUnifierProperties)
        visitor\visit(generatedBufferedImage, nameEnding, index)
    elseif rawequal(spriteType, self.HORIZONTAL_ANIMATIONS)
      nil
    elseif rawequal(spriteType, self.DIRECTIONAL_ANIMATIONS)
      totalFrames2 = 4
      cellHeight = java_ldiv(bufferedImage\getHeight(), totalFrames2)
      cellWidth = java_ldiv(bufferedImage\getWidth(), totalAnimations)
      columns = totalAnimations
      rows = totalFrames2
      generatedBufferedImageArray = java_new_array(nil, rows, columns)
      self.logUtil\putF('Processing Individual Cells for each Direction', self, self.commonStrings_pSpriteSplitterUtil.RUN)
      nameEnding = nil
      x = 0
      y = 0
      for index2 = 0, rows - 1
        y = (((cellHeight * index2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        for index3 = 0, columns - 1
          x = (((cellWidth * index3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          generatedBufferedImageArray[index2 + 1][index3 + 1] = bufferedImage\getSubimage((((x + widthReduction) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + heightReduction) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((cellWidth - (widthReduction * 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((cellHeight - (heightReduction * 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
          if (not rawequal(increaseWidth, 0)) or (not rawequal(increaseHeight, 0))
            generatedBufferedImageArray[index2 + 1][index3 + 1] = ImageUtil.getInstance()\createBufferedImageAllowTranslate(generatedBufferedImageArray[index2 + 1][index3 + 1], (((cellWidth + increaseWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((cellHeight + increaseHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), false, true)
          nameEnding = require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings_pSpriteSplitterUtil.DIRECTION_NAME[index2 + 1])\append(self.commonSeps_pSpriteSplitterUtil.UNDERSCORE)\appendint(index3))
          visitor\visit(generatedBufferedImageArray[index2 + 1][index3 + 1], nameEnding, index)
      imageUnifierProperties = ImageUnifierProperties.new()
      imageUnifierProperties\setRows(require('java.lang.Integer').valueOf(1))
      imageUnifierProperties\setColumns(require('java.lang.Integer').valueOf(columns))
      imageUnifierCell = ImageUnifierCell.new(require('java.lang.Integer').valueOf((((cellWidth - (2 * widthReduction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + increaseWidth, require('java.lang.Integer').valueOf((((cellHeight - (2 * heightReduction) + increaseHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
      imageUnifierProperties\setImageUnifierCell(imageUnifierCell)
      self.logUtil\putF('Processing Rows from Cells for each Direction', self, self.commonStrings_pSpriteSplitterUtil.RUN)
      for index2 = 0, rows - 1
        y = (((cellHeight * index2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        tempBufferedImageArray = java_new_array(nil, columns)
        for index3 = 0, columns - 1
          tempBufferedImageArray[index3 + 1] = generatedBufferedImageArray[index2 + 1][index3 + 1]
          nameEnding = require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings_pSpriteSplitterUtil.DIRECTION_NAME[index2 + 1])\append(self.commonSeps_pSpriteSplitterUtil.UNDERSCORE)\appendint(1)\append(self._ROW_pSpriteSplitterUtil))
        generatedBufferedImage = ImageUnifierUtil.getInstance()\getImage(tempBufferedImageArray, imageUnifierProperties)
        visitor\visit(generatedBufferedImage, nameEnding, index)
  return
SpriteSplitterUtil.instance_f = SpriteSplitterUtil.new()
return SpriteSplitterUtil

