-- Generated Code Do Not Modify
-- package javax.microedition.khronos.opengles
GL11Ext = {}
package.loaded['javax.microedition.khronos.opengles.GL11Ext'] = GL11Ext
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
FloatBuffer = java_lazy('java.nio.FloatBuffer')
IntBuffer = java_lazy('java.nio.IntBuffer')
ShortBuffer = java_lazy('java.nio.ShortBuffer')
GL = require('javax.microedition.khronos.opengles.GL')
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
GL11Ext.__index = GL11Ext
GL11Ext.className = 'GL11Ext'
GL11Ext.javaClassName = 'javax.microedition.khronos.opengles.GL11Ext'
setmetatable(GL11Ext, {__index: GL})
GL11Ext.java_interfaces = ->
  return {GL}
GL11Ext.glTexParameterfv = (target, pname, param, offset) =>
  error('abstract method glTexParameterfv')
  return
GL11Ext.glCurrentPaletteMatrixOES = (matrixpaletteindex) =>
  error('abstract method glCurrentPaletteMatrixOES')
  return
GL11Ext.glDrawTexfOES = (x, y, z, width, height) =>
  error('abstract method glDrawTexfOES')
  return
GL11Ext.glDrawTexfvOES_j2 = (coords, offset) =>
  error('abstract method glDrawTexfvOES')
  return
GL11Ext.glDrawTexfvOES_j1 = (coords) =>
  error('abstract method glDrawTexfvOES')
  return
GL11Ext.glDrawTexfvOES = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glDrawTexfvOES_j2(...)
  if count == 1
    return self\glDrawTexfvOES_j1(...)
  parent = getmetatable(GL11Ext).__index
  if parent.glDrawTexfvOES
    return parent.glDrawTexfvOES(self, ...)
  error('No method glDrawTexfvOES takes ' .. count .. ' arguments')
  return
GL11Ext.glDrawTexfvOES__jdispatcher = GL11Ext.glDrawTexfvOES
GL11Ext.glDrawTexiOES = (x, y, z, width, height) =>
  error('abstract method glDrawTexiOES')
  return
GL11Ext.glDrawTexivOES_j2 = (coords, offset) =>
  error('abstract method glDrawTexivOES')
  return
GL11Ext.glDrawTexivOES_j1 = (coords) =>
  error('abstract method glDrawTexivOES')
  return
GL11Ext.glDrawTexivOES = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glDrawTexivOES_j2(...)
  if count == 1
    return self\glDrawTexivOES_j1(...)
  parent = getmetatable(GL11Ext).__index
  if parent.glDrawTexivOES
    return parent.glDrawTexivOES(self, ...)
  error('No method glDrawTexivOES takes ' .. count .. ' arguments')
  return
GL11Ext.glDrawTexivOES__jdispatcher = GL11Ext.glDrawTexivOES
GL11Ext.glDrawTexsOES = (x, y, z, width, height) =>
  error('abstract method glDrawTexsOES')
  return
GL11Ext.glDrawTexsvOES_j2 = (coords, offset) =>
  error('abstract method glDrawTexsvOES')
  return
GL11Ext.glDrawTexsvOES_j1 = (coords) =>
  error('abstract method glDrawTexsvOES')
  return
GL11Ext.glDrawTexsvOES = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glDrawTexsvOES_j2(...)
  if count == 1
    return self\glDrawTexsvOES_j1(...)
  parent = getmetatable(GL11Ext).__index
  if parent.glDrawTexsvOES
    return parent.glDrawTexsvOES(self, ...)
  error('No method glDrawTexsvOES takes ' .. count .. ' arguments')
  return
GL11Ext.glDrawTexsvOES__jdispatcher = GL11Ext.glDrawTexsvOES
GL11Ext.glDrawTexxOES = (x, y, z, width, height) =>
  error('abstract method glDrawTexxOES')
  return
GL11Ext.glDrawTexxvOES_j2 = (coords, offset) =>
  error('abstract method glDrawTexxvOES')
  return
GL11Ext.glDrawTexxvOES_j1 = (coords) =>
  error('abstract method glDrawTexxvOES')
  return
GL11Ext.glDrawTexxvOES = (...) =>
  count = select('#', ...)
  if count == 2
    return self\glDrawTexxvOES_j2(...)
  if count == 1
    return self\glDrawTexxvOES_j1(...)
  parent = getmetatable(GL11Ext).__index
  if parent.glDrawTexxvOES
    return parent.glDrawTexxvOES(self, ...)
  error('No method glDrawTexxvOES takes ' .. count .. ' arguments')
  return
