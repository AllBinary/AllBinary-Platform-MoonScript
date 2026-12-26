-- Generated Code Do Not Modify
-- package org.platform.opengl
OpenGLGLU = {}
package.loaded['org.platform.opengl.OpenGLGLU'] = OpenGLGLU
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
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
OpenGLGLU.__index = OpenGLGLU
OpenGLGLU.className = 'OpenGLGLU'
OpenGLGLU.javaClassName = 'org.platform.opengl.OpenGLGLU'
OpenGLGLU._jinit = (self) ->
  return self
OpenGLGLU.new = ->
  return OpenGLGLU._jinit(setmetatable({}, OpenGLGLU))
OpenGLGLU.getInstance = ->
  return OpenGLGLU.instance_f
OpenGLGLU.gluLookAt = (gl, eyeX, eyeY, eyeZ, centerX, centerY, centerZ, upX, upY, upZ) =>
  eyeX = eyeX + 0.0
  eyeY = eyeY + 0.0
  eyeZ = eyeZ + 0.0
  centerX = centerX + 0.0
  centerY = centerY + 0.0
  centerZ = centerZ + 0.0
  upX = upX + 0.0
  upY = upY + 0.0
  upZ = upZ + 0.0
  error(require('java.lang.RuntimeException').new(), 0)
  return
OpenGLGLU.gluProject = (gl, objX, objY, objZ, model, modelOffset, project, projectOffset, view, viewOffset, win, winOffset) =>
  objX = objX + 0.0
  objY = objY + 0.0
  objZ = objZ + 0.0
  error(require('java.lang.RuntimeException').new(), 0)
  return
OpenGLGLU.gluUnProject = (gl, winX, winY, winZ, model, modelOffset, project, projectOffset, view, viewOffset, obj, objOffset) =>
  winX = winX + 0.0
  winY = winY + 0.0
  winZ = winZ + 0.0
  error(require('java.lang.RuntimeException').new(), 0)
  return
OpenGLGLU.glFrustumf = (gl, lt, rt, btm, top, zNear, zFar) =>
  lt = lt + 0.0
  rt = rt + 0.0
  btm = btm + 0.0
  top = top + 0.0
  zNear = zNear + 0.0
  zFar = zFar + 0.0
  error(require('java.lang.RuntimeException').new(), 0)
  return
OpenGLGLU.instance_f = OpenGLGLU.new()
return OpenGLGLU

