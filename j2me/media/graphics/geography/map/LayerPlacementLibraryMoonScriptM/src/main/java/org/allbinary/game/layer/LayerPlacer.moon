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
-- package org.allbinary.game.layer
LayerPlacer = {}
package.loaded['org.allbinary.game.layer.LayerPlacer'] = LayerPlacer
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
Enumeration = java_lazy('java.util.Enumeration')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
LayerInterfaceFactory = java_lazy('org.allbinary.layer.LayerInterfaceFactory')
LayerInterfaceVisitor = java_lazy('org.allbinary.layer.LayerInterfaceVisitor')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
EnumerationUtil = java_lazy('org.allbinary.util.EnumerationUtil')
LayerPlacementInterface = java_lazy('org.allbinary.game.layer.LayerPlacementInterface')
LayerPlacementType = java_lazy('org.allbinary.game.layer.LayerPlacementType')
LayerPlacementTypeFactory = java_lazy('org.allbinary.game.layer.LayerPlacementTypeFactory')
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
LayerPlacer.__index = LayerPlacer
LayerPlacer.className = 'LayerPlacer'
LayerPlacer.javaClassName = 'org.allbinary.game.layer.LayerPlacer'
LayerPlacer._init_fields = =>
  self.enumerationUtil_pLayerPlacer = EnumerationUtil.getInstance()
  if self.layerInterfaceVisitor == nil
    self.layerInterfaceVisitor = nil
  if self.dimension_pLayerPlacer == nil
    self.dimension_pLayerPlacer = nil
  return
LayerPlacer._jinit = (self, layerInterfaceVisitor, dimension) ->
  LayerPlacer._init_fields(self)
  self.layerInterfaceVisitor = layerInterfaceVisitor
  self.dimension_pLayerPlacer = dimension
  return self
LayerPlacer.new = (...) ->
  self = setmetatable({}, LayerPlacer)
  LayerPlacer._jinit(self, ...)
  return self
LayerPlacer.processList = (list) =>
  size = list\size()
  layerPlacementInterface = nil
  for index = 0, size - 1
    layerPlacementInterface = list.objectArray[index + 1]
    self\process(layerPlacementInterface)
  return
LayerPlacer.process = (layerPlacementInterface) =>
  relativePoint = self\getPoint(layerPlacementInterface)
  layerInterfaceFactory = LayerInterfaceFactory.getInstance()
  hashtable = layerPlacementInterface\getInstance()
  enumeration = hashtable\keys()
  point = nil
  layerHashtable = nil
  x = 0
  y = 0
  z = 0
  layerInterface = nil
  while self.enumerationUtil_pLayerPlacer\hasMoreElements(enumeration)
    point = self.enumerationUtil_pLayerPlacer\nextElement(enumeration)
    layerHashtable = hashtable\get(point)
    x = (((point\getX() + relativePoint\getX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    y = (((point\getY() + relativePoint\getY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    z = (((point\getZ() + relativePoint\getZ()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    layerInterface = layerInterfaceFactory\getNexInstance(layerHashtable, x, y, z)
    self.layerInterfaceVisitor\visit(layerInterface)
  return
LayerPlacer.getPoint = (layerPlacementInterface) =>
  pointFactory = PointFactory.getInstance()
  layerPlacementType = layerPlacementInterface\getLayerType()
  if rawequal(layerPlacementType, LayerPlacementTypeFactory.getInstance().MAP)
    width = layerPlacementInterface\getWidth()
    height = layerPlacementInterface\getHeight()
    x = (java_idiv(((((self.dimension_pLayerPlacer\getX() - width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2))
    y = (java_idiv(((((self.dimension_pLayerPlacer\getY() - height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2))
    return pointFactory\createXY(x, y)
  elseif rawequal(layerPlacementType, LayerPlacementTypeFactory.getInstance().UP)
    width = layerPlacementInterface\getWidth()
    height = layerPlacementInterface\getHeight()
    x = (java_idiv(((((self.dimension_pLayerPlacer\getX() - width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2))
    y = (((-(height)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    return pointFactory\createXY(x, y)
  else
    error(require('java.lang.Exception').new('PlacementType Not Recognized'), 0)
  return
return LayerPlacer

