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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Input = java_lazy('org.allbinary.game.input.Input')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
InputFactory.__index = InputFactory
InputFactory.className = 'InputFactory'
InputFactory.javaClassName = 'org.allbinary.game.input.InputFactory'
InputFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.KEY_CODE_LABEL = 'KeyCode: '
  self.DEVICE_ID_LABEL = 'DeviceId: '
  self.MAX = SmallIntegerSingletonFactory.getInstance()\getMin()
  self.inputIntegerArray = java_new_array(nil, self.MAX)
  self.NO_INPUT = Input.new(0, self.commonStrings.UNKNOWN)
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
    id = -id
  if id > (self.inputIntegerArray.n or (#self.inputIntegerArray))
    self.logUtil\putF(tostring(StringMaker.new()\append('Warning id: ')\appendint(id)), self, self.commonStrings.GET_INSTANCE)
    return self.NO_INPUT
  return self.inputIntegerArray[id + 1]
InputFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return InputFactory

