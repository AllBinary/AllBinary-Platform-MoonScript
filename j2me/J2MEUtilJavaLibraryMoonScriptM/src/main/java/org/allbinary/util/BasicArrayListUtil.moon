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
BasicArrayListUtil.__index = BasicArrayListUtil
BasicArrayListUtil.className = 'BasicArrayListUtil'
BasicArrayListUtil.javaClassName = 'org.allbinary.util.BasicArrayListUtil'
BasicArrayListUtil._init_fields = =>
  self.NULL_ARRAY_OF_ARRAY = java_new_array(nil, 0, 0)
  self.myRandomFactory = MyRandomFactory.getInstance()
  self.immutableInstance = ImmutableBasicArrayList.new('Immutable', 0)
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
  return self.myRandomFactory\getAbsoluteNextInt(list\size())
BasicArrayListUtil.reverse = (list) =>
  lastMinusOneIndex = list\size() - 2
  temp = nil
  size = java_idiv(lastMinusOneIndex, 2)
  secondSwapIndex = 0
  for index = 0, size
    secondSwapIndex = lastMinusOneIndex - index
    temp = list\removeAt(index)
    list\addAt(index, list\removeAt(secondSwapIndex))
    list\addAt(secondSwapIndex + 1, temp)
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
  return tostring(stringBuffer)
BasicArrayListUtil.getImmutableInstance = =>
  return self.immutableInstance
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
  print(tostring(list))
  return
BasicArrayListUtil.instance_f = BasicArrayListUtil.new()
return BasicArrayListUtil

