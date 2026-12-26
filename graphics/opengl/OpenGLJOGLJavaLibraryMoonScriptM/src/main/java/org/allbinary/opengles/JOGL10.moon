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
JOGL10 = {}
package.loaded['org.allbinary.opengles.JOGL10'] = JOGL10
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
GLU = java_lazy('com.jogamp.opengl.glu.GLU')
GL = java_lazy('com.jogamp.opengl.GL')
GL2 = java_lazy('com.jogamp.opengl.GL2')
Buffer = java_lazy('java.nio.Buffer')
FloatBuffer = java_lazy('java.nio.FloatBuffer')
IntBuffer = java_lazy('java.nio.IntBuffer')
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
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
JOGL10.__index = JOGL10
JOGL10.className = 'JOGL10'
JOGL10.javaClassName = 'org.allbinary.opengles.JOGL10'
JOGL10.java_implements = ' GL10 '
JOGL10.java_interfaces = ->
  return {GL10}
JOGL10._init_fields = =>
  self.RED = 'red: '
  self.GREEN = ' green: '
  self.BLUE = ' blue: '
  self.ALPHA = ' alpha: '
  self.PNAME = 'pname: '
  self._PNAME = ' pname: '
  self.PARAM = ' param: '
  self.PARAMS = ' params: '
  self.LIGHT = 'light: '
  self.FACE = 'face: '
  self.TARGET = 'target: '
  if self.gl10_pJOGL10 == nil
    self.gl10_pJOGL10 = nil
  if self.glu == nil
    self.glu = nil
  if self.GL_LINE == nil
    self.GL_LINE = 0
  if self.GL_QUAD_STRIP == nil
    self.GL_QUAD_STRIP = 0
  return
JOGL10._jinit = (self, gl, gl2) ->
  JOGL10._init_fields(self)
  self.gl10_pJOGL10 = gl2
  self.glu = GLU.createGLU(self.gl10_pJOGL10)
  self.GL_LINE = GL2.GL_LINE
  self.GL_QUAD_STRIP = GL2.GL_QUAD_STRIP
  return self
JOGL10.new = (...) ->
  self = setmetatable({}, JOGL10)
  JOGL10._jinit(self, ...)
  return self
JOGL10.getJOGLGL = =>
  return self.gl10_pJOGL10
JOGL10.glActiveTexture = (texture) =>
  self.gl10_pJOGL10\glActiveTexture(texture)
  return
JOGL10.glAlphaFunc = (func, ref) =>
  ref = ref + 0.0
  self.gl10_pJOGL10\glAlphaFunc(func, ref)
  return
JOGL10.glBindTexture = (target, texture) =>
  self.gl10_pJOGL10\glBindTexture(target, texture)
  return
JOGL10.glBlendFunc = (sfactor, dfactor) =>
  self.gl10_pJOGL10\glBlendFunc(sfactor, dfactor)
  return
JOGL10.glClear = (mask) =>
  self.gl10_pJOGL10\glClear(mask)
  return
JOGL10.glClearColor = (red, green, blue, alpha) =>
  red = red + 0.0
  green = green + 0.0
  blue = blue + 0.0
  alpha = alpha + 0.0
  self.gl10_pJOGL10\glClearColor(red, green, blue, alpha)
  return
JOGL10.glClearDepthf = (depth) =>
  depth = depth + 0.0
  self.gl10_pJOGL10\glClearDepthf(depth)
  return
JOGL10.glClearStencil = (s) =>
  self.gl10_pJOGL10\glClearStencil(s)
  return
JOGL10.glClientActiveTexture = (texture) =>
  self.gl10_pJOGL10\glClientActiveTexture(texture)
  return
JOGL10.glColor4f = (red, green, blue, alpha) =>
  red = red + 0.0
  green = green + 0.0
  blue = blue + 0.0
  alpha = alpha + 0.0
  self.gl10_pJOGL10\glColor4f(red, green, blue, alpha)
  return
JOGL10.glColorMask = (red, green, blue, alpha) =>
  self.gl10_pJOGL10\glColorMask(red, green, blue, alpha)
  return
