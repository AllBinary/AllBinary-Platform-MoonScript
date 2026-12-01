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
-- package org.allbinary.logic.util.cache
AbstractArrayListPool = {}
package.loaded['org.allbinary.logic.util.cache.AbstractArrayListPool'] = AbstractArrayListPool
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PoolInterface = require('org.allbinary.logic.util.cache.PoolInterface')
CacheableInterface = java_lazy('org.allbinary.logic.util.cache.CacheableInterface')
CacheableInterfaceFactoryInterface = java_lazy('org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface')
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
AbstractArrayListPool.__index = AbstractArrayListPool
AbstractArrayListPool.className = 'AbstractArrayListPool'
AbstractArrayListPool.javaClassName = 'org.allbinary.logic.util.cache.AbstractArrayListPool'
AbstractArrayListPool.java_implements = ' PoolInterface '
AbstractArrayListPool.java_interfaces = ->
  return {PoolInterface}
AbstractArrayListPool._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.buffers = BasicArrayListD.new()
  if self.cacheableInterfaceFactoryInterface == nil
    self.cacheableInterfaceFactoryInterface = nil
  return
AbstractArrayListPool._jinit = (self, cacheableInterfaceFactoryInterface) ->
  AbstractArrayListPool._init_fields(self)
  self.cacheableInterfaceFactoryInterface = cacheableInterfaceFactoryInterface
  return self
AbstractArrayListPool.new = (...) ->
  self = setmetatable({}, AbstractArrayListPool)
  AbstractArrayListPool._jinit(self, ...)
  return self
AbstractArrayListPool.clear = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
AbstractArrayListPool.remove = (key) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
AbstractArrayListPool.add = (cacheableInterface) =>
  self.buffers\add(cacheableInterface)
  return
AbstractArrayListPool.addArray = (cacheableInterfaces) =>
  for index = 0, (cacheableInterfaces.n or (#cacheableInterfaces)) - 1
    self.buffers\add(cacheableInterfaces[index + 1])
  return
return AbstractArrayListPool

