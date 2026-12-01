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
-- package org.allbinary.game.resource
ResourceLoadingLevelFactory = {}
package.loaded['org.allbinary.game.resource.ResourceLoadingLevelFactory'] = ResourceLoadingLevelFactory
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
ResourceLoadingLevel = java_lazy('org.allbinary.game.resource.ResourceLoadingLevel')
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
ResourceLoadingLevelFactory.__index = ResourceLoadingLevelFactory
ResourceLoadingLevelFactory.className = 'ResourceLoadingLevelFactory'
ResourceLoadingLevelFactory.javaClassName = 'org.allbinary.game.resource.ResourceLoadingLevelFactory'
ResourceLoadingLevelFactory._init_fields = =>
  self.LOAD_EARLY = ResourceLoadingLevel.new('Load Early', require('java.lang.Integer').MAX_VALUE)
  self.LOAD_TOUCH = ResourceLoadingLevel.new('Load Touch', require('java.lang.Integer').MAX_VALUE - 1)
  self.LOAD_GAME = ResourceLoadingLevel.new('Load Game', require('java.lang.Integer').MAX_VALUE - 2)
  self.LEVEL = ResourceLoadingLevel.new('Level', require('java.lang.Integer').MAX_VALUE - 99)
  self.MAX_LEVEL = ResourceLoadingLevel.new('Max Level', require('java.lang.Integer').MAX_VALUE - 100)
  self.LOAD_ALL = ResourceLoadingLevel.new('Load All', -1)
  self.RESOURCE_LOADING_LEVEL_ARRAY = {self.LOAD_ALL, self.MAX_LEVEL, self.LEVEL, self.LOAD_GAME, self.LOAD_TOUCH, self.LOAD_EARLY}
  return
ResourceLoadingLevelFactory._jinit = (self) ->
  ResourceLoadingLevelFactory._init_fields(self)
  return self
ResourceLoadingLevelFactory.new = ->
  return ResourceLoadingLevelFactory._jinit(setmetatable({}, ResourceLoadingLevelFactory))
ResourceLoadingLevelFactory.getInstance = ->
  return ResourceLoadingLevelFactory.instance_f
ResourceLoadingLevelFactory.getLevelString = (level) =>
  for index = 0, (self.RESOURCE_LOADING_LEVEL_ARRAY.n or (#self.RESOURCE_LOADING_LEVEL_ARRAY)) - 1
    if rawequal(level, self.RESOURCE_LOADING_LEVEL_ARRAY[index + 1]\getLevel())
      return self.RESOURCE_LOADING_LEVEL_ARRAY[index + 1]\getName()
  return tostring(level)
ResourceLoadingLevelFactory.instance_f = ResourceLoadingLevelFactory.new()
return ResourceLoadingLevelFactory