JOGL10.glColorPointer = (size, type, stride, pointer) =>
  self.gl10_pJOGL10\glColorPointer(size, type, stride, pointer)
  return
JOGL10.glCompressedTexImage2D = (target, level, internalformat, width, height, border, imageSize, data) =>
  self.gl10_pJOGL10\glCompressedTexImage2D(target, level, internalformat, width, height, border, imageSize, data)
  return
JOGL10.glCompressedTexSubImage2D = (target, level, xoffset, yoffset, width, height, format, imageSize, data) =>
  self.gl10_pJOGL10\glCompressedTexSubImage2D(target, level, xoffset, yoffset, width, height, format, imageSize, data)
  return
JOGL10.glCopyTexImage2D = (target, level, internalformat, x, y, width, height, border) =>
  self.gl10_pJOGL10\glCopyTexImage2D(target, level, internalformat, x, y, width, height, border)
  return
JOGL10.glCopyTexSubImage2D = (target, level, xoffset, yoffset, x, y, width, height) =>
  self.gl10_pJOGL10\glCopyTexSubImage2D(target, level, xoffset, yoffset, x, y, width, height)
  return
JOGL10.glCullFace = (mode) =>
  self.gl10_pJOGL10\glCullFace(mode)
  return
JOGL10.glDeleteTextures_j3 = (n, textures, offset) =>
  self.gl10_pJOGL10\glDeleteTextures(n, textures, offset)
  return
JOGL10.glDeleteTextures_j2 = (n, textures) =>
  self.gl10_pJOGL10\glDeleteTextures(n, textures)
  return
JOGL10.glDeleteTextures = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glDeleteTextures_j3(...)
  if count == 2
    return self\glDeleteTextures_j2(...)
  error('No method glDeleteTextures takes ' .. count .. ' arguments')
  return
JOGL10.glDeleteTextures__jdispatcher = JOGL10.glDeleteTextures
JOGL10.glDepthFunc = (func) =>
  self.gl10_pJOGL10\glDepthFunc(func)
  return
JOGL10.glDepthMask = (flag) =>
  self.gl10_pJOGL10\glDepthMask(flag)
  return
JOGL10.glDepthRangef = (zNear, zFar) =>
  zNear = zNear + 0.0
  zFar = zFar + 0.0
  self.gl10_pJOGL10\glDepthRangef(zNear, zFar)
  return
JOGL10.glDisable = (cap) =>
  self.gl10_pJOGL10\glDisable(cap)
  return
JOGL10.glDisableClientState = (array) =>
  self.gl10_pJOGL10\glDisableClientState(array)
  return
JOGL10.glDrawArrays = (mode, first, count) =>
  self.gl10_pJOGL10\glDrawArrays(mode, first, count)
  return
JOGL10.glDrawElements = (mode, count, type, indices) =>
  self.gl10_pJOGL10\glDrawElements(mode, count, type, indices)
  return
JOGL10.glEnable = (cap) =>
  self.gl10_pJOGL10\glEnable(cap)
  return
JOGL10.glEnableClientState = (array) =>
  self.gl10_pJOGL10\glEnableClientState(array)
  return
JOGL10.glFinish = =>
  self.gl10_pJOGL10\glFinish()
  return
JOGL10.glFlush = =>
  self.gl10_pJOGL10\glFlush()
  return
JOGL10.glFogf = (pname, param) =>
  param = param + 0.0
  self.gl10_pJOGL10\glFogf(pname, param)
  return
JOGL10.glFogfv_j3 = (pname, params, offset) =>
  self.gl10_pJOGL10\glFogfv(pname, params, offset)
  return
JOGL10.glFogfv_j2 = (pname, params) =>
  self.gl10_pJOGL10\glFogfv(pname, params)
  return
JOGL10.glFogfv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glFogfv_j3(...)
  if count == 2
    return self\glFogfv_j2(...)
  error('No method glFogfv takes ' .. count .. ' arguments')
  return
JOGL10.glFogfv__jdispatcher = JOGL10.glFogfv
JOGL10.glFrontFace = (mode) =>
  self.gl10_pJOGL10\glFrontFace(mode)
  return
