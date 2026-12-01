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
-- package org.allbinary.media.graphics.geography.map.drop
DropCellPositionHistory = {}
package.loaded['org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory'] = DropCellPositionHistory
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
CellPositionFactory = java_lazy('org.allbinary.graphics.CellPositionFactory')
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
DropCellPositionHistory.__index = DropCellPositionHistory
DropCellPositionHistory.className = 'DropCellPositionHistory'
DropCellPositionHistory.javaClassName = 'org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory'
DropCellPositionHistory._init_fields = =>
  self.cellPositionFactory = CellPositionFactory.getInstance()
  self.positionList = BasicArrayListD.new()
  self.layerList = BasicArrayListD.new()
  return
DropCellPositionHistory._jinit = (self) ->
  DropCellPositionHistory._init_fields(self)
  return self
DropCellPositionHistory.new = ->
  return DropCellPositionHistory._jinit(setmetatable({}, DropCellPositionHistory))
DropCellPositionHistory.getInstance = ->
  return DropCellPositionHistory.SINGLETON
DropCellPositionHistory.add = (cellPosition, layerInterface) =>
  self.positionList\add(cellPosition)
  self.layerList\add(layerInterface)
  return
DropCellPositionHistory.addAll = (list, layerInterface) =>
  for index = list\size() - 1, 0, -1
    self\add(list\get(index), layerInterface)
  return
DropCellPositionHistory.remove = (cellPosition) =>
  index = self.positionList\indexOf(cellPosition)
  if index >= 0
    self.positionList\removeAt(index)
    self.layerList\removeAt(index)
  return
DropCellPositionHistory.removeAll = (layerInterface) =>
  index = 0
  while not rawequal(index, -1)
    index = self.layerList\indexOf(layerInterface)
    if index >= 0
      self.positionList\removeAt(index)
      self.layerList\removeAt(index)
  return
DropCellPositionHistory.clear = =>
  self.positionList\clear()
  self.layerList\clear()
  return
DropCellPositionHistory.isCellPositionWithDrop = (cellPosition) =>
  return self.positionList\contains(cellPosition)
DropCellPositionHistory.anyCellPositionWithDrop = (list) =>
  for index = list\size() - 1, 0, -1
    if self\isCellPositionWithDrop(list\get(index))
      return true
  return false
DropCellPositionHistory.getCellPositionWithDrop = (list) =>
  cellPosition = nil
  for index = list\size() - 1, 0, -1
    cellPosition = list\get(index)
    if self\isCellPositionWithDrop(cellPosition)
      return cellPosition
  return self.cellPositionFactory.NONE
DropCellPositionHistory.getLayerInterface = (cellPosition) =>
  index = self.positionList\indexOf(cellPosition)
  if index >= 0
    return self.layerList\get(index)
  else
    return AllBinaryLayer.NULL_ALLBINARY_LAYER
  return
DropCellPositionHistory.SINGLETON = DropCellPositionHistory.new()
return DropCellPositionHistory

