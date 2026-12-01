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
-- package org.allbinary.game.collision
CollidableHelperFactory = {}
package.loaded['org.allbinary.game.collision.CollidableHelperFactory'] = CollidableHelperFactory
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
CollisionHelper = java_lazy('org.allbinary.game.collision.CollisionHelper')
SourceCollisionHelper = java_lazy('org.allbinary.game.collision.SourceCollisionHelper')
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
CollidableHelperFactory.__index = CollidableHelperFactory
CollidableHelperFactory.className = 'CollidableHelperFactory'
CollidableHelperFactory.javaClassName = 'org.allbinary.game.collision.CollidableHelperFactory'
CollidableHelperFactory._jinit = (self) ->
  return self
CollidableHelperFactory.new = ->
  return CollidableHelperFactory._jinit(setmetatable({}, CollidableHelperFactory))
CollidableHelperFactory.getInstance = ->
  if Features.getInstance()\isFeature(GameFeatureFactory.getInstance().COLLISIONS_WITH_SOURCE)
    return CollisionHelper.new(AllBinaryLayer.NULL_ALLBINARY_LAYER)
  else
    return SourceCollisionHelper.new(AllBinaryLayer.NULL_ALLBINARY_LAYER)
  return
return CollidableHelperFactory

