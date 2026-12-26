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
-- package org.allbinary.media.graphics.geography.map
BasicGeographicMap = {}
package.loaded['org.allbinary.media.graphics.geography.map.BasicGeographicMap'] = BasicGeographicMap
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
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
Layer = java_lazy('org.allbinary.layer.Layer')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
SimpleGeographicMap = require('org.allbinary.media.graphics.geography.map.SimpleGeographicMap')
GeographicMapInterface = require('org.allbinary.media.graphics.geography.map.GeographicMapInterface')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellPositionBaseFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory')
GeographicMapCellPositionFactoryInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
BasicGeographicMap.__index = BasicGeographicMap
BasicGeographicMap.className = 'BasicGeographicMap'
BasicGeographicMap.javaClassName = 'org.allbinary.media.graphics.geography.map.BasicGeographicMap'
setmetatable(BasicGeographicMap, {__index: SimpleGeographicMap})
BasicGeographicMap.java_implements = ' GeographicMapInterface '
BasicGeographicMap.java_interfaces = ->
  return {GeographicMapInterface}
BasicGeographicMap._init_fields = =>
  self.mathUtil_pBasicGeographicMap = MathUtil.getInstance()
  if self.geographicMapCellPositionFactory_pBasicGeographicMap == nil
    self.geographicMapCellPositionFactory_pBasicGeographicMap = nil
  if self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap == nil
    self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap = nil
  if self.geographicMapCellTypeFactory_pBasicGeographicMap == nil
    self.geographicMapCellTypeFactory_pBasicGeographicMap = nil
  return
