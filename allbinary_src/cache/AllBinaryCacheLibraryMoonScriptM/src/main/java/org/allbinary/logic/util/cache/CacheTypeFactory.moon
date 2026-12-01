-- Generated Code Do Not Modify
-- package org.allbinary.logic.util.cache
CacheTypeFactory = {}
package.loaded['org.allbinary.logic.util.cache.CacheTypeFactory'] = CacheTypeFactory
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CacheType = java_lazy('org.allbinary.logic.util.cache.CacheType')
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
CacheTypeFactory.__index = CacheTypeFactory
CacheTypeFactory.className = 'CacheTypeFactory'
CacheTypeFactory.javaClassName = 'org.allbinary.logic.util.cache.CacheTypeFactory'
CacheTypeFactory._init_fields = =>
  self.NO_CACHE = CacheType.new(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING)
  self.CACHE = CacheType.new(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING)
  self.SET = CacheType.new(StringUtil.getInstance().EMPTY_STRING, 'Set')
  self.CACHE_VECTOR = CacheType.new(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING)
  return
CacheTypeFactory._jinit = (self) ->
  CacheTypeFactory._init_fields(self)
  return self
CacheTypeFactory.new = ->
  return CacheTypeFactory._jinit(setmetatable({}, CacheTypeFactory))
CacheTypeFactory.getInstance = ->
  return CacheTypeFactory.instance_f
CacheTypeFactory.instance_f = CacheTypeFactory.new()
return CacheTypeFactory

