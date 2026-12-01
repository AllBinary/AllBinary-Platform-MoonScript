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
-- package org.allbinary.game.ai.path
BasicAIProcessor = {}
package.loaded['org.allbinary.game.ai.path.BasicAIProcessor'] = BasicAIProcessor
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
Direction = java_lazy('org.allbinary.direction.Direction')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapDirectionUtil = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil')
GeographicMapCellPathHistoryInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo')
BasicDirectionAIHelper = java_lazy('org.allbinary.game.ai.path.BasicDirectionAIHelper')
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
BasicAIProcessor.__index = BasicAIProcessor
BasicAIProcessor.className = 'BasicAIProcessor'
BasicAIProcessor.javaClassName = 'org.allbinary.game.ai.path.BasicAIProcessor'
BasicAIProcessor._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.geographicMapCellHistory == nil
    self.geographicMapCellHistory = nil
  if self.geographicMapCellPositionBasicArrayList == nil
    self.geographicMapCellPositionBasicArrayList = nil
  if self.geographicMapCellPathHistoryInfo == nil
    self.geographicMapCellPathHistoryInfo = nil
  if self.basicAI == nil
    self.basicAI = nil
  self.geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance()
  return
BasicAIProcessor._jinit = (self, name, geographicMapCellHistory, geographicMapCellPathHistoryInfo, chosenPathList, angleInfo, seed) ->
  BasicAIProcessor._init_fields(self)
  self.name_f = name
  self.geographicMapCellHistory = geographicMapCellHistory
  self.geographicMapCellPositionBasicArrayList = chosenPathList
  self.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo
  self\setName(name)
  self\setNewPath(geographicMapCellHistory, chosenPathList)
  self.basicAI = BasicDirectionAIHelper.new(self\getName(), angleInfo)
  return self
BasicAIProcessor.new = (...) ->
  self = setmetatable({}, BasicAIProcessor)
  BasicAIProcessor._jinit(self, ...)
  return self
BasicAIProcessor.setNewPath = (geographicMapCellHistory, chosenPathList) =>
  self\setGeographicMapCellHistory(geographicMapCellHistory)
  self.geographicMapCellPositionBasicArrayList = chosenPathList
  self\init()
  return
BasicAIProcessor.init = =>
  self.geographicMapCellPathHistoryInfo = GeographicMapCellPathHistoryInfo.new()
  self.geographicMapCellPathHistoryInfo\setPreviousOnPathGeographicMapCellPosition(self.geographicMapCellPositionBasicArrayList\get(self.geographicMapCellPositionBasicArrayList\size() - 1))
  self.geographicMapCellPathHistoryInfo\setNextOnPathGeographicMapCellPosition(self.geographicMapCellPositionBasicArrayList\get(self.geographicMapCellPositionBasicArrayList\size() - 1))
  self\update()
  return
BasicAIProcessor.goTowardNextChosenOnPathPosition = (currentGeographicMapCellPosition) =>
  keyDirection = -1
  goToGeographicMapCellPosition = self.geographicMapCellPathHistoryInfo\getNextChosenOnPathGeographicMapCellPosition()
  geographicMapDirectionData = self.geographicMapDirectionUtil\getDirectionFromCellPositionToAdjacentCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
  if rawequal(geographicMapDirectionData, DirectionFactory.getInstance().NOT_BORDERED_WITH)
    geographicMapDirectionData = self.geographicMapDirectionUtil\getDirectionFromCellPositionToCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
  keyDirection = self.basicAI\getAIKeyPressedFromDirection(geographicMapDirectionData)
  return keyDirection
BasicAIProcessor.update = =>
  self.geographicMapCellPathHistoryInfo\setNextUnvisitedOnPathGeographicMapCellPosition(self\getGeographicMapCellHistory()\getFirstUnvisited())
  self.geographicMapCellPathHistoryInfo\setNextChosenOnPathGeographicMapCellPosition(self.geographicMapCellPathHistoryInfo\getNextUnvisitedOnPathGeographicMapCellPosition())
  return
BasicAIProcessor.processAI = (myManager, currentGeographicMapCellPosition) =>
  keyDirection = -1
  if self.geographicMapCellPositionBasicArrayList\contains(currentGeographicMapCellPosition)
    self\update()
    keyDirection = self\goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition)
    self.geographicMapCellPathHistoryInfo\setPreviousOnPathGeographicMapCellPosition(currentGeographicMapCellPosition)
  else
    keyDirection = self\goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition)
  return keyDirection
BasicAIProcessor.getName = =>
  return self.name_f
BasicAIProcessor.setName = (name) =>
  self.name_f = name
  return
BasicAIProcessor.getGeographicMapCellPathHistoryInfo = =>
  return self.geographicMapCellPathHistoryInfo
BasicAIProcessor.setGeographicMapCellPathHistoryInfo = (geographicMapCellPathHistoryInfo) =>
  self.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo
  return
BasicAIProcessor.getGeographicMapCellHistory = =>
  return self.geographicMapCellHistory
BasicAIProcessor.setGeographicMapCellHistory = (geographicMapCellHistory) =>
  self.geographicMapCellHistory = geographicMapCellHistory
  return
return BasicAIProcessor

