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
Direction = java_lazy('org.allbinary.direction.Direction')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapDirectionUtil = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil')
GeographicMapCellPathHistoryInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo')
BasicDirectionAIHelper = java_lazy('org.allbinary.game.ai.path.BasicDirectionAIHelper')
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
BasicAIProcessor.__index = BasicAIProcessor
BasicAIProcessor.className = 'BasicAIProcessor'
BasicAIProcessor.javaClassName = 'org.allbinary.game.ai.path.BasicAIProcessor'
BasicAIProcessor._init_fields = =>
  if self.name_f_pBasicAIProcessor == nil
    self.name_f_pBasicAIProcessor = nil
  if self.geographicMapCellHistory_pBasicAIProcessor == nil
    self.geographicMapCellHistory_pBasicAIProcessor = nil
  if self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor == nil
    self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor = nil
  if self.geographicMapCellPathHistoryInfo_pBasicAIProcessor == nil
    self.geographicMapCellPathHistoryInfo_pBasicAIProcessor = nil
  if self.basicAI_pBasicAIProcessor == nil
    self.basicAI_pBasicAIProcessor = nil
  self.geographicMapDirectionUtil_pBasicAIProcessor = GeographicMapDirectionUtil.getInstance()
  return
BasicAIProcessor._jinit = (self, name, geographicMapCellHistory, geographicMapCellPathHistoryInfo, chosenPathList, angleInfo, seed) ->
  BasicAIProcessor._init_fields(self)
  self.name_f_pBasicAIProcessor = name
  self.geographicMapCellHistory_pBasicAIProcessor = geographicMapCellHistory
  self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor = chosenPathList
  self.geographicMapCellPathHistoryInfo_pBasicAIProcessor = geographicMapCellPathHistoryInfo
  self\setName(name)
  self\setNewPath(geographicMapCellHistory, chosenPathList)
  self.basicAI_pBasicAIProcessor = BasicDirectionAIHelper.new(self\getName(), angleInfo)
  return self
BasicAIProcessor.new = (...) ->
  self = setmetatable({}, BasicAIProcessor)
  BasicAIProcessor._jinit(self, ...)
  return self
BasicAIProcessor.setNewPath = (geographicMapCellHistory, chosenPathList) =>
  self\setGeographicMapCellHistory(geographicMapCellHistory)
  self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor = chosenPathList
  self\init()
  return
BasicAIProcessor.init = =>
  self.geographicMapCellPathHistoryInfo_pBasicAIProcessor = GeographicMapCellPathHistoryInfo.new()
  self.geographicMapCellPathHistoryInfo_pBasicAIProcessor\setPreviousOnPathGeographicMapCellPosition(self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor\get(self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor\size() - 1))
  self.geographicMapCellPathHistoryInfo_pBasicAIProcessor\setNextOnPathGeographicMapCellPosition(self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor\get(self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor\size() - 1))
  self\update()
  return
BasicAIProcessor.goTowardNextChosenOnPathPosition = (currentGeographicMapCellPosition) =>
  keyDirection = -(1)
  goToGeographicMapCellPosition = self.geographicMapCellPathHistoryInfo_pBasicAIProcessor\getNextChosenOnPathGeographicMapCellPosition()
  geographicMapDirectionData = self.geographicMapDirectionUtil_pBasicAIProcessor\getDirectionFromCellPositionToAdjacentCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
  if rawequal(geographicMapDirectionData, DirectionFactory.getInstance().NOT_BORDERED_WITH)
    geographicMapDirectionData = self.geographicMapDirectionUtil_pBasicAIProcessor\getDirectionFromCellPositionToCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
  keyDirection = self.basicAI_pBasicAIProcessor\getAIKeyPressedFromDirection(geographicMapDirectionData)
  return keyDirection
BasicAIProcessor.update = =>
  self.geographicMapCellPathHistoryInfo_pBasicAIProcessor\setNextUnvisitedOnPathGeographicMapCellPosition(self\getGeographicMapCellHistory()\getFirstUnvisited())
  self.geographicMapCellPathHistoryInfo_pBasicAIProcessor\setNextChosenOnPathGeographicMapCellPosition(self.geographicMapCellPathHistoryInfo_pBasicAIProcessor\getNextUnvisitedOnPathGeographicMapCellPosition())
  return
BasicAIProcessor.processAI = (myManager, currentGeographicMapCellPosition) =>
  keyDirection = -(1)
  if self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor\contains(currentGeographicMapCellPosition)
    self\update()
    keyDirection = self\goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition)
    self.geographicMapCellPathHistoryInfo_pBasicAIProcessor\setPreviousOnPathGeographicMapCellPosition(currentGeographicMapCellPosition)
  else
    keyDirection = self\goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition)
  return keyDirection
BasicAIProcessor.getName = =>
  return self.name_f_pBasicAIProcessor
BasicAIProcessor.setName = (name) =>
  self.name_f_pBasicAIProcessor = name
  return
BasicAIProcessor.getGeographicMapCellPathHistoryInfo = =>
  return self.geographicMapCellPathHistoryInfo_pBasicAIProcessor
BasicAIProcessor.setGeographicMapCellPathHistoryInfo = (geographicMapCellPathHistoryInfo) =>
  self.geographicMapCellPathHistoryInfo_pBasicAIProcessor = geographicMapCellPathHistoryInfo
  return
BasicAIProcessor.getGeographicMapCellHistory = =>
  return self.geographicMapCellHistory_pBasicAIProcessor
BasicAIProcessor.setGeographicMapCellHistory = (geographicMapCellHistory) =>
  self.geographicMapCellHistory_pBasicAIProcessor = geographicMapCellHistory
  return
return BasicAIProcessor

