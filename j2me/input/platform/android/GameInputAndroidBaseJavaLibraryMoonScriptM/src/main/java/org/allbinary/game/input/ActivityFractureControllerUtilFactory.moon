-- Generated Code Do Not Modify
-- package org.allbinary.game.input
ActivityFractureControllerUtilFactory = {}
package.loaded['org.allbinary.game.input.ActivityFractureControllerUtilFactory'] = ActivityFractureControllerUtilFactory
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
AndroidInfoFactory = java_lazy('org.allbinary.android.AndroidInfoFactory')
AndroidAPI12KeyFactory = java_lazy('org.allbinary.game.input.AndroidAPI12KeyFactory')
AndroidAPI1KeyFactory = java_lazy('org.allbinary.game.input.AndroidAPI1KeyFactory')
AndroidAPI9KeyFactory = java_lazy('org.allbinary.game.input.AndroidAPI9KeyFactory')
AndroidKeyFactory = java_lazy('org.allbinary.game.input.AndroidKeyFactory')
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
ActivityFractureControllerUtilFactory.__index = ActivityFractureControllerUtilFactory
ActivityFractureControllerUtilFactory.className = 'ActivityFractureControllerUtilFactory'
ActivityFractureControllerUtilFactory.javaClassName = 'org.allbinary.game.input.ActivityFractureControllerUtilFactory'
ActivityFractureControllerUtilFactory._jinit = (self) ->
  return self
ActivityFractureControllerUtilFactory.new = ->
  return ActivityFractureControllerUtilFactory._jinit(setmetatable({}, ActivityFractureControllerUtilFactory))
ActivityFractureControllerUtilFactory.getInstance = ->
  SDK_VERSION = AndroidInfoFactory.getInstance()\getVersion()
  if SDK_VERSION <= 8
    return AndroidAPI1KeyFactory.getInstance()
  elseif SDK_VERSION <= 11
    return AndroidAPI9KeyFactory.getInstance()
  else
    return AndroidAPI12KeyFactory.getAPI12Instance()
  return
return ActivityFractureControllerUtilFactory

