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
-- package org.allbinary.logic.util.cache
BasicArrayListCacheableInterfaceFactory = {}
package.loaded['org.allbinary.logic.util.cache.BasicArrayListCacheableInterfaceFactory'] = BasicArrayListCacheableInterfaceFactory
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
CacheableInterfaceFactoryInterface = require('org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface')
BasicArrayListCacheable = java_lazy('org.allbinary.logic.util.cache.BasicArrayListCacheable')
CacheableInterface = java_lazy('org.allbinary.logic.util.cache.CacheableInterface')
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
BasicArrayListCacheableInterfaceFactory.__index = BasicArrayListCacheableInterfaceFactory
BasicArrayListCacheableInterfaceFactory.className = 'BasicArrayListCacheableInterfaceFactory'
BasicArrayListCacheableInterfaceFactory.javaClassName = 'org.allbinary.logic.util.cache.BasicArrayListCacheableInterfaceFactory'
BasicArrayListCacheableInterfaceFactory.java_implements = ' CacheableInterfaceFactoryInterface '
BasicArrayListCacheableInterfaceFactory.java_interfaces = ->
  return {CacheableInterfaceFactoryInterface}
BasicArrayListCacheableInterfaceFactory._jinit = (self) ->
  return self
BasicArrayListCacheableInterfaceFactory.new = ->
  return BasicArrayListCacheableInterfaceFactory._jinit(setmetatable({}, BasicArrayListCacheableInterfaceFactory))
BasicArrayListCacheableInterfaceFactory.getInstance = (key) =>
  return BasicArrayListCacheable.new()
return BasicArrayListCacheableInterfaceFactory

