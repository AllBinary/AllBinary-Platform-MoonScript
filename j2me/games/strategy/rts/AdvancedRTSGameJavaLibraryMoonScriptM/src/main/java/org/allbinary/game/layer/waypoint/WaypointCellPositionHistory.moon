-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.layer.waypoint
WaypointCellPositionHistory = {}
package.loaded['org.allbinary.game.layer.waypoint.WaypointCellPositionHistory'] = WaypointCellPositionHistory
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
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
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
WaypointCellPositionHistory.__index = WaypointCellPositionHistory
WaypointCellPositionHistory.className = 'WaypointCellPositionHistory'
WaypointCellPositionHistory.javaClassName = 'org.allbinary.game.layer.waypoint.WaypointCellPositionHistory'
WaypointCellPositionHistory._init_fields = =>
  self.positionList = BasicArrayListD.new()
  self.layerList = BasicArrayListD.new()
  return
WaypointCellPositionHistory._jinit = (self) ->
  WaypointCellPositionHistory._init_fields(self)
  return self
WaypointCellPositionHistory.new = ->
  return WaypointCellPositionHistory._jinit(setmetatable({}, WaypointCellPositionHistory))
WaypointCellPositionHistory.getInstance = ->
  return WaypointCellPositionHistory.SINGLETON
WaypointCellPositionHistory.add = (cellPosition, layerInterface) =>
  self.positionList\add(cellPosition)
  self.layerList\add(layerInterface)
  return
WaypointCellPositionHistory.addList = (list, layerInterface) =>
  for index = list\size() - 1, 0, -1
    self\add(list\get(index), layerInterface)
  return
WaypointCellPositionHistory.remove = (cellPosition) =>
  index = self.positionList\indexOf(cellPosition)
  if index >= 0
    self.positionList\removeAt(index)
    self.layerList\removeAt(index)
  return
WaypointCellPositionHistory.removeLayer = (layerInterface) =>
  index = 0
  while not rawequal(index, -1)
    index = self.layerList\indexOf(layerInterface)
    if index >= 0
      self.positionList\removeAt(index)
      self.layerList\removeAt(index)
  return
WaypointCellPositionHistory.clear = =>
  self.positionList\clear()
  self.layerList\clear()
  return
WaypointCellPositionHistory.isCellPositionWithDrop = (cellPosition) =>
  return self.positionList\contains(cellPosition)
WaypointCellPositionHistory.anyCellPositionWithDrop = (list) =>
  for index = list\size() - 1, 0, -1
    if self\isCellPositionWithDrop(list\get(index))
      return true
  return false
WaypointCellPositionHistory.getLayerInterface = (cellPosition) =>
  index = self.positionList\indexOf(cellPosition)
  if index >= 0
    return self.layerList\get(index)
  else
    return AllBinaryLayer.NULL_ALLBINARY_LAYER
  return
WaypointCellPositionHistory.SINGLETON = WaypointCellPositionHistory.new()
return WaypointCellPositionHistory

