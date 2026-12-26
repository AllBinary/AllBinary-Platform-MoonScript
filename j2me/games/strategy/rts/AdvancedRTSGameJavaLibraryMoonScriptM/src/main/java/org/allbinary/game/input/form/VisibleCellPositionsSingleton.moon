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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
VisibleCellPositionsSingleton.__index = VisibleCellPositionsSingleton
VisibleCellPositionsSingleton.className = 'VisibleCellPositionsSingleton'
VisibleCellPositionsSingleton.javaClassName = 'org.allbinary.game.input.form.VisibleCellPositionsSingleton'
VisibleCellPositionsSingleton.java_implements = ' BuildingEventListenerInterface ScrollMapEventListenerInterface '
VisibleCellPositionsSingleton.java_interfaces = ->
  return {BuildingEventListenerInterface, ScrollMapEventListenerInterface}
VisibleCellPositionsSingleton._init_fields = =>
  self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
  self.visibleCellPositions_pVisibleCellPositionsSingleton = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
  self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
  self.ALL_VISIBLE_TILEDLAYER = SimpleTiledLayer.new(0, 0, 0, 0)
  self.simpleTiledLayer_pVisibleCellPositionsSingleton = self.ALL_VISIBLE_TILEDLAYER
  self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton = self.ALL_VISIBLE_TILEDLAYER
  if self.currentIndex_pVisibleCellPositionsSingleton == nil
    self.currentIndex_pVisibleCellPositionsSingleton = 0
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
  self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton = self.ALL_VISIBLE_TILEDLAYER
  self.currentIndex_pVisibleCellPositionsSingleton = 0
  rows = simpleTiledLayer\getRows()
  columns = simpleTiledLayer\getColumns()
  self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton = java_new_array(0, rows, columns)
  self.visibleCellPositions_pVisibleCellPositionsSingleton = java_new_array(0, rows, columns)
  self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton = java_new_array(0, rows, columns)
  self\setSimpleTiledLayer(simpleTiledLayer)
  return
VisibleCellPositionsSingleton.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
VisibleCellPositionsSingleton.onBuildingEvent = (event) =>
  self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton = self.simpleTiledLayer_pVisibleCellPositionsSingleton
  return
VisibleCellPositionsSingleton.onMoveEvent = (scrollMapEvent) =>
  self\move(scrollMapEvent\getDx(), scrollMapEvent\getDy())
  return
VisibleCellPositionsSingleton.addStationaryCellPositions = (list) =>
  for index = list\size() - 1, 0, -1
    cellPosition = list\get(index)
    do
      java_a, java_i = self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton[cellPosition\getRow() + 1], cellPosition\getColumn()
      java_a[java_i + 1] = (((java_a[java_i + 1] + (1)) + 0x8000 & 0xFFFF) - 0x8000)
  return
VisibleCellPositionsSingleton.removeStationaryCellPositions = (list) =>
  for index = list\size() - 1, 0, -1
    cellPosition = list\get(index)
    do
      java_a, java_i = self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton[cellPosition\getRow() + 1], cellPosition\getColumn()
      java_a[java_i + 1] = (((java_a[java_i + 1] - (1)) + 0x8000 & 0xFFFF) - 0x8000)
  return
VisibleCellPositionsSingleton.update = =>
  if rawequal(self.currentIndex_pVisibleCellPositionsSingleton, 0)
    temp = self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton
    self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton = self.visibleCellPositions_pVisibleCellPositionsSingleton
    self.visibleCellPositions_pVisibleCellPositionsSingleton = temp
    for index = (self.visibleCellPositions_pVisibleCellPositionsSingleton.n or (#self.visibleCellPositions_pVisibleCellPositionsSingleton)) - 1, 0, -1
      for index2 = (self.visibleCellPositions_pVisibleCellPositionsSingleton[1].n or (#self.visibleCellPositions_pVisibleCellPositionsSingleton[1])) - 1, 0, -1
        self.visibleCellPositions_pVisibleCellPositionsSingleton[index + 1][index2 + 1] = self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton[index + 1][index2 + 1]
  self.currentIndex_pVisibleCellPositionsSingleton = (((self.currentIndex_pVisibleCellPositionsSingleton + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if self.currentIndex_pVisibleCellPositionsSingleton > 10
    self.currentIndex_pVisibleCellPositionsSingleton = 0
  return
VisibleCellPositionsSingleton.shouldProcess = =>
  if rawequal(self.currentIndex_pVisibleCellPositionsSingleton, 0)
    return true
  else
    return false
  return
VisibleCellPositionsSingleton.addCellPositions = (list) =>
  for index = list\size() - 1, 0, -1
    cellPosition = list\get(index)
    do
      java_a, java_i = self.visibleCellPositions_pVisibleCellPositionsSingleton[cellPosition\getRow() + 1], cellPosition\getColumn()
      java_a[java_i + 1] = (((java_a[java_i + 1] + (1)) + 0x8000 & 0xFFFF) - 0x8000)
  return
VisibleCellPositionsSingleton.isVisible = (cellPosition) =>
  if self.visibleCellPositions_pVisibleCellPositionsSingleton[cellPosition\getRow() + 1][cellPosition\getColumn() + 1] > 0
    return true
  else
    return false
  return
VisibleCellPositionsSingleton.move = (dx, dy) =>
  self\getSimpleTiledLayer()\moveDXY(dx, dy)
  return
VisibleCellPositionsSingleton.paint = (graphics) =>
  self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton\paint(graphics, self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton)
  return
VisibleCellPositionsSingleton.setSimpleTiledLayer = (simpleTiledLayer) =>
  self.simpleTiledLayer_pVisibleCellPositionsSingleton = simpleTiledLayer
  return
VisibleCellPositionsSingleton.getSimpleTiledLayer = =>
  return self.simpleTiledLayer_pVisibleCellPositionsSingleton
VisibleCellPositionsSingleton.instance_f = VisibleCellPositionsSingleton.new()
return VisibleCellPositionsSingleton

