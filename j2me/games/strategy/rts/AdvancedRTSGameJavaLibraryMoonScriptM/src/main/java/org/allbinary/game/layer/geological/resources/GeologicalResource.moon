-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.layer.geological.resources
GeologicalResource = {}
package.loaded['org.allbinary.game.layer.geological.resources.GeologicalResource'] = GeologicalResource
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
GeologicalResource.__index = GeologicalResource
GeologicalResource.className = 'GeologicalResource'
GeologicalResource.javaClassName = 'org.allbinary.game.layer.geological.resources.GeologicalResource'
GeologicalResource._init_fields = =>
  if self.total == nil
    self.total = 0
  if self.initTotal == nil
    self.initTotal = 0
  return
GeologicalResource._jinit = (self, initTotal) ->
  GeologicalResource._init_fields(self)
  self.initTotal = initTotal
  self\init()
  return self
GeologicalResource.new = (...) ->
  self = setmetatable({}, GeologicalResource)
  GeologicalResource._jinit(self, ...)
  return self
GeologicalResource.init = =>
  self\setTotal(self.initTotal)
  return
GeologicalResource.add = (value) =>
  max = require('java.lang.Integer').MAX_VALUE
  if self\getTotal() + value > max
    self\setTotal(max)
  else
    self\setTotal(self\getTotal() + value)
  return
GeologicalResource.remove = (value) =>
  if self\getTotal() - value < 0
    self\setTotal(0)
  else
    self\setTotal(self\getTotal() - value)
  return
GeologicalResource.getTotal = =>
  return self.total
GeologicalResource.setTotal = (total) =>
  self.total = total
  return
return GeologicalResource

