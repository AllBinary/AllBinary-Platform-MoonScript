-- Generated Code Do Not Modify
-- package org.allbinary.animation
PathParser = {}
package.loaded['org.allbinary.animation.PathParser'] = PathParser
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
FixedPoint = java_lazy('org.allbinary.animation.FixedPoint')
PGUtil = java_lazy('org.allbinary.animation.PGUtil')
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
  for i = 0, (#d) - 1
    c = string.sub(d, (i) + 1, (i) + 1)
    if rawequal(c, ' ') or rawequal(c, ',') or rawequal(c, '\t') or rawequal(c, '\n') or rawequal(c, '\r')
      if sb\length() > 0
        tokens\add(tostring(sb))
        sb\setLength(0)
    elseif rawequal(c, 'M') or rawequal(c, 'm') or rawequal(c, 'L') or rawequal(c, 'l') or rawequal(c, 'V') or rawequal(c, 'v') or rawequal(c, 'C') or rawequal(c, 'c') or rawequal(c, 'Z') or rawequal(c, 'z')
      if sb\length() > 0
        tokens\add(tostring(sb))
        sb\setLength(0)
      tokens\add(tostring(c))
    else
      sb\append(c)
  if sb\length() > 0
    tokens\add(tostring(sb))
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
      value = idx
      idx = value + 1
      return value
    tok = tokens[(jm_fn_3)() + 1]
    cmd = string.sub(tok, (0) + 1, (0) + 1)
    if rawequal(cmd, 'M') or rawequal(cmd, 'm')
      jm_fn_4 = ->
        value = idx
        idx = value + 1
        return value
      x = fixedPoint\toFixed(tonumber(tokens[(jm_fn_4)() + 1]))
      jm_fn_5 = ->
        value = idx
        idx = value + 1
        return value
      y = fixedPoint\toFixed(tonumber(tokens[(jm_fn_5)() + 1]))
      if rawequal(cmd, 'm')
        x = x + (curX)
        y = y + (curY)
      curX = x
      curY = y
      startX = x
      startY = y
      outX[count[1] + 1] = curX
      outY[count[1] + 1] = curY
      count[1] = count[1] + 1
    elseif rawequal(cmd, 'L') or rawequal(cmd, 'l')
      jm_fn_6 = ->
        value = idx
        idx = value + 1
        return value
      x = fixedPoint\toFixed(tonumber(tokens[(jm_fn_6)() + 1]))
      jm_fn_7 = ->
        value = idx
        idx = value + 1
        return value
      y = fixedPoint\toFixed(tonumber(tokens[(jm_fn_7)() + 1]))
      if rawequal(cmd, 'l')
        x = x + (curX)
        y = y + (curY)
      curX = x
      curY = y
      outX[count[1] + 1] = curX
      outY[count[1] + 1] = curY
      count[1] = count[1] + 1
    elseif rawequal(cmd, 'V') or rawequal(cmd, 'v')
      jm_fn_8 = ->
        value = idx
        idx = value + 1
        return value
      y = fixedPoint\toFixed(tonumber(tokens[(jm_fn_8)() + 1]))
      if rawequal(cmd, 'v')
        y = y + (curY)
      curY = y
      outX[count[1] + 1] = curX
      outY[count[1] + 1] = curY
      count[1] = count[1] + 1
    elseif rawequal(cmd, 'C') or rawequal(cmd, 'c')
      jm_fn_9 = ->
        value = idx
        idx = value + 1
        return value
      x1 = fixedPoint\toFixed(tonumber(tokens[(jm_fn_9)() + 1]))
      jm_fn_10 = ->
        value = idx
        idx = value + 1
        return value
      y1 = fixedPoint\toFixed(tonumber(tokens[(jm_fn_10)() + 1]))
      jm_fn_11 = ->
        value = idx
        idx = value + 1
        return value
      x2 = fixedPoint\toFixed(tonumber(tokens[(jm_fn_11)() + 1]))
      jm_fn_12 = ->
        value = idx
        idx = value + 1
        return value
      y2 = fixedPoint\toFixed(tonumber(tokens[(jm_fn_12)() + 1]))
      jm_fn_13 = ->
        value = idx
        idx = value + 1
        return value
      x3 = fixedPoint\toFixed(tonumber(tokens[(jm_fn_13)() + 1]))
      jm_fn_14 = ->
        value = idx
        idx = value + 1
        return value
      y3 = fixedPoint\toFixed(tonumber(tokens[(jm_fn_14)() + 1]))
      if rawequal(cmd, 'c')
        x1 = x1 + (curX)
        y1 = y1 + (curY)
        x2 = x2 + (curX)
        y2 = y2 + (curY)
        x3 = x3 + (curX)
        y3 = y3 + (curY)
      PGUtil.getInstance()\flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
      curX = x3
      curY = y3
    elseif rawequal(cmd, 'Z') or rawequal(cmd, 'z')
      curX = startX
      curY = startY
      outX[count[1] + 1] = curX
      outY[count[1] + 1] = curY
      count[1] = count[1] + 1
    while idx < (tokens.n or (#tokens)) and (not (PathParser.isCommand(tokens[idx + 1])))
      if rawequal(cmd, 'M') or rawequal(cmd, 'm') or rawequal(cmd, 'L') or rawequal(cmd, 'l')
        jm_fn_15 = ->
          value = idx
          idx = value + 1
          return value
        x = fixedPoint\toFixed(tonumber(tokens[(jm_fn_15)() + 1]))
        jm_fn_16 = ->
          value = idx
          idx = value + 1
          return value
        y = fixedPoint\toFixed(tonumber(tokens[(jm_fn_16)() + 1]))
        if rawequal(cmd, 'm') or rawequal(cmd, 'l')
          x = x + (curX)
          y = y + (curY)
        curX = x
        curY = y
        outX[count[1] + 1] = curX
        outY[count[1] + 1] = curY
        count[1] = count[1] + 1
      elseif rawequal(cmd, 'V') or rawequal(cmd, 'v')
        jm_fn_17 = ->
          value = idx
          idx = value + 1
          return value
        y = fixedPoint\toFixed(tonumber(tokens[(jm_fn_17)() + 1]))
        if rawequal(cmd, 'v')
          y = y + (curY)
        curY = y
        outX[count[1] + 1] = curX
        outY[count[1] + 1] = curY
        count[1] = count[1] + 1
  return count[1]
PathParser.isCommand = (tok) ->
  c = string.sub(tok, (0) + 1, (0) + 1)
  return ((string.find('MmLlVvCcZz', c, 1, true) or 0) - 1) >= 0
return PathParser

