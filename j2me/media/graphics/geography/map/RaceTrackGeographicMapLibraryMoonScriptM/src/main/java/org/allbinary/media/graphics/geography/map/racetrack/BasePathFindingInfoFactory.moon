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
    if self.startLineId == nil
      self.startLineId = 0
    if self.finishLineId == nil
      self.finishLineId = 0
    if self.pathFindingInfoFactory == nil
      self.pathFindingInfoFactory = nil
    if self.geographicMapInterface == nil
      self.geographicMapInterface = nil
    if self.pathFindingInfo == nil
      self.pathFindingInfo = nil
    if self.mapArray == nil
      self.mapArray = nil
    return
  RaceTrackGeographicMapCellPositionFactoryInitVisitor._jinit = (self, pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray) ->
    RaceTrackGeographicMapCellPositionFactoryInitVisitor._init_fields(self)
    self.pathFindingInfoFactory = pathFindingInfoFactory
    self.geographicMapInterface = geographicMapInterface
    self.pathFindingInfo = pathFindingInfo
    self.mapArray = mapArray
    raceTrackGeographicMapCellTypeFactory = geographicMapInterface\getGeographicMapCellTypeFactory()
    self.startLineId = raceTrackGeographicMapCellTypeFactory\getStartType()
    self.finishLineId = raceTrackGeographicMapCellTypeFactory\getEndType()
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
      cellTypeId = self.mapArray[row + 1][column + 1]
      geographicCellType = self.geographicMapInterface\getCellTypeFromMapCellTypeInt(cellTypeId)
      if rawequal(geographicCellType, self.startLineId)
        self.pathFindingInfoFactory\addStartPathFindingNode(self.pathFindingInfo, cellPosition)
      if rawequal(geographicCellType, self.finishLineId)
        if rawequal(geographicCellType, self.startLineId)
          self.pathFindingInfoFactory\addEndPathFindingNode(self.pathFindingInfo, self.geographicMapInterface\getGeographicMapCellPositionFactoryInterface()\getInstance(self.geographicMapInterface, cellPosition\getColumn(), cellPosition\getRow(), tiledLayer\getColumns(), tiledLayer\getRows(), tiledLayer\getCellWidth(), tiledLayer\getCellHeight()))
        else
          self.pathFindingInfoFactory\addEndPathFindingNode(self.pathFindingInfo, cellPosition)
      raceTrackGeographicMapCellTypeFactory = self.geographicMapInterface\getGeographicMapCellTypeFactory()
      geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
      if raceTrackGeographicMapCellTypeFactory\isPath(geographicMapCellTypeFactory\get(geographicCellType))
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance()\track(cellPosition)
      else
        nil
      return
    try_ok, try_error, try_value = pcall(jm_fn_6)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      commonSeps = CommonSeps.getInstance()
      self.pathFindingInfoFactory.logUtil\put(tostring(StringMaker.new()\append(commonSeps.BRACKET_OPEN)\appendint(row)\append(commonSeps.BRACKET_CLOSE)\append(commonSeps.BRACKET_OPEN)\appendint(column)\append('] in [')\appendint((self.mapArray.n or (#self.mapArray)))\append(commonSeps.BRACKET_CLOSE)\append(commonSeps.BRACKET_OPEN)\appendint((self.mapArray[1].n or (#self.mapArray[1])))\append(commonSeps.BRACKET_CLOSE)), self, 'visit', e)
      error(e, 0)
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

