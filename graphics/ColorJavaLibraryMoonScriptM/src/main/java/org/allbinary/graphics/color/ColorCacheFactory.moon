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
-- package org.allbinary.graphics.color
ColorCacheFactory = {}
package.loaded['org.allbinary.graphics.color.ColorCacheFactory'] = ColorCacheFactory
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
AutomaticCacheInterface = java_lazy('org.allbinary.logic.util.cache.AutomaticCacheInterface')
AutomaticCacheInterfaceFactory = java_lazy('org.allbinary.logic.util.cache.AutomaticCacheInterfaceFactory')
CachePolicyFactory = java_lazy('org.allbinary.logic.util.cache.CachePolicyFactory')
CacheTypeFactory = java_lazy('org.allbinary.logic.util.cache.CacheTypeFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ColorCacheableFactory = java_lazy('org.allbinary.graphics.color.ColorCacheableFactory')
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
ColorCacheFactory.__index = ColorCacheFactory
ColorCacheFactory.className = 'ColorCacheFactory'
ColorCacheFactory.javaClassName = 'org.allbinary.graphics.color.ColorCacheFactory'
ColorCacheFactory._jinit = (self) ->
  return self
ColorCacheFactory.new = (...) ->
  self = setmetatable({}, ColorCacheFactory)
  ColorCacheFactory._jinit(self, ...)
  return self
ColorCacheFactory.getInstance = ->
  return ColorCacheFactory.cacheInterface
ColorCacheFactory.cacheInterface = nil
do
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  STATIC_BLOCK = 'Static Block'
  jm_fn_3 = ->
    logUtil\putF(commonStrings.START, ColorCacheFactory, STATIC_BLOCK)
    ColorCacheFactory.cacheInterface = AutomaticCacheInterfaceFactory.getInstance(ColorCacheableFactory.new(), CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX)
    logUtil\putF(commonStrings.END, ColorCacheFactory, STATIC_BLOCK)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil\put(commonStrings.EXCEPTION, ColorCacheFactory, STATIC_BLOCK, e)
return ColorCacheFactory