BasicGeographicMap._jinit = (self, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) ->
  java_super_init(SimpleGeographicMap, self, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
  BasicGeographicMap._init_fields(self)
  self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap = geographicMapCellPositionFactoryInterface
  self.geographicMapCellPositionFactory_pBasicGeographicMap = geographicMapCellPositionBaseFactory\getInstance(self)
  self.geographicMapCellTypeFactory_pBasicGeographicMap = geographicMapCellTypeFactory
  return self
BasicGeographicMap.new = (...) ->
  self = setmetatable({}, BasicGeographicMap)
  BasicGeographicMap._jinit(self, ...)
  return self
BasicGeographicMap.getCellPosition = (direction, oldGeographicMapCellPosition) =>
  do
    switch_value = direction
    if switch_value == 0
      return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt((((oldGeographicMapCellPosition\getColumn() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), oldGeographicMapCellPosition\getRow())
    elseif switch_value == 1
      return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt((((oldGeographicMapCellPosition\getColumn() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), oldGeographicMapCellPosition\getRow())
    elseif switch_value == 2
      return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(oldGeographicMapCellPosition\getColumn(), (((oldGeographicMapCellPosition\getRow() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    elseif switch_value == 3
      return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(oldGeographicMapCellPosition\getColumn(), (((oldGeographicMapCellPosition\getRow() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    else
      error(require('java.lang.Exception').new('Only Four Directions'), 0)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(BasicGeographicMap, 'getCellPosition', 2, jm_fn_4, 'INT:,ClassOrInterfaceType:GeographicMapCellPosition')
BasicGeographicMap.getCellPositionNoThrow = (direction, oldGeographicMapCellPosition) =>
  do
    switch_value = direction
    if switch_value == 0
      if (((oldGeographicMapCellPosition\getColumn() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= 0
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt((((oldGeographicMapCellPosition\getColumn() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), oldGeographicMapCellPosition\getRow())
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      if (((oldGeographicMapCellPosition\getColumn() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < self\getAllBinaryTiledLayer()\getColumns()
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt((((oldGeographicMapCellPosition\getColumn() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), oldGeographicMapCellPosition\getRow())
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      if (((oldGeographicMapCellPosition\getRow() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= 0
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(oldGeographicMapCellPosition\getColumn(), (((oldGeographicMapCellPosition\getRow() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      if (((oldGeographicMapCellPosition\getRow() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < self\getAllBinaryTiledLayer()\getRows()
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(oldGeographicMapCellPosition\getColumn(), (((oldGeographicMapCellPosition\getRow() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    elseif switch_value == 1
      if (((oldGeographicMapCellPosition\getColumn() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < self\getAllBinaryTiledLayer()\getColumns()
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt((((oldGeographicMapCellPosition\getColumn() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), oldGeographicMapCellPosition\getRow())
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      if (((oldGeographicMapCellPosition\getRow() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= 0
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(oldGeographicMapCellPosition\getColumn(), (((oldGeographicMapCellPosition\getRow() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      if (((oldGeographicMapCellPosition\getRow() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < self\getAllBinaryTiledLayer()\getRows()
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(oldGeographicMapCellPosition\getColumn(), (((oldGeographicMapCellPosition\getRow() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    elseif switch_value == 2
      if (((oldGeographicMapCellPosition\getRow() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= 0
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(oldGeographicMapCellPosition\getColumn(), (((oldGeographicMapCellPosition\getRow() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      if (((oldGeographicMapCellPosition\getRow() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < self\getAllBinaryTiledLayer()\getRows()
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(oldGeographicMapCellPosition\getColumn(), (((oldGeographicMapCellPosition\getRow() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    elseif switch_value == 3
      if (((oldGeographicMapCellPosition\getRow() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < self\getAllBinaryTiledLayer()\getRows()
        return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(oldGeographicMapCellPosition\getColumn(), (((oldGeographicMapCellPosition\getRow() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      else
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
      return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    else
      return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(BasicGeographicMap, 'getCellPositionNoThrow', 2, jm_fn_5, 'INT:,ClassOrInterfaceType:GeographicMapCellPosition')
BasicGeographicMap.isOfFourDirections = (oldGeographicMapCellPosition, newGeographicMapCellPosition) =>
  for index = 0, 4 - 1
    if rawequal(newGeographicMapCellPosition, self\getCellPositionNoThrow(index, oldGeographicMapCellPosition))
      return true
  return false
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(BasicGeographicMap, 'isOfFourDirections', 2, jm_fn_6, 'ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:GeographicMapCellPosition')
BasicGeographicMap.getCellPositionAtXY = (x, y) =>
  allBinaryTiledLayer = self\getAllBinaryTiledLayer()
  i_column = self.mathUtil_pBasicGeographicMap\abs(java_idiv(x, allBinaryTiledLayer\getCellHeight()))
  i_row = self.mathUtil_pBasicGeographicMap\abs(java_idiv(y, allBinaryTiledLayer\getCellWidth()))
  return self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(i_column, i_row)
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(BasicGeographicMap, 'getCellPositionAtXY', 2, jm_fn_7, 'INT:,INT:')
BasicGeographicMap.getCellPositionAtXYNoThrow = (x, y) =>
  allBinaryTiledLayer = self\getAllBinaryTiledLayer()
  i_column = self.mathUtil_pBasicGeographicMap\abs(java_idiv(x, allBinaryTiledLayer\getCellHeight()))
  i_row = self.mathUtil_pBasicGeographicMap\abs(java_idiv(y, allBinaryTiledLayer\getCellWidth()))
  if allBinaryTiledLayer\getColumns() > i_column and allBinaryTiledLayer\getRows() > i_row
    jm_fn_8 = ->
      do
        return '__jreturn', self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(i_column, i_row)
      return
    try_ok, try_error, try_value = pcall(jm_fn_8)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    if not try_ok
      error(try_error, 0)
    if try_ok and try_error == '__jreturn'
      return try_value
  else
    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(BasicGeographicMap, 'getCellPositionAtXYNoThrow', 2, jm_fn_9, 'INT:,INT:')
BasicGeographicMap.isOnMap = (geographicMapCellPosition) =>
  allBinaryTiledLayer = self\getAllBinaryTiledLayer()
  i_column = geographicMapCellPosition\getColumn()
  i_row = geographicMapCellPosition\getRow()
  if allBinaryTiledLayer\getColumns() > i_column and allBinaryTiledLayer\getRows() > i_row
    return true
  else
    return false
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(BasicGeographicMap, 'isOnMap', 1, jm_fn_10, 'ClassOrInterfaceType:GeographicMapCellPosition')
BasicGeographicMap.getCellPositionAtNoThrow = (x, y, x2, y2, geographicMapCellPositionList) =>
  geographicMapCellPositionList\clear()
  allBinaryTiledLayer = self\getAllBinaryTiledLayer()
  i_columnMin = self.mathUtil_pBasicGeographicMap\abs(java_idiv(x, allBinaryTiledLayer\getCellHeight()))
  i_rowMin = self.mathUtil_pBasicGeographicMap\abs(java_idiv(y, allBinaryTiledLayer\getCellWidth()))
  i_columnMax = (((self.mathUtil_pBasicGeographicMap\abs(java_idiv(x2, allBinaryTiledLayer\getCellHeight())) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  i_rowMax = (((self.mathUtil_pBasicGeographicMap\abs(java_idiv(y2, allBinaryTiledLayer\getCellWidth())) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  for columnIndex = i_columnMin, i_columnMax - 1
    for rowIndex = i_rowMin, i_rowMax - 1
      if allBinaryTiledLayer\getColumns() > columnIndex and allBinaryTiledLayer\getRows() > rowIndex
        geographicMapCellPositionList\add(self.geographicMapCellPositionFactory_pBasicGeographicMap\getAt(columnIndex, rowIndex))
  return geographicMapCellPositionList
do
  jm_fn_11 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number' and (java_a5 == nil or java_is(java_a5, 'BasicArrayList'))
  java_overload(BasicGeographicMap, 'getCellPositionAtNoThrow', 5, jm_fn_11, 'INT:,INT:,INT:,INT:,ClassOrInterfaceType:BasicArrayList')
BasicGeographicMap.getCellPositionsAt = (layer, currentCellPositionArray, cellPositionArray) =>
  hasChanged = false
  size = (cellPositionArray.n or (#cellPositionArray))
  size2 = (cellPositionArray[1].n or (#cellPositionArray[1]))
  xPortion = java_idiv(layer\getXP(), (size - 1))
  yPortion = java_idiv(layer\getYP(), (size - 1))
  for index = 0, size - 1
    for index2 = 0, size2 - 1
      x = (((xPortion * index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      y = (((yPortion * index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      cellPositionArray[index + 1][index2 + 1] = self\getCellPositionAtXY(x, y)
      if not rawequal(currentCellPositionArray[index + 1][index2 + 1], cellPositionArray[index + 1][index2 + 1])
        hasChanged = true
  return hasChanged
do
  jm_fn_12 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Layer')) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table'))) and (java_a3 == nil or (type(java_a3) == 'table' and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == 'table')))
  java_overload(BasicGeographicMap, 'getCellPositionsAt', 3, jm_fn_12, 'ClassOrInterfaceType:Layer,ArrayType:[ArrayType:,ArrayType:[ArrayType:')
BasicGeographicMap.getCellTypeAtXY = (x, y) =>
  cellPosition = self\getCellPositionAtXY(x, y)
  return self\getCellTypeAt(cellPosition)
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(BasicGeographicMap, 'getCellTypeAtXY', 2, jm_fn_13, 'INT:,INT:')
BasicGeographicMap.getGeographicMapCellPositionFactory = =>
  return self.geographicMapCellPositionFactory_pBasicGeographicMap
java_overload(BasicGeographicMap, 'getGeographicMapCellPositionFactory', 0, nil, '')
BasicGeographicMap.getGeographicMapCellPositionFactoryInterface = =>
  return self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap
java_overload(BasicGeographicMap, 'getGeographicMapCellPositionFactoryInterface', 0, nil, '')
BasicGeographicMap.getGeographicMapCellTypeFactory = =>
  return self.geographicMapCellTypeFactory_pBasicGeographicMap
java_overload(BasicGeographicMap, 'getGeographicMapCellTypeFactory', 0, nil, '')
BasicGeographicMap.getId = =>
  return java_super(SimpleGeographicMap, 'getId', 0)(self)
java_overload(BasicGeographicMap, 'getId', 0, nil, '')
BasicGeographicMap.getName = =>
  return java_super(SimpleGeographicMap, 'getName', 0)(self)
java_overload(BasicGeographicMap, 'getName', 0, nil, '')
BasicGeographicMap.reset = =>
  java_super(SimpleGeographicMap, 'reset', 0)(self)
  return
java_overload(BasicGeographicMap, 'reset', 0, nil, '')
BasicGeographicMap.getAllBinaryTiledLayer = =>
  return java_super(SimpleGeographicMap, 'getAllBinaryTiledLayer', 0)(self)
java_overload(BasicGeographicMap, 'getAllBinaryTiledLayer', 0, nil, '')
BasicGeographicMap.getCellTypeFromMapCellTypeInt = (cellTypeId) =>
  return java_super(SimpleGeographicMap, 'getCellTypeFromMapCellTypeInt', 1)(self, cellTypeId)
do
  jm_fn_14 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BasicGeographicMap, 'getCellTypeFromMapCellTypeInt', 1, jm_fn_14, 'INT:')
BasicGeographicMap.getCellTypeAt = (cellPosition) =>
  return java_super(SimpleGeographicMap, 'getCellTypeAt', 1)(self, cellPosition)
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(BasicGeographicMap, 'getCellTypeAt', 1, jm_fn_15, 'ClassOrInterfaceType:GeographicMapCellPosition')
BasicGeographicMap.getForegroundBasicColor = =>
  return java_super(SimpleGeographicMap, 'getForegroundBasicColor', 0)(self)
java_overload(BasicGeographicMap, 'getForegroundBasicColor', 0, nil, '')
BasicGeographicMap.getBackgroundBasicColor = =>
  return java_super(SimpleGeographicMap, 'getBackgroundBasicColor', 0)(self)
java_overload(BasicGeographicMap, 'getBackgroundBasicColor', 0, nil, '')
BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = java_new_array(nil, 0)
return BasicGeographicMap

