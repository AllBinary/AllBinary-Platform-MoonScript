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
LayerPlacer.__index = LayerPlacer
LayerPlacer.className = 'LayerPlacer'
LayerPlacer.javaClassName = 'org.allbinary.game.layer.LayerPlacer'
LayerPlacer._init_fields = =>
  self.enumerationUtil = EnumerationUtil.getInstance()
  if self.layerInterfaceVisitor == nil
    self.layerInterfaceVisitor = nil
  if self.dimension == nil
    self.dimension = nil
  return
LayerPlacer._jinit = (self, layerInterfaceVisitor, dimension) ->
  LayerPlacer._init_fields(self)
  self.layerInterfaceVisitor = layerInterfaceVisitor
  self.dimension = dimension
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
  while self.enumerationUtil\hasMoreElements(enumeration)
    point = self.enumerationUtil\nextElement(enumeration)
    layerHashtable = hashtable\get(point)
    x = point\getX() + relativePoint\getX()
    y = point\getY() + relativePoint\getY()
    z = point\getZ() + relativePoint\getZ()
    layerInterface = layerInterfaceFactory\getNexInstance(layerHashtable, x, y, z)
    self.layerInterfaceVisitor\visit(layerInterface)
  return
LayerPlacer.getPoint = (layerPlacementInterface) =>
  pointFactory = PointFactory.getInstance()
  layerPlacementType = layerPlacementInterface\getLayerType()
  if rawequal(layerPlacementType, LayerPlacementTypeFactory.getInstance().MAP)
    width = layerPlacementInterface\getWidth()
    height = layerPlacementInterface\getHeight()
    x = ((self.dimension\getX() - width) / 2)
    y = ((self.dimension\getY() - height) / 2)
    return pointFactory\createXY(x, y)
  elseif rawequal(layerPlacementType, LayerPlacementTypeFactory.getInstance().UP)
    width = layerPlacementInterface\getWidth()
    height = layerPlacementInterface\getHeight()
    x = ((self.dimension\getX() - width) / 2)
    y = -height
    return pointFactory\createXY(x, y)
  else
    error(require('java.lang.Exception').new('PlacementType Not Recognized'), 0)
  return
return LayerPlacer

