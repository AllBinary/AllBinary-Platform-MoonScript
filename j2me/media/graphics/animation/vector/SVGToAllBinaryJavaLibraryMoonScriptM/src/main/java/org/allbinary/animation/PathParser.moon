-- Generated Code Do Not Modify
-- package org.allbinary.animation
PathParser = {}
package.loaded['org.allbinary.animation.PathParser'] = PathParser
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
FixedPoint = java_lazy('org.allbinary.animation.FixedPoint')
PGUtil = java_lazy('org.allbinary.animation.PGUtil')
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
PathParser.__index = PathParser
PathParser.className = 'PathParser'
PathParser.javaClassName = 'org.allbinary.animation.PathParser'
PathParser._jinit = (self) ->
  return self
PathParser.new = ->
  return PathParser._jinit(setmetatable({}, PathParser))
PathParser.tokenize = (d) ->
  tokens = BasicArrayListD.new()
  sb = require('java.lang.StringBuffer').new()
  do
    i = 0
    while i < (#d)
      c = string.sub(d, (i) + 1, (i) + 1)
      if rawequal(c, ' ') or rawequal(c, ',') or rawequal(c, '\t') or rawequal(c, '\n') or rawequal(c, '\r')
        if sb\length() > 0
          tokens\add(require('allbinary_java').to_string(sb))
          sb\setLength(0)
      elseif rawequal(c, 'M') or rawequal(c, 'm') or rawequal(c, 'L') or rawequal(c, 'l') or rawequal(c, 'V') or rawequal(c, 'v') or rawequal(c, 'C') or rawequal(c, 'c') or rawequal(c, 'Z') or rawequal(c, 'z')
        if sb\length() > 0
          tokens\add(require('allbinary_java').to_string(sb))
          sb\setLength(0)
        tokens\add(require('allbinary_java').to_string(c))
      else
        sb\append(c)
      i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if sb\length() > 0
    tokens\add(require('allbinary_java').to_string(sb))
  res = java_new_array(nil, tokens\size())
  tokens\toArrayType(res)
  return res
PathParser.parsePath = (d, outX, outY, maxPoints) ->
  tokens = PathParser.tokenize(d)
  count = {jt: 'I', 0}
  fixedPoint = FixedPoint.getInstance()
  curX = 0
  curY = 0
  startX = 0
  startY = 0
  idx = 0
  while idx < (tokens.n or (#tokens))
    jm_fn_3 = ->
      java_v = idx
      idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return java_v
    tok = tokens[(jm_fn_3)() + 1]
    cmd = string.sub(tok, (0) + 1, (0) + 1)
    if rawequal(cmd, 'M') or rawequal(cmd, 'm')
      jm_fn_4 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      x = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_4)() + 1]))
      jm_fn_5 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      y = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_5)() + 1]))
      if rawequal(cmd, 'm')
        x = (((x + (curX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        y = (((y + (curY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      curX = x
      curY = y
      startX = x
      startY = y
      outX[count[1] + 1] = curX
      outY[count[1] + 1] = curY
      count[1] = (((count[1] + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    elseif rawequal(cmd, 'L') or rawequal(cmd, 'l')
      jm_fn_6 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      x = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_6)() + 1]))
      jm_fn_7 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      y = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_7)() + 1]))
      if rawequal(cmd, 'l')
        x = (((x + (curX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        y = (((y + (curY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      curX = x
      curY = y
      outX[count[1] + 1] = curX
      outY[count[1] + 1] = curY
      count[1] = (((count[1] + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    elseif rawequal(cmd, 'V') or rawequal(cmd, 'v')
      jm_fn_8 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      y = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_8)() + 1]))
      if rawequal(cmd, 'v')
        y = (((y + (curY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      curY = y
      outX[count[1] + 1] = curX
      outY[count[1] + 1] = curY
      count[1] = (((count[1] + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    elseif rawequal(cmd, 'C') or rawequal(cmd, 'c')
      jm_fn_9 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      x1 = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_9)() + 1]))
      jm_fn_10 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      y1 = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_10)() + 1]))
      jm_fn_11 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      x2 = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_11)() + 1]))
      jm_fn_12 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      y2 = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_12)() + 1]))
      jm_fn_13 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      x3 = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_13)() + 1]))
      jm_fn_14 = ->
        java_v = idx
        idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      y3 = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_14)() + 1]))
      if rawequal(cmd, 'c')
        x1 = (((x1 + (curX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        y1 = (((y1 + (curY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        x2 = (((x2 + (curX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        y2 = (((y2 + (curY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        x3 = (((x3 + (curX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        y3 = (((y3 + (curY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      PGUtil.getInstance()\flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
      curX = x3
      curY = y3
    elseif rawequal(cmd, 'Z') or rawequal(cmd, 'z')
      curX = startX
      curY = startY
      outX[count[1] + 1] = curX
      outY[count[1] + 1] = curY
      count[1] = (((count[1] + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    while idx < (tokens.n or (#tokens)) and (not (PathParser.isCommand(tokens[idx + 1])))
      if rawequal(cmd, 'M') or rawequal(cmd, 'm') or rawequal(cmd, 'L') or rawequal(cmd, 'l')
        jm_fn_15 = ->
          java_v = idx
          idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          return java_v
        x = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_15)() + 1]))
        jm_fn_16 = ->
          java_v = idx
          idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          return java_v
        y = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_16)() + 1]))
        if rawequal(cmd, 'm') or rawequal(cmd, 'l')
          x = (((x + (curX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          y = (((y + (curY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        curX = x
        curY = y
        outX[count[1] + 1] = curX
        outY[count[1] + 1] = curY
        count[1] = (((count[1] + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      elseif rawequal(cmd, 'V') or rawequal(cmd, 'v')
        jm_fn_17 = ->
          java_v = idx
          idx = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          return java_v
        y = fixedPoint\toFixed(require('java.lang.Double').parseDouble(tokens[(jm_fn_17)() + 1]))
        if rawequal(cmd, 'v')
          y = (((y + (curY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        curY = y
        outX[count[1] + 1] = curX
        outY[count[1] + 1] = curY
        count[1] = (((count[1] + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return count[1]
PathParser.isCommand = (tok) ->
  c = string.sub(tok, (0) + 1, (0) + 1)
  return ((string.find(('MmLlVvCcZz'), c, 1, true) or 0) - 1) >= 0
return PathParser

