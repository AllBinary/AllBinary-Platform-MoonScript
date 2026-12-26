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
-- package org.allbinary.util
BasicArrayListUtil = {}
package.loaded['org.allbinary.util.BasicArrayListUtil'] = BasicArrayListUtil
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
JsType = java_lazy('jsinterop.annotations.JsType')
MyRandomFactory = java_lazy('org.allbinary.game.rand.MyRandomFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ImmutableBasicArrayList = java_lazy('org.allbinary.util.ImmutableBasicArrayList')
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
BasicArrayListUtil.__index = BasicArrayListUtil
BasicArrayListUtil.className = 'BasicArrayListUtil'
BasicArrayListUtil.javaClassName = 'org.allbinary.util.BasicArrayListUtil'
BasicArrayListUtil._init_fields = =>
  self.NULL_ARRAY_OF_ARRAY = java_new_array(nil, 0, 0)
  self.myRandomFactory_pBasicArrayListUtil = MyRandomFactory.getInstance()
  self.immutableInstance_pBasicArrayListUtil = ImmutableBasicArrayList.new('Immutable', 0)
  return
BasicArrayListUtil._jinit = (self) ->
  BasicArrayListUtil._init_fields(self)
  return self
BasicArrayListUtil.new = ->
  return BasicArrayListUtil._jinit(setmetatable({}, BasicArrayListUtil))
BasicArrayListUtil.getInstance = ->
  return BasicArrayListUtil.instance_f
BasicArrayListUtil.getRandom = (list) =>
  i_random = self\getRandomIndex(list)
  return list.objectArray[i_random + 1]
BasicArrayListUtil.getRandomIndex = (list) =>
  return self.myRandomFactory_pBasicArrayListUtil\getAbsoluteNextInt(list\size())
BasicArrayListUtil.reverse = (list) =>
  lastMinusOneIndex = list\size() - 2
  temp = nil
  size = java_idiv(lastMinusOneIndex, 2)
  secondSwapIndex = 0
  for index = 0, size
    secondSwapIndex = lastMinusOneIndex - index
    temp = list\removeAt(index)
    list\addAt(index, list\removeAt(secondSwapIndex))
    list\addAt((((secondSwapIndex + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), temp)
  return
BasicArrayListUtil.log = (list) =>
  S_LABEL = ' s: '
  size = list\size()
  stringBuffer = StringMaker.new()
  stringBuffer\append(CommonLabels.getInstance().TOTAL_LABEL)
  stringBuffer\appendint(size)
  for index = size - 1, 0, -1
    usedList = list.objectArray[index + 1]
    stringBuffer\append(S_LABEL)
    stringBuffer\appendint(usedList\size())
  return require('allbinary_java').to_string(stringBuffer)
BasicArrayListUtil.getImmutableInstance = =>
  return self.immutableInstance_pBasicArrayListUtil
BasicArrayListUtil.main = (args) ->
  commonPhoneStrings = CommonPhoneStrings.getInstance()
  list = BasicArrayListD.new()
  list\add(commonPhoneStrings.ONE)
  list\add(commonPhoneStrings.TWO)
  list\add(commonPhoneStrings.THREE)
  list\add(commonPhoneStrings.FOUR)
  list\add(commonPhoneStrings.FIVE)
  list\add(commonPhoneStrings.SIX)
  list\add(commonPhoneStrings.SEVEN)
  list\add(commonPhoneStrings.EIGHT)
  list\add(commonPhoneStrings.NINE)
  BasicArrayListUtil.getInstance()\reverse(list)
  print(require('allbinary_java').to_string(list))
  return
BasicArrayListUtil.instance_f = BasicArrayListUtil.new()
return BasicArrayListUtil

