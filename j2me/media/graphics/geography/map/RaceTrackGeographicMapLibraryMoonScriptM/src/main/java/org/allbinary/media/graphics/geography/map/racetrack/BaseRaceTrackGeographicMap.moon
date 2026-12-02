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
BaseRaceTrackGeographicMap = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap'] = BaseRaceTrackGeographicMap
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BasicGeographicMap = require('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPositionBaseFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory')
GeographicMapCellPositionFactoryInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
RaceTrackGeographicMapInterface = require('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface')
RaceTrackData = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData')
RaceTrackInfo = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo')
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
BaseRaceTrackGeographicMap.__index = BaseRaceTrackGeographicMap
BaseRaceTrackGeographicMap.className = 'BaseRaceTrackGeographicMap'
BaseRaceTrackGeographicMap.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap'
setmetatable(BaseRaceTrackGeographicMap, {__index: BasicGeographicMap})
BaseRaceTrackGeographicMap.java_implements = ' RaceTrackGeographicMapInterface '
BaseRaceTrackGeographicMap.java_interfaces = ->
  return {RaceTrackGeographicMapInterface}
BaseRaceTrackGeographicMap._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.raceTrackInfo == nil
    self.raceTrackInfo = nil
  if self.raceTrackData == nil
    self.raceTrackData = nil
  if self.miniGeographicMap == nil
    self.miniGeographicMap = nil
  return
BaseRaceTrackGeographicMap._jinit = (self, raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) ->
  java_super_init(BasicGeographicMap, self, raceTrackInfo\getId(), raceTrackInfo\getName(), raceTrackData\getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo\getForegroundBasicColor(), raceTrackInfo\getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
  BaseRaceTrackGeographicMap._init_fields(self)
  self.raceTrackInfo = raceTrackInfo
  self.raceTrackData = raceTrackData
  self.miniGeographicMap = miniGeographicMap
  miniTiledLayer = self.miniGeographicMap\getAllBinaryTiledLayer()
  if not rawequal(miniTiledLayer\getColumns(), self\getGeographicMapCellPositionFactory()\getColumns())
    error = tostring(StringMaker.new()\append('RaceTrackMap has incorrect Mini Map columns: ')\appendint(java_int(miniTiledLayer\getColumns()))\append(' != ')\appendint(java_int(self\getGeographicMapCellPositionFactory()\getColumns())))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR)
    error(require('java.lang.Exception').new(error), 0)
  if not rawequal(miniTiledLayer\getRows(), self\getGeographicMapCellPositionFactory()\getRows())
    error = 'RaceTrackMap has incorrect Mini Map rows'
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR)
    error(require('java.lang.Exception').new(error), 0)
  return self
BaseRaceTrackGeographicMap.new = (...) ->
  self = setmetatable({}, BaseRaceTrackGeographicMap)
  BaseRaceTrackGeographicMap._jinit(self, ...)
  return self
BaseRaceTrackGeographicMap.getRaceTrackInfo = =>
  return self.raceTrackInfo
java_overload(BaseRaceTrackGeographicMap, 'getRaceTrackInfo', 0)
BaseRaceTrackGeographicMap.setRaceTrackInfo = (aRaceTrackInfo) =>
  self.raceTrackInfo = aRaceTrackInfo
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RaceTrackInfo'))
  java_overload(BaseRaceTrackGeographicMap, 'setRaceTrackInfo', 1, jm_fn_4)
BaseRaceTrackGeographicMap.setMiniBasicGeographicMap = (miniBasicGeographicMap) =>
  self.miniGeographicMap = miniBasicGeographicMap
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicGeographicMap'))
  java_overload(BaseRaceTrackGeographicMap, 'setMiniBasicGeographicMap', 1, jm_fn_5)
BaseRaceTrackGeographicMap.getMiniBasicGeographicMap = =>
  return self.miniGeographicMap
java_overload(BaseRaceTrackGeographicMap, 'getMiniBasicGeographicMap', 0)
BaseRaceTrackGeographicMap.getRaceTrackData = =>
  return self.raceTrackData
java_overload(BaseRaceTrackGeographicMap, 'getRaceTrackData', 0)
BaseRaceTrackGeographicMap.setRaceTrackData = (raceTrackData) =>
  self.raceTrackData = raceTrackData
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RaceTrackData'))
  java_overload(BaseRaceTrackGeographicMap, 'setRaceTrackData', 1, jm_fn_6)
BaseRaceTrackGeographicMap.getId = =>
  return java_super(BasicGeographicMap, 'getId', 0)(self)
java_overload(BaseRaceTrackGeographicMap, 'getId', 0)
BaseRaceTrackGeographicMap.getName = =>
  return java_super(BasicGeographicMap, 'getName', 0)(self)
java_overload(BaseRaceTrackGeographicMap, 'getName', 0)
BaseRaceTrackGeographicMap.reset = =>
  java_super(BasicGeographicMap, 'reset', 0)(self)
  return
java_overload(BaseRaceTrackGeographicMap, 'reset', 0)
BaseRaceTrackGeographicMap.getAllBinaryTiledLayer = =>
  return java_super(BasicGeographicMap, 'getAllBinaryTiledLayer', 0)(self)
java_overload(BaseRaceTrackGeographicMap, 'getAllBinaryTiledLayer', 0)
BaseRaceTrackGeographicMap.getCellTypeFromMapCellTypeInt = (cellTypeId) =>
  return java_super(BasicGeographicMap, 'getCellTypeFromMapCellTypeInt', 1)(self, cellTypeId)
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BaseRaceTrackGeographicMap, 'getCellTypeFromMapCellTypeInt', 1, jm_fn_7)
BaseRaceTrackGeographicMap.getCellTypeAt = (cellPosition) =>
  return java_super(BasicGeographicMap, 'getCellTypeAt', 1)(self, cellPosition)
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(BaseRaceTrackGeographicMap, 'getCellTypeAt', 1, jm_fn_8)
BaseRaceTrackGeographicMap.getForegroundBasicColor = =>
  return java_super(BasicGeographicMap, 'getForegroundBasicColor', 0)(self)
java_overload(BaseRaceTrackGeographicMap, 'getForegroundBasicColor', 0)
BaseRaceTrackGeographicMap.getBackgroundBasicColor = =>
  return java_super(BasicGeographicMap, 'getBackgroundBasicColor', 0)(self)
java_overload(BaseRaceTrackGeographicMap, 'getBackgroundBasicColor', 0)
return BaseRaceTrackGeographicMap

