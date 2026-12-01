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
-- package org.allbinary.input.automation.actions.script.condition.processors.input
KeyboardActionScriptInputInterface = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface'] = KeyboardActionScriptInputInterface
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
ProfileActionScriptInputInterface = require('org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface')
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
KeyboardActionScriptInputInterface.__index = KeyboardActionScriptInputInterface
KeyboardActionScriptInputInterface.className = 'KeyboardActionScriptInputInterface'
KeyboardActionScriptInputInterface.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface'
setmetatable(KeyboardActionScriptInputInterface, {__index: ProfileActionScriptInputInterface})
KeyboardActionScriptInputInterface.java_interfaces = ->
  return {ProfileActionScriptInputInterface}
KeyboardActionScriptInputInterface.getDelayBetweenKeys = =>
  error('abstract method getDelayBetweenKeys')
  return
KeyboardActionScriptInputInterface.getKeyArray = =>
  error('abstract method getKeyArray')
  return
KeyboardActionScriptInputInterface.isPress = =>
  error('abstract method isPress')
  return
KeyboardActionScriptInputInterface.isRelease = =>
  error('abstract method isRelease')
  return
KeyboardActionScriptInputInterface.isNormal = =>
  error('abstract method isNormal')
  return
KeyboardActionScriptInputInterface.setPress = (press) =>
  error('abstract method setPress')
  return
KeyboardActionScriptInputInterface.setRelease = (release) =>
  error('abstract method setRelease')
  return
KeyboardActionScriptInputInterface.setNormal = =>
  error('abstract method setNormal')
  return
KeyboardActionScriptInputInterface.getText = =>
  error('abstract method getText')
  return
KeyboardActionScriptInputInterface.setText = (text) =>
  error('abstract method setText')
  return
KeyboardActionScriptInputInterface.log = =>
  error('abstract method log')
  return
return KeyboardActionScriptInputInterface

