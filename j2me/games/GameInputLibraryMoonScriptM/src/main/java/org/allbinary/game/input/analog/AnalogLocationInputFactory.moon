-- Generated Code Do Not Modify
-- package org.allbinary.game.input.analog
AnalogLocationInputFactory = {}
package.loaded['org.allbinary.game.input.analog.AnalogLocationInputFactory'] = AnalogLocationInputFactory
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
AnalogLocationInputFactory.__index = AnalogLocationInputFactory
AnalogLocationInputFactory.className = 'AnalogLocationInputFactory'
AnalogLocationInputFactory.javaClassName = 'org.allbinary.game.input.analog.AnalogLocationInputFactory'
AnalogLocationInputFactory._init_fields = =>
  self.list_pAnalogLocationInputFactory = BasicArrayListD.new()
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
  if playerInputId < self.list_pAnalogLocationInputFactory\size()
    analogLocationInput = self.list_pAnalogLocationInputFactory\get(playerInputId)
  if rawequal(analogLocationInput, AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT)
    analogLocationInput = AnalogLocationInput.new(playerInputId)
    self.list_pAnalogLocationInputFactory\add(analogLocationInput)
  return
AnalogLocationInputFactory.getInstanceForPlayer = (playerInputId) =>
  return self.list_pAnalogLocationInputFactory\get(playerInputId)
AnalogLocationInputFactory.getList = =>
  return self.list_pAnalogLocationInputFactory
AnalogLocationInputFactory.instance_f = AnalogLocationInputFactory.new()
return AnalogLocationInputFactory

