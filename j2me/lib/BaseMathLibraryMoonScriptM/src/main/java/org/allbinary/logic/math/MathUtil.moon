-- Generated Code Do Not Modify
-- package org.allbinary.logic.math
MathUtil = {}
package.loaded['org.allbinary.logic.math.MathUtil'] = MathUtil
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
MathUtil.__index = MathUtil
MathUtil.className = 'MathUtil'
MathUtil.javaClassName = 'org.allbinary.logic.math.MathUtil'
MathUtil._init_fields = =>
  self.ACCURACY = 100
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
    total = total + 1
  return total
MathUtil.sqrt = (value) =>
  if value <= 1
    return value
  accumulated = ((value) // (1 << (1)))
  result = (((accumulated + (java_idiv(value, accumulated)))) // (1 << (1)))
  while true
    accumulated = result
    result = (((accumulated + (java_idiv(value, accumulated)))) // (1 << (1)))
    if not (accumulated > result)
      break
  return accumulated
MathUtil.sqrtd = (x) =>
  if rawequal(x, 0)
    return 0.0
  if x < 0
    return -1.0
  result = (x + 0.0)
  for index = 0, self.ACCURACY - 1
    result = (result + ((x + 0.0) / result)) / 2.0
  return result
MathUtil.abs = (value) =>
  jm_fn_3 = ->
    if (value < 0)
      return -value
    else
      return value
    return
  return (jm_fn_3)()
MathUtil.abslong = (value) =>
  jm_fn_4 = ->
    if (value < 0)
      return -value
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