JOGL10.glFrustumf = (left, right, bottom, top, zNear, zFar) =>
  left = left + 0.0
  right = right + 0.0
  bottom = bottom + 0.0
  top = top + 0.0
  zNear = zNear + 0.0
  zFar = zFar + 0.0
  self.gl10_pJOGL10\glFrustumf(left, right, bottom, top, zNear, zFar)
  return
JOGL10.glGenTextures_j3 = (n, textures, offset) =>
  self.gl10_pJOGL10\glGenTextures(n, textures, offset)
  return
JOGL10.glGenTextures_j2 = (n, textures) =>
  self.gl10_pJOGL10\glGenTextures(n, textures)
  return
JOGL10.glGenTextures = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGenTextures_j3(...)
  if count == 2
    return self\glGenTextures_j2(...)
  error('No method glGenTextures takes ' .. count .. ' arguments')
  return
JOGL10.glGenTextures__jdispatcher = JOGL10.glGenTextures
JOGL10.glGetError = =>
  return self.gl10_pJOGL10\glGetError()
JOGL10.glGetIntegerv_j3 = (pname, params, offset) =>
  self.gl10_pJOGL10\glGetIntegerv(pname, params, offset)
  return
JOGL10.glGetIntegerv_j2 = (pname, params) =>
  self.gl10_pJOGL10\glGetIntegerv(pname, params)
  return
JOGL10.glGetIntegerv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGetIntegerv_j3(...)
  if count == 2
    return self\glGetIntegerv_j2(...)
  error('No method glGetIntegerv takes ' .. count .. ' arguments')
  return
JOGL10.glGetIntegerv__jdispatcher = JOGL10.glGetIntegerv
JOGL10.glGetString = (name) =>
  return self.gl10_pJOGL10\glGetString(name)
JOGL10.glHint = (target, mode) =>
  self.gl10_pJOGL10\glHint(target, mode)
  return
JOGL10.glLightModelf = (pname, param) =>
  param = param + 0.0
  self.gl10_pJOGL10\glLightModelf(pname, param)
  return
JOGL10.glLightModelfv_j3 = (pname, params, offset) =>
  self.gl10_pJOGL10\glLightModelfv(pname, params, offset)
  return
JOGL10.glLightModelfv_j2 = (pname, params) =>
  self.gl10_pJOGL10\glLightModelfv(pname, params)
  return
JOGL10.glLightModelfv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glLightModelfv_j3(...)
  if count == 2
    return self\glLightModelfv_j2(...)
  error('No method glLightModelfv takes ' .. count .. ' arguments')
  return
JOGL10.glLightModelfv__jdispatcher = JOGL10.glLightModelfv
JOGL10.glLightf = (light, pname, param) =>
  param = param + 0.0
  self.gl10_pJOGL10\glLightf(light, pname, param)
  return
JOGL10.glLightfv_j4 = (light, pname, params, offset) =>
  self.gl10_pJOGL10\glLightfv(light, pname, params, offset)
  return
JOGL10.glLightfv_j3 = (light, pname, params) =>
  self.gl10_pJOGL10\glLightfv(light, pname, params)
  return
JOGL10.glLightfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glLightfv_j4(...)
  if count == 3
    return self\glLightfv_j3(...)
  error('No method glLightfv takes ' .. count .. ' arguments')
  return
JOGL10.glLightfv__jdispatcher = JOGL10.glLightfv
JOGL10.glLineWidth = (width) =>
  width = width + 0.0
  self.gl10_pJOGL10\glLineWidth(width)
  return
JOGL10.glLoadIdentity = =>
  self.gl10_pJOGL10\glLoadIdentity()
  return
JOGL10.glLoadMatrixf_j2 = (m, offset) =>
  self.gl10_pJOGL10\glLoadMatrixf(m, offset)
  return
JOGL10.glLoadMatrixf_j1 = (m) =>
  self.gl10_pJOGL10\glLoadMatrixf(m)
  return
JOGL10.glLoadMatrixf = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glLoadMatrixf_j2(...)
  if count == 1
    return self\glLoadMatrixf_j1(...)
  error('No method glLoadMatrixf takes ' .. count .. ' arguments')
  return
