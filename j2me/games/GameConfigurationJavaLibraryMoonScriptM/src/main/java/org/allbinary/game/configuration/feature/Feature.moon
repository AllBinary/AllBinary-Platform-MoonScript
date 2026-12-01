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
-- package org.allbinary.game.configuration.feature
Feature = {}
package.loaded['org.allbinary.game.configuration.feature.Feature'] = Feature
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
ChangedGameFeatureListener = java_lazy('org.allbinary.game.configuration.event.ChangedGameFeatureListener')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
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
Feature.__index = Feature
Feature.className = 'Feature'
Feature.javaClassName = 'org.allbinary.game.configuration.feature.Feature'
Feature._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  return
Feature._jinit = (self, name) ->
  Feature._init_fields(self)
  self.name_f = name
  Feature.add(name, self)
  ChangedGameFeatureListener.getInstance()\add(self)
  return self
Feature.new = (...) ->
  self = setmetatable({}, Feature)
  Feature._jinit(self, ...)
  return self
Feature.getInstance = (name) ->
  return Feature.hashtable\get(name)
Feature.add = (name, gameFeature) ->
  Feature.hashtable\put(name, gameFeature)
  return
Feature.toString = =>
  return self\getName()
Feature.__tostring = (self) ->
  return self\toString()
Feature.getName = =>
  return self.name_f
Feature.hashtable = StdUtil.getInstance()\createHashtable()
return Feature

