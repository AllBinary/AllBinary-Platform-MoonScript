-- Generated Code Do Not Modify
-- package org.allbinary.game.configuration.feature
MultiPlayerGameFeatureFactory = {}
package.loaded['org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory'] = MultiPlayerGameFeatureFactory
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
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
MultiPlayerGameFeatureFactory.__index = MultiPlayerGameFeatureFactory
MultiPlayerGameFeatureFactory.className = 'MultiPlayerGameFeatureFactory'
MultiPlayerGameFeatureFactory.javaClassName = 'org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory'
MultiPlayerGameFeatureFactory.getInstance = ->
  return MultiPlayerGameFeatureFactory.instance_f
MultiPlayerGameFeatureFactory._jinit = (self) ->
  return self
MultiPlayerGameFeatureFactory.new = (...) ->
  self = setmetatable({}, MultiPlayerGameFeatureFactory)
  MultiPlayerGameFeatureFactory._jinit(self, ...)
  return self
MultiPlayerGameFeatureFactory.addCommands = (anyType) =>
  gameCommandsFactory = GameCommandsFactory.getInstance()
  canvas = anyType
  canvas\addCommand(gameCommandsFactory.QUIT_COMMAND)
  return
MultiPlayerGameFeatureFactory.instance_f = MultiPlayerGameFeatureFactory.new()
return MultiPlayerGameFeatureFactory

