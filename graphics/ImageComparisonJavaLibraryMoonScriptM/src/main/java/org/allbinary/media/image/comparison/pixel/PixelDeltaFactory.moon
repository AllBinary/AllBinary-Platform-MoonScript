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
-- package org.allbinary.media.image.comparison.pixel
PixelDeltaFactory = {}
package.loaded['org.allbinary.media.image.comparison.pixel.PixelDeltaFactory'] = PixelDeltaFactory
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AutomaticCacheInterface = java_lazy('org.allbinary.logic.util.cache.AutomaticCacheInterface')
CacheInterfaceFactory = java_lazy('org.allbinary.logic.util.cache.CacheInterfaceFactory')
CachePolicyFactory = java_lazy('org.allbinary.logic.util.cache.CachePolicyFactory')
CacheTypeFactory = java_lazy('org.allbinary.logic.util.cache.CacheTypeFactory')
ColorDelta = java_lazy('org.allbinary.media.image.comparison.color.ColorDelta')
ColorDeltaFactory = java_lazy('org.allbinary.media.image.comparison.color.ColorDeltaFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
PixelDelta = java_lazy('org.allbinary.media.image.comparison.pixel.PixelDelta')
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
PixelDeltaFactory.__index = PixelDeltaFactory
PixelDeltaFactory.className = 'PixelDeltaFactory'
PixelDeltaFactory.javaClassName = 'org.allbinary.media.image.comparison.pixel.PixelDeltaFactory'
PixelDeltaFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
PixelDeltaFactory._jinit = (self) ->
  PixelDeltaFactory._init_fields(self)
  return self
PixelDeltaFactory.new = (...) ->
  self = setmetatable({}, PixelDeltaFactory)
  PixelDeltaFactory._jinit(self, ...)
  return self
PixelDeltaFactory.getInstance = (x, y, rgb1, rgb2) ->
  point = PointFactory.getInstance()\createXY(x, y)
  colorDelta = ColorDeltaFactory.getInstance(rgb1, rgb2)
  pixelDelta = PixelDeltaFactory.cacheInterface\get(PixelDelta.getKey(point, colorDelta))
  if rawequal(pixelDelta, nil)
    pixelDelta = PixelDelta.new(point, colorDelta)
  return pixelDelta
PixelDeltaFactory.cacheInterface = nil
do
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  STATIC_BLOCK = 'Static Block'
  instance = 'PixelDeltaFactory'
  jm_fn_3 = ->
    logUtil\putF(commonStrings.START, instance, STATIC_BLOCK)
    PixelDeltaFactory.cacheInterface = CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX)
    logUtil\putF(commonStrings.END, instance, STATIC_BLOCK)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil\put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
return PixelDeltaFactory

