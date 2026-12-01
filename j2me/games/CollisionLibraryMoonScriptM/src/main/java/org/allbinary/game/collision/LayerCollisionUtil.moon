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
LayerCollisionUtil = {}
package.loaded['org.allbinary.game.collision.LayerCollisionUtil'] = LayerCollisionUtil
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
OpenGLFeatureUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureUtil')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
Collision2DProcessor = java_lazy('org.allbinary.game.collision.Collision2DProcessor')
CollisionProcessor = java_lazy('org.allbinary.game.collision.CollisionProcessor')
CollisionThreedProcessor = java_lazy('org.allbinary.game.collision.CollisionThreedProcessor')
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
LayerCollisionUtil.__index = LayerCollisionUtil
LayerCollisionUtil.className = 'LayerCollisionUtil'
LayerCollisionUtil.javaClassName = 'org.allbinary.game.collision.LayerCollisionUtil'
LayerCollisionUtil._init_fields = =>
  if self.collisionProcessor == nil
    self.collisionProcessor = nil
  return
LayerCollisionUtil.getInstance = ->
  return LayerCollisionUtil.instance_f
LayerCollisionUtil._jinit = (self) ->
  LayerCollisionUtil._init_fields(self)
  features = Features.getInstance()
  gameFeatureFactory = GameFeatureFactory.getInstance()
  if OpenGLFeatureUtil.getInstance()\isAnyThreed() and (not (features\isFeature(gameFeatureFactory.COLLISIONS_FORCED_TWO_DIMENSIONAL)))
    self.collisionProcessor = CollisionThreedProcessor.new()
  else
    self.collisionProcessor = Collision2DProcessor.new()
  return self
LayerCollisionUtil.new = (...) ->
  self = setmetatable({}, LayerCollisionUtil)
  LayerCollisionUtil._jinit(self, ...)
  return self
LayerCollisionUtil.isCollision = (myLayer, myLayer2) =>
  return self.collisionProcessor\isCollision(myLayer, myLayer2)
LayerCollisionUtil.instance_f = LayerCollisionUtil.new()
return LayerCollisionUtil

