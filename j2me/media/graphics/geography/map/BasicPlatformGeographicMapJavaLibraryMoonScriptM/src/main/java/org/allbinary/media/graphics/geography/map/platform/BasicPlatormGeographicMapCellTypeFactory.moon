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
-- package org.allbinary.media.graphics.geography.map.platform
BasicPlatormGeographicMapCellTypeFactory = {}
package.loaded['org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellTypeFactory'] = BasicPlatormGeographicMapCellTypeFactory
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
Enumeration = java_lazy('java.util.Enumeration')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCellTypeFactory = require('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
EnumerationUtil = java_lazy('org.allbinary.util.EnumerationUtil')
BasicPlatormGeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType')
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
BasicPlatormGeographicMapCellTypeFactory.__index = BasicPlatormGeographicMapCellTypeFactory
BasicPlatormGeographicMapCellTypeFactory.className = 'BasicPlatormGeographicMapCellTypeFactory'
BasicPlatormGeographicMapCellTypeFactory.javaClassName = 'org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellTypeFactory'
setmetatable(BasicPlatormGeographicMapCellTypeFactory, {__index: GeographicMapCellTypeFactory})
BasicPlatormGeographicMapCellTypeFactory._init_fields = =>
  self.enumerationUtil = EnumerationUtil.getInstance()
  if self.BLOCK_CELL_TYPE == nil
    self.BLOCK_CELL_TYPE = nil
  if self.JUMP_THRU_CELL_TYPE == nil
    self.JUMP_THRU_CELL_TYPE = nil
  if self.LADDER_CELL_TYPE == nil
    self.LADDER_CELL_TYPE = nil
  if self.maxTileId == nil
    self.maxTileId = 0
  return
BasicPlatormGeographicMapCellTypeFactory._jinit = (self, tileTypeToTileIdsMap, maxTileId) ->
  java_super_init(GeographicMapCellTypeFactory, self)
  BasicPlatormGeographicMapCellTypeFactory._init_fields(self)
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(commonStrings.START, self, commonStrings.INIT)
  self.maxTileId = maxTileId
  GeographicMapCellType.new(0, 0)
  BLOCK_CELL_TYPE = BasicPlatormGeographicMapCellType.createType(1)
  JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE
  LADDER_CELL_TYPE = BLOCK_CELL_TYPE
  PLATFORM = 'Platform'
  JUMP_TRHU = 'JumpThru'
  LADDER = 'Ladder'
  enumeration = tileTypeToTileIdsMap\keys()
  idsWithTypeList = nil
  key = nil
  basicPlatormGeographicMapCellType = nil
  while self.enumerationUtil\hasMoreElements(enumeration)
    key = self.enumerationUtil\nextElement(enumeration)
    self.logUtil\putF(key, self, commonStrings.INIT)
    idsWithTypeList = tileTypeToTileIdsMap\get(key)
    basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType.new(idsWithTypeList)
    if (key == PLATFORM)
      BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
    if (key == JUMP_TRHU)
      JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType
    if (key == LADDER)
      LADDER_CELL_TYPE = basicPlatormGeographicMapCellType
  self.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
  self.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE
  self.LADDER_CELL_TYPE = LADDER_CELL_TYPE
  GeographicMapCellType.new(self.maxTileId - 1, 0)
  GeographicMapCellType.new(self.maxTileId - 2, 0)
  return self
BasicPlatormGeographicMapCellTypeFactory.new = (...) ->
  self = setmetatable({}, BasicPlatormGeographicMapCellTypeFactory)
  BasicPlatormGeographicMapCellTypeFactory._jinit(self, ...)
  return self
BasicPlatormGeographicMapCellTypeFactory.getStartType = =>
  return self.maxTileId - 1
java_overload(BasicPlatormGeographicMapCellTypeFactory, 'getStartType', 0)
BasicPlatormGeographicMapCellTypeFactory.getEndType = =>
  return self.maxTileId - 2
java_overload(BasicPlatormGeographicMapCellTypeFactory, 'getEndType', 0)
BasicPlatormGeographicMapCellTypeFactory.getEmptyType = =>
  return 0
java_overload(BasicPlatormGeographicMapCellTypeFactory, 'getEmptyType', 0)
BasicPlatormGeographicMapCellTypeFactory.isPath = (cellType) =>
  if rawequal(cellType\getType(), 0)
    return true
  return false
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellType'))
  java_overload(BasicPlatormGeographicMapCellTypeFactory, 'isPath', 1, jm_fn_3)
return BasicPlatormGeographicMapCellTypeFactory

