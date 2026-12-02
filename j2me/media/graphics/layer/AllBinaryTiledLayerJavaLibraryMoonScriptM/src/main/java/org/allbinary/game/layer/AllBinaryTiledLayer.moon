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
-- package org.allbinary.game.layer
AllBinaryTiledLayer = {}
package.loaded['org.allbinary.game.layer.AllBinaryTiledLayer'] = AllBinaryTiledLayer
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PaintableInterface = java_lazy('org.allbinary.graphics.paint.PaintableInterface')
Layer = require('org.allbinary.layer.Layer')
NamedInterface = java_lazy('org.allbinary.layer.NamedInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
AllBinaryTiledLayer.__index = AllBinaryTiledLayer
AllBinaryTiledLayer.className = 'AllBinaryTiledLayer'
AllBinaryTiledLayer.javaClassName = 'org.allbinary.game.layer.AllBinaryTiledLayer'
setmetatable(AllBinaryTiledLayer, {__index: Layer})
AllBinaryTiledLayer.java_implements = ' NamedInterface PaintableInterface '
AllBinaryTiledLayer.java_interfaces = ->
  return {NamedInterface, PaintableInterface}
AllBinaryTiledLayer._init_fields = =>
  if self.cellWidth == nil
    self.cellWidth = 0
  if self.cellHeight == nil
    self.cellHeight = 0
  if self.halfWidth == nil
    self.halfWidth = 0
  if self.halfHeight == nil
    self.halfHeight = 0
  if self.halfCellWidth == nil
    self.halfCellWidth = 0
  if self.halfCellHeight == nil
    self.halfCellHeight = 0
  if self.dataId == nil
    self.dataId = nil
  return
AllBinaryTiledLayer._jinit = (self, dataId, width, height, cellWidth, cellHeight) ->
  java_super_init(Layer, self, 0, 0)
  AllBinaryTiledLayer._init_fields(self)
  self.dataId = dataId
  self\setLayerWidth(width)
  self\setLayerHeight(height)
  java_super(Layer, 'setPosition', 3)(self, 0, 0, 0)
  self.cellWidth = cellWidth
  self.cellHeight = cellHeight
  self.halfWidth = (((self\getWidth()) // (1 << (1))))
  self.halfHeight = (((self\getHeight()) // (1 << (1))))
  self.halfCellWidth = (((cellWidth) // (1 << (1))))
  self.halfCellHeight = (((cellHeight) // (1 << (1))))
  return self
AllBinaryTiledLayer.new = (...) ->
  self = setmetatable({}, AllBinaryTiledLayer)
  AllBinaryTiledLayer._jinit(self, ...)
  return self
AllBinaryTiledLayer.setCells = (mapTwoDArray) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Start: r: ')
  stringBuffer\appendint((mapTwoDArray.n or (#mapTwoDArray)))
  stringBuffer\append(' c: ')
  stringBuffer\appendint((mapTwoDArray[1].n or (#mapTwoDArray[1])))
  stringBuffer\append(' rows: ')
  stringBuffer\appendint(self\getRows())
  stringBuffer\append(' columns: ')
  stringBuffer\appendint(self\getColumns())
  self.logUtil\putF(tostring(stringBuffer), self, 'setCells')
  rows = self\getRows()
  columns = self\getColumns()
  for col = 0, columns - 1
    for row = 0, rows - 1
      self\setCell(col, row, mapTwoDArray[row + 1][col + 1])
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(AllBinaryTiledLayer, 'setCells', 1, jm_fn_3)
AllBinaryTiledLayer.updateCells = (mapTwoDArray, fromTileId, toTileId) =>
  rows = self\getRows()
  columns = self\getColumns()
  for col = 0, columns - 1
    for row = 0, rows - 1
      if rawequal(fromTileId, mapTwoDArray[row + 1][col + 1])
        mapTwoDArray[row + 1][col + 1] = toTileId
        self\setCell(col, row, mapTwoDArray[row + 1][col + 1])
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryTiledLayer, 'updateCells', 3, jm_fn_4)
AllBinaryTiledLayer.getName = =>
  return (getmetatable(self).javaClassName or getmetatable(self).className)
java_overload(AllBinaryTiledLayer, 'getName', 0)
AllBinaryTiledLayer.paint = (graphics) =>
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryTiledLayer, 'paint', 1, jm_fn_5)
AllBinaryTiledLayer.paintThreed = (graphics) =>
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryTiledLayer, 'paintThreed', 1, jm_fn_6)
AllBinaryTiledLayer.getX2 = =>
  return self.x + self\getWidth()
java_overload(AllBinaryTiledLayer, 'getX2', 0)
AllBinaryTiledLayer.getY2 = =>
  return self.y + self\getHeight()
java_overload(AllBinaryTiledLayer, 'getY2', 0)
AllBinaryTiledLayer.getZ2 = =>
  return java_int((self.z + self\getDepth()))
java_overload(AllBinaryTiledLayer, 'getZ2', 0)
AllBinaryTiledLayer.getCellWidth = =>
  return self.cellWidth
java_overload(AllBinaryTiledLayer, 'getCellWidth', 0)
AllBinaryTiledLayer.getCellHeight = =>
  return self.cellHeight
java_overload(AllBinaryTiledLayer, 'getCellHeight', 0)
AllBinaryTiledLayer.getCell = (col, row) =>
  return -1
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryTiledLayer, 'getCell', 2, jm_fn_7)
AllBinaryTiledLayer.getColumns = =>
  return -1
java_overload(AllBinaryTiledLayer, 'getColumns', 0)
AllBinaryTiledLayer.getRows = =>
  return -1
java_overload(AllBinaryTiledLayer, 'getRows', 0)
AllBinaryTiledLayer.setCell = (col, row, tileIndex) =>
  return
do
  jm_fn_8 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryTiledLayer, 'setCell', 3, jm_fn_8)
AllBinaryTiledLayer.getHalfWidth = =>
  return self.halfWidth
java_overload(AllBinaryTiledLayer, 'getHalfWidth', 0)
AllBinaryTiledLayer.getHalfHeight = =>
  return self.halfHeight
java_overload(AllBinaryTiledLayer, 'getHalfHeight', 0)
AllBinaryTiledLayer.getDataId = =>
  return self.dataId
java_overload(AllBinaryTiledLayer, 'getDataId', 0)
AllBinaryTiledLayer.getHalfCellWidth = =>
  return self.halfCellWidth
java_overload(AllBinaryTiledLayer, 'getHalfCellWidth', 0)
AllBinaryTiledLayer.getHalfCellHeight = =>
  return self.halfCellHeight
java_overload(AllBinaryTiledLayer, 'getHalfCellHeight', 0)
AllBinaryTiledLayer.isOnTileLayer = (column, row) =>
  if self\getColumns() > column and self\getRows() > row and row >= 0 and column >= 0
    return true
  else
    return false
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryTiledLayer, 'isOnTileLayer', 2, jm_fn_9)
AllBinaryTiledLayer.getAnimatedTile = (animationTileIndex) =>
  return animationTileIndex
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryTiledLayer, 'getAnimatedTile', 1, jm_fn_10)
return AllBinaryTiledLayer

