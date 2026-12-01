-- Generated Code Do Not Modify
-- package org.allbinary.view
AllBinaryMidletViewInterface = {}
package.loaded['org.allbinary.view.AllBinaryMidletViewInterface'] = AllBinaryMidletViewInterface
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
GameInitializedListenerInterface = require('org.allbinary.game.configuration.event.GameInitializedListenerInterface')
DemoGameMidletEventListener = require('org.allbinary.game.midlet.DemoGameMidletEventListener')
MidletCompositeInterface = require('org.allbinary.midlet.MidletCompositeInterface')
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
AllBinaryMidletViewInterface.__index = AllBinaryMidletViewInterface
AllBinaryMidletViewInterface.className = 'AllBinaryMidletViewInterface'
AllBinaryMidletViewInterface.javaClassName = 'org.allbinary.view.AllBinaryMidletViewInterface'
setmetatable(AllBinaryMidletViewInterface, {__index: MidletCompositeInterface})
AllBinaryMidletViewInterface.java_interfaces = ->
  return {MidletCompositeInterface, EmulatorViewInterface, DemoGameMidletEventListener, GameInitializedListenerInterface}
AllBinaryMidletViewInterface.onResume = =>
  error('abstract method onResume')
  return
AllBinaryMidletViewInterface.onPause = =>
  error('abstract method onPause')
  return
AllBinaryMidletViewInterface.onDestroy = =>
  error('abstract method onDestroy')
  return
return AllBinaryMidletViewInterface

