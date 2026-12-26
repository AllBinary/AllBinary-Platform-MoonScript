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
JOGL11 = {}
package.loaded['org.allbinary.opengles.JOGL11'] = JOGL11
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
GL = java_lazy('com.jogamp.opengl.GL')
GL2 = java_lazy('com.jogamp.opengl.GL2')
Buffer = java_lazy('java.nio.Buffer')
FloatBuffer = java_lazy('java.nio.FloatBuffer')
IntBuffer = java_lazy('java.nio.IntBuffer')
GL11 = java_lazy('javax.microedition.khronos.opengles.GL11')
JOGL10 = require('org.allbinary.opengles.JOGL10')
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
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
JOGL11.__index = JOGL11
JOGL11.className = 'JOGL11'
JOGL11.javaClassName = 'org.allbinary.opengles.JOGL11'
setmetatable(JOGL11, {__index: JOGL10})
JOGL11.java_implements = ' GL11 '
JOGL11.java_interfaces = ->
  return {GL11}
JOGL11._init_fields = =>
  if self.gl11_pJOGL11 == nil
    self.gl11_pJOGL11 = nil
  return
JOGL11._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return JOGL11._new1(self, ...)
  elseif count == 2
    return JOGL11._new2(self, ...)
  error('No constructor of JOGL11 takes ' .. count .. ' arguments')
  return
JOGL11.new = (...) ->
  self = setmetatable({}, JOGL11)
  JOGL11._jinit(self, ...)
  return self
JOGL11._new1 = (self, gl) ->
  JOGL11._jinit(self, gl, gl)
  return self
JOGL11._new2 = (self, gl, gl2) ->
  java_super_init(JOGL10, self, gl, gl2)
  JOGL11._init_fields(self)
  self.gl11_pJOGL11 = self\getJOGLGL()
  return self
JOGL11.glBindBuffer = (target, buffer) =>
  self.gl11_pJOGL11\glBindBuffer(target, buffer)
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(JOGL11, 'glBindBuffer', 2, jm_fn_3, 'INT:,INT:')
JOGL11.glBufferData = (target, size, data, usage) =>
  self.gl11_pJOGL11\glBufferData(target, size, data, usage)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'Buffer')) and type(java_a4) == 'number'
  java_overload(JOGL11, 'glBufferData', 4, jm_fn_4, 'INT:,INT:,ClassOrInterfaceType:Buffer,INT:')
JOGL11.glBufferSubData = (target, offset, size, data) =>
  self.gl11_pJOGL11\glBufferSubData(target, offset, size, data)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number' and (java_a4 == nil or java_is(java_a4, 'Buffer'))
  java_overload(JOGL11, 'glBufferSubData', 4, jm_fn_5, 'INT:,INT:,INT:,ClassOrInterfaceType:Buffer')
JOGL11.glClipPlanef_j3 = (plane, equation, offset) =>
  self.gl11_pJOGL11\glClipPlanef(plane, equation, offset)
  return
JOGL11.glClipPlanef_j2 = (plane, equation) =>
  self.gl11_pJOGL11\glClipPlanef(plane, equation)
  return
JOGL11.glClipPlanef = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glClipPlanef_j3(...)
  if count == 2
    return self\glClipPlanef_j2(...)
  parent = getmetatable(JOGL11).__index
  if parent.glClipPlanef
    return parent.glClipPlanef(self, ...)
  error('No method glClipPlanef takes ' .. count .. ' arguments')
  return
JOGL11.glClipPlanef__jdispatcher = JOGL11.glClipPlanef
JOGL11.glColor4ub = (red, green, blue, alpha) =>
  self.gl11_pJOGL11\glColor4ub(red, green, blue, alpha)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(JOGL11, 'glColor4ub', 4, jm_fn_6, 'BYTE:,BYTE:,BYTE:,BYTE:')
JOGL11.glColorPointer = (size, type, stride, offset) =>
  self.gl11_pJOGL11\glColorPointer(size, type, stride, offset)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(JOGL11, 'glColorPointer', 4, jm_fn_7, 'INT:,INT:,INT:,INT:')
JOGL11.glDeleteBuffers_j3 = (n, buffers, offset) =>
  self.gl11_pJOGL11\glDeleteBuffers(n, buffers, offset)
  return
JOGL11.glDeleteBuffers_j2 = (n, buffers) =>
  self.gl11_pJOGL11\glDeleteBuffers(n, buffers)
  return
JOGL11.glDeleteBuffers = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glDeleteBuffers_j3(...)
  if count == 2
    return self\glDeleteBuffers_j2(...)
  parent = getmetatable(JOGL11).__index
  if parent.glDeleteBuffers
    return parent.glDeleteBuffers(self, ...)
  error('No method glDeleteBuffers takes ' .. count .. ' arguments')
  return
