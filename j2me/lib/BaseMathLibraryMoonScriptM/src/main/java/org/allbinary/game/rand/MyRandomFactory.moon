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
-- package org.allbinary.game.rand
MyRandomFactory = {}
package.loaded['org.allbinary.game.rand.MyRandomFactory'] = MyRandomFactory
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
Random = java_lazy('java.util.Random')
JsType = java_lazy('jsinterop.annotations.JsType')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
MyRandomFactory.__index = MyRandomFactory
MyRandomFactory.className = 'MyRandomFactory'
MyRandomFactory.javaClassName = 'org.allbinary.game.rand.MyRandomFactory'
MyRandomFactory._init_fields = =>
  self.mathUtil = MathUtil.getInstance()
  if self.rand == nil
    self.rand = nil
  return
MyRandomFactory.getInstance = ->
  return MyRandomFactory.instance_f
MyRandomFactory._jinit = (self) ->
  MyRandomFactory._init_fields(self)
  self.rand = Random.new(require('java.lang.System').currentTimeMillis())
  return self
MyRandomFactory.new = (...) ->
  self = setmetatable({}, MyRandomFactory)
  MyRandomFactory._jinit(self, ...)
  return self
MyRandomFactory.setSeed = (seed) =>
  self.rand = Random.new(seed)
  return
MyRandomFactory.getNextInt = (range) =>
  div = (require('java.lang.Integer').MAX_VALUE / range) + 1
  return java_int((self.rand\nextInt() / div))
MyRandomFactory.getAbsoluteNextInt = (range) =>
  return self.mathUtil\abs(self\getNextInt(range))
MyRandomFactory.getAbsoluteNextIntAllowZero = (range) =>
  if rawequal(range, 0)
    return 0
  else
    return self.mathUtil\abs(self\getNextInt(range))
  return
MyRandomFactory.shuffle = (intArray) =>
  self\shuffleTotal(intArray, (intArray.n or (#intArray)) * 7)
  return
MyRandomFactory.shuffleTotal = (intArray, shuffleTotal) =>
  size = (intArray.n or (#intArray))
  randomIndex = 0
  randomIndex2 = 0
  value = 0
  for index = 0, shuffleTotal - 1
    randomIndex = self\getAbsoluteNextIntAllowZero(size)
    randomIndex2 = self\getAbsoluteNextIntAllowZero(size)
    value = intArray[randomIndex + 1]
    intArray[randomIndex + 1] = intArray[randomIndex2 + 1]
    intArray[randomIndex2 + 1] = value
  return
MyRandomFactory.shuffle2 = (intArray, intArray2) =>
  self\shuffle2Total(intArray, intArray2, (intArray.n or (#intArray)) * 7)
  return
MyRandomFactory.shuffle2Total = (intArray, intArray2, shuffleTotal) =>
  size = (intArray.n or (#intArray))
  randomIndex = 0
  randomIndex2 = 0
  value = 0
  value2 = 0
  for index = 0, shuffleTotal - 1
    randomIndex = self\getAbsoluteNextIntAllowZero(size)
    randomIndex2 = self\getAbsoluteNextIntAllowZero(size)
    value = intArray[randomIndex + 1]
    value2 = intArray2[randomIndex + 1]
    intArray[randomIndex + 1] = intArray[randomIndex2 + 1]
    intArray[randomIndex2 + 1] = value
    intArray2[randomIndex + 1] = intArray2[randomIndex2 + 1]
    intArray2[randomIndex2 + 1] = value2
  return
MyRandomFactory.main = (args) ->
  randomFactory = MyRandomFactory.getInstance()
  stringBuilder = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  size2 = 100
  for index = 0, size2 - 1
    stringBuilder\appendint(java_int(randomFactory\getAbsoluteNextInt(3)))\append(commonSeps.COMMA)
  print(tostring(stringBuilder))
  stringBuilder\delete(0, stringBuilder\length())
  intArray = java_typed_array('I', java_new_array(0, 52))
  intArray2 = java_typed_array('I', java_new_array(0, 52))
  size = (intArray.n or (#intArray))
  for index = 0, size - 1
    intArray[index + 1] = index
    intArray2[index + 1] = index
  randomFactory\shuffle2(intArray, intArray2)
  for index = 0, size - 1
    stringBuilder\appendint(intArray[index + 1])\append(commonSeps.COMMA)
  print(tostring(stringBuilder))
  stringBuilder\delete(0, stringBuilder\length())
  for index = 0, size - 1
    stringBuilder\appendint(intArray2[index + 1])\append(commonSeps.COMMA)
  print(tostring(stringBuilder))
  found = false
  for index = 0, size - 1
    found = false
    for index2 = 0, size - 1
      if rawequal(intArray[index2 + 1], index)
        found = true
    if not (found)
      error(require('java.lang.RuntimeException').new(), 0)
  return
MyRandomFactory.instance_f = MyRandomFactory.new()
return MyRandomFactory

