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
-- package org.allbinary.view
NullEmulatorView = {}
package.loaded['org.allbinary.view.NullEmulatorView'] = NullEmulatorView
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
Displayable = java_lazy('javax.microedition.lcdui.Displayable')
MIDlet = java_lazy('javax.microedition.midlet.MIDlet')
EmulatorViewInterface = require('org.allbinary.view.EmulatorViewInterface')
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
NullEmulatorView.__index = NullEmulatorView
NullEmulatorView.className = 'NullEmulatorView'
NullEmulatorView.javaClassName = 'org.allbinary.view.NullEmulatorView'
NullEmulatorView.java_implements = ' EmulatorViewInterface '
NullEmulatorView.java_interfaces = ->
  return {EmulatorViewInterface}
NullEmulatorView._jinit = (self) ->
  return self
NullEmulatorView.new = ->
  return NullEmulatorView._jinit(setmetatable({}, NullEmulatorView))
NullEmulatorView.setMidlet = (midlet) =>
  return
NullEmulatorView.onEmulatorInitComplete = (midletActivity) =>
  return
NullEmulatorView.onSetDisplayable = (displayable) =>
  return
NullEmulatorView.NULL_EMULATOR_VIEW = NullEmulatorView.new()
return NullEmulatorView

