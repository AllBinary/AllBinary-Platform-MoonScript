-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
-- package org.allbinary.device
NullGL10 = {}
package.loaded['org.allbinary.device.NullGL10'] = NullGL10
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
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
Buffer = java_lazy('java.nio.Buffer')
FloatBuffer = java_lazy('java.nio.FloatBuffer')
IntBuffer = java_lazy('java.nio.IntBuffer')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
NullGL10.__index = NullGL10
NullGL10.className = 'NullGL10'
NullGL10.javaClassName = 'org.allbinary.device.NullGL10'
NullGL10.java_implements = ' GL10 '
NullGL10.java_interfaces = ->
  return {GL10}
NullGL10._jinit = (self) ->
  return self
NullGL10.new = ->
  return NullGL10._jinit(setmetatable({}, NullGL10))
NullGL10.glActiveTexture = (texture) =>
  return
NullGL10.glAlphaFunc = (func, ref) =>
  ref = ref + 0.0
  return
NullGL10.glAlphaFuncx = (func, ref) =>
  return
NullGL10.glBindTexture = (target, texture) =>
  return
NullGL10.glBlendFunc = (sfactor, dfactor) =>
  return
NullGL10.glClear = (mask) =>
  return
NullGL10.glClearColor = (red, green, blue, alpha) =>
  red = red + 0.0
  green = green + 0.0
  blue = blue + 0.0
  alpha = alpha + 0.0
  return
NullGL10.glClearColorx = (red, green, blue, alpha) =>
  return
NullGL10.glClearDepthf = (depth) =>
  depth = depth + 0.0
  return
NullGL10.glClearDepthx = (depth) =>
  return
NullGL10.glClearStencil = (s) =>
  return
NullGL10.glClientActiveTexture = (texture) =>
  return
NullGL10.glColor4f = (red, green, blue, alpha) =>
  red = red + 0.0
  green = green + 0.0
  blue = blue + 0.0
  alpha = alpha + 0.0
  return
NullGL10.glColor4x = (red, green, blue, alpha) =>
  return
NullGL10.glColorMask = (red, green, blue, alpha) =>
  return
NullGL10.glColorPointer = (size, type, stride, pointer) =>
  return
NullGL10.glCompressedTexImage2D = (target, level, internalformat, width, height, border, imageSize, data) =>
  return
NullGL10.glCompressedTexSubImage2D = (target, level, xoffset, yoffset, width, height, format, imageSize, data) =>
  return
NullGL10.glCopyTexImage2D = (target, level, internalformat, x, y, width, height, border) =>
  return
NullGL10.glCopyTexSubImage2D = (target, level, xoffset, yoffset, x, y, width, height) =>
  return
NullGL10.glCullFace = (mode) =>
  return
NullGL10.glDeleteTextures_j3 = (n, textures, offset) =>
  return
NullGL10.glDeleteTextures_j2 = (n, textures) =>
  return
NullGL10.glDeleteTextures = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glDeleteTextures_j3(...)
  if count == 2
    return self\glDeleteTextures_j2(...)
  error('No method glDeleteTextures takes ' .. count .. ' arguments')
  return
NullGL10.glDeleteTextures__jdispatcher = NullGL10.glDeleteTextures
NullGL10.glDepthFunc = (func) =>
  return
NullGL10.glDepthMask = (flag) =>
  return
NullGL10.glDepthRangef = (zNear, zFar) =>
  zNear = zNear + 0.0
  zFar = zFar + 0.0
  return
NullGL10.glDepthRangex = (zNear, zFar) =>
  return
NullGL10.glDisable = (cap) =>
  return
NullGL10.glDisableClientState = (array) =>
  return
NullGL10.glDrawArrays = (mode, first, count) =>
  return
NullGL10.glDrawElements = (mode, count, type, indices) =>
  return
NullGL10.glEnable = (cap) =>
  return
NullGL10.glEnableClientState = (array) =>
  return
NullGL10.glFinish = =>
  return
NullGL10.glFlush = =>
  return
NullGL10.glFogf = (pname, param) =>
  param = param + 0.0
  return
