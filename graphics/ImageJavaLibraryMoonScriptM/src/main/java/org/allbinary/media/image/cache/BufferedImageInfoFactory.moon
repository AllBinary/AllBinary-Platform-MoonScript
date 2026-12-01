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
-- package org.allbinary.media.image.cache
BufferedImageInfoFactory = {}
package.loaded['org.allbinary.media.image.cache.BufferedImageInfoFactory'] = BufferedImageInfoFactory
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BufferedImageInfo = java_lazy('org.allbinary.media.image.cache.BufferedImageInfo')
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
BufferedImageInfoFactory.__index = BufferedImageInfoFactory
BufferedImageInfoFactory.className = 'BufferedImageInfoFactory'
BufferedImageInfoFactory.javaClassName = 'org.allbinary.media.image.cache.BufferedImageInfoFactory'
BufferedImageInfoFactory._jinit = (self) ->
  return self
BufferedImageInfoFactory.new = (...) ->
  self = setmetatable({}, BufferedImageInfoFactory)
  BufferedImageInfoFactory._jinit(self, ...)
  return self
BufferedImageInfoFactory.getInstance = (width, height, type) ->
  stringbuffer = StringMaker.new()
  stringbuffer\appendint(width)
  stringbuffer\appendint(height)
  stringbuffer\appendint(type)
  key = tostring(stringbuffer)
  bufferedImageInfo = BufferedImageInfoFactory.hashMap\get(key)
  if rawequal(bufferedImageInfo, nil)
    bufferedImageInfo = BufferedImageInfo.new(width, height, type)
    BufferedImageInfoFactory.hashMap\put(key, bufferedImageInfo)
  return bufferedImageInfo
BufferedImageInfoFactory.hashMap = StdUtil.getInstance()\createHashMap()
return BufferedImageInfoFactory

