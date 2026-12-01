-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary
PostGameCommandFactory = {}
package.loaded['org.allbinary.PostGameCommandFactory'] = PostGameCommandFactory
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
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
MultiPlayerGameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory')
MyCanvas = java_lazy('org.allbinary.graphics.displayable.MyCanvas')
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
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
PostGameCommandFactory.__index = PostGameCommandFactory
PostGameCommandFactory.className = 'PostGameCommandFactory'
PostGameCommandFactory.javaClassName = 'org.allbinary.PostGameCommandFactory'
PostGameCommandFactory._jinit = (self) ->
  return self
PostGameCommandFactory.new = ->
  return PostGameCommandFactory._jinit(setmetatable({}, PostGameCommandFactory))
PostGameCommandFactory.getInstance = ->
  return PostGameCommandFactory.instance_f
PostGameCommandFactory.addCommands = (canvas) =>
  operatingSystemInterface = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()
  gameCommandsFactory = GameCommandsFactory.getInstance()
  if not (operatingSystemInterface\isOverScan())
    canvas\addCommand(gameCommandsFactory.TOGGLE_KEYBOARD)
  MultiPlayerGameFeatureFactory.getInstance()\addCommands(canvas)
  return
PostGameCommandFactory.instance_f = PostGameCommandFactory.new()
return PostGameCommandFactory