NullGL10.glFogfv_j3 = (pname, params, offset) =>
  return
NullGL10.glFogfv_j2 = (pname, params) =>
  return
NullGL10.glFogfv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glFogfv_j3(...)
  if count == 2
    return self\glFogfv_j2(...)
  error('No method glFogfv takes ' .. count .. ' arguments')
  return
NullGL10.glFogfv__jdispatcher = NullGL10.glFogfv
NullGL10.glFogx = (pname, param) =>
  return
NullGL10.glFogxv_j3 = (pname, params, offset) =>
  return
NullGL10.glFogxv_j2 = (pname, params) =>
  return
NullGL10.glFogxv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glFogxv_j3(...)
  if count == 2
    return self\glFogxv_j2(...)
  error('No method glFogxv takes ' .. count .. ' arguments')
  return
NullGL10.glFogxv__jdispatcher = NullGL10.glFogxv
NullGL10.glFrontFace = (mode) =>
  return
NullGL10.glFrustumf = (left, right, bottom, top, zNear, zFar) =>
  left = left + 0.0
  right = right + 0.0
  bottom = bottom + 0.0
  top = top + 0.0
  zNear = zNear + 0.0
  zFar = zFar + 0.0
  return
NullGL10.glFrustumx = (left, right, bottom, top, zNear, zFar) =>
  return
NullGL10.glGenTextures_j3 = (n, textures, offset) =>
  return
NullGL10.glGenTextures_j2 = (n, textures) =>
  return
NullGL10.glGenTextures = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGenTextures_j3(...)
  if count == 2
    return self\glGenTextures_j2(...)
  error('No method glGenTextures takes ' .. count .. ' arguments')
  return
NullGL10.glGenTextures__jdispatcher = NullGL10.glGenTextures
NullGL10.glGetError = =>
  return 0
NullGL10.glGetIntegerv_j3 = (pname, params, offset) =>
  return
NullGL10.glGetIntegerv_j2 = (pname, params) =>
  return
NullGL10.glGetIntegerv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGetIntegerv_j3(...)
  if count == 2
    return self\glGetIntegerv_j2(...)
  error('No method glGetIntegerv takes ' .. count .. ' arguments')
  return
NullGL10.glGetIntegerv__jdispatcher = NullGL10.glGetIntegerv
NullGL10.glGetString = (name) =>
  return StringUtil.getInstance().EMPTY_STRING
NullGL10.glHint = (target, mode) =>
  return
NullGL10.glLightModelf = (pname, param) =>
  param = param + 0.0
  return
NullGL10.glLightModelfv_j3 = (pname, params, offset) =>
  return
NullGL10.glLightModelfv_j2 = (pname, params) =>
  return
NullGL10.glLightModelfv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glLightModelfv_j3(...)
  if count == 2
    return self\glLightModelfv_j2(...)
  error('No method glLightModelfv takes ' .. count .. ' arguments')
  return
NullGL10.glLightModelfv__jdispatcher = NullGL10.glLightModelfv
NullGL10.glLightModelx = (pname, param) =>
  return
NullGL10.glLightModelxv_j3 = (pname, params, offset) =>
  return
NullGL10.glLightModelxv_j2 = (pname, params) =>
  return
NullGL10.glLightModelxv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glLightModelxv_j3(...)
  if count == 2
    return self\glLightModelxv_j2(...)
  error('No method glLightModelxv takes ' .. count .. ' arguments')
  return
NullGL10.glLightModelxv__jdispatcher = NullGL10.glLightModelxv
NullGL10.glLightf = (light, pname, param) =>
  param = param + 0.0
  return
NullGL10.glLightfv_j4 = (light, pname, params, offset) =>
  return
NullGL10.glLightfv_j3 = (light, pname, params) =>
  return
NullGL10.glLightfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glLightfv_j4(...)
  if count == 3
    return self\glLightfv_j3(...)
  error('No method glLightfv takes ' .. count .. ' arguments')
  return
NullGL10.glLightfv__jdispatcher = NullGL10.glLightfv
NullGL10.glLightx = (light, pname, param) =>
  return
NullGL10.glLightxv_j4 = (light, pname, params, offset) =>
  return
