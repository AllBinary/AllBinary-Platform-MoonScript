-- Generated Code Do Not Modify
-- package org.allbinary.logic.math
MathUtil = {}
package.loaded['org.allbinary.logic.math.MathUtil'] = MathUtil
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
MathUtil.__index = MathUtil
MathUtil.className = 'MathUtil'
MathUtil.javaClassName = 'org.allbinary.logic.math.MathUtil'
MathUtil._init_fields = =>
  self.ACCURACY_pMathUtil = 100
  return
MathUtil._jinit = (self) ->
  MathUtil._init_fields(self)
  return self
MathUtil.new = ->
  return MathUtil._jinit(setmetatable({}, MathUtil))
MathUtil.getInstance = ->
  return MathUtil.instance_f
MathUtil.getTotalDigits = (digits) =>
  total = 0
  while digits > 0
    digits = java_idiv(digits, 10)
    total = (((total + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return total
MathUtil.sqrt = (value) =>
  if value <= 1
    return value
  accumulated = ((value) // (1 << ((1) & 31)))
  result = ((((((accumulated + (java_idiv(value, accumulated))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) // (1 << ((1) & 31)))
  while true
    accumulated = result
    result = ((((((accumulated + (java_idiv(value, accumulated))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) // (1 << ((1) & 31)))
    if not (accumulated > result)
      break
  return accumulated
MathUtil.sqrtd = (x) =>
  if rawequal(x, 0)
    return 0.0
  if x < 0
    return -(1.0)
  result = (x + 0.0)
  for index = 0, self.ACCURACY_pMathUtil - 1
    result = (result + ((x + 0.0) / result)) / 2.0
  return result
MathUtil.abs = (value) =>
  jm_fn_3 = ->
    if (value < 0)
      return (((-(value)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    else
      return value
    return
  return (jm_fn_3)()
MathUtil.abslong = (value) =>
  jm_fn_4 = ->
    if (value < 0)
      return -(value)
    else
      return value
    return
  return (jm_fn_4)()
MathUtil.min = (value, value2) =>
  jm_fn_5 = ->
    if (value <= value2)
      return value
    else
      return value2
    return
  return (jm_fn_5)()
MathUtil.max = (value, value2) =>
  jm_fn_6 = ->
    if (value >= value2)
      return value
    else
      return value2
    return
  return (jm_fn_6)()
MathUtil.instance_f = MathUtil.new()
return MathUtil

