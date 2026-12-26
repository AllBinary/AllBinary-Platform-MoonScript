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
VectorCenterGenerator.__index = VectorCenterGenerator
VectorCenterGenerator.className = 'VectorCenterGenerator'
VectorCenterGenerator.javaClassName = 'org.allbinary.animation.vector.VectorCenterGenerator'
VectorCenterGenerator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pVectorCenterGenerator = CommonStrings.getInstance()
  self.minX = require('java.lang.Integer').MAX_VALUE
  self.minY = require('java.lang.Integer').MAX_VALUE
  self.maxX = require('java.lang.Integer').MIN_VALUE
  self.maxY = require('java.lang.Integer').MIN_VALUE
  self.dx_pVectorCenterGenerator = 0
  self.dy_pVectorCenterGenerator = 0
  if self.width_pVectorCenterGenerator == nil
    self.width_pVectorCenterGenerator = 0
  if self.height_pVectorCenterGenerator == nil
    self.height_pVectorCenterGenerator = 0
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
  self.logUtil\putF('minX: ' .. require('allbinary_java').to_string(self.minX) .. ' minY: ' .. require('allbinary_java').to_string(self.minY) .. ' maxX: ' .. require('allbinary_java').to_string(self.maxX) .. ' maxY: ' .. require('allbinary_java').to_string(self.maxY), self, self.commonStrings_pVectorCenterGenerator.GET_INSTANCE)
  self\setWidth((((self.maxX - self.minX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self\setHeight((((self.maxY - self.minY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  max = self\getWidth()
  if self\getHeight() > max
    max = self\getHeight()
  middle = java_idiv(max, 2)
  commonLabels = CommonLabels.getInstance()
  s = require('allbinary_java').to_string(StringMaker.new()\append(commonLabels.WIDTH_LABEL)\appendint(self\getWidth())\append(commonLabels.HEIGHT_LABEL)\appendint(self\getHeight())\append(' max: ')\appendint(max)\append(' middle: ')\appendint(middle))
  self.logUtil\putF(s, self, self.commonStrings_pVectorCenterGenerator.GET_INSTANCE)
  currentMiddleX = (((self.minX + java_idiv(self\getWidth(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  currentMiddleY = (((self.minY + java_idiv(self\getHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.dx_pVectorCenterGenerator = (((middle - currentMiddleX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.dy_pVectorCenterGenerator = (((middle - currentMiddleY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
VectorCenterGenerator.transform = (hashMap) =>
  self\calculate(hashMap)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(' dx: ')\appendint(self.dx_pVectorCenterGenerator)\append(' dy: ')\appendint(self.dy_pVectorCenterGenerator)), self, self.commonStrings_pVectorCenterGenerator.GET_INSTANCE)
  graphicItemArray = hashMap\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = hashMap\get(graphicItemArray[index + 1])
    list = VectorCenterGenerator.translate(item\getPointsInterface()\getPoints(), self.dx_pVectorCenterGenerator, self.dy_pVectorCenterGenerator)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pVectorCenterGenerator.EXCEPTION, self, self.commonStrings_pVectorCenterGenerator.GET_INSTANCE, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
VectorCenterGenerator.translate = (list, x, y) ->
  graphicsPipe = BasicGraphicsPipeline.new(list)
  graphicsPipe\createMatrix()
  graphicsPipe\translate(x, y)
  return graphicsPipe\getMatrix()
VectorCenterGenerator.getWidth = =>
  return self.width_pVectorCenterGenerator
VectorCenterGenerator.setWidth = (width) =>
  self.width_pVectorCenterGenerator = width
  return
VectorCenterGenerator.getHeight = =>
  return self.height_pVectorCenterGenerator
VectorCenterGenerator.setHeight = (height) =>
  self.height_pVectorCenterGenerator = height
  return
return VectorCenterGenerator