NullGL10.glLightxv_j3 = (light, pname, params) =>
  return
NullGL10.glLightxv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glLightxv_j4(...)
  if count == 3
    return self\glLightxv_j3(...)
  error('No method glLightxv takes ' .. count .. ' arguments')
  return
NullGL10.glLightxv__jdispatcher = NullGL10.glLightxv
NullGL10.glLineWidth = (width) =>
  width = width + 0.0
  return
NullGL10.glLineWidthx = (width) =>
  return
NullGL10.glLoadIdentity = =>
  return
NullGL10.glLoadMatrixf_j2 = (m, offset) =>
  return
NullGL10.glLoadMatrixf_j1 = (m) =>
  return
NullGL10.glLoadMatrixf = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glLoadMatrixf_j2(...)
  if count == 1
    return self\glLoadMatrixf_j1(...)
  error('No method glLoadMatrixf takes ' .. count .. ' arguments')
  return
NullGL10.glLoadMatrixf__jdispatcher = NullGL10.glLoadMatrixf
NullGL10.glLoadMatrixx_j2 = (m, offset) =>
  return
NullGL10.glLoadMatrixx_j1 = (m) =>
  return
NullGL10.glLoadMatrixx = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glLoadMatrixx_j2(...)
  if count == 1
    return self\glLoadMatrixx_j1(...)
  error('No method glLoadMatrixx takes ' .. count .. ' arguments')
  return
NullGL10.glLoadMatrixx__jdispatcher = NullGL10.glLoadMatrixx
NullGL10.glLogicOp = (opcode) =>
  return
NullGL10.glMaterialf = (face, pname, param) =>
  param = param + 0.0
  return
NullGL10.glMaterialfv_j4 = (face, pname, params, offset) =>
  return
NullGL10.glMaterialfv_j3 = (face, pname, params) =>
  return
NullGL10.glMaterialfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glMaterialfv_j4(...)
  if count == 3
    return self\glMaterialfv_j3(...)
  error('No method glMaterialfv takes ' .. count .. ' arguments')
  return
NullGL10.glMaterialfv__jdispatcher = NullGL10.glMaterialfv
NullGL10.glMaterialx = (face, pname, param) =>
  return
NullGL10.glMaterialxv_j4 = (face, pname, params, offset) =>
  return
NullGL10.glMaterialxv_j3 = (face, pname, params) =>
  return
NullGL10.glMaterialxv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glMaterialxv_j4(...)
  if count == 3
    return self\glMaterialxv_j3(...)
  error('No method glMaterialxv takes ' .. count .. ' arguments')
  return
NullGL10.glMaterialxv__jdispatcher = NullGL10.glMaterialxv
NullGL10.glMatrixMode = (mode) =>
  return
NullGL10.glMultMatrixf_j2 = (m, offset) =>
  return
NullGL10.glMultMatrixf_j1 = (m) =>
  return
NullGL10.glMultMatrixf = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glMultMatrixf_j2(...)
  if count == 1
    return self\glMultMatrixf_j1(...)
  error('No method glMultMatrixf takes ' .. count .. ' arguments')
  return
NullGL10.glMultMatrixf__jdispatcher = NullGL10.glMultMatrixf
NullGL10.glMultMatrixx_j2 = (m, offset) =>
  return
NullGL10.glMultMatrixx_j1 = (m) =>
  return
NullGL10.glMultMatrixx = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glMultMatrixx_j2(...)
  if count == 1
    return self\glMultMatrixx_j1(...)
  error('No method glMultMatrixx takes ' .. count .. ' arguments')
  return
NullGL10.glMultMatrixx__jdispatcher = NullGL10.glMultMatrixx
NullGL10.glMultiTexCoord4f = (target, s, t, r, q) =>
  s = s + 0.0
  t = t + 0.0
  r = r + 0.0
  q = q + 0.0
  return
NullGL10.glMultiTexCoord4x = (target, s, t, r, q) =>
  return
NullGL10.glNormal3f = (nx, ny, nz) =>
  nx = nx + 0.0
  ny = ny + 0.0
  nz = nz + 0.0
  return
