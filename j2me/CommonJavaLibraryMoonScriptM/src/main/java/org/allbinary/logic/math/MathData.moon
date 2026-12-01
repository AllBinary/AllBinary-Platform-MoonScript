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
-- package org.allbinary.logic.math
MathData = {}
package.loaded['org.allbinary.logic.math.MathData'] = MathData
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
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
MathData.__index = MathData
MathData.className = 'MathData'
MathData.javaClassName = 'org.allbinary.logic.math.MathData'
MathData._init_fields = =>
  if self.EQUALS == nil
    self.EQUALS = nil
  self.PLUS = '+'
  self.GREATER_THAN = '>'
  if self.MINUS == nil
    self.MINUS = nil
  if self.DIVIDE == nil
    self.DIVIDE = nil
  if self.MULTIPLY == nil
    self.MULTIPLY = nil
  return
MathData.getInstance = ->
  return MathData.instance_f
MathData._jinit = (self) ->
  MathData._init_fields(self)
  commonSeps = CommonSeps.getInstance()
  self.EQUALS = commonSeps.EQUALS
  self.MINUS = commonSeps.DASH
  self.DIVIDE = commonSeps.FORWARD_SLASH
  self.MULTIPLY = CommonPhoneStrings.getInstance().STAR
  return self
MathData.new = (...) ->
  self = setmetatable({}, MathData)
  MathData._jinit(self, ...)
  return self
MathData.instance_f = MathData.new()
return MathData

