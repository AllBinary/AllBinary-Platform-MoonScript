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
-- package org.allbinary.opengles
GLUtil = {}
package.loaded['org.allbinary.opengles.GLUtil'] = GLUtil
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
Buffer = java_lazy('java.nio.Buffer')
ByteBuffer = java_lazy('java.nio.ByteBuffer')
ByteOrder = java_lazy('java.nio.ByteOrder')
FloatBuffer = java_lazy('java.nio.FloatBuffer')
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
GLUtil.__index = GLUtil
GLUtil.className = 'GLUtil'
GLUtil.javaClassName = 'org.allbinary.opengles.GLUtil'
GLUtil._init_fields = =>
  self.BYTES_PER_FLOAT_pGLUtil = 4
  self.NULL_FLOAT_BUFFER = ByteBuffer.allocateDirect(0)\asFloatBuffer()
  return
GLUtil._jinit = (self) ->
  GLUtil._init_fields(self)
  return self
GLUtil.new = ->
  return GLUtil._jinit(setmetatable({}, GLUtil))
GLUtil.getInstance = ->
  return GLUtil.instance_f
GLUtil.makeFloatBuffer3 = (p_a, p_b, p_c) =>
  p_a = p_a + 0.0
  p_b = p_b + 0.0
  p_c = p_c + 0.0
  b = ByteBuffer.allocateDirect((((3 * self.BYTES_PER_FLOAT_pGLUtil) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  b\order(ByteOrder.nativeOrder())
  buffer = b\asFloatBuffer()
  buffer\put(p_a)
  buffer\put(p_b)
  buffer\put(p_c)
  self\position(buffer, 0)
  return buffer
GLUtil.makeFloatBuffer4 = (p_a, p_b, p_c, p_d) =>
  p_a = p_a + 0.0
  p_b = p_b + 0.0
  p_c = p_c + 0.0
  p_d = p_d + 0.0
  b = ByteBuffer.allocateDirect((((4 * self.BYTES_PER_FLOAT_pGLUtil) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  b\order(ByteOrder.nativeOrder())
  buffer = b\asFloatBuffer()
  buffer\put(p_a)
  buffer\put(p_b)
  buffer\put(p_c)
  buffer\put(p_d)
  self\position(buffer, 0)
  return buffer
GLUtil.makeFloatBuffer = (byteBuffer) =>
  b = ByteBuffer.allocateDirect(byteBuffer\limit() * self.BYTES_PER_FLOAT_pGLUtil)
  b\order(ByteOrder.nativeOrder())
  buffer = b\asFloatBuffer()
  unsigned = 0
  v = 0.0
  while byteBuffer\hasRemaining()
    unsigned = (java_int(byteBuffer\get())) & 0xFF
    v = ((unsigned + 0.0)) / 255.0
    buffer\put(v)
  self\position(buffer, 0)
  return buffer
GLUtil.position = (buffer, newPosition) =>
  return buffer\position(newPosition)
GLUtil.rotateUVs = (uvs, angleDegrees, pivotU, pivotV) =>
  angleDegrees = angleDegrees + 0.0
  pivotU = pivotU + 0.0
  pivotV = pivotV + 0.0
  angleRad = math.rad(angleDegrees)
  cosA = math.cos(angleRad)
  sinA = math.sin(angleRad)
  for i = 0, (uvs.n or (#uvs)) - 1, 2
    u = uvs[i + 1]
    v = uvs[i + 1 + 1]
    du = u - pivotU
    dv = v - pivotV
    ru = (du * cosA - dv * sinA) + pivotU
    rv = (du * sinA + dv * cosA) + pivotV
    uvs[i + 1] = ru
    uvs[i + 1 + 1] = rv
  return
GLUtil.instance_f = GLUtil.new()
return GLUtil

