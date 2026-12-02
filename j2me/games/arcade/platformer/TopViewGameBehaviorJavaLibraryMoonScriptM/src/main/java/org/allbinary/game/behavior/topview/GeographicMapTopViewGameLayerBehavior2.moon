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
GeographicMapTopViewGameLayerBehavior2 = {}
package.loaded['org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior2'] = GeographicMapTopViewGameLayerBehavior2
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
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
GravityUtil = java_lazy('org.allbinary.game.physics.acceleration.GravityUtil')
VelocityProperties = java_lazy('org.allbinary.game.physics.velocity.VelocityProperties')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
GeographicMapTopViewLayerBehavior = require('org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior')
TopViewCharacterInterface = java_lazy('org.allbinary.game.behavior.topview.TopViewCharacterInterface')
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
GeographicMapTopViewGameLayerBehavior2.__index = GeographicMapTopViewGameLayerBehavior2
GeographicMapTopViewGameLayerBehavior2.className = 'GeographicMapTopViewGameLayerBehavior2'
GeographicMapTopViewGameLayerBehavior2.javaClassName = 'org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior2'
setmetatable(GeographicMapTopViewGameLayerBehavior2, {__index: GeographicMapTopViewLayerBehavior})
GeographicMapTopViewGameLayerBehavior2._init_fields = =>
  self.gravityUtil = GravityUtil.getInstance()
  self.geographicMapBehavior = MultiGeographicMapBehavior.new()
  if self.autoStepBlocks == nil
    self.autoStepBlocks = false
  if self.offsetY == nil
    self.offsetY = 0
  self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  return
GeographicMapTopViewGameLayerBehavior2._jinit = (self, maxGravityActionIndex, autoStepBlocks, offsetY) ->
  java_super_init(GeographicMapTopViewLayerBehavior, self, maxGravityActionIndex)
  GeographicMapTopViewGameLayerBehavior2._init_fields(self)
  self.autoStepBlocks = autoStepBlocks
  self.offsetY = offsetY
  return self
GeographicMapTopViewGameLayerBehavior2.new = (...) ->
  self = setmetatable({}, GeographicMapTopViewGameLayerBehavior2)
  GeographicMapTopViewGameLayerBehavior2._jinit(self, ...)
  return self
GeographicMapTopViewGameLayerBehavior2.gravity = (velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) =>
  if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    self.geographicMapBehavior\getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
    hasSolidBlock = self\hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
    if not (hasSolidBlock)
      self.gravityUtil\process(velocityProperties, self.gravityUtil.GAME_GRAVITY_VELOCITY)
      velocityProperties\limitXYToForwardAndReverseMaxVelocity()
      self\gravity()
    else
      nil
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'VelocityProperties')) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table'))) and (java_a3 == nil or (type(java_a3) == 'table' and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == 'table'))) and (java_a4 == nil or java_is(java_a4, 'GeographicMapCellPosition'))
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'gravity', 4, jm_fn_3)
GeographicMapTopViewGameLayerBehavior2.getPositionTopLeft = (geographicMapInterfaceArray, layer, x, y) =>
  xCellPosition = layer\getXP() + (-x)
  yCellPosition = layer\getYP() + (-y)
  return geographicMapInterfaceArray[1]\getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayer')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'getPositionTopLeft', 4, jm_fn_4)
GeographicMapTopViewGameLayerBehavior2.getPositionTopRight = (geographicMapInterfaceArray, layer, x, y) =>
  xCellPosition = layer\getXP() + (-x) + layer\getWidth()
  yCellPosition = layer\getYP() + (-y)
  return geographicMapInterfaceArray[1]\getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayer')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'getPositionTopRight', 4, jm_fn_5)
GeographicMapTopViewGameLayerBehavior2.getPositionBottomLeft = (geographicMapInterfaceArray, layer, x, y) =>
  xCellPosition = layer\getXP() + (-x)
  yCellPosition = layer\getYP() + (-y) + layer\getHeight()
  return geographicMapInterfaceArray[1]\getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayer')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'getPositionBottomLeft', 4, jm_fn_6)
GeographicMapTopViewGameLayerBehavior2.getPositionBottomRight = (geographicMapInterfaceArray, layer, x, y) =>
  xCellPosition = layer\getXP() + (-x) + layer\getWidth()
  yCellPosition = layer\getYP() + (-y) + layer\getHeight()
  return geographicMapInterfaceArray[1]\getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayer')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'getPositionBottomRight', 4, jm_fn_7)
GeographicMapTopViewGameLayerBehavior2.getLeftPosition = (geographicMapInterfaceArray, layer) =>
  xCellPosition = layer\getXP()
  yCellPosition = layer\getYP() + layer\getHeight()
  return geographicMapInterfaceArray[1]\getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayer'))
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'getLeftPosition', 2, jm_fn_8)
GeographicMapTopViewGameLayerBehavior2.getRightPosition = (geographicMapInterfaceArray, layer) =>
  xCellPosition = layer\getXP() + layer\getWidth()
  yCellPosition = layer\getYP() + layer\getHeight()
  return geographicMapInterfaceArray[1]\getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayer'))
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'getRightPosition', 2, jm_fn_9)
GeographicMapTopViewGameLayerBehavior2.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation = (geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) =>
  geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  topLeftGeographicMapCellPosition = self\getPositionTopLeft(geographicMapInterfaceArray, layer, x, y)
  geographicMapCellPosition = self\getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties, layer)
  if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  topRightGeographicMapCellPosition = self\getPositionTopRight(geographicMapInterfaceArray, layer, x, y)
  geographicMapCellPosition = self\getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties, layer)
  if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  bottomLeftGeographicMapCellPosition = self\getPositionBottomLeft(geographicMapInterfaceArray, layer, x, y)
  geographicMapCellPosition = self\getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties, layer)
  if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  bottomRightGeographicMapCellPosition = self\getPositionBottomRight(geographicMapInterfaceArray, layer, x, y)
  geographicMapCellPosition = self\getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties, layer)
  if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    nil
  else
    nil
  return geographicMapCellPosition
