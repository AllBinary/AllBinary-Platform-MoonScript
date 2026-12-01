-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
-- package org.allbinary.logic
StdUtil = {}
package.loaded['org.allbinary.logic.StdUtil'] = StdUtil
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
JsType = java_lazy('jsinterop.annotations.JsType')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
ABHashMap = java_lazy('org.allbinary.util.ABHashMap')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
ABStack = java_lazy('org.allbinary.util.ABStack')
ABVector = java_lazy('org.allbinary.util.ABVector')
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
StdUtil.__index = StdUtil
StdUtil.className = 'StdUtil'
StdUtil.javaClassName = 'org.allbinary.logic.StdUtil'
StdUtil._init_fields = =>
  self.EMPTY_VECTOR = self\createVector()
  self.NULL_TABLE = self\createHashtable()
  self.NULL_MAP = self\createHashMap()
  return
StdUtil._jinit = (self) ->
  StdUtil._init_fields(self)
  return self
StdUtil.new = ->
  return StdUtil._jinit(setmetatable({}, StdUtil))
StdUtil.getInstance = ->
  return StdUtil.instance_f
StdUtil.createStack = =>
  return ABStack.new()
StdUtil.createVector = =>
  return ABVector.new()
StdUtil.createHashtable = =>
  return ABHashtable.new()
StdUtil.createHashMap = =>
  return ABHashMap.new()
StdUtil.instance_f = StdUtil.new()
return StdUtil

