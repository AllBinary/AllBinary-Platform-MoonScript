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
-- package org.allbinary.media.graphics.geography.map.racetrack
RaceTrackGeographicMap = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap'] = RaceTrackGeographicMap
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellPositionBaseFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory')
GeographicMapCellPositionFactoryInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
BaseRaceTrackGeographicMap = require('org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap')
AllBinaryTiledLayerFactoryInterface = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface')
BasicGeographicMapFactory = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory')
CustomMapGeneratorBase = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase')
CustomMapGeneratorBaseFactory = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory')
RaceTrackData = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData')
RaceTrackInfo = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo')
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
RaceTrackGeographicMap.__index = RaceTrackGeographicMap
RaceTrackGeographicMap.className = 'RaceTrackGeographicMap'
RaceTrackGeographicMap.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap'
setmetatable(RaceTrackGeographicMap, {__index: BaseRaceTrackGeographicMap})
RaceTrackGeographicMap._init_fields = =>
  if self.customMapGenerator == nil
    self.customMapGenerator = nil
  return
RaceTrackGeographicMap._jinit = (self, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory) ->
  java_super_init(BaseRaceTrackGeographicMap, self, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface\getInstance(raceTrackInfo, raceTrackData), BasicGeographicMapFactory.new()\getInstance(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
  RaceTrackGeographicMap._init_fields(self)
  self.customMapGenerator = customMapGeneratorBaseFactory\create(self)
  return self
RaceTrackGeographicMap.new = (...) ->
  self = setmetatable({}, RaceTrackGeographicMap)
  RaceTrackGeographicMap._jinit(self, ...)
  return self
RaceTrackGeographicMap.getCustomMapGenerator = =>
  return self.customMapGenerator
java_overload(RaceTrackGeographicMap, 'getCustomMapGenerator', 0)
RaceTrackGeographicMap.isValid = (geographicMapCellPosition) =>
  customMapArray = self.customMapGenerator\getCustomMapArray()
  if geographicMapCellPosition\getColumn() >= (customMapArray[1].n or (#customMapArray[1]))
    stringBuffer = StringMaker.new()
    stringBuffer\append('Column: ')
    stringBuffer\appendint(java_int(geographicMapCellPosition\getColumn()))
    stringBuffer\append(' not in: ')
    stringBuffer\appendint((customMapArray[1].n or (#customMapArray[1])))
    self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.IS_VALID)
    if rawequal(geographicMapCellPosition\getColumn(), (customMapArray[1].n or (#customMapArray[1])))
      return true
    else
      return false
  elseif geographicMapCellPosition\getRow() > (customMapArray.n or (#customMapArray))
    stringBuffer = StringMaker.new()
    stringBuffer\append('Row: ')
    stringBuffer\appendint(java_int(geographicMapCellPosition\getRow()))
    stringBuffer\append(' not in: ')
    stringBuffer\appendint((customMapArray.n or (#customMapArray)))
    self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.IS_VALID)
    if rawequal(geographicMapCellPosition\getRow(), (customMapArray.n or (#customMapArray)))
      return true
    else
      return false
  return true
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(RaceTrackGeographicMap, 'isValid', 1, jm_fn_3)
return RaceTrackGeographicMap

