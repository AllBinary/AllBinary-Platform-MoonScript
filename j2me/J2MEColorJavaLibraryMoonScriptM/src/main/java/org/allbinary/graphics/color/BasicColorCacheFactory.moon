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
BasicColorCacheFactory = {}
package.loaded['org.allbinary.graphics.color.BasicColorCacheFactory'] = BasicColorCacheFactory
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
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
BasicColorCacheFactory.__index = BasicColorCacheFactory
BasicColorCacheFactory.className = 'BasicColorCacheFactory'
BasicColorCacheFactory.javaClassName = 'org.allbinary.graphics.color.BasicColorCacheFactory'
BasicColorCacheFactory._init_fields = =>
  self.hashtable = StdUtil.getInstance()\createHashtable()
  return
BasicColorCacheFactory.getInstance = ->
  return BasicColorCacheFactory.instance_f
BasicColorCacheFactory._jinit = (self) ->
  BasicColorCacheFactory._init_fields(self)
  return self
BasicColorCacheFactory.new = (...) ->
  self = setmetatable({}, BasicColorCacheFactory)
  BasicColorCacheFactory._jinit(self, ...)
  return self
BasicColorCacheFactory.add = (basicDefaultColor) =>
  self.hashtable\put(require('allbinary_java').number_value(basicDefaultColor, 'intValue'), basicDefaultColor)
  return
BasicColorCacheFactory.getAndOrCreate = (integer) =>
  basicColor = self.hashtable\get(integer)
  if rawequal(basicColor, nil)
    basicColor = BasicColorFactory.getInstance()\createInstance(require('allbinary_java').number_value(integer, 'intValue'))
    self.hashtable\put(integer, basicColor)
  return basicColor
BasicColorCacheFactory.instance_f = BasicColorCacheFactory.new()
return BasicColorCacheFactory