JOGL10.glLoadMatrixf__jdispatcher = JOGL10.glLoadMatrixf
JOGL10.glLogicOp = (opcode) =>
  self.gl10_pJOGL10\glLogicOp(opcode)
  return
JOGL10.glMaterialf = (face, pname, param) =>
  param = param + 0.0
  self.gl10_pJOGL10\glMaterialf(face, pname, param)
  return
JOGL10.glMaterialfv_j4 = (face, pname, params, offset) =>
  self.gl10_pJOGL10\glMaterialfv(face, pname, params, offset)
  return
JOGL10.glMaterialfv_j3 = (face, pname, params) =>
  self.gl10_pJOGL10\glMaterialfv(face, pname, params)
  return
JOGL10.glMaterialfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glMaterialfv_j4(...)
  if count == 3
    return self\glMaterialfv_j3(...)
  error('No method glMaterialfv takes ' .. count .. ' arguments')
  return
JOGL10.glMaterialfv__jdispatcher = JOGL10.glMaterialfv
JOGL10.glMatrixMode = (mode) =>
  self.gl10_pJOGL10\glMatrixMode(mode)
  return
JOGL10.glMultMatrixf_j2 = (m, offset) =>
  self.gl10_pJOGL10\glMultMatrixf(m, offset)
  return
JOGL10.glMultMatrixf_j1 = (m) =>
  self.gl10_pJOGL10\glMultMatrixf(m)
  return
JOGL10.glMultMatrixf = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glMultMatrixf_j2(...)
  if count == 1
    return self\glMultMatrixf_j1(...)
  error('No method glMultMatrixf takes ' .. count .. ' arguments')
  return
JOGL10.glMultMatrixf__jdispatcher = JOGL10.glMultMatrixf
JOGL10.glMultiTexCoord4f = (target, s, t, r, q) =>
  s = s + 0.0
  t = t + 0.0
  r = r + 0.0
  q = q + 0.0
  self.gl10_pJOGL10\glMultiTexCoord4f(target, s, t, r, q)
  return
JOGL10.glNormal3f = (nx, ny, nz) =>
  nx = nx + 0.0
  ny = ny + 0.0
  nz = nz + 0.0
  self.gl10_pJOGL10\glNormal3f(nx, ny, nz)
  return
JOGL10.glNormalPointer = (type, stride, pointer) =>
  self.gl10_pJOGL10\glNormalPointer(type, stride, pointer)
  return
JOGL10.glOrthof = (left, right, bottom, top, zNear, zFar) =>
  left = left + 0.0
  right = right + 0.0
  bottom = bottom + 0.0
  top = top + 0.0
  zNear = zNear + 0.0
  zFar = zFar + 0.0
  self.gl10_pJOGL10\glOrthof(left, right, bottom, top, zNear, zFar)
  return
JOGL10.glPixelStorei = (pname, param) =>
  self.gl10_pJOGL10\glPixelStorei(pname, param)
  return
JOGL10.glPointSize = (size) =>
  size = size + 0.0
  self.gl10_pJOGL10\glPointSize(size)
  return
JOGL10.glPolygonOffset = (factor, units) =>
  factor = factor + 0.0
  units = units + 0.0
  self.gl10_pJOGL10\glPolygonOffset(factor, units)
  return
JOGL10.glPopMatrix = =>
  self.gl10_pJOGL10\glPopMatrix()
  return
JOGL10.glPushMatrix = =>
  self.gl10_pJOGL10\glPushMatrix()
  return
JOGL10.glReadPixels = (x, y, width, height, format, type, pixels) =>
  self.gl10_pJOGL10\glReadPixels(x, y, width, height, format, type, pixels)
  return
JOGL10.glRotatef = (angle, x, y, z) =>
  angle = angle + 0.0
  x = x + 0.0
  y = y + 0.0
  z = z + 0.0
  self.gl10_pJOGL10\glRotatef(angle, x, y, z)
  return
JOGL10.glRotatex = (angle, x, y, z) =>
  self.gl10_pJOGL10\glRotatef(angle, x, y, z)
  return
