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
-- package org.allbinary.media.graphics.geography.map.racetrack
CustomMapGenerator = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator'] = CustomMapGenerator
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
AdvancedRTSGameLayer = java_lazy('org.allbinary.game.layer.AdvancedRTSGameLayer')
WaypointLayer = java_lazy('org.allbinary.game.layer.waypoint.WaypointLayer')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
DropCellPositionHistory = java_lazy('org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory')
CustomMapGeneratorBase = require('org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase')
RaceTrackGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
CustomMapGenerator.__index = CustomMapGenerator
CustomMapGenerator.className = 'CustomMapGenerator'
CustomMapGenerator.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator'
setmetatable(CustomMapGenerator, {__index: CustomMapGeneratorBase})
CustomMapGenerator._init_fields = =>
  if self.customMapArray == nil
    self.customMapArray = nil
  if self.raceTrackGeographicMap == nil
    self.raceTrackGeographicMap = nil
  if self.geographicMapCellTypeFactory == nil
    self.geographicMapCellTypeFactory = nil
  self.dropCellPositionHistory = DropCellPositionHistory.getInstance()
  return
CustomMapGenerator._jinit = (self, raceTrackGeographicMap) ->
  java_super_init(CustomMapGeneratorBase, self)
  CustomMapGenerator._init_fields(self)
  self.raceTrackGeographicMap = raceTrackGeographicMap
  self.geographicMapCellTypeFactory = self.raceTrackGeographicMap\getGeographicMapCellTypeFactory()
  mapArray = raceTrackGeographicMap\getRaceTrackData()\getMapArray()
  size2 = (mapArray[1].n or (#mapArray[1]))
  self.customMapArray = java_new_array(0, (mapArray.n or (#mapArray)), size2)
  if (not rawequal((mapArray.n or (#mapArray)), (self.customMapArray.n or (#self.customMapArray)))) or (not rawequal((mapArray[1].n or (#mapArray[1])), (self.customMapArray[1].n or (#self.customMapArray[1]))))
    error(require('java.lang.Exception').new('Array Incorrect'), 0)
  return self
CustomMapGenerator.new = (...) ->
  self = setmetatable({}, CustomMapGenerator)
  CustomMapGenerator._jinit(self, ...)
  return self
CustomMapGenerator.copyMapIntoCustomMap = =>
  mapArray = self.raceTrackGeographicMap\getRaceTrackData()\getMapArray()
  startIndex2 = (mapArray[1].n or (#mapArray[1])) - 1
  for index = (mapArray.n or (#mapArray)) - 1, 0, -1
    for index2 = startIndex2, 0, -1
      self.customMapArray[index + 1][index2 + 1] = self\getCustomType(index2, index, mapArray[index + 1][index2 + 1])
  return
java_overload(CustomMapGenerator, 'copyMapIntoCustomMap', 0)
CustomMapGenerator.getCustomType = (column, row, currentType) =>
  emptyType = self.geographicMapCellTypeFactory\getEmptyType()
  geographicMapCellPositionFactory = self.raceTrackGeographicMap\getGeographicMapCellPositionFactory()
  cellPosition = geographicMapCellPositionFactory\getAt(column, row)
  if self.dropCellPositionHistory\isCellPositionWithDrop(cellPosition)
    layer = self.dropCellPositionHistory\getLayerInterface(cellPosition)
    if rawequal(layer, AllBinaryLayer.NULL_ALLBINARY_LAYER)
      return emptyType
    rtsLayer = layer
    if not (rawequal(rtsLayer\getType(), WaypointLayer.getStaticType()))
      return emptyType
  return currentType
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CustomMapGenerator, 'getCustomType', 3, jm_fn_4)
CustomMapGenerator.getCustomMapArray = =>
  return self.customMapArray
java_overload(CustomMapGenerator, 'getCustomMapArray', 0)
return CustomMapGenerator

