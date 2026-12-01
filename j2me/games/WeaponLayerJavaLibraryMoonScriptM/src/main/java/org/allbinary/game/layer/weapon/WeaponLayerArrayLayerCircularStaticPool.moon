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
-- package org.allbinary.game.layer.weapon
WeaponLayerArrayLayerCircularStaticPool = {}
package.loaded['org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool'] = WeaponLayerArrayLayerCircularStaticPool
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
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
WeaponLayer = java_lazy('org.allbinary.game.layer.weapon.WeaponLayer')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
WeaponLayerArrayLayerCircularStaticPool.__index = WeaponLayerArrayLayerCircularStaticPool
WeaponLayerArrayLayerCircularStaticPool.className = 'WeaponLayerArrayLayerCircularStaticPool'
WeaponLayerArrayLayerCircularStaticPool.javaClassName = 'org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool'
WeaponLayerArrayLayerCircularStaticPool._init_fields = =>
  self.MAX = 5
  self.circularIndexUtil = CircularIndexUtil.createInstance(self.MAX)
  self.WEAPONLAYER_ARRAY = java_new_array(nil, self.MAX * 2)
  self.TWO_WEAPONLAYER_ARRAY = java_new_array(nil, self.MAX)
  self.THREE_WEAPONLAYER_ARRAY = java_new_array(nil, self.MAX)
  return
WeaponLayerArrayLayerCircularStaticPool._jinit = (self) ->
  WeaponLayerArrayLayerCircularStaticPool._init_fields(self)
  return self
WeaponLayerArrayLayerCircularStaticPool.new = ->
  return WeaponLayerArrayLayerCircularStaticPool._jinit(setmetatable({}, WeaponLayerArrayLayerCircularStaticPool))
WeaponLayerArrayLayerCircularStaticPool.getInstance = ->
  return WeaponLayerArrayLayerCircularStaticPool.instance_f
WeaponLayerArrayLayerCircularStaticPool.init = =>
  for index = 0, self.MAX - 1
    self.WEAPONLAYER_ARRAY[index + 1] = java_new_array(nil, 1)
    self.TWO_WEAPONLAYER_ARRAY[index + 1] = java_new_array(nil, 2)
    self.THREE_WEAPONLAYER_ARRAY[index + 1] = java_new_array(nil, 3)
  self.WEAPONLAYER_ARRAY = self.WEAPONLAYER_ARRAY
  self.TWO_WEAPONLAYER_ARRAY = self.TWO_WEAPONLAYER_ARRAY
  self.THREE_WEAPONLAYER_ARRAY = self.THREE_WEAPONLAYER_ARRAY
  return
WeaponLayerArrayLayerCircularStaticPool.getWeaponLayerArrays = (size) =>
  if rawequal(size, 1)
    return self.WEAPONLAYER_ARRAY
  elseif rawequal(size, 2)
    return self.TWO_WEAPONLAYER_ARRAY
  elseif rawequal(size, 3)
    return self.THREE_WEAPONLAYER_ARRAY
  error(require('java.lang.RuntimeException').new(), 0)
  return
WeaponLayerArrayLayerCircularStaticPool.getInstanceArray = (size) =>
  weaponLayerArray = self\getWeaponLayerArrays(size)[self.circularIndexUtil\getIndex() + 1]
  self.circularIndexUtil\next()
  return weaponLayerArray
WeaponLayerArrayLayerCircularStaticPool.instance_f = WeaponLayerArrayLayerCircularStaticPool.new()
return WeaponLayerArrayLayerCircularStaticPool