NullGL10.glNormal3x = (nx, ny, nz) =>
  return
NullGL10.glNormalPointer = (type, stride, pointer) =>
  return
NullGL10.glOrthof = (left, right, bottom, top, zNear, zFar) =>
  left = left + 0.0
  right = right + 0.0
  bottom = bottom + 0.0
  top = top + 0.0
  zNear = zNear + 0.0
  zFar = zFar + 0.0
  return
NullGL10.glOrthox = (left, right, bottom, top, zNear, zFar) =>
  return
NullGL10.glPixelStorei = (pname, param) =>
  return
NullGL10.glPointSize = (size) =>
  size = size + 0.0
  return
NullGL10.glPointSizex = (size) =>
  return
NullGL10.glPolygonOffset = (factor, units) =>
  factor = factor + 0.0
  units = units + 0.0
  return
NullGL10.glPolygonOffsetx = (factor, units) =>
  return
NullGL10.glPopMatrix = =>
  return
NullGL10.glPushMatrix = =>
  return
NullGL10.glReadPixels = (x, y, width, height, format, type, pixels) =>
  return
NullGL10.glRotatef = (angle, x, y, z) =>
  angle = angle + 0.0
  x = x + 0.0
  y = y + 0.0
  z = z + 0.0
  return
NullGL10.glRotatex = (angle, x, y, z) =>
  return
NullGL10.glSampleCoverage = (value, invert) =>
  value = value + 0.0
  return
NullGL10.glSampleCoveragex = (value, invert) =>
  return
NullGL10.glScalef = (x, y, z) =>
  x = x + 0.0
  y = y + 0.0
  z = z + 0.0
  return
NullGL10.glScalex = (x, y, z) =>
  return
NullGL10.glScissor = (x, y, width, height) =>
  return
NullGL10.glShadeModel = (mode) =>
  return
NullGL10.glStencilFunc = (func, ref, mask) =>
  return
NullGL10.glStencilMask = (mask) =>
  return
NullGL10.glStencilOp = (fail, zfail, zpass) =>
  return
NullGL10.glTexCoordPointer = (size, type, stride, pointer) =>
  return
NullGL10.glTexEnvf = (target, pname, param) =>
  param = param + 0.0
  return
NullGL10.glTexEnvfv_j4 = (target, pname, params, offset) =>
  return
NullGL10.glTexEnvfv_j3 = (target, pname, params) =>
  return
NullGL10.glTexEnvfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glTexEnvfv_j4(...)
  if count == 3
    return self\glTexEnvfv_j3(...)
  error('No method glTexEnvfv takes ' .. count .. ' arguments')
  return
NullGL10.glTexEnvfv__jdispatcher = NullGL10.glTexEnvfv
NullGL10.glTexEnvx = (target, pname, param) =>
  return
NullGL10.glTexEnvxv_j4 = (target, pname, params, offset) =>
  return
NullGL10.glTexEnvxv_j3 = (target, pname, params) =>
  return
NullGL10.glTexEnvxv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glTexEnvxv_j4(...)
  if count == 3
    return self\glTexEnvxv_j3(...)
  error('No method glTexEnvxv takes ' .. count .. ' arguments')
  return
NullGL10.glTexEnvxv__jdispatcher = NullGL10.glTexEnvxv
NullGL10.glTexImage2D = (target, level, internalformat, width, height, border, format, type, pixels) =>
  return
NullGL10.glTexParameterf = (target, pname, param) =>
  param = param + 0.0
  return
NullGL10.glTexParameterx = (target, pname, param) =>
  return
NullGL10.glTexSubImage2D = (target, level, xoffset, yoffset, width, height, format, type, pixels) =>
  return
NullGL10.glTranslatef = (x, y, z) =>
  x = x + 0.0
  y = y + 0.0
  z = z + 0.0
  return
NullGL10.glTranslatex = (x, y, z) =>
  return
NullGL10.glVertexPointer = (size, type, stride, pointer) =>
  return
NullGL10.glViewport = (x, y, width, height) =>
  return
NullGL10.NULL_GL10 = NullGL10.new()
return NullGL10

