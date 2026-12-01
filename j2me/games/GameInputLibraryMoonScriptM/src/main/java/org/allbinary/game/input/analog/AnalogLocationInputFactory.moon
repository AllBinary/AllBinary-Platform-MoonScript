-- Generated Code Do Not Modify
-- package org.allbinary.game.input.analog
AnalogLocationInputFactory = {}
package.loaded['org.allbinary.game.input.analog.AnalogLocationInputFactory'] = AnalogLocationInputFactory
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AnalogLocationInput = java_lazy('org.allbinary.game.input.analog.AnalogLocationInput')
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
AnalogLocationInputFactory.__index = AnalogLocationInputFactory
AnalogLocationInputFactory.className = 'AnalogLocationInputFactory'
AnalogLocationInputFactory.javaClassName = 'org.allbinary.game.input.analog.AnalogLocationInputFactory'
AnalogLocationInputFactory._init_fields = =>
  self.list = BasicArrayListD.new()
  return
AnalogLocationInputFactory.getInstance = ->
  return AnalogLocationInputFactory.instance_f
AnalogLocationInputFactory._jinit = (self) ->
  AnalogLocationInputFactory._init_fields(self)
  return self
AnalogLocationInputFactory.new = (...) ->
  self = setmetatable({}, AnalogLocationInputFactory)
  AnalogLocationInputFactory._jinit(self, ...)
  return self
AnalogLocationInputFactory.addPlayer = (playerInputId) =>
  analogLocationInput = AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT
  if playerInputId < self.list\size()
    analogLocationInput = self.list\get(playerInputId)
  if rawequal(analogLocationInput, AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT)
    analogLocationInput = AnalogLocationInput.new(playerInputId)
    self.list\add(analogLocationInput)
  return
AnalogLocationInputFactory.getInstanceForPlayer = (playerInputId) =>
  return self.list\get(playerInputId)
AnalogLocationInputFactory.getList = =>
  return self.list
AnalogLocationInputFactory.instance_f = AnalogLocationInputFactory.new()
return AnalogLocationInputFactory

