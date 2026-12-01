-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2007 AllBinary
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
-- package org.allbinary.logic.util.cache
PoolType = {}
package.loaded['org.allbinary.logic.util.cache.PoolType'] = PoolType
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
CacheType = java_lazy('org.allbinary.logic.util.cache.CacheType')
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
PoolType.__index = PoolType
PoolType.className = 'PoolType'
PoolType.javaClassName = 'org.allbinary.logic.util.cache.PoolType'
PoolType._init_fields = =>
  if self.cacheType == nil
    self.cacheType = nil
  return
PoolType._jinit = (self, cacheType) ->
  PoolType._init_fields(self)
  self.cacheType = cacheType
  return self
PoolType.new = (...) ->
  self = setmetatable({}, PoolType)
  PoolType._jinit(self, ...)
  return self
PoolType.getCacheType = =>
  return self.cacheType
PoolType.toString = =>
  POOL_TYPE = 'PoolType: '
  return require('allbinary_java').to_string(POOL_TYPE) .. require('allbinary_java').to_string(tostring(self\getCacheType()))
PoolType.__tostring = (self) ->
  return self\toString()
return PoolType

