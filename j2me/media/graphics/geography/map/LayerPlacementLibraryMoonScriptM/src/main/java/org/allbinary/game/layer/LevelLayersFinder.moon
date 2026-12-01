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
-- package org.allbinary.game.layer
LevelLayersFinder = {}
package.loaded['org.allbinary.game.layer.LevelLayersFinder'] = LevelLayersFinder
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
Enumeration = java_lazy('java.util.Enumeration')
Layer = java_lazy('org.allbinary.layer.Layer')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
EnumerationUtil = java_lazy('org.allbinary.util.EnumerationUtil')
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
LevelLayersFinder.__index = LevelLayersFinder
LevelLayersFinder.className = 'LevelLayersFinder'
LevelLayersFinder.javaClassName = 'org.allbinary.game.layer.LevelLayersFinder'
LevelLayersFinder._init_fields = =>
  self.enumerationUtil = EnumerationUtil.getInstance()
  return
LevelLayersFinder._jinit = (self) ->
  LevelLayersFinder._init_fields(self)
  return self
LevelLayersFinder.new = ->
  return LevelLayersFinder._jinit(setmetatable({}, LevelLayersFinder))
LevelLayersFinder.getInstance = ->
  return LevelLayersFinder.instance_f
LevelLayersFinder.get = (hashtable) =>
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  list = BasicArrayListD.new()
  enumeration = hashtable\keys()
  layerHashtableCanBeNull = nil
  integerCanBeNull = nil
  cachedIntegerCanBeNull = nil
  while self.enumerationUtil\hasMoreElements(enumeration)
    layerHashtableCanBeNull = hashtable\get(self.enumerationUtil\nextElement(enumeration))
    integerCanBeNull = layerHashtableCanBeNull\get(Layer.ID)
    cachedIntegerCanBeNull = smallIntegerSingletonFactory\getAt(require('allbinary_java').number_value(integerCanBeNull, 'intValue'))
    if not (list\contains(cachedIntegerCanBeNull))
      list\add(cachedIntegerCanBeNull)
  return list
LevelLayersFinder.instance_f = LevelLayersFinder.new()
return LevelLayersFinder