JOGL11.glDeleteBuffers__jdispatcher = JOGL11.glDeleteBuffers
JOGL11.glDrawElements = (mode, count, type, offset) =>
  self.gl11_pJOGL11\glDrawElements(mode, count, type, offset)
  return
do
  jm_fn_8 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(JOGL11, 'glDrawElements', 4, jm_fn_8, 'INT:,INT:,INT:,INT:')
JOGL11.glGenBuffers_j3 = (n, buffers, offset) =>
  self.gl11_pJOGL11\glGenBuffers(n, buffers, offset)
  return
JOGL11.glGenBuffers_j2 = (n, buffers) =>
  self.gl11_pJOGL11\glGenBuffers(n, buffers)
  return
JOGL11.glGenBuffers = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGenBuffers_j3(...)
  if count == 2
    return self\glGenBuffers_j2(...)
  parent = getmetatable(JOGL11).__index
  if parent.glGenBuffers
    return parent.glGenBuffers(self, ...)
  error('No method glGenBuffers takes ' .. count .. ' arguments')
  return
JOGL11.glGenBuffers__jdispatcher = JOGL11.glGenBuffers
JOGL11.glGetBufferParameteriv_j4 = (target, pname, params, offset) =>
  self.gl11_pJOGL11\glGetBufferParameteriv(target, pname, params, offset)
  return
JOGL11.glGetBufferParameteriv_j3 = (target, pname, params) =>
  self.gl11_pJOGL11\glGetBufferParameteriv(target, pname, params)
  return
JOGL11.glGetBufferParameteriv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetBufferParameteriv_j4(...)
  if count == 3
    return self\glGetBufferParameteriv_j3(...)
  parent = getmetatable(JOGL11).__index
  if parent.glGetBufferParameteriv
    return parent.glGetBufferParameteriv(self, ...)
  error('No method glGetBufferParameteriv takes ' .. count .. ' arguments')
  return
JOGL11.glGetBufferParameteriv__jdispatcher = JOGL11.glGetBufferParameteriv
JOGL11.glGetClipPlanef_j3 = (pname, eqn, offset) =>
  self.gl11_pJOGL11\glGetClipPlanef(pname, eqn, offset)
  return
JOGL11.glGetClipPlanef_j2 = (pname, eqn) =>
  self.gl11_pJOGL11\glGetClipPlanef(pname, eqn)
  return
JOGL11.glGetClipPlanef = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGetClipPlanef_j3(...)
  if count == 2
    return self\glGetClipPlanef_j2(...)
  parent = getmetatable(JOGL11).__index
  if parent.glGetClipPlanef
    return parent.glGetClipPlanef(self, ...)
  error('No method glGetClipPlanef takes ' .. count .. ' arguments')
  return
JOGL11.glGetClipPlanef__jdispatcher = JOGL11.glGetClipPlanef
JOGL11.glGetFloatv_j3 = (pname, params, offset) =>
  self.gl11_pJOGL11\glGetFloatv(pname, params, offset)
  return
JOGL11.glGetFloatv_j2 = (pname, params) =>
  self.gl11_pJOGL11\glGetFloatv(pname, params)
  return
JOGL11.glGetFloatv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGetFloatv_j3(...)
  if count == 2
    return self\glGetFloatv_j2(...)
  parent = getmetatable(JOGL11).__index
  if parent.glGetFloatv
    return parent.glGetFloatv(self, ...)
  error('No method glGetFloatv takes ' .. count .. ' arguments')
  return
JOGL11.glGetFloatv__jdispatcher = JOGL11.glGetFloatv
JOGL11.glGetLightfv_j4 = (light, pname, params, offset) =>
  self.gl11_pJOGL11\glGetLightfv(light, pname, params, offset)
  return
JOGL11.glGetLightfv_j3 = (light, pname, params) =>
  self.gl11_pJOGL11\glGetLightfv(light, pname, params)
  return
JOGL11.glGetLightfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetLightfv_j4(...)
  if count == 3
    return self\glGetLightfv_j3(...)
  parent = getmetatable(JOGL11).__index
  if parent.glGetLightfv
    return parent.glGetLightfv(self, ...)
  error('No method glGetLightfv takes ' .. count .. ' arguments')
  return
JOGL11.glGetLightfv__jdispatcher = JOGL11.glGetLightfv
JOGL11.glGetMaterialfv_j4 = (face, pname, params, offset) =>
  self.gl11_pJOGL11\glGetMaterialfv(face, pname, params, offset)
  return
