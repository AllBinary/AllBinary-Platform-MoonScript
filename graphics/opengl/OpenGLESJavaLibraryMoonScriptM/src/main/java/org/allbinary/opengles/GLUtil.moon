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
Buffer = java_lazy('java.nio.Buffer')
ByteBuffer = java_lazy('java.nio.ByteBuffer')
ByteOrder = java_lazy('java.nio.ByteOrder')
FloatBuffer = java_lazy('java.nio.FloatBuffer')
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
GLUtil.__index = GLUtil
GLUtil.className = 'GLUtil'
GLUtil.javaClassName = 'org.allbinary.opengles.GLUtil'
GLUtil._init_fields = =>
  self.BYTES_PER_FLOAT = 4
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
  b = ByteBuffer.allocateDirect(3 * self.BYTES_PER_FLOAT)
  b\order(ByteOrder.nativeOrder())
  buffer = b\asFloatBuffer()
  buffer\put(p_a)
  buffer\put(p_b)
  buffer\put(p_c)
  self\position(buffer, 0)
  return buffer
GLUtil.makeFloatBuffer4 = (p_a, p_b, p_c, p_d) =>
  b = ByteBuffer.allocateDirect(4 * self.BYTES_PER_FLOAT)
  b\order(ByteOrder.nativeOrder())
  buffer = b\asFloatBuffer()
  buffer\put(p_a)
  buffer\put(p_b)
  buffer\put(p_c)
  buffer\put(p_d)
  self\position(buffer, 0)
  return buffer
GLUtil.makeFloatBuffer = (byteBuffer) =>
  b = ByteBuffer.allocateDirect(byteBuffer\limit() * self.BYTES_PER_FLOAT)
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

