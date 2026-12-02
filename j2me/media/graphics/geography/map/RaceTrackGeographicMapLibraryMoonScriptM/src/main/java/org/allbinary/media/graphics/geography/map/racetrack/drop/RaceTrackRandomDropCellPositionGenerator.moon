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
-- package org.allbinary.media.graphics.geography.map.racetrack.drop
RaceTrackRandomDropCellPositionGenerator = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator'] = RaceTrackRandomDropCellPositionGenerator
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
PickedUpLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
DropLayerFactory = java_lazy('org.allbinary.game.layer.drop.DropLayerFactory')
PickupLayerCircularStaticPool = java_lazy('org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool')
RaceTrackPickupLayer = java_lazy('org.allbinary.game.layer.pickup.RaceTrackPickupLayer')
MyRandomFactory = java_lazy('org.allbinary.game.rand.MyRandomFactory')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
RaceTrackDropCellPositionGenerator = require('org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
RaceTrackRandomDropCellPositionGenerator.__index = RaceTrackRandomDropCellPositionGenerator
RaceTrackRandomDropCellPositionGenerator.className = 'RaceTrackRandomDropCellPositionGenerator'
RaceTrackRandomDropCellPositionGenerator.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator'
setmetatable(RaceTrackRandomDropCellPositionGenerator, {__index: RaceTrackDropCellPositionGenerator})
RaceTrackRandomDropCellPositionGenerator._init_fields = =>
  self.myRandomFactory = MyRandomFactory.getInstance()
  self.cellsPerRowOrColumn = 3
  self.totalCells = self.cellsPerRowOrColumn * self.cellsPerRowOrColumn
  self.rowArray = {jt: 'I', 0, 1, 2, 0, 1, 2, 0, 1, 2}
  self.columnArray = {jt: 'I', 0, 0, 0, 1, 1, 1, 2, 2, 2}
  if self.cellWidth == nil
    self.cellWidth = 0
  if self.cellHeight == nil
    self.cellHeight = 0
  return
RaceTrackRandomDropCellPositionGenerator.getInstance = ->
  return RaceTrackRandomDropCellPositionGenerator.SINGLETON
RaceTrackRandomDropCellPositionGenerator._jinit = (self) ->
  java_super_init(RaceTrackDropCellPositionGenerator, self)
  RaceTrackRandomDropCellPositionGenerator._init_fields(self)
  return self
RaceTrackRandomDropCellPositionGenerator.new = (...) ->
  self = setmetatable({}, RaceTrackRandomDropCellPositionGenerator)
  RaceTrackRandomDropCellPositionGenerator._jinit(self, ...)
  return self
RaceTrackRandomDropCellPositionGenerator.update = (allBinaryGameLayerManager, geographicMapInterface) =>
  java_super(RaceTrackDropCellPositionGenerator, 'update', 2)(self, allBinaryGameLayerManager, geographicMapInterface)
  tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  self.cellWidth = tiledLayer\getCellWidth() / self.cellsPerRowOrColumn
  self.cellHeight = tiledLayer\getCellHeight() / self.cellsPerRowOrColumn
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager')) and (java_a2 == nil or java_is(java_a2, 'BasicGeographicMap'))
  java_overload(RaceTrackRandomDropCellPositionGenerator, 'update', 2, jm_fn_3)
RaceTrackRandomDropCellPositionGenerator.drop = (allBinaryLayerManager, index) =>
  geographicMapCellPosition = self.list\get(index)
  point = geographicMapCellPosition\getPoint()
  randomCell = self.myRandomFactory\getAbsoluteNextInt(self.totalCells)
  row = self.rowArray[randomCell + 1]
  column = self.columnArray[randomCell + 1]
  x = point\getX() + (row * self.cellWidth)
  y = point\getY() + (column * self.cellHeight)
  pickedUpLayerInterfaceFactory = DropLayerFactory.getInstance()\getRandomInstance()
  tiledLayer = self.raceTrackGeographicMap\getAllBinaryTiledLayer()
  pickupLayer = PickupLayerCircularStaticPool.getInstance()\getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, tiledLayer\getZP() + 3)
  pickupLayer\setTiledLayer(tiledLayer)
  allBinaryLayerManager\append(pickupLayer)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and type(java_a2) == 'number'
  java_overload(RaceTrackRandomDropCellPositionGenerator, 'drop', 2, jm_fn_4)
RaceTrackRandomDropCellPositionGenerator.SINGLETON = RaceTrackRandomDropCellPositionGenerator.new()
return RaceTrackRandomDropCellPositionGenerator

