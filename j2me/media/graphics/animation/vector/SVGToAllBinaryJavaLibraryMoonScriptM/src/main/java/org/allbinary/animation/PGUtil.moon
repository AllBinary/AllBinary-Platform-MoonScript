-- Generated Code Do Not Modify
-- package org.allbinary.animation
PGUtil = {}
package.loaded['org.allbinary.animation.PGUtil'] = PGUtil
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
FixedPoint = java_lazy('org.allbinary.animation.FixedPoint')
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
PGUtil.__index = PGUtil
PGUtil.className = 'PGUtil'
PGUtil.javaClassName = 'org.allbinary.animation.PGUtil'
PGUtil._jinit = (self) ->
  return self
PGUtil.new = ->
  return PGUtil._jinit(setmetatable({}, PGUtil))
PGUtil.getInstance = ->
  return PGUtil.instance_f
PGUtil.flattenCubicBezier = (x0, y0, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints) =>
  fixedPoint = FixedPoint.getInstance()
  steps = 10
  for i = 1, steps
    t = fixedPoint\div(fixedPoint\toFixed((i + 0.0)), fixedPoint\toFixed(steps))
    mt = fixedPoint.ONE - t
    mt3 = fixedPoint\mul(fixedPoint\mul(mt, mt), mt)
    mt2t3 = 3 * fixedPoint\mul(fixedPoint\mul(mt, mt), t)
    mtt23 = 3 * fixedPoint\mul(fixedPoint\mul(mt, t), t)
    t3 = fixedPoint\mul(fixedPoint\mul(t, t), t)
    x = fixedPoint\mul(mt3, x0) + fixedPoint\mul(mt2t3, x1) + fixedPoint\mul(mtt23, x2) + fixedPoint\mul(t3, x3)
    y = fixedPoint\mul(mt3, y0) + fixedPoint\mul(mt2t3, y1) + fixedPoint\mul(mtt23, y2) + fixedPoint\mul(t3, y3)
    if count[1] < maxPoints
      outX[count[1] + 1] = x
      outY[count[1] + 1] = y
      count[1] = count[1] + 1
  return
PGUtil.instance_f = PGUtil.new()
return PGUtil

