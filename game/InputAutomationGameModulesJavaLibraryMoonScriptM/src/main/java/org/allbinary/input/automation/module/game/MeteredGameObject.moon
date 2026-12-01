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
-- package org.allbinary.input.automation.module.game
MeteredGameObject = {}
package.loaded['org.allbinary.input.automation.module.game.MeteredGameObject'] = MeteredGameObject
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
MeteredGameObjectInterface = require('org.allbinary.input.automation.module.game.MeteredGameObjectInterface')
GraphicsAnalysisUtil = java_lazy('org.allbinary.input.automation.module.game.GraphicsAnalysisUtil')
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
MeteredGameObject.__index = MeteredGameObject
MeteredGameObject.className = 'MeteredGameObject'
MeteredGameObject.javaClassName = 'org.allbinary.input.automation.module.game.MeteredGameObject'
MeteredGameObject.java_implements = ' MeteredGameObjectInterface '
MeteredGameObject.java_interfaces = ->
  return {MeteredGameObjectInterface}
MeteredGameObject._init_fields = =>
  if self.ratios == nil
    self.ratios = nil
  self.good = false
  self.dropping = false
  if self.minX == nil
    self.minX = nil
  if self.maxX == nil
    self.maxX = nil
  if self.y == nil
    self.y = nil
  if self.size_f == nil
    self.size_f = nil
  self.RATIOS_LABEL = 'Ratios: '
  self.IS_GOOD_LABEL = 'isGood: '
  self.IS_DROPPPING_LABEL = 'isDropping: '
  return
MeteredGameObject._jinit = (self, bufferedImage, minX, maxX, y) ->
  MeteredGameObject._init_fields(self)
  self\setRatios(java_new_array(nil, (bufferedImage.n or (#bufferedImage))))
  self\setMinX(minX)
  self\setMaxX(maxX)
  self\setY(y)
  self\setSize(maxX - minX)
  for index = 0, (bufferedImage.n or (#bufferedImage)) - 1
    nominator = GraphicsAnalysisUtil.getNominator(bufferedImage[index + 1], self\getMinX(), self\getMaxX(), self\getY())
    self\getRatios()[index + 1] = nominator / self\getSize()
  if (self\getRatios()[(bufferedImage.n or (#bufferedImage)) - 1 + 1] + 0.0) > 0.93
    self\setGood(true)
  else
    self\setGood(false)
  if (self\getRatios()[(bufferedImage.n or (#bufferedImage)) - 1 + 1] + 0.0) < (self\getRatios()[1] + 0.0)
    self\setDropping(true)
  else
    self\setDropping(false)
  return self
MeteredGameObject.new = (...) ->
  self = setmetatable({}, MeteredGameObject)
  MeteredGameObject._jinit(self, ...)
  return self
MeteredGameObject.isGood = =>
  return self.good
MeteredGameObject.setGood = (good) =>
  self.good = good
  return
MeteredGameObject.isDropping = =>
  return self.dropping
MeteredGameObject.setDropping = (dropping) =>
  self.dropping = dropping
  return
MeteredGameObject.getRatios = =>
  return self.ratios
MeteredGameObject.toString = =>
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(self.RATIOS_LABEL)
  for index = 0, (self\getRatios().n or (#self\getRatios())) - 1
    stringBuffer\append(tostring(self\getRatios()[index + 1]))
    if index < (self\getRatios().n or (#self\getRatios())) - 1
      stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(self.IS_GOOD_LABEL)
  stringBuffer\appendboolean(self\isGood())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(self.IS_DROPPPING_LABEL)
  stringBuffer\appendboolean(self\isDropping())
  return tostring(stringBuffer)
MeteredGameObject.__tostring = (self) ->
  return self\toString()
MeteredGameObject.setRatios = (ratios) =>
  self.ratios = ratios
  return
MeteredGameObject.getMinX = =>
  return self.minX
MeteredGameObject.setMinX = (minX) =>
  self.minX = minX
  return
MeteredGameObject.getMaxX = =>
  return self.maxX
MeteredGameObject.setMaxX = (maxX) =>
  self.maxX = maxX
  return
MeteredGameObject.getY = =>
  return self.y
MeteredGameObject.setY = (y) =>
  self.y = y
  return
MeteredGameObject.getSize = =>
  return self.size_f
MeteredGameObject.setSize = (size) =>
  self.size_f = size
  return
return MeteredGameObject

