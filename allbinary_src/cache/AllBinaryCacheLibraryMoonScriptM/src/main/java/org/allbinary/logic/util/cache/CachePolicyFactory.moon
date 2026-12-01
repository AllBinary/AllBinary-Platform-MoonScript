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
CachePolicyFactory = {}
package.loaded['org.allbinary.logic.util.cache.CachePolicyFactory'] = CachePolicyFactory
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
CachePolicy = java_lazy('org.allbinary.logic.util.cache.CachePolicy')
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
CachePolicyFactory.__index = CachePolicyFactory
CachePolicyFactory.className = 'CachePolicyFactory'
CachePolicyFactory.javaClassName = 'org.allbinary.logic.util.cache.CachePolicyFactory'
CachePolicyFactory._init_fields = =>
  self.NAME = 'lru'
  self.MAX_TIME_THOUSAND_MAX = CachePolicy.new(self.NAME, require('java.lang.Long').MAX_VALUE, 1000)
  self.THIRTY_MINUTES_TEN_THOUSAND_MAX = CachePolicy.new(self.NAME, 1000 * 60 * 30, 10000)
  self.THIRTY_MINUTES_FIFTY_THOUSAND_MAX = CachePolicy.new(self.NAME, 1000 * 60 * 30, 100000)
  self.ONE_MINUTE_FIVE_MAX = CachePolicy.new(self.NAME, 1000 * 60 * 1, 5)
  self.ONE_MINUTE_TEN_MAX = CachePolicy.new(self.NAME, 1000 * 60 * 1, 10)
  self.ONE_MINUTE_ONE_HUNDRED_MAX = CachePolicy.new(self.NAME, 1000 * 60 * 1, 100)
  return
CachePolicyFactory._jinit = (self) ->
  CachePolicyFactory._init_fields(self)
  return self
CachePolicyFactory.new = ->
  return CachePolicyFactory._jinit(setmetatable({}, CachePolicyFactory))
CachePolicyFactory.getInstance = ->
  return CachePolicyFactory.instance_f
CachePolicyFactory.instance_f = CachePolicyFactory.new()
return CachePolicyFactory

