-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
-- package org.allbinary
J2SEUtil = {}
package.loaded['org.allbinary.J2SEUtil'] = J2SEUtil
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
HashMap = java_lazy('java.util.HashMap')
Map = java_lazy('java.util.Map')
Set = java_lazy('java.util.Set')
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
J2SEUtil.__index = J2SEUtil
J2SEUtil.className = 'J2SEUtil'
J2SEUtil.javaClassName = 'org.allbinary.J2SEUtil'
J2SEUtil._jinit = (self) ->
  return self
J2SEUtil.new = ->
  return J2SEUtil._jinit(setmetatable({}, J2SEUtil))
J2SEUtil.getInstance = ->
  return J2SEUtil.instance_f
J2SEUtil.getHashMapAsArray = (hashMap) =>
  objectArray = hashMap\keySet()\toArray()
  return objectArray
J2SEUtil.getMapAsArray = (map) =>
  objectArray = map\keySet()\toArray()
  return objectArray
J2SEUtil.getSetAsArray = (set) =>
  objectArray = set\toArray()
  return objectArray
J2SEUtil.instance_f = J2SEUtil.new()
return J2SEUtil

