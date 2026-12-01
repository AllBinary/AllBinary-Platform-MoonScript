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
-- package org.allbinary.string
CommonPhoneStrings = {}
package.loaded['org.allbinary.string.CommonPhoneStrings'] = CommonPhoneStrings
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
CommonPhoneStrings.__index = CommonPhoneStrings
CommonPhoneStrings.className = 'CommonPhoneStrings'
CommonPhoneStrings.javaClassName = 'org.allbinary.string.CommonPhoneStrings'
CommonPhoneStrings._init_fields = =>
  self.UP = 'UP'
  self.DOWN = 'DOWN'
  self.LEFT = 'LEFT'
  self.RIGHT = 'RIGHT'
  self.ZERO = '0'
  self.ONE = '1'
  self.TWO = '2'
  self.THREE = '3'
  self.FOUR = '4'
  self.FIVE = '5'
  self.SIX = '6'
  self.SEVEN = '7'
  self.EIGHT = '8'
  self.NINE = '9'
  self.POUND = '#'
  self.STAR = '*'
  self.FIRE = 'FIRE'
  return
CommonPhoneStrings._jinit = (self) ->
  CommonPhoneStrings._init_fields(self)
  return self
CommonPhoneStrings.new = ->
  return CommonPhoneStrings._jinit(setmetatable({}, CommonPhoneStrings))
CommonPhoneStrings.getInstance = ->
  return CommonPhoneStrings.instance_f
CommonPhoneStrings.instance_f = CommonPhoneStrings.new()
return CommonPhoneStrings

