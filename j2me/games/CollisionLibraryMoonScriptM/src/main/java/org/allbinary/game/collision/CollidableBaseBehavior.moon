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
CollidableBaseBehavior = {}
package.loaded['org.allbinary.game.collision.CollidableBaseBehavior'] = CollidableBaseBehavior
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
CollidableCompositeLayer = java_lazy('org.allbinary.game.layer.CollidableCompositeLayer')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
CollidableInterface = require('org.allbinary.game.collision.CollidableInterface')
CollidableInterfaceCompositeInterface = java_lazy('org.allbinary.game.collision.CollidableInterfaceCompositeInterface')
CollisionType = java_lazy('org.allbinary.game.collision.CollisionType')
CollisionTypeFactory = java_lazy('org.allbinary.game.collision.CollisionTypeFactory')
LayerCollisionUtil = java_lazy('org.allbinary.game.collision.LayerCollisionUtil')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
CollidableBaseBehavior.__index = CollidableBaseBehavior
CollidableBaseBehavior.className = 'CollidableBaseBehavior'
CollidableBaseBehavior.javaClassName = 'org.allbinary.game.collision.CollidableBaseBehavior'
CollidableBaseBehavior.java_implements = ' CollidableInterface '
CollidableBaseBehavior.java_interfaces = ->
  return {CollidableInterface}
CollidableBaseBehavior._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.layerCollisionUtil = LayerCollisionUtil.getInstance()
  self.collidable = true
  return
CollidableBaseBehavior._jinit = (self, collidable) ->
  CollidableBaseBehavior._init_fields(self)
  self.collidable = collidable
  return self
CollidableBaseBehavior.new = (...) ->
  self = setmetatable({}, CollidableBaseBehavior)
  CollidableBaseBehavior._jinit(self, ...)
  return self
CollidableBaseBehavior.update = =>
  return
CollidableBaseBehavior.getName = =>
  return (getmetatable(self).javaClassName or getmetatable(self).className)
CollidableBaseBehavior.setCollidable = (collidable) =>
  self.collidable = collidable
  return
CollidableBaseBehavior.isCollidable = (ownerLayer) =>
  return self.collidable
CollidableBaseBehavior.collide = (ownerLayer, allbinaryCollidableLayer) =>
  error(require('java.lang.Exception').new(tostring(StringMaker.new()\append(self.commonStrings.NOT_IMPLEMENTED)\append(CommonLabels.getInstance().COLON_SEP)\append((getmetatable(self).javaClassName or getmetatable(self).className)))), 0)
  return
CollidableBaseBehavior.isCollision = (ownerLayer, collisionLayer) =>
  return self.layerCollisionUtil\isCollision(ownerLayer, collisionLayer)
CollidableBaseBehavior.isCollisionInterface = (ownerLayer, collidableInterfaceCompositeInterface) =>
  return self.layerCollisionUtil\isCollision(ownerLayer, collidableInterfaceCompositeInterface)
CollidableBaseBehavior.collideInterface = (ownerLayer, collidableInterfaceCompositeInterface) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
CollidableBaseBehavior.paint = (ownerLayer, graphics) =>
  return
CollidableBaseBehavior.getCollisionTypeWith = (layerInterface) =>
  return CollisionTypeFactory.getInstance().NONE
return CollidableBaseBehavior

