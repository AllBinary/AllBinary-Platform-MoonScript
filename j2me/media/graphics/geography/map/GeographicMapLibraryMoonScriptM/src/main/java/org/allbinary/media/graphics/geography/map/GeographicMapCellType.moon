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
GeographicMapCellType = {}
package.loaded['org.allbinary.media.graphics.geography.map.GeographicMapCellType'] = GeographicMapCellType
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
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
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
GeographicMapCellType.__index = GeographicMapCellType
GeographicMapCellType.className = 'GeographicMapCellType'
GeographicMapCellType.javaClassName = 'org.allbinary.media.graphics.geography.map.GeographicMapCellType'
GeographicMapCellType._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.type == nil
    self.type = 0
  return
GeographicMapCellType._jinit = (self, type, reset) ->
  GeographicMapCellType._init_fields(self)
  self.type = type
  if not rawequal(type, require('java.lang.Integer').MIN_VALUE)
    geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
    geographicMapCellTypeArray = geographicMapCellTypeFactory\getGeographicMapCellTypeArray()
    if rawequal(geographicMapCellTypeArray[type + 1], nil) or rawequal(reset, 1)
      geographicMapCellTypeArray[type + 1] = self
    else
      if not rawequal(reset, -1)
        error(require('java.lang.RuntimeException').new(), 0)
  return self
GeographicMapCellType.new = (...) ->
  self = setmetatable({}, GeographicMapCellType)
  GeographicMapCellType._jinit(self, ...)
  return self
GeographicMapCellType.getType = =>
  return self.type
GeographicMapCellType.toString = =>
  return tostring(SmallIntegerSingletonFactory.getInstance()\getAt(self.type))
GeographicMapCellType.__tostring = (self) ->
  return self\toString()
GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = java_new_array(nil, 0)
GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE = GeographicMapCellType.new(require('java.lang.Integer').MIN_VALUE, 0)
return GeographicMapCellType

