-- Generated Code Do Not Modify
-- package org.allbinary.logic.util.cache
PoolTypeFactory = {}
package.loaded['org.allbinary.logic.util.cache.PoolTypeFactory'] = PoolTypeFactory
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
CacheTypeFactory = java_lazy('org.allbinary.logic.util.cache.CacheTypeFactory')
PoolType = java_lazy('org.allbinary.logic.util.cache.PoolType')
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
PoolTypeFactory.__index = PoolTypeFactory
PoolTypeFactory.className = 'PoolTypeFactory'
PoolTypeFactory.javaClassName = 'org.allbinary.logic.util.cache.PoolTypeFactory'
PoolTypeFactory._init_fields = =>
  self.VECTOR_POOL = PoolType.new(CacheTypeFactory.getInstance().NO_CACHE)
  return
PoolTypeFactory._jinit = (self) ->
  PoolTypeFactory._init_fields(self)
  return self
PoolTypeFactory.new = ->
  return PoolTypeFactory._jinit(setmetatable({}, PoolTypeFactory))
PoolTypeFactory.getInstance = ->
  return PoolTypeFactory.instance_f
PoolTypeFactory.instance_f = PoolTypeFactory.new()
return PoolTypeFactory

