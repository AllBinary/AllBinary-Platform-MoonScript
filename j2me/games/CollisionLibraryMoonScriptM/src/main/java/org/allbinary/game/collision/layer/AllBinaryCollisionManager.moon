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
-- package org.allbinary.game.collision.layer
AllBinaryCollisionManager = {}
package.loaded['org.allbinary.game.collision.layer.AllBinaryCollisionManager'] = AllBinaryCollisionManager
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
CollidableBaseBehavior = java_lazy('org.allbinary.game.collision.CollidableBaseBehavior')
CollidableInterfaceCompositeInterface = java_lazy('org.allbinary.game.collision.CollidableInterfaceCompositeInterface')
CollidableCompositeLayer = java_lazy('org.allbinary.game.layer.CollidableCompositeLayer')
LayerManager = java_lazy('org.allbinary.layer.LayerManager')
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
AllBinaryCollisionManager.__index = AllBinaryCollisionManager
AllBinaryCollisionManager.className = 'AllBinaryCollisionManager'
AllBinaryCollisionManager.javaClassName = 'org.allbinary.game.collision.layer.AllBinaryCollisionManager'
AllBinaryCollisionManager._jinit = (self) ->
  return self
AllBinaryCollisionManager.new = (...) ->
  self = setmetatable({}, AllBinaryCollisionManager)
  AllBinaryCollisionManager._jinit(self, ...)
  return self
AllBinaryCollisionManager.getInstance = ->
  return AllBinaryCollisionManager.allBinaryCollisionManager
AllBinaryCollisionManager.process = (layerManager, collidableInterfaceCompositeInterface, startIndex) =>
  size = layerManager\getSize()
  for index = startIndex + 1, size - 1
    collidableInterfaceCompositeInterface2 = layerManager\getLayerAt(index)
    self\collide(layerManager, collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)
  return
AllBinaryCollisionManager.collide = (layerManager, collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2) =>
  collidableBase2 = collidableInterfaceCompositeInterface2\getCollidableInferface()
  collidableBase = collidableInterfaceCompositeInterface\getCollidableInferface()
  if collidableBase2\isCollidable(collidableInterfaceCompositeInterface)
    if collidableBase\isCollisionInterface(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)
      collidableBase\collideInterface(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)
      collidableBase2\collideInterface(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface)
  return
AllBinaryCollisionManager.allBinaryCollisionManager = AllBinaryCollisionManager.new()
return AllBinaryCollisionManager

