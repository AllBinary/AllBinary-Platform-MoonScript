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
-- package org.allbinary.logic.system.security.licensing
LockedResources = {}
package.loaded['org.allbinary.logic.system.security.licensing.LockedResources'] = LockedResources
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
LockedResources.__index = LockedResources
LockedResources.className = 'LockedResources'
LockedResources.javaClassName = 'org.allbinary.logic.system.security.licensing.LockedResources'
LockedResources._init_fields = =>
  self.LOCKED_DEMO_GAME_FEATURE_RESOURCE = '/locked_demo_game_feature_64_by_64.png'
  return
LockedResources._jinit = (self) ->
  LockedResources._init_fields(self)
  return self
LockedResources.new = ->
  return LockedResources._jinit(setmetatable({}, LockedResources))
LockedResources.getInstance = ->
  return LockedResources.instance_f
LockedResources.instance_f = LockedResources.new()
return LockedResources

