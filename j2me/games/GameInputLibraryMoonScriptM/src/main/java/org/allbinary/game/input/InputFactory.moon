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
InputFactory = {}
package.loaded['org.allbinary.game.input.InputFactory'] = InputFactory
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Input = java_lazy('org.allbinary.game.input.Input')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
InputFactory.__index = InputFactory
InputFactory.className = 'InputFactory'
InputFactory.javaClassName = 'org.allbinary.game.input.InputFactory'
InputFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pInputFactory = CommonStrings.getInstance()
  self.KEY_CODE_LABEL = 'KeyCode: '
  self.DEVICE_ID_LABEL = 'DeviceId: '
  self.MAX = SmallIntegerSingletonFactory.getInstance()\getMin()
  self.inputIntegerArray = java_new_array(nil, self.MAX)
  self.NO_INPUT = Input.new(0, self.commonStrings_pInputFactory.UNKNOWN)
  return
InputFactory.getInstance = ->
  if rawequal(InputFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    InputFactory.instance_f = InputFactory.new()
  return InputFactory.instance_f
InputFactory._jinit = (self) ->
  InputFactory._init_fields(self)
  size = (self.inputIntegerArray.n or (#self.inputIntegerArray))
  for index = 0, size - 1
    self.inputIntegerArray[index + 1] = self.NO_INPUT
  return self
InputFactory.new = (...) ->
  self = setmetatable({}, InputFactory)
  InputFactory._jinit(self, ...)
  return self
InputFactory.add = (id, input) =>
  self.inputIntegerArray[id + 1] = input
  return
InputFactory.getInstanceById = (id) =>
  if id < 0
    id = (((-(id)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if id > (self.inputIntegerArray.n or (#self.inputIntegerArray))
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Warning id: ')\appendint(id)), self, self.commonStrings_pInputFactory.GET_INSTANCE)
    return self.NO_INPUT
  return self.inputIntegerArray[id + 1]
InputFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return InputFactory

