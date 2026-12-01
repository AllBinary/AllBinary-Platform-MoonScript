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
-- package org.allbinary.animation.vector
VectorCenterGenerator = {}
package.loaded['org.allbinary.animation.vector.VectorCenterGenerator'] = VectorCenterGenerator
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
HashMap = java_lazy('java.util.HashMap')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
GraphicItemInterface = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface')
LinesGraphicItem = java_lazy('org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem')
Points = java_lazy('org.allbinary.graphics.j2me.workarea.tools.Points')
BasicGraphicsPipeline = java_lazy('org.allbinary.graphics.pipeline.BasicGraphicsPipeline')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
VectorCenterGenerator.__index = VectorCenterGenerator
VectorCenterGenerator.className = 'VectorCenterGenerator'
VectorCenterGenerator.javaClassName = 'org.allbinary.animation.vector.VectorCenterGenerator'
VectorCenterGenerator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.minX = require('java.lang.Integer').MAX_VALUE
  self.minY = require('java.lang.Integer').MAX_VALUE
  self.maxX = require('java.lang.Integer').MIN_VALUE
  self.maxY = require('java.lang.Integer').MIN_VALUE
  self.dx = 0
  self.dy = 0
  if self.width == nil
    self.width = 0
  if self.height == nil
    self.height = 0
  return
VectorCenterGenerator._jinit = (self) ->
  VectorCenterGenerator._init_fields(self)
  return self
VectorCenterGenerator.new = (...) ->
  self = setmetatable({}, VectorCenterGenerator)
  VectorCenterGenerator._jinit(self, ...)
  return self
VectorCenterGenerator.calculate = (hashMap) =>
  graphicItemArray = hashMap\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = hashMap\get(graphicItemArray[index + 1])
    if rawequal(item\getName(), LinesGraphicItem.getStaticName())
      self\getInstance(item\getPointsInterface()\getPoints())
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('minX: ') .. require('allbinary_java').to_string(self.minX)) .. require('allbinary_java').to_string(' minY: ')) .. require('allbinary_java').to_string(self.minY)) .. require('allbinary_java').to_string(' maxX: ')) .. require('allbinary_java').to_string(self.maxX)) .. require('allbinary_java').to_string(' maxY: ')) .. require('allbinary_java').to_string(self.maxY), self, self.commonStrings.GET_INSTANCE)
  self\setWidth(self.maxX - self.minX)
  self\setHeight(self.maxY - self.minY)
  max = self\getWidth()
  if self\getHeight() > max
    max = self\getHeight()
  middle = java_idiv(max, 2)
  commonLabels = CommonLabels.getInstance()
  s = tostring(StringMaker.new()\append(commonLabels.WIDTH_LABEL)\appendint(self\getWidth())\append(commonLabels.HEIGHT_LABEL)\appendint(self\getHeight())\append(' max: ')\appendint(max)\append(' middle: ')\appendint(middle))
  self.logUtil\putF(s, self, self.commonStrings.GET_INSTANCE)
  currentMiddleX = self.minX + java_idiv(self\getWidth(), 2)
  currentMiddleY = self.minY + java_idiv(self\getHeight(), 2)
  self.dx = middle - currentMiddleX
  self.dy = middle - currentMiddleY
  return
VectorCenterGenerator.transform = (hashMap) =>
  self\calculate(hashMap)
  self.logUtil\putF(tostring(StringMaker.new()\append(' dx: ')\appendint(self.dx)\append(' dy: ')\appendint(self.dy)), self, self.commonStrings.GET_INSTANCE)
  graphicItemArray = hashMap\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = hashMap\get(graphicItemArray[index + 1])
    list = VectorCenterGenerator.translate(item\getPointsInterface()\getPoints(), self.dx, self.dy)
    newPoints = Points.new()
    newPoints\addPoints(list)
    item\setPointsInterface(newPoints)
  return
VectorCenterGenerator.getInstance = (pointVector) =>
  jm_fn_3 = ->
    size = pointVector\size()
    for index = 0, size - 1
      point = pointVector\get(index)
      if point\getX() < self.minX
        self.minX = point\getX()
      if point\getX() > self.maxX
        self.maxX = point\getX()
      if point\getY() < self.minY
        self.minY = point\getY()
      if point\getY() > self.maxY
        self.maxY = point\getY()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_INSTANCE, e)
    error(e, 0)
  return
VectorCenterGenerator.translate = (list, x, y) ->
  graphicsPipe = BasicGraphicsPipeline.new(list)
  graphicsPipe\createMatrix()
  graphicsPipe\translate(x, y)
  return graphicsPipe\getMatrix()
VectorCenterGenerator.getWidth = =>
  return self.width
VectorCenterGenerator.setWidth = (width) =>
  self.width = width
  return
VectorCenterGenerator.getHeight = =>
  return self.height
VectorCenterGenerator.setHeight = (height) =>
  self.height = height
  return
return VectorCenterGenerator

