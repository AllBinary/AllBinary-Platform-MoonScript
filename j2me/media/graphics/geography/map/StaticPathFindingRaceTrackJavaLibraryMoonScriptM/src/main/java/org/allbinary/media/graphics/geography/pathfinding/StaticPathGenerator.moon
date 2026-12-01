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
-- package org.allbinary.media.graphics.geography.pathfinding
StaticPathGenerator = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator'] = StaticPathGenerator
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
PathData = java_lazy('org.allbinary.media.graphics.geography.map.PathData')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
PathGeneratorInterface = require('org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface')
PathCacheFactory = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory')
PathFindingInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo')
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
StaticPathGenerator.__index = StaticPathGenerator
StaticPathGenerator.className = 'StaticPathGenerator'
StaticPathGenerator.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator'
StaticPathGenerator.java_implements = ' PathGeneratorInterface '
StaticPathGenerator.java_interfaces = ->
  return {PathGeneratorInterface}
StaticPathGenerator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  return
StaticPathGenerator._jinit = (self) ->
  StaticPathGenerator._init_fields(self)
  PreLogUtil.put('Using Static Path Finding', self, CommonStrings.getInstance().CONSTRUCTOR)
  return self
StaticPathGenerator.new = (...) ->
  self = setmetatable({}, StaticPathGenerator)
  StaticPathGenerator._jinit(self, ...)
  return self
StaticPathGenerator.init = (geographicMapInterface, totalPaths) =>
  return
StaticPathGenerator.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList = (geographicMapCellPositionFactory, pathList) =>
  list = BasicArrayListD.new()
  size = pathList\size()
  basicGeographicMapCellPosition = nil
  geographicMapCellPosition = nil
  for index = 0, size - 1
    basicGeographicMapCellPosition = pathList\get(index)
    geographicMapCellPosition = geographicMapCellPositionFactory\getAt(basicGeographicMapCellPosition\getColumn(), basicGeographicMapCellPosition\getRow())
    list\add(geographicMapCellPosition)
  return list
StaticPathGenerator.createList = (geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths) =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    pathCacheFactory = PathCacheFactory.getInstance()
    mapIdInteger = geographicMapInterface\getAllBinaryTiledLayer()\getDataId()
    list = pathCacheFactory\getOrCreate(mapIdInteger)
    if rawequal(list, self.basicArrayListUtil\getImmutableInstance())
      list = BasicArrayListD.new()
      smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
      geographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
      id = PathData.getInstance().OFFSET + require('allbinary_java').number_value(mapIdInteger, 'intValue')
      basicList = pathCacheFactory\getOrCreate(smallIntegerSingletonFactory\getAt(id))
      size = basicList\size()
      pathList = nil
      for index = 0, size - 1
        pathList = self\getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(geographicMapCellPositionFactory, basicList\get(index))
        list\add(pathList)
      pathCacheFactory\add(mapIdInteger, list)
      pathCacheFactory\remove(smallIntegerSingletonFactory\getAt(id))
    self.logUtil\putF(tostring(StringMaker.new()\append('Using Cached Path(s): ')\append(StringUtil.getInstance()\toString(list))), self, commonStrings.GET_INSTANCE)
    do
      return '__jreturn', list
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
    return BasicArrayListD.new()
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return StaticPathGenerator