JOGL11.glGetMaterialfv_j3 = (face, pname, params) =>
  self.gl11_pJOGL11\glGetMaterialfv(face, pname, params)
  return
JOGL11.glGetMaterialfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetMaterialfv_j4(...)
  if count == 3
    return self\glGetMaterialfv_j3(...)
  parent = getmetatable(JOGL11).__index
  if parent.glGetMaterialfv
    return parent.glGetMaterialfv(self, ...)
  error('No method glGetMaterialfv takes ' .. count .. ' arguments')
  return
JOGL11.glGetMaterialfv__jdispatcher = JOGL11.glGetMaterialfv
JOGL11.glGetTexEnviv_j4 = (env, pname, params, offset) =>
  self.gl11_pJOGL11\glGetTexEnviv(env, pname, params, offset)
  return
JOGL11.glGetTexEnviv_j3 = (env, pname, params) =>
  self.gl11_pJOGL11\glGetTexEnviv(env, pname, params)
  return
JOGL11.glGetTexEnviv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetTexEnviv_j4(...)
  if count == 3
    return self\glGetTexEnviv_j3(...)
  parent = getmetatable(JOGL11).__index
  if parent.glGetTexEnviv
    return parent.glGetTexEnviv(self, ...)
  error('No method glGetTexEnviv takes ' .. count .. ' arguments')
  return
JOGL11.glGetTexEnviv__jdispatcher = JOGL11.glGetTexEnviv
JOGL11.glGetTexParameterfv_j4 = (target, pname, params, offset) =>
  self.gl11_pJOGL11\glGetTexParameterfv(target, pname, params, offset)
  return
JOGL11.glGetTexParameterfv_j3 = (target, pname, params) =>
  self.gl11_pJOGL11\glGetTexParameterfv(target, pname, params)
  return
JOGL11.glGetTexParameterfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetTexParameterfv_j4(...)
  if count == 3
    return self\glGetTexParameterfv_j3(...)
  parent = getmetatable(JOGL11).__index
  if parent.glGetTexParameterfv
    return parent.glGetTexParameterfv(self, ...)
  error('No method glGetTexParameterfv takes ' .. count .. ' arguments')
  return
JOGL11.glGetTexParameterfv__jdispatcher = JOGL11.glGetTexParameterfv
JOGL11.glGetTexParameteriv_j4 = (target, pname, params, offset) =>
  self.gl11_pJOGL11\glGetTexParameteriv(target, pname, params, offset)
  return
JOGL11.glGetTexParameteriv_j3 = (target, pname, params) =>
  self.gl11_pJOGL11\glGetTexParameteriv(target, pname, params)
  return
JOGL11.glGetTexParameteriv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetTexParameteriv_j4(...)
  if count == 3
    return self\glGetTexParameteriv_j3(...)
  parent = getmetatable(JOGL11).__index
  if parent.glGetTexParameteriv
    return parent.glGetTexParameteriv(self, ...)
  error('No method glGetTexParameteriv takes ' .. count .. ' arguments')
  return
JOGL11.glGetTexParameteriv__jdispatcher = JOGL11.glGetTexParameteriv
JOGL11.glIsBuffer = (buffer) =>
  return self.gl11_pJOGL11\glIsBuffer(buffer)
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(JOGL11, 'glIsBuffer', 1, jm_fn_9, 'INT:')
JOGL11.glIsEnabled = (cap) =>
  return self.gl11_pJOGL11\glIsEnabled(cap)
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(JOGL11, 'glIsEnabled', 1, jm_fn_10, 'INT:')
JOGL11.glIsTexture = (texture) =>
  return self.gl11_pJOGL11\glIsTexture(texture)
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(JOGL11, 'glIsTexture', 1, jm_fn_11, 'INT:')
JOGL11.glNormalPointer = (type, stride, offset) =>
  self.gl11_pJOGL11\glNormalPointer(type, stride, offset)
  return
do
  jm_fn_12 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(JOGL11, 'glNormalPointer', 3, jm_fn_12, 'INT:,INT:,INT:')
JOGL11.glPointParameterf = (pname, param) =>
  param = param + 0.0
  self.gl11_pJOGL11\glPointParameterf(pname, param)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(JOGL11, 'glPointParameterf', 2, jm_fn_13, 'INT:,FLOAT:')
JOGL11.glPointParameterfv_j3 = (pname, params, offset) =>
  self.gl11_pJOGL11\glPointParameterfv(pname, params, offset)
  return
JOGL11.glPointParameterfv_j2 = (pname, params) =>
  self.gl11_pJOGL11\glPointParameterfv(pname, params)
  return
