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
-- package org.allbinary.game.layer.drop
DropLayerFactory = {}
package.loaded['org.allbinary.game.layer.drop.DropLayerFactory'] = DropLayerFactory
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
PickedUpLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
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
DropLayerFactory.__index = DropLayerFactory
DropLayerFactory.className = 'DropLayerFactory'
DropLayerFactory.javaClassName = 'org.allbinary.game.layer.drop.DropLayerFactory'
DropLayerFactory._init_fields = =>
  self.list = BasicArrayListD.new()
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  return
DropLayerFactory._jinit = (self) ->
  DropLayerFactory._init_fields(self)
  return self
DropLayerFactory.new = (...) ->
  self = setmetatable({}, DropLayerFactory)
  DropLayerFactory._jinit(self, ...)
  return self
DropLayerFactory.clear = =>
  self.list\clear()
  return
DropLayerFactory.getInstance = ->
  return DropLayerFactory.DROP_LAYER_FACTORY
DropLayerFactory.getSize = =>
  return self.list\size()
DropLayerFactory.getRandomInstance = =>
  return self.basicArrayListUtil\getRandom(self.list)
DropLayerFactory.add = (layerInterfaceFactoryInterface) =>
  self.list\add(layerInterfaceFactoryInterface)
  return
DropLayerFactory.getList = =>
  return self.list
DropLayerFactory.DROP_LAYER_FACTORY = DropLayerFactory.new()
return DropLayerFactory

