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
-- package org.allbinary.media.graphics.geography.map.topview
BasicTopViewGeographicMapCellTypeFactory = {}
package.loaded['org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory'] = BasicTopViewGeographicMapCellTypeFactory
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCellTypeFactory = require('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
RaceTrackGeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
BasicTopViewGeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType')
BasicTopViewGeographicMapStrings = java_lazy('org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings')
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
BasicTopViewGeographicMapCellTypeFactory.__index = BasicTopViewGeographicMapCellTypeFactory
BasicTopViewGeographicMapCellTypeFactory.className = 'BasicTopViewGeographicMapCellTypeFactory'
BasicTopViewGeographicMapCellTypeFactory.javaClassName = 'org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory'
setmetatable(BasicTopViewGeographicMapCellTypeFactory, {__index: GeographicMapCellTypeFactory})
BasicTopViewGeographicMapCellTypeFactory._init_fields = =>
  if self.BLOCK_CELL_TYPE == nil
    self.BLOCK_CELL_TYPE = nil
  if self.OFF_MAP_CELL_TYPE == nil
    self.OFF_MAP_CELL_TYPE = nil
  if self.FLOOR_CELL_TYPE == nil
    self.FLOOR_CELL_TYPE = nil
  if self.DOOR_CELL_TYPE == nil
    self.DOOR_CELL_TYPE = nil
  if self.STAIRS_UP_CELL_TYPE == nil
    self.STAIRS_UP_CELL_TYPE = nil
  if self.STAIRS_DOWN_CELL_TYPE == nil
    self.STAIRS_DOWN_CELL_TYPE = nil
  if self.OTHER_CELL_TYPE == nil
    self.OTHER_CELL_TYPE = nil
  if self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory == nil
    self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory = 0
  return
BasicTopViewGeographicMapCellTypeFactory._jinit = (self, tileTypeToTileIdsMap, maxTileId) ->
  java_super_init(GeographicMapCellTypeFactory, self)
  BasicTopViewGeographicMapCellTypeFactory._init_fields(self)
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(commonStrings.START, self, commonStrings.CONSTRUCTOR)
  self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory = maxTileId
  basicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings.getInstance()
  geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
  geographicMapCellTypeArray = geographicMapCellTypeFactory\getGeographicMapCellTypeArray()
  type = 0
  if rawequal(geographicMapCellTypeArray[type + 1], nil)
    RaceTrackGeographicMapCellType.new(CommonStrings.getInstance().UNKNOWN, type, 999, 0)
  else
    nil
  BLOCK_CELL_TYPE = BasicTopViewGeographicMapCellType.createType(basicTopViewGeographicMapStrings.DEFAULT, 1, 1)
  OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE
  FLOOR_CELL_TYPE = BLOCK_CELL_TYPE
  DOOR_CELL_TYPE = BLOCK_CELL_TYPE
  STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE
  STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE
  OTHER_CELL_TYPE = BLOCK_CELL_TYPE
  keyArray = HashtableUtil.getInstance()\getKeysAsArray(tileTypeToTileIdsMap)
  size = (keyArray.n or (#keyArray))
  idsWithTypeList = nil
  key = nil
  basicPlatormGeographicMapCellType = nil
  for index = 0, size - 1
    key = keyArray[index + 1]
    idsWithTypeList = tileTypeToTileIdsMap\get(key)
    if (key == basicTopViewGeographicMapStrings.WALL)
      basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000)
      BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
    elseif (key == basicTopViewGeographicMapStrings.OFF_MAP)
      basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001)
      OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType
    elseif (key == basicTopViewGeographicMapStrings.FLOOR)
      basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1)
      FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType
    elseif (key == basicTopViewGeographicMapStrings.DOOR)
      basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1)
      DOOR_CELL_TYPE = basicPlatormGeographicMapCellType
    elseif (key == basicTopViewGeographicMapStrings.STAIRS_UP)
      basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1)
      STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType
    elseif (key == basicTopViewGeographicMapStrings.STAIRS_DOWN)
      basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1)
      STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType
    elseif (key == basicTopViewGeographicMapStrings.OTHER)
      basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1)
      OTHER_CELL_TYPE = basicPlatormGeographicMapCellType
  self.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
  self.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE
  self.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE
  self.DOOR_CELL_TYPE = DOOR_CELL_TYPE
  self.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE
  self.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE
  self.OTHER_CELL_TYPE = OTHER_CELL_TYPE
  type = (((self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if rawequal(geographicMapCellTypeArray[type + 1], nil)
    RaceTrackGeographicMapCellType.new(commonStrings.START, type, 1, 0)
  else
    nil
  type = (((self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if rawequal(geographicMapCellTypeArray[type + 1], nil)
    RaceTrackGeographicMapCellType.new(commonStrings.START, type, 1, 0)
  else
    nil
  return self
BasicTopViewGeographicMapCellTypeFactory.new = (...) ->
  self = setmetatable({}, BasicTopViewGeographicMapCellTypeFactory)
  BasicTopViewGeographicMapCellTypeFactory._jinit(self, ...)
  return self
BasicTopViewGeographicMapCellTypeFactory.getStartType = =>
  return (((self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
java_overload(BasicTopViewGeographicMapCellTypeFactory, 'getStartType', 0, nil, '')
BasicTopViewGeographicMapCellTypeFactory.getEndType = =>
  return (((self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
java_overload(BasicTopViewGeographicMapCellTypeFactory, 'getEndType', 0, nil, '')
BasicTopViewGeographicMapCellTypeFactory.getEmptyType = =>
  return self.FLOOR_CELL_TYPE\getTypes()[1]
java_overload(BasicTopViewGeographicMapCellTypeFactory, 'getEmptyType', 0, nil, '')
BasicTopViewGeographicMapCellTypeFactory.isPath = (cellType) =>
  if self.FLOOR_CELL_TYPE\isType(cellType)
    return true
  return false
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellType'))
  java_overload(BasicTopViewGeographicMapCellTypeFactory, 'isPath', 1, jm_fn_3, 'ClassOrInterfaceType:GeographicMapCellType')
BasicTopViewGeographicMapCellTypeFactory.toString = =>
  return require('allbinary_java').to_string(StringMaker.new()\append('key: WALL/BLOCK_CELL_TYPE: ')\append(require('allbinary_java').to_string(self.BLOCK_CELL_TYPE))\append('key: FLOOR_CELL_TYPE: ')\append(require('allbinary_java').to_string(self.FLOOR_CELL_TYPE))\append('key: OTHER_CELL_TYPE: ')\append(require('allbinary_java').to_string(self.OTHER_CELL_TYPE))\append('key: OFF_MAP_CELL_TYPE: ')\append(require('allbinary_java').to_string(self.OFF_MAP_CELL_TYPE))\append('key: DOOR_CELL_TYPE: ')\append(require('allbinary_java').to_string(self.DOOR_CELL_TYPE))\append('key: STAIRS_DOWN_CELL_TYPE: ')\append(require('allbinary_java').to_string(self.STAIRS_DOWN_CELL_TYPE))\append('key: STAIRS_UP_CELL_TYPE: ')\append(require('allbinary_java').to_string(self.STAIRS_UP_CELL_TYPE)))
java_overload(BasicTopViewGeographicMapCellTypeFactory, 'toString', 0, nil, '')
BasicTopViewGeographicMapCellTypeFactory.__tostring = (self) ->
  return self\toString()
return BasicTopViewGeographicMapCellTypeFactory

