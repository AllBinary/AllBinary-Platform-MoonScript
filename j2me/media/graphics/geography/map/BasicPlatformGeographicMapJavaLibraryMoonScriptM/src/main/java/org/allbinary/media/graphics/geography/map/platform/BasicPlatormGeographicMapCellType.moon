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
-- package org.allbinary.media.graphics.geography.map.platform
BasicPlatormGeographicMapCellType = {}
package.loaded['org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType'] = BasicPlatormGeographicMapCellType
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
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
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
BasicPlatormGeographicMapCellType.__index = BasicPlatormGeographicMapCellType
BasicPlatormGeographicMapCellType.className = 'BasicPlatormGeographicMapCellType'
BasicPlatormGeographicMapCellType.javaClassName = 'org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType'
BasicPlatormGeographicMapCellType._init_fields = =>
  if self.types == nil
    self.types = nil
  return
BasicPlatormGeographicMapCellType.createType = (type) ->
  types = BasicArrayListS.new(1)
  types\add(SmallIntegerSingletonFactory.getInstance()\getAt(type))
  basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType.new(types)
  return basicPlatormGeographicMapCellType
BasicPlatormGeographicMapCellType._jinit = (self, types) ->
  BasicPlatormGeographicMapCellType._init_fields(self)
  size = types\size()
  typeArray = java_typed_array('I', java_new_array(0, size))
  typeAsInteger = nil
  type = 0
  for index = 0, size - 1
    typeAsInteger = (types\get(index))
    type = require('allbinary_java').number_value(typeAsInteger, 'intValue')
    GeographicMapCellType.new(type, 0)
    typeArray[index + 1] = type
  self.types = typeArray
  return self
BasicPlatormGeographicMapCellType.new = (...) ->
  self = setmetatable({}, BasicPlatormGeographicMapCellType)
  BasicPlatormGeographicMapCellType._jinit(self, ...)
  return self
BasicPlatormGeographicMapCellType.isType = (type) =>
  return self\hasType(type\getType())
BasicPlatormGeographicMapCellType.hasType = (type) =>
  size = (self.types.n or (#self.types))
  for index = 0, size - 1
    if rawequal(self.types[index + 1], type)
      return true
  return false
return BasicPlatormGeographicMapCellType

