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
-- package org.allbinary.logic.math.permutations
OrderedIntArrayPermutationUtil = {}
package.loaded['org.allbinary.logic.math.permutations.OrderedIntArrayPermutationUtil'] = OrderedIntArrayPermutationUtil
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
Visitor = java_lazy('org.allbinary.logic.util.visitor.Visitor')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
IntPermutationVisitor = java_lazy('org.allbinary.logic.math.permutations.IntPermutationVisitor')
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
OrderedIntArrayPermutationUtil.__index = OrderedIntArrayPermutationUtil
OrderedIntArrayPermutationUtil.className = 'OrderedIntArrayPermutationUtil'
OrderedIntArrayPermutationUtil.javaClassName = 'org.allbinary.logic.math.permutations.OrderedIntArrayPermutationUtil'
OrderedIntArrayPermutationUtil._init_fields = =>
  self.TOTAL_ITERATIONS_TABLE = 'Total Iterations: '
  self.FINISHED = '\nFINISHED'
  return
OrderedIntArrayPermutationUtil.getInstance = ->
  return OrderedIntArrayPermutationUtil.instance_f
OrderedIntArrayPermutationUtil._jinit = (self) ->
  OrderedIntArrayPermutationUtil._init_fields(self)
  return self
OrderedIntArrayPermutationUtil.new = (...) ->
  self = setmetatable({}, OrderedIntArrayPermutationUtil)
  OrderedIntArrayPermutationUtil._jinit(self, ...)
  return self
OrderedIntArrayPermutationUtil.getNext = (data) =>
  length = (data.n or (#data))
  i = length - 1
  while data[i - 1 + 1] >= data[i + 1]
    i = i - 1
  j = length
  while data[j - 1 + 1] <= data[i - 1 + 1]
    j = j - 1
  self\swap(data, i - 1, j - 1)
  i = i + 1
  j = length
  while i < j
    self\swap(data, i - 1, j - 1)
    i = i + 1
    j = j - 1
  return
OrderedIntArrayPermutationUtil.swap = (data, a, b) =>
  temp = data[a + 1]
  data[a + 1] = data[b + 1]
  data[b + 1] = temp
  return
OrderedIntArrayPermutationUtil.factorial = (dataLength) =>
  temp = 1
  if dataLength > 1
    for i = 1, dataLength
      temp = temp * (i)
  return temp
OrderedIntArrayPermutationUtil.generate = (data, visitor) =>
  iterations = self\factorial((data.n or (#data)))
  io.write(tostring(self.TOTAL_ITERATIONS_TABLE))
  print(iterations)
  for count = 0, iterations - 1 - 1
    self\getNext(data)
    visitor\visit(self)
  print(self.FINISHED)
  return
OrderedIntArrayPermutationUtil.main = (args) ->
  TOTAL = 3
  data = java_typed_array('I', java_new_array(0, TOTAL))
  for i = 0, TOTAL - 1
    data[i + 1] = i
  permutationVisitor = IntPermutationVisitor.new(data)
  ORIGINAL_DATA_LABEL = 'Original Data: '
  io.write(tostring(ORIGINAL_DATA_LABEL))
  permutationVisitor\print(data, StringMaker.new())
  OrderedIntArrayPermutationUtil.getInstance()\generate(data, permutationVisitor)
  return
OrderedIntArrayPermutationUtil.instance_f = OrderedIntArrayPermutationUtil.new()
return OrderedIntArrayPermutationUtil

