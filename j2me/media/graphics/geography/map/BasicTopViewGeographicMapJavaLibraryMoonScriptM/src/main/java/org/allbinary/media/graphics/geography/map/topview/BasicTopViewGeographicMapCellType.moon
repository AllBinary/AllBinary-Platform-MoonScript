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
-- package org.allbinary.media.graphics.geography.map.topview
BasicTopViewGeographicMapCellType = {}
package.loaded['org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType'] = BasicTopViewGeographicMapCellType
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
RaceTrackGeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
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
BasicTopViewGeographicMapCellType.__index = BasicTopViewGeographicMapCellType
BasicTopViewGeographicMapCellType.className = 'BasicTopViewGeographicMapCellType'
BasicTopViewGeographicMapCellType.javaClassName = 'org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType'
BasicTopViewGeographicMapCellType._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.name_f == nil
    self.name_f = nil
  if self.cost == nil
    self.cost = 0
  if self.types_pBasicTopViewGeographicMapCellType == nil
    self.types_pBasicTopViewGeographicMapCellType = nil
  return
BasicTopViewGeographicMapCellType.createType = (name, type, cost) ->
  types = BasicArrayListS.new(1)
  types\add(type)
  return BasicTopViewGeographicMapCellType.new(name, types, cost)
BasicTopViewGeographicMapCellType._jinit = (self, name, types, cost) ->
  BasicTopViewGeographicMapCellType._init_fields(self)
  size = types\size()
  typeArray = java_typed_array('I', java_new_array(0, size))
  typeAsInteger = nil
  type = 0
  for index = 0, size - 1
    typeAsInteger = (types\get(index))
    type = require('allbinary_java').number_value(typeAsInteger, 'intValue')
    if rawequal(GeographicMapCellTypeFactory.getInstance()\getGeographicMapCellTypeArray()[type + 1], nil)
      RaceTrackGeographicMapCellType.new(name, type, cost, 0)
    else
      nil
    typeArray[index + 1] = type
  self.name_f = name
  self.cost = cost
  self.types_pBasicTopViewGeographicMapCellType = typeArray
  return self
BasicTopViewGeographicMapCellType.new = (...) ->
  self = setmetatable({}, BasicTopViewGeographicMapCellType)
  BasicTopViewGeographicMapCellType._jinit(self, ...)
  return self
BasicTopViewGeographicMapCellType.isType = (type) =>
  return self\hasType(type\getType())
BasicTopViewGeographicMapCellType.hasType = (type) =>
  size = (self.types_pBasicTopViewGeographicMapCellType.n or (#self.types_pBasicTopViewGeographicMapCellType))
  for index = 0, size - 1
    if rawequal(self.types_pBasicTopViewGeographicMapCellType[index + 1], type)
      return true
  return false
BasicTopViewGeographicMapCellType.getTypes = =>
  return self.types_pBasicTopViewGeographicMapCellType
BasicTopViewGeographicMapCellType.toString = =>
  stringMaker = StringMaker.new()
  size = (self.types_pBasicTopViewGeographicMapCellType.n or (#self.types_pBasicTopViewGeographicMapCellType))
  for index = 0, size - 1
    stringMaker\appendint(self.types_pBasicTopViewGeographicMapCellType[index + 1])\append(CommonSeps.getInstance().COMMA)
  return require('allbinary_java').to_string(stringMaker)
BasicTopViewGeographicMapCellType.__tostring = (self) ->
  return self\toString()
return BasicTopViewGeographicMapCellType

