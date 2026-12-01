-- Generated Code Do Not Modify
-- package org.allbinary
AndroidResources = {}
package.loaded['org.allbinary.AndroidResources'] = AndroidResources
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
R = java_lazy('org.allbinary.game.testgamedemo.R')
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
AndroidResources.__index = AndroidResources
AndroidResources.className = 'AndroidResources'
AndroidResources.javaClassName = 'org.allbinary.AndroidResources'
AndroidResources._init_fields = =>
  self.drawable = R.drawable.new()
  self.id = R.id.new()
  self.layout_f = R.layout.new()
  self.raw = R.raw.new()
  self.string_ = R.string.new()
  return
AndroidResources._jinit = (self) ->
  AndroidResources._init_fields(self)
  return self
AndroidResources.new = ->
  return AndroidResources._jinit(setmetatable({}, AndroidResources))
AndroidResources.getInstance = ->
  return AndroidResources.instance_f
AndroidResources.instance_f = AndroidResources.new()
return AndroidResources