JOGL10.glSampleCoverage = (value, invert) =>
  value = value + 0.0
  self.gl10_pJOGL10\glSampleCoverage(value, invert)
  return
JOGL10.glScalef = (x, y, z) =>
  x = x + 0.0
  y = y + 0.0
  z = z + 0.0
  self.gl10_pJOGL10\glScalef(x, y, z)
  return
JOGL10.glScalex = (x, y, z) =>
  self.gl10_pJOGL10\glScalef(x, y, z)
  return
JOGL10.glScissor = (x, y, width, height) =>
  self.gl10_pJOGL10\glScissor(x, y, width, height)
  return
JOGL10.glShadeModel = (mode) =>
  self.gl10_pJOGL10\glShadeModel(mode)
  return
JOGL10.glStencilFunc = (func, ref, mask) =>
  self.gl10_pJOGL10\glStencilFunc(func, ref, mask)
  return
JOGL10.glStencilMask = (mask) =>
  self.gl10_pJOGL10\glStencilMask(mask)
  return
JOGL10.glStencilOp = (fail, zfail, zpass) =>
  self.gl10_pJOGL10\glStencilOp(fail, zfail, zpass)
  return
JOGL10.glTexCoordPointer = (size, type, stride, pointer) =>
  self.gl10_pJOGL10\glTexCoordPointer(size, type, stride, pointer)
  return
JOGL10.glTexEnvf = (target, pname, param) =>
  param = param + 0.0
  self.gl10_pJOGL10\glTexEnvf(target, pname, param)
  return
JOGL10.glTexEnvfv_j4 = (target, pname, params, offset) =>
  self.gl10_pJOGL10\glTexEnvfv(target, pname, params, offset)
  return
JOGL10.glTexEnvfv_j3 = (target, pname, params) =>
  self.gl10_pJOGL10\glTexEnvfv(target, pname, params)
  return
JOGL10.glTexEnvfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glTexEnvfv_j4(...)
  if count == 3
    return self\glTexEnvfv_j3(...)
  error('No method glTexEnvfv takes ' .. count .. ' arguments')
  return
JOGL10.glTexEnvfv__jdispatcher = JOGL10.glTexEnvfv
JOGL10.glTexImage2D = (target, level, internalformat, width, height, border, format, type, pixels) =>
  self.gl10_pJOGL10\glTexImage2D(target, level, internalformat, width, height, border, format, type, pixels)
  return
JOGL10.glTexParameterf = (target, pname, param) =>
  param = param + 0.0
  self.gl10_pJOGL10\glTexParameterf(target, pname, param)
  return
JOGL10.glTexParameteri = (target, pname, param) =>
  self.gl10_pJOGL10\glTexParameteri(target, pname, param)
  return
JOGL10.glTexSubImage2D = (target, level, xoffset, yoffset, width, height, format, type, pixels) =>
  self.gl10_pJOGL10\glTexSubImage2D(target, level, xoffset, yoffset, width, height, format, type, pixels)
  return
JOGL10.glTranslatef = (x, y, z) =>
  x = x + 0.0
  y = y + 0.0
  z = z + 0.0
  self.gl10_pJOGL10\glTranslatef(x, y, z)
  return
JOGL10.glVertexPointer = (size, type, stride, pointer) =>
  self.gl10_pJOGL10\glVertexPointer(size, type, stride, pointer)
  return
JOGL10.glViewport = (x, y, width, height) =>
  self.gl10_pJOGL10\glViewport(x, y, width, height)
  return
JOGL10.glBegin = (i) =>
  self.gl10_pJOGL10\glBegin(i)
  return
JOGL10.glEnd = =>
  self.gl10_pJOGL10\glEnd()
  return
JOGL10.glVertex3f = (f, f2, f3) =>
  f = f + 0.0
  f2 = f2 + 0.0
  f3 = f3 + 0.0
  self.gl10_pJOGL10\glVertex3f(f, f2, f3)
  return
JOGL10.glPolygonMode = (i, i1) =>
  self.gl10_pJOGL10\glPolygonMode(i, i1)
  return
return JOGL10

