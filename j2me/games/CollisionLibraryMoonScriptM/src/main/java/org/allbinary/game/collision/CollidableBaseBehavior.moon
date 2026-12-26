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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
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
  self.collidable_pCollidableBaseBehavior = true
  return
CollidableBaseBehavior._jinit = (self, collidable) ->
  CollidableBaseBehavior._init_fields(self)
  self.collidable_pCollidableBaseBehavior = collidable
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
  self.collidable_pCollidableBaseBehavior = collidable
  return
CollidableBaseBehavior.isCollidable = (ownerLayer) =>
  return self.collidable_pCollidableBaseBehavior
CollidableBaseBehavior.collide = (ownerLayer, allbinaryCollidableLayer) =>
  error(require('java.lang.Exception').new(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.NOT_IMPLEMENTED)\append(CommonLabels.getInstance().COLON_SEP)\append((getmetatable(self).javaClassName or getmetatable(self).className)))), 0)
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

