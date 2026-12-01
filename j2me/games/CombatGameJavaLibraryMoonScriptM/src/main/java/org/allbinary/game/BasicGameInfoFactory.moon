-- Generated Code Do Not Modify
-- package org.allbinary.game
BasicGameInfoFactory = {}
package.loaded['org.allbinary.game.BasicGameInfoFactory'] = BasicGameInfoFactory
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
BasicGameInfoFactory.__index = BasicGameInfoFactory
BasicGameInfoFactory.className = 'BasicGameInfoFactory'
BasicGameInfoFactory.javaClassName = 'org.allbinary.game.BasicGameInfoFactory'
BasicGameInfoFactory._init_fields = =>
  if self.currentReleaseIndex == nil
    self.currentReleaseIndex = 0
  if self.currentDestroyIndex == nil
    self.currentDestroyIndex = 0
  if self.total == nil
    self.total = 0
  return
BasicGameInfoFactory.getInstance = ->
  return BasicGameInfoFactory.SINGLETON
BasicGameInfoFactory._jinit = (self) ->
  BasicGameInfoFactory._init_fields(self)
  return self
BasicGameInfoFactory.new = (...) ->
  self = setmetatable({}, BasicGameInfoFactory)
  BasicGameInfoFactory._jinit(self, ...)
  return self
BasicGameInfoFactory.init = (total) =>
  self.currentReleaseIndex = 0
  self.currentDestroyIndex = 0
  self.total = total
  return
BasicGameInfoFactory.isPeaked = =>
  if self.currentDestroyIndex >= self.total
    return true
  else
    return false
  return
BasicGameInfoFactory.howManyLeft = =>
  return self.total - self.currentDestroyIndex
BasicGameInfoFactory.SINGLETON = BasicGameInfoFactory.new()
return BasicGameInfoFactory