GL11Ext.glDrawTexxvOES__jdispatcher = GL11Ext.glDrawTexxvOES
GL11Ext.glEnable = (cap) =>
  error('abstract method glEnable')
  return
GL11Ext.glEnableClientState = (array) =>
  error('abstract method glEnableClientState')
  return
GL11Ext.glLoadPaletteFromModelViewMatrixOES = =>
  error('abstract method glLoadPaletteFromModelViewMatrixOES')
  return
GL11Ext.glMatrixIndexPointerOES_j4_1 = (size, type, stride, pointer) =>
  error('abstract method glMatrixIndexPointerOES')
  return
GL11Ext.glMatrixIndexPointerOES_j4_2 = (size, type, stride, offset) =>
  error('abstract method glMatrixIndexPointerOES')
  return
GL11Ext.glMatrixIndexPointerOES = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glMatrixIndexPointerOES_j4(...)
  parent = getmetatable(GL11Ext).__index
  if parent.glMatrixIndexPointerOES
    return parent.glMatrixIndexPointerOES(self, ...)
  error('No method glMatrixIndexPointerOES takes ' .. count .. ' arguments')
  return
GL11Ext.glMatrixIndexPointerOES__jdispatcher = GL11Ext.glMatrixIndexPointerOES
GL11Ext.glMatrixIndexPointerOES_j4 = (...) =>
  java_a1, java_a2, java_a3, java_a4 = ...
  if true and math.type(java_a1) == 'integer' and math.type(java_a2) == 'integer' and math.type(java_a3) == 'integer' and (java_a4 == nil or java_is(java_a4, 'Buffer'))
    return GL11Ext.glMatrixIndexPointerOES_j4_1(self, ...)
  return GL11Ext.glMatrixIndexPointerOES_j4_2(self, ...)
GL11Ext.glWeightPointerOES_j4_1 = (size, type, stride, pointer) =>
  error('abstract method glWeightPointerOES')
  return
GL11Ext.glWeightPointerOES_j4_2 = (size, type, stride, offset) =>
  error('abstract method glWeightPointerOES')
  return
GL11Ext.glWeightPointerOES = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glWeightPointerOES_j4(...)
  parent = getmetatable(GL11Ext).__index
  if parent.glWeightPointerOES
    return parent.glWeightPointerOES(self, ...)
  error('No method glWeightPointerOES takes ' .. count .. ' arguments')
  return
GL11Ext.glWeightPointerOES__jdispatcher = GL11Ext.glWeightPointerOES
GL11Ext.glWeightPointerOES_j4 = (...) =>
  java_a1, java_a2, java_a3, java_a4 = ...
  if true and math.type(java_a1) == 'integer' and math.type(java_a2) == 'integer' and math.type(java_a3) == 'integer' and (java_a4 == nil or java_is(java_a4, 'Buffer'))
    return GL11Ext.glWeightPointerOES_j4_1(self, ...)
  return GL11Ext.glWeightPointerOES_j4_2(self, ...)
GL11Ext.GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES = 35742
GL11Ext.GL_MATRIX_INDEX_ARRAY_OES = 34884
GL11Ext.GL_MATRIX_INDEX_ARRAY_POINTER_OES = 34889
GL11Ext.GL_MATRIX_INDEX_ARRAY_SIZE_OES = 34886
GL11Ext.GL_MATRIX_INDEX_ARRAY_STRIDE_OES = 34888
GL11Ext.GL_MATRIX_INDEX_ARRAY_TYPE_OES = 34887
GL11Ext.GL_MATRIX_PALETTE_OES = 34880
GL11Ext.GL_MAX_PALETTE_MATRICES_OES = 34882
GL11Ext.GL_MAX_VERTEX_UNITS_OES = 34468
GL11Ext.GL_TEXTURE_CROP_RECT_OES = 35741
GL11Ext.GL_WEIGHT_ARRAY_BUFFER_BINDING_OES = 34974
GL11Ext.GL_WEIGHT_ARRAY_OES = 34477
GL11Ext.GL_WEIGHT_ARRAY_POINTER_OES = 34476
GL11Ext.GL_WEIGHT_ARRAY_SIZE_OES = 34475
GL11Ext.GL_WEIGHT_ARRAY_STRIDE_OES = 34474
GL11Ext.GL_WEIGHT_ARRAY_TYPE_OES = 34473
return GL11Ext

