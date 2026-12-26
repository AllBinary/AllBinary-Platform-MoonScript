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
-- package org.allbinary.graphics
Line = {}
package.loaded['org.allbinary.graphics.Line'] = Line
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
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
Line.__index = Line
Line.className = 'Line'
Line.javaClassName = 'org.allbinary.graphics.Line'
Line._init_fields = =>
  if self.p1_pLine == nil
    self.p1_pLine = nil
  if self.p2_pLine == nil
    self.p2_pLine = nil
  if self.deltaX_pLine == nil
    self.deltaX_pLine = 0.0
  if self.deltaY_pLine == nil
    self.deltaY_pLine = 0.0
  return
Line._jinit = (self, p1, p2) ->
  Line._init_fields(self)
  self.p1_pLine = PointFactory.getInstance().ZERO_ZERO
  self.p2_pLine = self.p1_pLine
  self\setP1(p1)
  self\setP2(p2)
  return self
Line.new = (...) ->
  self = setmetatable({}, Line)
  Line._jinit(self, ...)
  return self
Line.getGradient = =>
  return self\getDeltaY() / self\getDeltaX()
Line.update = =>
  self.deltaX_pLine = (self\getP1()\getX() + 0.0) - (self\getP2()\getX() + 0.0)
  self.deltaY_pLine = (self\getP1()\getY() + 0.0) - (self\getP2()\getY() + 0.0)
  return
Line.getDeltaX = =>
  return self.deltaX_pLine
Line.getDeltaY = =>
  return self.deltaY_pLine
Line.getP1 = =>
  return self.p1_pLine
Line.getP2 = =>
  return self.p2_pLine
Line.setP1 = (p1) =>
  self.p1_pLine = p1
  self\update()
  return
Line.setP2 = (p2) =>
  self.p2_pLine = p2
  self\update()
  return
return Line

