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
BasicTopViewGeographicMapCellType.__index = BasicTopViewGeographicMapCellType
BasicTopViewGeographicMapCellType.className = 'BasicTopViewGeographicMapCellType'
BasicTopViewGeographicMapCellType.javaClassName = 'org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType'
BasicTopViewGeographicMapCellType._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.name_f == nil
    self.name_f = nil
  if self.cost == nil
    self.cost = 0
  if self.types == nil
    self.types = nil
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
  self.types = typeArray
  return self
BasicTopViewGeographicMapCellType.new = (...) ->
  self = setmetatable({}, BasicTopViewGeographicMapCellType)
  BasicTopViewGeographicMapCellType._jinit(self, ...)
  return self
BasicTopViewGeographicMapCellType.isType = (type) =>
  return self\hasType(type\getType())
BasicTopViewGeographicMapCellType.hasType = (type) =>
  size = (self.types.n or (#self.types))
  for index = 0, size - 1
    if rawequal(self.types[index + 1], type)
      return true
  return false
BasicTopViewGeographicMapCellType.getTypes = =>
  return self.types
BasicTopViewGeographicMapCellType.toString = =>
  stringMaker = StringMaker.new()
  size = (self.types.n or (#self.types))
  for index = 0, size - 1
    stringMaker\appendint(self.types[index + 1])\append(CommonSeps.getInstance().COMMA)
  return tostring(stringMaker)
BasicTopViewGeographicMapCellType.__tostring = (self) ->
  return self\toString()
return BasicTopViewGeographicMapCellType