do
  jm_fn_10 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table'))) and (java_a3 == nil or java_is(java_a3, 'VelocityProperties')) and (java_a4 == nil or java_is(java_a4, 'AllBinaryLayer')) and type(java_a5) == 'number' and type(java_a6) == 'number'
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation', 6, jm_fn_10)
GeographicMapTopViewGameLayerBehavior2.getGeographicMapCellPositionIfNotSolidBlockOrOffMap = (geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer) =>
  if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    possibleStepGeographicMapCellPosition = geographicMapCellPosition
    tiledLayer = geographicMapInterfaceArray[1]\getAllBinaryTiledLayer()
    if possibleStepGeographicMapCellPosition\getColumn() > 0 and possibleStepGeographicMapCellPosition\getRow() > 0 and possibleStepGeographicMapCellPosition\getColumn() < tiledLayer\getColumns() and possibleStepGeographicMapCellPosition\getRow() < tiledLayer\getRows()
      self.geographicMapBehavior\getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
      hasSolidBlock = self\hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
      hasOffMap = self\isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
      if hasSolidBlock or hasOffMap
        self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      else
        self.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition
        return possibleStepGeographicMapCellPosition
  else
    nil
  self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
do
  jm_fn_11 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table'))) and (java_a3 == nil or java_is(java_a3, 'GeographicMapCellPosition')) and (java_a4 == nil or java_is(java_a4, 'VelocityProperties')) and (java_a5 == nil or java_is(java_a5, 'AllBinaryLayer'))
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'getGeographicMapCellPositionIfNotSolidBlockOrOffMap', 5, jm_fn_11)
GeographicMapTopViewGameLayerBehavior2.moveAndLand = (geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y) =>
  if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    topViewCharacterInterface = (layer)
    topViewCharacterInterface\terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
  else
    nil
  return
do
  jm_fn_12 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table'))) and (java_a3 == nil or java_is(java_a3, 'GeographicMapCellPosition')) and (java_a4 == nil or java_is(java_a4, 'VelocityProperties')) and (java_a5 == nil or java_is(java_a5, 'AllBinaryLayer')) and type(java_a6) == 'number' and type(java_a7) == 'number'
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'moveAndLand', 7, jm_fn_12)
GeographicMapTopViewGameLayerBehavior2.move = (geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) =>
  geographicMapCellPosition = self\getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
  self\moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
  if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    return false
  else
    return true
  return
do
  jm_fn_13 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table'))) and (java_a3 == nil or java_is(java_a3, 'VelocityProperties')) and (java_a4 == nil or java_is(java_a4, 'AllBinaryLayer')) and type(java_a5) == 'number' and type(java_a6) == 'number'
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'move', 6, jm_fn_13)
GeographicMapTopViewGameLayerBehavior2.left = (geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) =>
  geographicMapCellPosition = self\getLeftPosition(geographicMapInterfaceArray, layer)
  if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[1]\getGeographicMapCellPositionFactory()\getAt(geographicMapCellPosition\getColumn(), geographicMapCellPosition\getRow() - 1)
    self.geographicMapBehavior\getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
    hasSolidBlock = self\hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
    if hasSolidBlock
      if self.autoStepBlocks
        topViewCharacterInterface = (layer)
        topViewCharacterInterface\leftp()
      else
        velocityProperties\getVelocityXBasicDecimalP()\setint(0)
    else
      topViewCharacterInterface = (layer)
      topViewCharacterInterface\leftp()
  return
do
  jm_fn_14 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table'))) and (java_a3 == nil or java_is(java_a3, 'VelocityProperties')) and (java_a4 == nil or java_is(java_a4, 'AllBinaryLayer'))
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'left', 4, jm_fn_14)
GeographicMapTopViewGameLayerBehavior2.right = (geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) =>
  geographicMapCellPosition = self\getRightPosition(geographicMapInterfaceArray, layer)
  if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[1]\getGeographicMapCellPositionFactory()\getAt(geographicMapCellPosition\getColumn(), geographicMapCellPosition\getRow() - 1)
    self.geographicMapBehavior\getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
    hasSolidBlock = self\hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
    if hasSolidBlock
      if self.autoStepBlocks
        topViewCharacterInterface = (layer)
        topViewCharacterInterface\rightp()
      else
        velocityProperties\getVelocityXBasicDecimalP()\setint(0)
    else
      topViewCharacterInterface = (layer)
      topViewCharacterInterface\rightp()
  return
do
  jm_fn_15 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table'))) and (java_a3 == nil or java_is(java_a3, 'VelocityProperties')) and (java_a4 == nil or java_is(java_a4, 'AllBinaryLayer'))
  java_overload(GeographicMapTopViewGameLayerBehavior2, 'right', 4, jm_fn_15)
return GeographicMapTopViewGameLayerBehavior2

