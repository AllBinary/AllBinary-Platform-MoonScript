-- Generated Code Do Not Modify
-- package org.allbinary.util
ArrayUtil = {}
package.loaded['org.allbinary.util.ArrayUtil'] = ArrayUtil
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
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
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
ArrayUtil.__index = ArrayUtil
ArrayUtil.className = 'ArrayUtil'
ArrayUtil.javaClassName = 'org.allbinary.util.ArrayUtil'
ArrayUtil._init_fields = =>
  self.mathUtil_pArrayUtil = MathUtil.getInstance()
  return
ArrayUtil._jinit = (self) ->
  ArrayUtil._init_fields(self)
  return self
ArrayUtil.new = ->
  return ArrayUtil._jinit(setmetatable({}, ArrayUtil))
ArrayUtil.getInstance = ->
  return ArrayUtil.instance_f
ArrayUtil.copyOf = (original, newLength) =>
  return self\copyOfType(original, newLength, require('allbinary_java').get_class(original))
ArrayUtil.copyOfType = (original, newLength, newType) =>
  copy = java_new_array(nil, newLength)
  table.move(original, (0) + 1, (0) + (self.mathUtil_pArrayUtil\min((original.n or (#original)), newLength)), (0) + 1, copy)
  return copy
ArrayUtil.copyOfbyte = (original, newLength) =>
  copy = java_typed_array('B', java_new_array(0, newLength))
  table.move(original, (0) + 1, (0) + (self.mathUtil_pArrayUtil\min((original.n or (#original)), newLength)), (0) + 1, copy)
  return copy
ArrayUtil.copyOfshort = (original, newLength) =>
  copy = java_typed_array('S', java_new_array(0, newLength))
  table.move(original, (0) + 1, (0) + (self.mathUtil_pArrayUtil\min((original.n or (#original)), newLength)), (0) + 1, copy)
  return copy
ArrayUtil.copyOfint = (original, newLength) =>
  copy = java_typed_array('I', java_new_array(0, newLength))
  table.move(original, (0) + 1, (0) + (self.mathUtil_pArrayUtil\min((original.n or (#original)), newLength)), (0) + 1, copy)
  return copy
ArrayUtil.copyOflong = (original, newLength) =>
  copy = java_typed_array('J', java_new_array(0, newLength))
  table.move(original, (0) + 1, (0) + (self.mathUtil_pArrayUtil\min((original.n or (#original)), newLength)), (0) + 1, copy)
  return copy
ArrayUtil.copyOfchar = (original, newLength) =>
  copy = java_new_array('\0', newLength)
  table.move(original, (0) + 1, (0) + (self.mathUtil_pArrayUtil\min((original.n or (#original)), newLength)), (0) + 1, copy)
  return copy
ArrayUtil.copyOffloat = (original, newLength) =>
  copy = java_typed_array('F', java_new_array(0.0, newLength))
  table.move(original, (0) + 1, (0) + (self.mathUtil_pArrayUtil\min((original.n or (#original)), newLength)), (0) + 1, copy)
  return copy
ArrayUtil.copyOfdouble = (original, newLength) =>
  copy = java_typed_array('D', java_new_array(0.0, newLength))
  table.move(original, (0) + 1, (0) + (self.mathUtil_pArrayUtil\min((original.n or (#original)), newLength)), (0) + 1, copy)
  return copy
ArrayUtil.copyOfboolean = (original, newLength) =>
  copy = java_new_array(false, newLength)
  table.move(original, (0) + 1, (0) + (self.mathUtil_pArrayUtil\min((original.n or (#original)), newLength)), (0) + 1, copy)
  return copy
ArrayUtil.reverse = (intArray) =>
  length = (intArray.n or (#intArray)) - 1
  temp = 0
  size = java_idiv(length, 2)
  for index = 0, size
    temp = intArray[index + 1]
    intArray[index + 1] = intArray[length - index + 1]
    intArray[length - index + 1] = temp
  return
ArrayUtil.flip = (intArray, width, height) =>
  length = (((height - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  temp = 0
  index = 0
  rowIndex = 0
  for y = 0, java_idiv(length, 2)
    for x = 0, width - 1
      rowIndex = (((((length - y) * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      index = (((x + (y * width)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      temp = intArray[index + 1]
      intArray[index + 1] = intArray[rowIndex + x + 1]
      intArray[rowIndex + x + 1] = temp
  return
ArrayUtil.toStringFromTwoDimensionaArray = (twoDimensionalIntArray) =>
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  endIndex = (twoDimensionalIntArray.n or (#twoDimensionalIntArray))
  endIndex2 = (twoDimensionalIntArray[1].n or (#twoDimensionalIntArray[1]))
  for index = 0, endIndex - 1
    stringBuffer\append(commonSeps.BRACE_OPEN)
    for index2 = 0, endIndex2 - 1
      stringBuffer\appendint(twoDimensionalIntArray[index + 1][index2 + 1])
      stringBuffer\append(commonSeps.COMMA_SEP)
    stringBuffer\append(commonSeps.BRACE_CLOSE)
    stringBuffer\append(commonSeps.NEW_LINE)
  return require('allbinary_java').to_string(stringBuffer)
ArrayUtil.toStringFromObjectArray = (objectArray) =>
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  for index = 0, (objectArray.n or (#objectArray)) - 1
    stringBuffer\append(StringUtil.getInstance()\toString(objectArray[index + 1]))
    stringBuffer\append(commonSeps.COMMA_SEP)
  return require('allbinary_java').to_string(stringBuffer)
ArrayUtil.toStringFromByteArray = (byteArray) =>
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  for index = 0, (byteArray.n or (#byteArray)) - 1
    stringBuffer\appendbyte(byteArray[index + 1])
    stringBuffer\append(commonSeps.COMMA_SEP)
  return require('allbinary_java').to_string(stringBuffer)
ArrayUtil.instance_f = ArrayUtil.new()
return ArrayUtil

