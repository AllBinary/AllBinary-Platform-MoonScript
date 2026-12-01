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
-- package org.allbinary.game.ag.layer.weapon.mine
MineLayerFactory = {}
package.loaded['org.allbinary.game.ag.layer.weapon.mine.MineLayerFactory'] = MineLayerFactory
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
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerFactoryInterface = java_lazy('org.allbinary.layer.AllBinaryLayerFactoryInterface')
ViewPositionFactoryInterface = java_lazy('org.allbinary.view.ViewPositionFactoryInterface')
MineLayer = java_lazy('org.allbinary.game.ag.layer.weapon.mine.MineLayer')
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
MineLayerFactory.__index = MineLayerFactory
MineLayerFactory.className = 'MineLayerFactory'
MineLayerFactory.javaClassName = 'org.allbinary.game.ag.layer.weapon.mine.MineLayerFactory'
MineLayerFactory.java_implements = ' AllBinaryLayerFactoryInterface '
MineLayerFactory.java_interfaces = ->
  return {AllBinaryLayerFactoryInterface}
MineLayerFactory._init_fields = =>
  if self.viewPositionFactoryInterface == nil
    self.viewPositionFactoryInterface = nil
  return
MineLayerFactory._jinit = (self, viewPositionFactoryInterface) ->
  MineLayerFactory._init_fields(self)
  self.viewPositionFactoryInterface = viewPositionFactoryInterface
  return self
MineLayerFactory.new = (...) ->
  self = setmetatable({}, MineLayerFactory)
  MineLayerFactory._jinit(self, ...)
  return self
MineLayerFactory.getInstance = =>
  return MineLayer.new(self.viewPositionFactoryInterface\getInstance())
return MineLayerFactory

