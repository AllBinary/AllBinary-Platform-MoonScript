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
StaticPathGenerator.__index = StaticPathGenerator
StaticPathGenerator.className = 'StaticPathGenerator'
StaticPathGenerator.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator'
StaticPathGenerator.java_implements = ' PathGeneratorInterface '
StaticPathGenerator.java_interfaces = ->
  return {PathGeneratorInterface}
StaticPathGenerator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicArrayListUtil_pStaticPathGenerator = BasicArrayListUtil.getInstance()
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
    if rawequal(list, self.basicArrayListUtil_pStaticPathGenerator\getImmutableInstance())
      list = BasicArrayListD.new()
      smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
      geographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
      id = (((PathData.getInstance().OFFSET + require('allbinary_java').number_value(mapIdInteger, 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      basicList = pathCacheFactory\getOrCreate(smallIntegerSingletonFactory\getAt(id))
      size = basicList\size()
      pathList = nil
      for index = 0, size - 1
        pathList = self\getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(geographicMapCellPositionFactory, basicList\get(index))
        list\add(pathList)
      pathCacheFactory\add(mapIdInteger, list)
      pathCacheFactory\remove(smallIntegerSingletonFactory\getAt(id))
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Using Cached Path(s): ')\append(StringUtil.getInstance()\toString(list))), self, commonStrings.GET_INSTANCE)
    do
      return '__jreturn', list
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
      return BasicArrayListD.new()
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return StaticPathGenerator

