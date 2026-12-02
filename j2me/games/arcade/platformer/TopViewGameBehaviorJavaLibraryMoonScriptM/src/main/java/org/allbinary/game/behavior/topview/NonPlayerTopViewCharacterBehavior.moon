-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.game.behavior.topview
NonPlayerTopViewCharacterBehavior = {}
package.loaded['org.allbinary.game.behavior.topview.NonPlayerTopViewCharacterBehavior'] = NonPlayerTopViewCharacterBehavior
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
MultiGeographicMapBehavior = java_lazy('org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior')
Direction = java_lazy('org.allbinary.direction.Direction')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
BasicTerrainInfo = java_lazy('org.allbinary.game.terrain.BasicTerrainInfo')
TerrainEvent = java_lazy('org.allbinary.game.terrain.TerrainEvent')
TerrainEventCircularStaticPool = java_lazy('org.allbinary.game.terrain.TerrainEventCircularStaticPool')
TerrainEventHandler = java_lazy('org.allbinary.game.terrain.TerrainEventHandler')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
TopViewCharacterBehavior = require('org.allbinary.game.behavior.topview.TopViewCharacterBehavior')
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
NonPlayerTopViewCharacterBehavior.__index = NonPlayerTopViewCharacterBehavior
NonPlayerTopViewCharacterBehavior.className = 'NonPlayerTopViewCharacterBehavior'
NonPlayerTopViewCharacterBehavior.javaClassName = 'org.allbinary.game.behavior.topview.NonPlayerTopViewCharacterBehavior'
setmetatable(NonPlayerTopViewCharacterBehavior, {__index: TopViewCharacterBehavior})
NonPlayerTopViewCharacterBehavior._init_fields = =>
  self.geographicMapBehavior = MultiGeographicMapBehavior.new()
  self.CLIFF = BasicTerrainInfo.new(AngleFactory.getInstance().DOWN)
  return
NonPlayerTopViewCharacterBehavior._jinit = (self) ->
  java_super_init(TopViewCharacterBehavior, self)
  NonPlayerTopViewCharacterBehavior._init_fields(self)
  return self
NonPlayerTopViewCharacterBehavior.new = ->
  return NonPlayerTopViewCharacterBehavior._jinit(setmetatable({}, NonPlayerTopViewCharacterBehavior))
NonPlayerTopViewCharacterBehavior.terrainEvent = (layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) =>
  maxColumns = geographicMapInterfaceArray[1]\getAllBinaryTiledLayer()\getColumns()
  if geographicMapCellPosition\getColumn() > 0 and geographicMapCellPosition\getColumn() < maxColumns
    nextTerrainGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    geographicMapCellPositionFactory = geographicMapInterfaceArray[1]\getGeographicMapCellPositionFactory()
    if rawequal(direction, DirectionFactory.getInstance().LEFT)
      nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory\getAt(geographicMapCellPosition\getColumn() - 1, geographicMapCellPosition\getRow())
    elseif rawequal(direction, DirectionFactory.getInstance().RIGHT)
      nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory\getAt(geographicMapCellPosition\getColumn() + 1, geographicMapCellPosition\getRow())
    self.geographicMapBehavior\getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition)
    hasSolidBlock = self\hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
    if not (hasSolidBlock)
      terrainEvent = TerrainEventCircularStaticPool.getInstance()\getNext(self.CLIFF)
      TerrainEventHandler.getInstance(layer)\fireEvent(terrainEvent)
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or java_is(java_a2, 'Direction')) and type(java_a3) == 'number' and type(java_a4) == 'number' and (java_a5 == nil or (type(java_a5) == 'table' and getmetatable(java_a5) == nil and java_a5.jt == nil and (java_a5[1] == nil or type(java_a5[1]) == 'table'))) and (java_a6 == nil or (type(java_a6) == 'table' and getmetatable(java_a6) == nil and java_a6.jt == nil and (java_a6[1] == nil or type(java_a6[1]) == 'table'))) and (java_a7 == nil or java_is(java_a7, 'GeographicMapCellPosition'))
  java_overload(NonPlayerTopViewCharacterBehavior, 'terrainEvent', 7, jm_fn_3)
NonPlayerTopViewCharacterBehavior.terrainMove = (layer, geographicMapInterfaceArray, x, y) =>
  layer\moveDXY(x, y)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table'))) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(NonPlayerTopViewCharacterBehavior, 'terrainMove', 4, jm_fn_4)
return NonPlayerTopViewCharacterBehavior

