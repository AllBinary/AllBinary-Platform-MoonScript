-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2009 AllBinary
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
-- package org.allbinary.android.input.motion
ActivityFractureInputUtilFactory = {}
package.loaded['org.allbinary.android.input.motion.ActivityFractureInputUtilFactory'] = ActivityFractureInputUtilFactory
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
ActivityFractureUtil = java_lazy('org.allbinary.android.ActivityFractureUtil')
AndroidInfoFactory = java_lazy('org.allbinary.android.AndroidInfoFactory')
ActivityFractureUtilAPI1 = java_lazy('org.allbinary.android.api1.ActivityFractureUtilAPI1')
ActivityFractureUtilAPI16 = java_lazy('org.allbinary.android.api16.ActivityFractureUtilAPI16')
ActivityFractureUtilAPI19 = java_lazy('org.allbinary.android.api19.ActivityFractureUtilAPI19')
ActivityFractureUtilAPI5 = java_lazy('org.allbinary.android.api5.ActivityFractureUtilAPI5')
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
ActivityFractureInputUtilFactory.__index = ActivityFractureInputUtilFactory
ActivityFractureInputUtilFactory.className = 'ActivityFractureInputUtilFactory'
ActivityFractureInputUtilFactory.javaClassName = 'org.allbinary.android.input.motion.ActivityFractureInputUtilFactory'
ActivityFractureInputUtilFactory._jinit = (self) ->
  return self
ActivityFractureInputUtilFactory.new = ->
  return ActivityFractureInputUtilFactory._jinit(setmetatable({}, ActivityFractureInputUtilFactory))
ActivityFractureInputUtilFactory.getInstance = ->
  SDK_VERSION = AndroidInfoFactory.getInstance()\getVersion()
  if SDK_VERSION <= 4
    return ActivityFractureUtilAPI1.getInstance()
  elseif SDK_VERSION <= 15
    return ActivityFractureUtilAPI5.getInstance()
  elseif SDK_VERSION <= 16
    return ActivityFractureUtilAPI16.getInstance()
  else
    return ActivityFractureUtilAPI19.getInstance()
  return
return ActivityFractureInputUtilFactory

