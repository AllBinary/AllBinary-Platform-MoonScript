-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
GeographicMapCellPositionTrackingCompositeInterface = {}
package.loaded['org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTrackingCompositeInterface'] = GeographicMapCellPositionTrackingCompositeInterface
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
GeographicMapCellPositionTracking = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking')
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
GeographicMapCellPositionTrackingCompositeInterface.__index = GeographicMapCellPositionTrackingCompositeInterface
GeographicMapCellPositionTrackingCompositeInterface.className = 'GeographicMapCellPositionTrackingCompositeInterface'
GeographicMapCellPositionTrackingCompositeInterface.javaClassName = 'org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTrackingCompositeInterface'
GeographicMapCellPositionTrackingCompositeInterface.getGeographicMapCellPositionTracking = =>
  error('abstract method getGeographicMapCellPositionTracking')
  return
return GeographicMapCellPositionTrackingCompositeInterface

