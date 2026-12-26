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
-- package org.allbinary.media.graphics.geography.map.racetrack
BasePathFindingInfoFactory = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory'] = BasePathFindingInfoFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
PathFindingInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo')
PathFindingNode = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNode')
GeographicMapCellPositionFactoryInitVisitorInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
RaceTrackRoadsGeographicMapCellHistoryFactory = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory')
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
BasePathFindingInfoFactory.__index = BasePathFindingInfoFactory
BasePathFindingInfoFactory.className = 'BasePathFindingInfoFactory'
BasePathFindingInfoFactory.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory'
BasePathFindingInfoFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
BasePathFindingInfoFactory._jinit = (self) ->
  BasePathFindingInfoFactory._init_fields(self)
  return self
BasePathFindingInfoFactory.new = ->
  return BasePathFindingInfoFactory._jinit(setmetatable({}, BasePathFindingInfoFactory))
BasePathFindingInfoFactory.init = (geographicMapInterface, pathFindingInfo, mapArray) =>
  RaceTrackGeographicMapCellPositionFactoryInitVisitor = {}
  RaceTrackGeographicMapCellPositionFactoryInitVisitor.__index = RaceTrackGeographicMapCellPositionFactoryInitVisitor
  RaceTrackGeographicMapCellPositionFactoryInitVisitor.className = 'RaceTrackGeographicMapCellPositionFactoryInitVisitor'
  RaceTrackGeographicMapCellPositionFactoryInitVisitor.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory$RaceTrackGeographicMapCellPositionFactoryInitVisitor'
  RaceTrackGeographicMapCellPositionFactoryInitVisitor.java_implements = ' GeographicMapCellPositionFactoryInitVisitorInterface '
  RaceTrackGeographicMapCellPositionFactoryInitVisitor.java_interfaces = ->
    return {GeographicMapCellPositionFactoryInitVisitorInterface}
  RaceTrackGeographicMapCellPositionFactoryInitVisitor._init_fields = =>
    if self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor == nil
      self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = 0
    if self.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor == nil
      self.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = 0
    if self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor == nil
      self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = nil
    if self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor == nil
      self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = nil
    if self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor == nil
      self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = nil
    if self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor == nil
      self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = nil
    return
  RaceTrackGeographicMapCellPositionFactoryInitVisitor._jinit = (self, pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray) ->
    RaceTrackGeographicMapCellPositionFactoryInitVisitor._init_fields(self)
    self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = pathFindingInfoFactory
    self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = geographicMapInterface
    self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = pathFindingInfo
    self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = mapArray
    raceTrackGeographicMapCellTypeFactory = geographicMapInterface\getGeographicMapCellTypeFactory()
    self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = raceTrackGeographicMapCellTypeFactory\getStartType()
    self.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = raceTrackGeographicMapCellTypeFactory\getEndType()
    return self
  RaceTrackGeographicMapCellPositionFactoryInitVisitor.new = (...) ->
    self_jm4 = setmetatable({}, RaceTrackGeographicMapCellPositionFactoryInitVisitor)
    RaceTrackGeographicMapCellPositionFactoryInitVisitor._jinit(self_jm4, ...)
    return self_jm4
  RaceTrackGeographicMapCellPositionFactoryInitVisitor.newEnclosed = (outer, ...) ->
    self_jm5 = setmetatable({__javaOuter: outer}, RaceTrackGeographicMapCellPositionFactoryInitVisitor)
    RaceTrackGeographicMapCellPositionFactoryInitVisitor._jinit(self_jm5, ...)
    return self_jm5
  RaceTrackGeographicMapCellPositionFactoryInitVisitor.visit = (tiledLayer, cellPosition) =>
    row = cellPosition\getRow()
    column = cellPosition\getColumn()
    jm_fn_6 = ->
      cellTypeId = self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor[row + 1][column + 1]
      geographicCellType = self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor\getCellTypeFromMapCellTypeInt(cellTypeId)
      if rawequal(geographicCellType, self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor)
        self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor\addStartPathFindingNode(self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, cellPosition)
      if rawequal(geographicCellType, self.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor)
        if rawequal(geographicCellType, self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor)
          self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor\addEndPathFindingNode(self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor\getGeographicMapCellPositionFactoryInterface()\getInstance(self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, cellPosition\getColumn(), cellPosition\getRow(), tiledLayer\getColumns(), tiledLayer\getRows(), tiledLayer\getCellWidth(), tiledLayer\getCellHeight()))
        else
          self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor\addEndPathFindingNode(self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, cellPosition)
      raceTrackGeographicMapCellTypeFactory = self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor\getGeographicMapCellTypeFactory()
      geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
      if raceTrackGeographicMapCellTypeFactory\isPath(geographicMapCellTypeFactory\get(geographicCellType))
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance()\track(cellPosition)
      else
        nil
      return
    try_ok, try_error, try_value = pcall(jm_fn_6)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        commonSeps = CommonSeps.getInstance()
        self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor.logUtil\put(require('allbinary_java').to_string(StringMaker.new()\append(commonSeps.BRACKET_OPEN)\appendint(row)\append(commonSeps.BRACKET_CLOSE)\append(commonSeps.BRACKET_OPEN)\appendint(column)\append('] in [')\appendint((self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor.n or (#self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor)))\append(commonSeps.BRACKET_CLOSE)\append(commonSeps.BRACKET_OPEN)\appendint((self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor[1].n or (#self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor[1])))\append(commonSeps.BRACKET_CLOSE)), self, 'visit', e)
        error(e, 0)
    if not try_ok
      error(try_error, 0)
    return
  geographicMapInterface\getGeographicMapCellPositionFactory()\visit(RaceTrackGeographicMapCellPositionFactoryInitVisitor.newEnclosed(self, self, geographicMapInterface, pathFindingInfo, mapArray))
  return
BasePathFindingInfoFactory.addStartPathFindingNode = (pathFindingInfo, startGeographicMapCellPosition) =>
  pathFindingInfo\addStartPathFindingNode(PathFindingNode.new(NullUtil.getInstance().NULL_OBJECT, startGeographicMapCellPosition))
  return
BasePathFindingInfoFactory.addEndPathFindingNode = (pathFindingInfo, endGeographicMapCellPosition) =>
  pathFindingInfo\addEndPathFindingNode(PathFindingNode.new(NullUtil.getInstance().NULL_OBJECT, endGeographicMapCellPosition))
  return
BasePathFindingInfoFactory.getInstancePathFindingInfo = (geographicMapInterface, graphArray) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
return BasePathFindingInfoFactory

