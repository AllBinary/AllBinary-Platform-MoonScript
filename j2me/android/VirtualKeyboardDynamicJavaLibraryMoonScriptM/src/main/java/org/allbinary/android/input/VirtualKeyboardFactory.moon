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
-- package org.allbinary.android.input
VirtualKeyboardFactory = {}
package.loaded['org.allbinary.android.input.VirtualKeyboardFactory'] = VirtualKeyboardFactory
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
AndroidInfoFactory = java_lazy('org.allbinary.android.AndroidInfoFactory')
VirtualKeyboardAPI1 = java_lazy('org.allbinary.android.input.api1.VirtualKeyboardAPI1')
VirtualKeyboardAPI3 = java_lazy('org.allbinary.android.input.api3.VirtualKeyboardAPI3')
Activity = java_lazy('android.app.Activity')
VirtualKeyboard = java_lazy('org.allbinary.android.input.VirtualKeyboard')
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
VirtualKeyboardFactory.__index = VirtualKeyboardFactory
VirtualKeyboardFactory.className = 'VirtualKeyboardFactory'
VirtualKeyboardFactory.javaClassName = 'org.allbinary.android.input.VirtualKeyboardFactory'
VirtualKeyboardFactory._jinit = (self) ->
  return self
VirtualKeyboardFactory.new = ->
  return VirtualKeyboardFactory._jinit(setmetatable({}, VirtualKeyboardFactory))
VirtualKeyboardFactory.init = (activity) ->
  SDK_VERSION = AndroidInfoFactory.getInstance()\getVersion()
  if SDK_VERSION <= 2
    VirtualKeyboardFactory.virtualKeyboard = VirtualKeyboardAPI1.new(activity)
  else
    VirtualKeyboardFactory.virtualKeyboard = VirtualKeyboardAPI3.new(activity)
  return
VirtualKeyboardFactory.getInstance = ->
  return VirtualKeyboardFactory.virtualKeyboard
VirtualKeyboardFactory.virtualKeyboard = VirtualKeyboard.NULL_VIRTUAL_KEYBOARD
return VirtualKeyboardFactory

