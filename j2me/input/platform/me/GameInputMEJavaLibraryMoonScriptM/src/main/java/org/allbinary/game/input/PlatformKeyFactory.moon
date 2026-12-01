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
-- package org.allbinary.game.input
PlatformKeyFactory = {}
package.loaded['org.allbinary.game.input.PlatformKeyFactory'] = PlatformKeyFactory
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
Input = java_lazy('org.allbinary.game.input.Input')
J2MEGameKey = java_lazy('org.allbinary.game.input.J2MEGameKey')
J2MEKeyFactory = java_lazy('org.allbinary.game.input.J2MEKeyFactory')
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
PlatformKeyFactory.__index = PlatformKeyFactory
PlatformKeyFactory.className = 'PlatformKeyFactory'
PlatformKeyFactory.javaClassName = 'org.allbinary.game.input.PlatformKeyFactory'
PlatformKeyFactory._jinit = (self) ->
  return self
PlatformKeyFactory.new = ->
  return PlatformKeyFactory._jinit(setmetatable({}, PlatformKeyFactory))
PlatformKeyFactory.getInstance = ->
  if rawequal(PlatformKeyFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    PlatformKeyFactory.instance_f = PlatformKeyFactory.new()
  return PlatformKeyFactory.instance_f
PlatformKeyFactory.getString = (keyCode) =>
  return J2MEGameKey.getString(keyCode)
PlatformKeyFactory.isSubmission = (input) =>
  return J2MEKeyFactory.getInstance()\isSubmission(input)
PlatformKeyFactory.isDelete = (input) =>
  return J2MEKeyFactory.getInstance()\isDelete(input)
PlatformKeyFactory.isBackSpace = (input) =>
  return J2MEKeyFactory.getInstance()\isBackSpace(input)
PlatformKeyFactory.isLeft = (input) =>
  return J2MEKeyFactory.getInstance()\isLeft(input)
PlatformKeyFactory.isRight = (input) =>
  return J2MEKeyFactory.getInstance()\isRight(input)
PlatformKeyFactory.isUp = (input) =>
  return J2MEKeyFactory.getInstance()\isUp(input)
PlatformKeyFactory.isDown = (input) =>
  return J2MEKeyFactory.getInstance()\isDown(input)
PlatformKeyFactory.isEnter = (input) =>
  return J2MEKeyFactory.getInstance()\isEnter(input)
PlatformKeyFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return PlatformKeyFactory

