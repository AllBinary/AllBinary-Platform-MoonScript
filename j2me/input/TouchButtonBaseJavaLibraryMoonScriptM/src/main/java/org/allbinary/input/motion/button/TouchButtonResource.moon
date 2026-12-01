-- 
-- To change this license header, choose License Headers in Project Properties.
-- To change this template file, choose Tools | Templates
-- and open the template in the editor.
-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.button
TouchButtonResource = {}
package.loaded['org.allbinary.input.motion.button.TouchButtonResource'] = TouchButtonResource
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
TouchButtonResource.__index = TouchButtonResource
TouchButtonResource.className = 'TouchButtonResource'
TouchButtonResource.javaClassName = 'org.allbinary.input.motion.button.TouchButtonResource'
TouchButtonResource._init_fields = =>
  if self.RESOURCE == nil
    self.RESOURCE = nil
  if self.HINT == nil
    self.HINT = nil
  return
TouchButtonResource._jinit = (self, resource, hint) ->
  TouchButtonResource._init_fields(self)
  self.RESOURCE = resource
  self.HINT = hint
  return self
TouchButtonResource.new = (...) ->
  self = setmetatable({}, TouchButtonResource)
  TouchButtonResource._jinit(self, ...)
  return self
return TouchButtonResource

