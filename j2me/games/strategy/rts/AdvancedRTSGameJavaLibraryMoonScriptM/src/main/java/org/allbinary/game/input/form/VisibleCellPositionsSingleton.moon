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
-- package org.allbinary.game.input.form
VisibleCellPositionsSingleton = {}
package.loaded['org.allbinary.game.input.form.VisibleCellPositionsSingleton'] = VisibleCellPositionsSingleton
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
SimpleTiledLayer = java_lazy('javax.microedition.lcdui.game.SimpleTiledLayer')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
RTSLayerEvent = java_lazy('org.allbinary.game.layer.RTSLayerEvent')
BuildingEventListenerInterface = java_lazy('org.allbinary.game.layer.building.event.BuildingEventListenerInterface')
LocalPlayerBuildingEventHandler = java_lazy('org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
ScrollMapEvent = java_lazy('org.allbinary.layer.event.ScrollMapEvent')
ScrollMapEventHandler = java_lazy('org.allbinary.layer.event.ScrollMapEventHandler')
ScrollMapEventListenerInterface = java_lazy('org.allbinary.layer.event.ScrollMapEventListenerInterface')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
VisibleCellPositionsSingleton.__index = VisibleCellPositionsSingleton
VisibleCellPositionsSingleton.className = 'VisibleCellPositionsSingleton'
VisibleCellPositionsSingleton.javaClassName = 'org.allbinary.game.input.form.VisibleCellPositionsSingleton'
VisibleCellPositionsSingleton.java_implements = ' BuildingEventListenerInterface ScrollMapEventListenerInterface '
VisibleCellPositionsSingleton.java_interfaces = ->
  return {BuildingEventListenerInterface, ScrollMapEventListenerInterface}
VisibleCellPositionsSingleton._init_fields = =>
  self.stationaryVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
  self.visibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
  self.currentlyVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
  self.ALL_VISIBLE_TILEDLAYER = SimpleTiledLayer.new(0, 0, 0, 0)
  self.simpleTiledLayer = self.ALL_VISIBLE_TILEDLAYER
  self.paintSimpleTiledLayer = self.ALL_VISIBLE_TILEDLAYER
  if self.currentIndex == nil
    self.currentIndex = 0
  return
VisibleCellPositionsSingleton.getInstance = ->
  return VisibleCellPositionsSingleton.instance_f
VisibleCellPositionsSingleton._jinit = (self) ->
  VisibleCellPositionsSingleton._init_fields(self)
  LocalPlayerBuildingEventHandler.getInstance()\addListenerInterface(self)
  ScrollMapEventHandler.getInstance()\addListenerInterface(self)
  return self
VisibleCellPositionsSingleton.new = (...) ->
  self = setmetatable({}, VisibleCellPositionsSingleton)
  VisibleCellPositionsSingleton._jinit(self, ...)
  return self
VisibleCellPositionsSingleton.init = (simpleTiledLayer) =>
  self.paintSimpleTiledLayer = self.ALL_VISIBLE_TILEDLAYER
  self.currentIndex = 0
  rows = simpleTiledLayer\getRows()
  columns = simpleTiledLayer\getColumns()
  self.stationaryVisibleCellPositions = java_new_array(0, rows, columns)
  self.visibleCellPositions = java_new_array(0, rows, columns)
  self.currentlyVisibleCellPositions = java_new_array(0, rows, columns)
  self\setSimpleTiledLayer(simpleTiledLayer)
  return
VisibleCellPositionsSingleton.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
VisibleCellPositionsSingleton.onBuildingEvent = (event) =>
  self.paintSimpleTiledLayer = self.simpleTiledLayer
  return
VisibleCellPositionsSingleton.onMoveEvent = (scrollMapEvent) =>
  self\move(scrollMapEvent\getDx(), scrollMapEvent\getDy())
  return
VisibleCellPositionsSingleton.addStationaryCellPositions = (list) =>
  for index = list\size() - 1, 0, -1
    cellPosition = list\get(index)
    self.stationaryVisibleCellPositions[cellPosition\getRow() + 1][cellPosition\getColumn() + 1] = self.stationaryVisibleCellPositions[cellPosition\getRow() + 1][cellPosition\getColumn() + 1] + 1
  return
VisibleCellPositionsSingleton.removeStationaryCellPositions = (list) =>
  for index = list\size() - 1, 0, -1
    cellPosition = list\get(index)
    self.stationaryVisibleCellPositions[cellPosition\getRow() + 1][cellPosition\getColumn() + 1] = self.stationaryVisibleCellPositions[cellPosition\getRow() + 1][cellPosition\getColumn() + 1] - 1
  return
VisibleCellPositionsSingleton.update = =>
  if rawequal(self.currentIndex, 0)
    temp = self.currentlyVisibleCellPositions
    self.currentlyVisibleCellPositions = self.visibleCellPositions
    self.visibleCellPositions = temp
    for index = (self.visibleCellPositions.n or (#self.visibleCellPositions)) - 1, 0, -1
      for index2 = (self.visibleCellPositions[1].n or (#self.visibleCellPositions[1])) - 1, 0, -1
        self.visibleCellPositions[index + 1][index2 + 1] = self.stationaryVisibleCellPositions[index + 1][index2 + 1]
  self.currentIndex = self.currentIndex + 1
  if self.currentIndex > 10
    self.currentIndex = 0
  return
VisibleCellPositionsSingleton.shouldProcess = =>
  if rawequal(self.currentIndex, 0)
    return true
  else
    return false
  return
VisibleCellPositionsSingleton.addCellPositions = (list) =>
  for index = list\size() - 1, 0, -1
    cellPosition = list\get(index)
    self.visibleCellPositions[cellPosition\getRow() + 1][cellPosition\getColumn() + 1] = self.visibleCellPositions[cellPosition\getRow() + 1][cellPosition\getColumn() + 1] + 1
  return
VisibleCellPositionsSingleton.isVisible = (cellPosition) =>
  if self.visibleCellPositions[cellPosition\getRow() + 1][cellPosition\getColumn() + 1] > 0
    return true
  else
    return false
  return
VisibleCellPositionsSingleton.move = (dx, dy) =>
  self\getSimpleTiledLayer()\moveDXY(dx, dy)
  return
VisibleCellPositionsSingleton.paint = (graphics) =>
  self.paintSimpleTiledLayer\paint(graphics, self.currentlyVisibleCellPositions)
  return
VisibleCellPositionsSingleton.setSimpleTiledLayer = (simpleTiledLayer) =>
  self.simpleTiledLayer = simpleTiledLayer
  return
VisibleCellPositionsSingleton.getSimpleTiledLayer = =>
  return self.simpleTiledLayer
VisibleCellPositionsSingleton.instance_f = VisibleCellPositionsSingleton.new()
return VisibleCellPositionsSingleton

