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
-- package org.allbinary.graphics.pipeline
BasicGraphicsPipeline = {}
package.loaded['org.allbinary.graphics.pipeline.BasicGraphicsPipeline'] = BasicGraphicsPipeline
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Angle = java_lazy('org.allbinary.math.Angle')
NoDecimalTrigTable = java_lazy('org.allbinary.math.NoDecimalTrigTable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
BasicGraphicsPipeline.__index = BasicGraphicsPipeline
BasicGraphicsPipeline.className = 'BasicGraphicsPipeline'
BasicGraphicsPipeline.javaClassName = 'org.allbinary.graphics.pipeline.BasicGraphicsPipeline'
BasicGraphicsPipeline._init_fields = =>
  if self.pointBasicArrayList == nil
    self.pointBasicArrayList = nil
  self.noDecimalTrigTable_pBasicGraphicsPipeline = NoDecimalTrigTable.getInstance()
  return
BasicGraphicsPipeline._jinit = (self, points) ->
  BasicGraphicsPipeline._init_fields(self)
  self.pointBasicArrayList = points
  return self
BasicGraphicsPipeline.new = (...) ->
  self = setmetatable({}, BasicGraphicsPipeline)
  BasicGraphicsPipeline._jinit(self, ...)
  return self
BasicGraphicsPipeline.setInitMatrix = (points) =>
  self.pointBasicArrayList = points
  return
BasicGraphicsPipeline.createMatrix = =>
  return
BasicGraphicsPipeline.translate = (x, y) =>
  newBasicArrayList = BasicArrayListD.new()
  size = self.pointBasicArrayList\size()
  pointFactory = PointFactory.getInstance()
  secondPoint = nil
  for index = 0, size - 1
    secondPoint = self.pointBasicArrayList.objectArray[index + 1]
    if not rawequal(secondPoint\getX(), 1000)
      newBasicArrayList\add(pointFactory\createXY((((secondPoint\getX() + x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((secondPoint\getY() + y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    else
      newBasicArrayList\add(secondPoint)
  self.pointBasicArrayList = newBasicArrayList
  return
BasicGraphicsPipeline.rotateToAngle = (angle) =>
  self\rotate(angle\getValue())
  return
BasicGraphicsPipeline.rotate = (angle) =>
  newBasicArrayList = BasicArrayListD.new()
  secondPoint = nil
  y = 0
  secondX = 0
  secondY = 0
  point = nil
  pointFactory = PointFactory.getInstance()
  size = self.pointBasicArrayList\size()
  sin = 0
  cos = 0
  for index = 0, size - 1
    secondPoint = self.pointBasicArrayList.objectArray[index + 1]
    if not rawequal(secondPoint\getX(), 1000)
      sin = self.noDecimalTrigTable_pBasicGraphicsPipeline\sin(angle)
      cos = self.noDecimalTrigTable_pBasicGraphicsPipeline\cos(angle)
      y = secondPoint\getY() * sin
      secondX = (secondPoint\getX() * cos) - y
      secondY = (secondPoint\getX() * sin) + (secondPoint\getY() * cos)
      point = pointFactory\createXY(java_idiv((((secondX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 10000), java_idiv((((secondY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 10000))
      newBasicArrayList\add(point)
    else
      newBasicArrayList\add(secondPoint)
  self.pointBasicArrayList = newBasicArrayList
  return
BasicGraphicsPipeline.mirror = (width) =>
  pointFactory = PointFactory.getInstance()
  halfWidth = (((width) // (1 << ((1) & 31))))
  newBasicArrayList = BasicArrayListD.new()
  secondPoint = nil
  newX = 0
  point = nil
  size = self.pointBasicArrayList\size()
  for index = 0, size - 1
    secondPoint = self.pointBasicArrayList.objectArray[index + 1]
    if not rawequal(secondPoint\getX(), 1000)
      newX = 0
      if secondPoint\getX() > halfWidth
        newX = (((halfWidth - (secondPoint\getX() - halfWidth)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      else
        newX = (((halfWidth + (halfWidth - secondPoint\getX())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      point = pointFactory\createXY(newX, secondPoint\getY())
      newBasicArrayList\add(point)
    else
      newBasicArrayList\add(secondPoint)
  self.pointBasicArrayList = newBasicArrayList
  return
BasicGraphicsPipeline.getMatrix = =>
  return self.pointBasicArrayList
return BasicGraphicsPipeline