JOGL11.glPointParameterfv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glPointParameterfv_j3(...)
  if count == 2
    return self\glPointParameterfv_j2(...)
  parent = getmetatable(JOGL11).__index
  if parent.glPointParameterfv
    return parent.glPointParameterfv(self, ...)
  error('No method glPointParameterfv takes ' .. count .. ' arguments')
  return
JOGL11.glPointParameterfv__jdispatcher = JOGL11.glPointParameterfv
JOGL11.glTexCoordPointer = (size, type, stride, offset) =>
  self.gl11_pJOGL11\glTexCoordPointer(size, type, stride, offset)
  return
do
  jm_fn_14 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(JOGL11, 'glTexCoordPointer', 4, jm_fn_14, 'INT:,INT:,INT:,INT:')
JOGL11.glTexEnvi = (target, pname, param) =>
  self.gl11_pJOGL11\glTexEnvi(target, pname, param)
  return
do
  jm_fn_15 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(JOGL11, 'glTexEnvi', 3, jm_fn_15, 'INT:,INT:,INT:')
JOGL11.glTexEnviv_j4 = (target, pname, params, offset) =>
  self.gl11_pJOGL11\glTexEnviv(target, pname, params, offset)
  return
JOGL11.glTexEnviv_j3 = (target, pname, params) =>
  self.gl11_pJOGL11\glTexEnviv(target, pname, params)
  return
JOGL11.glTexEnviv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glTexEnviv_j4(...)
  if count == 3
    return self\glTexEnviv_j3(...)
  parent = getmetatable(JOGL11).__index
  if parent.glTexEnviv
    return parent.glTexEnviv(self, ...)
  error('No method glTexEnviv takes ' .. count .. ' arguments')
  return
JOGL11.glTexEnviv__jdispatcher = JOGL11.glTexEnviv
JOGL11.glTexParameterfv_j4 = (target, pname, params, offset) =>
  self.gl11_pJOGL11\glTexParameterfv(target, pname, params, offset)
  return
JOGL11.glTexParameterfv_j3 = (target, pname, params) =>
  self.gl11_pJOGL11\glTexParameterfv(target, pname, params)
  return
JOGL11.glTexParameterfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glTexParameterfv_j4(...)
  if count == 3
    return self\glTexParameterfv_j3(...)
  parent = getmetatable(JOGL11).__index
  if parent.glTexParameterfv
    return parent.glTexParameterfv(self, ...)
  error('No method glTexParameterfv takes ' .. count .. ' arguments')
  return
JOGL11.glTexParameterfv__jdispatcher = JOGL11.glTexParameterfv
JOGL11.glTexParameteri = (target, pname, param) =>
  self.gl11_pJOGL11\glTexParameteri(target, pname, param)
  return
do
  jm_fn_16 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(JOGL11, 'glTexParameteri', 3, jm_fn_16, 'INT:,INT:,INT:')
JOGL11.glTexParameteriv_j4 = (target, pname, params, offset) =>
  self.gl11_pJOGL11\glTexParameteriv(target, pname, params, offset)
  return
JOGL11.glTexParameteriv_j3 = (target, pname, params) =>
  self.gl11_pJOGL11\glTexParameteriv(target, pname, params)
  return
JOGL11.glTexParameteriv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glTexParameteriv_j4(...)
  if count == 3
    return self\glTexParameteriv_j3(...)
  parent = getmetatable(JOGL11).__index
  if parent.glTexParameteriv
    return parent.glTexParameteriv(self, ...)
  error('No method glTexParameteriv takes ' .. count .. ' arguments')
  return
JOGL11.glTexParameteriv__jdispatcher = JOGL11.glTexParameteriv
JOGL11.glTexParameterxv = (target, pname, params, offset) =>
  self.gl11_pJOGL11\glTexParameteriv(target, pname, params, offset)
  return
do
  jm_fn_17 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and (java_a3 == nil or (type(java_a3) == 'table' and getmetatable(java_a3) == nil and (java_a3.jt == nil or java_a3.jt == 'I') and (java_a3[1] == nil or math.type(java_a3[1]) == 'integer'))) and type(java_a4) == 'number'
  java_overload(JOGL11, 'glTexParameterxv', 4, jm_fn_17, 'INT:,INT:,ArrayType:[INT:,INT:')
JOGL11.glVertexPointer = (size, type, stride, offset) =>
  self.gl11_pJOGL11\glVertexPointer(size, type, stride, offset)
  return
do
  jm_fn_18 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(JOGL11, 'glVertexPointer', 4, jm_fn_18, 'INT:,INT:,INT:,INT:')
return JOGL11

