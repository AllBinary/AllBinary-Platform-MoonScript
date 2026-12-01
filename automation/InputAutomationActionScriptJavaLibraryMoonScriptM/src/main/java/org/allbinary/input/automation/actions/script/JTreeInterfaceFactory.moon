-- 
-- To change this license header, choose License Headers in Project Properties.
-- To change this template file, choose Tools | Templates
-- and open the template in the editor.
-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script
JTreeInterfaceFactory = {}
package.loaded['org.allbinary.input.automation.actions.script.JTreeInterfaceFactory'] = JTreeInterfaceFactory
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
JTreeInterface = java_lazy('org.allbinary.input.automation.actions.script.JTreeInterface')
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
JTreeInterfaceFactory.__index = JTreeInterfaceFactory
JTreeInterfaceFactory.className = 'JTreeInterfaceFactory'
JTreeInterfaceFactory.javaClassName = 'org.allbinary.input.automation.actions.script.JTreeInterfaceFactory'
JTreeInterfaceFactory._init_fields = =>
  if self.jTreeInterface == nil
    self.jTreeInterface = nil
  return
JTreeInterfaceFactory._jinit = (self) ->
  JTreeInterfaceFactory._init_fields(self)
  return self
JTreeInterfaceFactory.new = ->
  return JTreeInterfaceFactory._jinit(setmetatable({}, JTreeInterfaceFactory))
JTreeInterfaceFactory.getInstance = ->
  return JTreeInterfaceFactory.instance_f
JTreeInterfaceFactory.set = (jTreeInterface) =>
  self.jTreeInterface = jTreeInterface
  return
JTreeInterfaceFactory.getJTreeInterface = =>
  return self.jTreeInterface
JTreeInterfaceFactory.instance_f = JTreeInterfaceFactory.new()
return JTreeInterfaceFactory

