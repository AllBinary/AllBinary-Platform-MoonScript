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
OrderedObjectArrayPermutationUtil = {}
package.loaded['org.allbinary.logic.math.permutations.OrderedObjectArrayPermutationUtil'] = OrderedObjectArrayPermutationUtil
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
Arrays = java_lazy('java.util.Arrays')
TsUtil = java_lazy('org.allbinary.TsUtil')
Visitor = java_lazy('org.allbinary.logic.util.visitor.Visitor')
ComparableObject = java_lazy('org.allbinary.logic.math.permutations.ComparableObject')
ObjectPermutationVisitor = java_lazy('org.allbinary.logic.math.permutations.ObjectPermutationVisitor')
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
OrderedObjectArrayPermutationUtil.__index = OrderedObjectArrayPermutationUtil
OrderedObjectArrayPermutationUtil.className = 'OrderedObjectArrayPermutationUtil'
OrderedObjectArrayPermutationUtil.javaClassName = 'org.allbinary.logic.math.permutations.OrderedObjectArrayPermutationUtil'
OrderedObjectArrayPermutationUtil._init_fields = =>
  self.TOTAL_ITERATIONS_TABLE_pOrderedObjectArrayPermutationUtil = 'Total Iterations: '
  self.FINISHED_pOrderedObjectArrayPermutationUtil = '\nFINISHED'
  return
OrderedObjectArrayPermutationUtil.getInstance = ->
  return OrderedObjectArrayPermutationUtil.instance_f
OrderedObjectArrayPermutationUtil._jinit = (self) ->
  OrderedObjectArrayPermutationUtil._init_fields(self)
  return self
OrderedObjectArrayPermutationUtil.new = (...) ->
  self = setmetatable({}, OrderedObjectArrayPermutationUtil)
  OrderedObjectArrayPermutationUtil._jinit(self, ...)
  return self
OrderedObjectArrayPermutationUtil.getNext = (data) =>
  length = (data.n or (#data))
  i = length - 1
  tsUtil = TsUtil.getInstance()
  while tsUtil\hashCode(data[i - 1 + 1]) >= tsUtil\hashCode(data[i + 1])
    i = (((i - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  j = length
  while tsUtil\hashCode(data[j - 1 + 1]) <= tsUtil\hashCode(data[i - 1 + 1])
    j = (((j - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self\swap(data, (((i - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((j - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  j = length
  while i < j
    self\swap(data, (((i - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((j - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    j = (((j - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
OrderedObjectArrayPermutationUtil.swap = (data, a, b) =>
  temp = data[a + 1]
  data[a + 1] = data[b + 1]
  data[b + 1] = temp
  return
OrderedObjectArrayPermutationUtil.factorial = (dataLength) =>
  temp = 1
  if dataLength > 1
    for i = 1, dataLength
      temp = temp * (i)
  return temp
OrderedObjectArrayPermutationUtil.generate = (data, visitor) =>
  iterations = self\factorial((data.n or (#data)))
  io.write(tostring(self.TOTAL_ITERATIONS_TABLE_pOrderedObjectArrayPermutationUtil))
  print(iterations)
  for count = 0, iterations - 1 - 1
    self\getNext(data)
    visitor\visit(self)
  print(self.FINISHED_pOrderedObjectArrayPermutationUtil)
  return
OrderedObjectArrayPermutationUtil.main = (args) ->
  TOTAL = 7
  data = java_new_array(nil, TOTAL)
  for i = 0, TOTAL - 1
    data[i + 1] = ComparableObject.new()
  Arrays.sort(data)
  permutationVisitor = ObjectPermutationVisitor.new(data)
  ORIGINAL_DATA_LABEL = 'Original Data: '
  io.write(tostring(ORIGINAL_DATA_LABEL))
  permutationVisitor\visit(data)
  OrderedObjectArrayPermutationUtil.getInstance()\generate(data, permutationVisitor)
  return
OrderedObjectArrayPermutationUtil.instance_f = OrderedObjectArrayPermutationUtil.new()
return OrderedObjectArrayPermutationUtil

