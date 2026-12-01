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
-- package org.allbinary.logic.math
SmallIntegerSingletonFactory = {}
package.loaded['org.allbinary.logic.math.SmallIntegerSingletonFactory'] = SmallIntegerSingletonFactory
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
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
SmallIntegerSingletonFactory.__index = SmallIntegerSingletonFactory
SmallIntegerSingletonFactory.className = 'SmallIntegerSingletonFactory'
SmallIntegerSingletonFactory.javaClassName = 'org.allbinary.logic.math.SmallIntegerSingletonFactory'
SmallIntegerSingletonFactory._init_fields = =>
  self.NEGATIVE_MAX = 500
  self.POSITIVE_MAX = 0x2D1
  self.INTEGER_ARRAY = java_new_array(nil, self.NEGATIVE_MAX + self.POSITIVE_MAX)
  self.STRING_ARRAY = java_new_array(nil, self.NEGATIVE_MAX + self.POSITIVE_MAX)
  self.MIN = 0
  self.lastMin = 0
  self.lastNegativeMin = 0
  return
SmallIntegerSingletonFactory.getInstance = ->
  return SmallIntegerSingletonFactory.instance_f
SmallIntegerSingletonFactory.getMin = =>
  minAllowed = self\getMinAllowed()
  if self.MIN <= minAllowed
    if J2MEUtil.isJ2ME()
      nil
    elseif AndroidUtil.isAndroid()
      logUtil = LogUtil.getInstance()
      logUtil\putF(tostring(StringMaker.new()\append('Android InputFactory was initialized before GameMidlet: ')\appendint(self.MIN)), self, 'getMin')
      self\initWithRange(0x291, 6)
    else
      logUtil = LogUtil.getInstance()
      logUtil\putF(tostring(StringMaker.new()\append('InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ')\appendint(self.MIN)), self, 'getMin')
      self\initWithRange(0x2D0, 6)
  if self.MIN <= minAllowed
    logUtil = LogUtil.getInstance()
    logUtil\put('This means you loaded the InputFactory before determining the platform input size requirements.', self, 'getMin', require('java.lang.Exception').new())
  return self.MIN
SmallIntegerSingletonFactory.getMinAllowed = =>
  if J2MEUtil.isJ2ME()
    return 0
  else
    if AndroidUtil.isAndroid()
      return 0x101
    else
      return 23
  return
SmallIntegerSingletonFactory.initWithRange = (value, negativeValue) =>
  for index = value - 1, self.lastMin, -1
    self.INTEGER_ARRAY[index + self.NEGATIVE_MAX + 1] = index
  for index = negativeValue - 1, self.lastNegativeMin, -1
    self.INTEGER_ARRAY[index + 1] = -index
  if self.lastMin < value
    self.lastMin = value
    self.MIN = value
  if self.lastNegativeMin < negativeValue
    self.lastNegativeMin = negativeValue
  return
SmallIntegerSingletonFactory.init = =>
  if self.lastMin < self.POSITIVE_MAX or self.lastNegativeMin < self.NEGATIVE_MAX
    for index = self.POSITIVE_MAX - 1, self.lastMin, -1
      self.INTEGER_ARRAY[index + self.NEGATIVE_MAX + 1] = index
    for index = self.NEGATIVE_MAX - 1, self.lastNegativeMin, -1
      self.INTEGER_ARRAY[index + 1] = -index
    self.lastMin = self.POSITIVE_MAX
    self.MIN = self.lastMin
    self.lastNegativeMin = self.NEGATIVE_MAX
  return
SmallIntegerSingletonFactory._jinit = (self) ->
  SmallIntegerSingletonFactory._init_fields(self)
  self\initWithRange(23, 0)
  return self
SmallIntegerSingletonFactory.new = (...) ->
  self = setmetatable({}, SmallIntegerSingletonFactory)
  SmallIntegerSingletonFactory._jinit(self, ...)
  return self
SmallIntegerSingletonFactory.getAt = (index) =>
  return self.INTEGER_ARRAY[index + self.NEGATIVE_MAX + 1]
SmallIntegerSingletonFactory.getAtNoThrow = (index) =>
  if index + self.NEGATIVE_MAX > (self.INTEGER_ARRAY.n or (#self.INTEGER_ARRAY)) - 1
    return self.INTEGER_ARRAY[(-1) + self.NEGATIVE_MAX + 1]
  return self.INTEGER_ARRAY[index + self.NEGATIVE_MAX + 1]
SmallIntegerSingletonFactory.createInstance = (index) =>
  integer = self\getAt(index)
  if rawequal(integer, nil)
    integer = index
  return integer
SmallIntegerSingletonFactory.getString = (index) =>
  i = index + self.NEGATIVE_MAX
  if rawequal(self.STRING_ARRAY[i + 1], nil)
    self.STRING_ARRAY[i + 1] = tostring(self.INTEGER_ARRAY[i + 1])
  return self.STRING_ARRAY[i + 1]
SmallIntegerSingletonFactory.instance_f = SmallIntegerSingletonFactory.new()
return SmallIntegerSingletonFactory

