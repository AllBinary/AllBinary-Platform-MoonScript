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
SpriteSplitterUtil.__index = SpriteSplitterUtil
SpriteSplitterUtil.className = 'SpriteSplitterUtil'
SpriteSplitterUtil.javaClassName = 'org.allbinary.media.image.SpriteSplitterUtil'
SpriteSplitterUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.ANIMATIONS_LABELS = {'Row Total:', 'Column Total:', 'Column Total:', 'Row Total:', 'Column Total:', 'Row Total:'}
  self.DIRECTIONAL_ANIMATIONS = 'Directional DLRU'
  self.HORIZONTAL_ANIMATIONS = 'Horizontal Animations'
  self.HORIZONTAL_SPRITE = 'Horizontal A=R=Y F=C=X'
  self.ROW_NAME = {'idle', 'walk', 'attack', 'defeat'}
  self._ROW = '_row'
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
    self.logUtil\putF(spriteType, self, self.commonStrings.RUN)
    if rawequal(spriteType, self.HORIZONTAL_SPRITE)
      cellHeight = bufferedImage\getHeight() / totalAnimations
      cellWidth = bufferedImage\getWidth() / totalFrames
      columns = totalFrames
      rows = totalAnimations
      generatedBufferedImageArray = java_new_array(nil, rows, columns)
      self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Processing Individual Cells columns: ') .. require('allbinary_java').to_string(columns)) .. require('allbinary_java').to_string(' rows: ')) .. require('allbinary_java').to_string(rows), self, self.commonStrings.RUN)
      self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Processing Individual Cells cellHeight: ') .. require('allbinary_java').to_string(cellHeight)) .. require('allbinary_java').to_string(' cellWidth: ')) .. require('allbinary_java').to_string(cellWidth), self, self.commonStrings.RUN)
      imageUtil = ImageUtil.getInstance()
      nameEnding = nil
      x = 0
      y = 0
      for index2 = 0, rows - 1
        y = cellHeight * index2
        for index3 = 0, columns - 1
          x = cellWidth * index3
          generatedBufferedImageArray[index2 + 1][index3 + 1] = bufferedImage\getSubimage(x + widthReduction, y + heightReduction, cellWidth - (widthReduction * 2), cellHeight - (heightReduction * 2))
          if (not rawequal(increaseWidth, 0)) or (not rawequal(increaseHeight, 0))
            generatedBufferedImageArray[index2 + 1][index3 + 1] = imageUtil\createBufferedImageAllowTranslate(generatedBufferedImageArray[index2 + 1][index3 + 1], cellWidth + increaseWidth, cellHeight + increaseHeight, false, true)
          nameEnding = tostring(StringMaker.new()\appendint(index2)\append(self.commonSeps.UNDERSCORE)\appendint(index3))
          visitor\visit(generatedBufferedImageArray[index2 + 1][index3 + 1], nameEnding, index)
      self.logUtil\putF('Processing Rows from Cells', self, self.commonStrings.RUN)
      imageUnifierProperties = ImageUnifierProperties.new()
      imageUnifierProperties\setRows(tostring(1))
      imageUnifierProperties\setColumns(tostring(columns))
      imageUnifierCell = ImageUnifierCell.new(tostring(cellWidth - (2 * widthReduction)), tostring(cellHeight - (2 * heightReduction)))
      imageUnifierProperties\setImageUnifierCell(imageUnifierCell)
      for index2 = 0, rows - 1
        y = cellHeight * index2
        tempBufferedImageArray = java_new_array(nil, columns)
        for index3 = 0, columns - 1
          tempBufferedImageArray[index3 + 1] = generatedBufferedImageArray[index2 + 1][index3 + 1]
          nameEnding = tostring(StringMaker.new()\appendint(index2)\append(self.commonSeps.UNDERSCORE)\appendint(1)\append(self._ROW))
        generatedBufferedImage = ImageUnifierUtil.getInstance()\getImage(tempBufferedImageArray, imageUnifierProperties)
        visitor\visit(generatedBufferedImage, nameEnding, index)
    elseif rawequal(spriteType, self.HORIZONTAL_ANIMATIONS)
      nil
    elseif rawequal(spriteType, self.DIRECTIONAL_ANIMATIONS)
      totalFrames2 = 4
      cellHeight = bufferedImage\getHeight() / totalFrames2
      cellWidth = bufferedImage\getWidth() / totalAnimations
      columns = totalAnimations
      rows = totalFrames2
      generatedBufferedImageArray = java_new_array(nil, rows, columns)
      self.logUtil\putF('Processing Individual Cells for each Direction', self, self.commonStrings.RUN)
      nameEnding = nil
      x = 0
      y = 0
      for index2 = 0, rows - 1
        y = cellHeight * index2
        for index3 = 0, columns - 1
          x = cellWidth * index3
          generatedBufferedImageArray[index2 + 1][index3 + 1] = bufferedImage\getSubimage(x + widthReduction, y + heightReduction, cellWidth - (widthReduction * 2), cellHeight - (heightReduction * 2))
          if (not rawequal(increaseWidth, 0)) or (not rawequal(increaseHeight, 0))
            generatedBufferedImageArray[index2 + 1][index3 + 1] = ImageUtil.getInstance()\createBufferedImageAllowTranslate(generatedBufferedImageArray[index2 + 1][index3 + 1], cellWidth + increaseWidth, cellHeight + increaseHeight, false, true)
          nameEnding = tostring(StringMaker.new()\append(self.commonStrings.DIRECTION_NAME[index2 + 1])\append(self.commonSeps.UNDERSCORE)\appendint(index3))
          visitor\visit(generatedBufferedImageArray[index2 + 1][index3 + 1], nameEnding, index)
      imageUnifierProperties = ImageUnifierProperties.new()
      imageUnifierProperties\setRows(tostring(1))
      imageUnifierProperties\setColumns(tostring(columns))
      imageUnifierCell = ImageUnifierCell.new(tostring(cellWidth - (2 * widthReduction)) + increaseWidth, tostring(cellHeight - (2 * heightReduction) + increaseHeight))
      imageUnifierProperties\setImageUnifierCell(imageUnifierCell)
      self.logUtil\putF('Processing Rows from Cells for each Direction', self, self.commonStrings.RUN)
      for index2 = 0, rows - 1
        y = cellHeight * index2
        tempBufferedImageArray = java_new_array(nil, columns)
        for index3 = 0, columns - 1
          tempBufferedImageArray[index3 + 1] = generatedBufferedImageArray[index2 + 1][index3 + 1]
          nameEnding = tostring(StringMaker.new()\append(self.commonStrings.DIRECTION_NAME[index2 + 1])\append(self.commonSeps.UNDERSCORE)\appendint(1)\append(self._ROW))
        generatedBufferedImage = ImageUnifierUtil.getInstance()\getImage(tempBufferedImageArray, imageUnifierProperties)
        visitor\visit(generatedBufferedImage, nameEnding, index)
  return
SpriteSplitterUtil.instance_f = SpriteSplitterUtil.new()
return SpriteSplitterUtil

