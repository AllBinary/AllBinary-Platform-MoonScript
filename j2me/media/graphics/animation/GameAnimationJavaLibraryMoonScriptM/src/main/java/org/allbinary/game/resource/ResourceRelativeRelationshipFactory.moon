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
ResourceRelativeRelationshipFactory = {}
package.loaded['org.allbinary.game.resource.ResourceRelativeRelationshipFactory'] = ResourceRelativeRelationshipFactory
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
RelativeRelationship = java_lazy('org.allbinary.graphics.RelativeRelationship')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
ResourceRelativeRelationshipFactoryInterface = require('org.allbinary.game.resource.ResourceRelativeRelationshipFactoryInterface')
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
ResourceRelativeRelationshipFactory.__index = ResourceRelativeRelationshipFactory
ResourceRelativeRelationshipFactory.className = 'ResourceRelativeRelationshipFactory'
ResourceRelativeRelationshipFactory.javaClassName = 'org.allbinary.game.resource.ResourceRelativeRelationshipFactory'
ResourceRelativeRelationshipFactory.java_implements = ' ResourceRelativeRelationshipFactoryInterface '
ResourceRelativeRelationshipFactory.java_interfaces = ->
  return {ResourceRelativeRelationshipFactoryInterface}
ResourceRelativeRelationshipFactory._init_fields = =>
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  self.hashtable = StdUtil.getInstance()\createHashtable()
  if self.initialized == nil
    self.initialized = false
  return
ResourceRelativeRelationshipFactory._jinit = (self) ->
  ResourceRelativeRelationshipFactory._init_fields(self)
  return self
ResourceRelativeRelationshipFactory.new = ->
  return ResourceRelativeRelationshipFactory._jinit(setmetatable({}, ResourceRelativeRelationshipFactory))
ResourceRelativeRelationshipFactory.init = (level) =>
  self\setInitialized(true)
  return
ResourceRelativeRelationshipFactory.getResourceRelativeRelationshipList = (resource) =>
  listCanBeNull = self.hashtable\get(resource)
  if rawequal(listCanBeNull, nil)
    return self.basicArrayListUtil\getImmutableInstance()
  return listCanBeNull
ResourceRelativeRelationshipFactory.addResourceRelativeRelationship = (resource, hardPoint) =>
  list = self\getResourceRelativeRelationshipList(resource)
  if rawequal(list, self.basicArrayListUtil\getImmutableInstance())
    list = BasicArrayListD.new()
  list\add(hardPoint)
  self.hashtable\put(resource, list)
  return
ResourceRelativeRelationshipFactory.isLoadingLevel = (level) =>
  return false
ResourceRelativeRelationshipFactory.isFeature = =>
  return false
ResourceRelativeRelationshipFactory.setInitialized = (initialized) =>
  self.initialized = initialized
  return
ResourceRelativeRelationshipFactory.isInitialized = =>
  return self.initialized
return ResourceRelativeRelationshipFactory

