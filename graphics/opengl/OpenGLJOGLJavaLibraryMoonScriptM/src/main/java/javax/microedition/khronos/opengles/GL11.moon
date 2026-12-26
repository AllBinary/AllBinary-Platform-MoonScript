-- Generated Code Do Not Modify
-- package javax.microedition.khronos.opengles
GL11 = {}
package.loaded['javax.microedition.khronos.opengles.GL11'] = GL11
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
GL10 = require('javax.microedition.khronos.opengles.GL10')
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
GL11.__index = GL11
GL11.className = 'GL11'
GL11.javaClassName = 'javax.microedition.khronos.opengles.GL11'
setmetatable(GL11, {__index: GL10})
GL11.java_interfaces = ->
  return {GL10}
GL11.glBindBuffer = (target, buffer) =>
  error('abstract method glBindBuffer')
  return
GL11.glBufferData = (target, size, data, usage) =>
  error('abstract method glBufferData')
  return
GL11.glBufferSubData = (target, offset, size, data) =>
  error('abstract method glBufferSubData')
  return
GL11.glClipPlanef_j3 = (plane, equation, offset) =>
  error('abstract method glClipPlanef')
  return
GL11.glClipPlanef_j2 = (plane, equation) =>
  error('abstract method glClipPlanef')
  return
GL11.glClipPlanef = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glClipPlanef_j3(...)
  if count == 2
    return self\glClipPlanef_j2(...)
  parent = getmetatable(GL11).__index
  if parent.glClipPlanef
    return parent.glClipPlanef(self, ...)
  error('No method glClipPlanef takes ' .. count .. ' arguments')
  return
GL11.glClipPlanef__jdispatcher = GL11.glClipPlanef
GL11.glColor4ub = (red, green, blue, alpha) =>
  error('abstract method glColor4ub')
  return
GL11.glColorPointer = (size, type, stride, offset) =>
  error('abstract method glColorPointer')
  return
GL11.glDeleteBuffers_j3 = (n, buffers, offset) =>
  error('abstract method glDeleteBuffers')
  return
GL11.glDeleteBuffers_j2 = (n, buffers) =>
  error('abstract method glDeleteBuffers')
  return
GL11.glDeleteBuffers = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glDeleteBuffers_j3(...)
  if count == 2
    return self\glDeleteBuffers_j2(...)
  parent = getmetatable(GL11).__index
  if parent.glDeleteBuffers
    return parent.glDeleteBuffers(self, ...)
  error('No method glDeleteBuffers takes ' .. count .. ' arguments')
  return
GL11.glDeleteBuffers__jdispatcher = GL11.glDeleteBuffers
GL11.glDrawElements = (mode, count, type, offset) =>
  error('abstract method glDrawElements')
  return
GL11.glGenBuffers_j3 = (n, buffers, offset) =>
  error('abstract method glGenBuffers')
  return
GL11.glGenBuffers_j2 = (n, buffers) =>
  error('abstract method glGenBuffers')
  return
GL11.glGenBuffers = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGenBuffers_j3(...)
  if count == 2
    return self\glGenBuffers_j2(...)
  parent = getmetatable(GL11).__index
  if parent.glGenBuffers
    return parent.glGenBuffers(self, ...)
  error('No method glGenBuffers takes ' .. count .. ' arguments')
  return
GL11.glGenBuffers__jdispatcher = GL11.glGenBuffers
GL11.glGetBufferParameteriv_j4 = (target, pname, params, offset) =>
  error('abstract method glGetBufferParameteriv')
  return
GL11.glGetBufferParameteriv_j3 = (target, pname, params) =>
  error('abstract method glGetBufferParameteriv')
  return
GL11.glGetBufferParameteriv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetBufferParameteriv_j4(...)
  if count == 3
    return self\glGetBufferParameteriv_j3(...)
  parent = getmetatable(GL11).__index
  if parent.glGetBufferParameteriv
    return parent.glGetBufferParameteriv(self, ...)
  error('No method glGetBufferParameteriv takes ' .. count .. ' arguments')
  return
GL11.glGetBufferParameteriv__jdispatcher = GL11.glGetBufferParameteriv
GL11.glGetClipPlanef_j3 = (pname, eqn, offset) =>
  error('abstract method glGetClipPlanef')
  return
GL11.glGetClipPlanef_j2 = (pname, eqn) =>
  error('abstract method glGetClipPlanef')
  return
GL11.glGetClipPlanef = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGetClipPlanef_j3(...)
  if count == 2
    return self\glGetClipPlanef_j2(...)
  parent = getmetatable(GL11).__index
  if parent.glGetClipPlanef
    return parent.glGetClipPlanef(self, ...)
  error('No method glGetClipPlanef takes ' .. count .. ' arguments')
  return
GL11.glGetClipPlanef__jdispatcher = GL11.glGetClipPlanef
GL11.glGetFloatv_j3 = (pname, params, offset) =>
  error('abstract method glGetFloatv')
  return
GL11.glGetFloatv_j2 = (pname, params) =>
  error('abstract method glGetFloatv')
  return
GL11.glGetFloatv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glGetFloatv_j3(...)
  if count == 2
    return self\glGetFloatv_j2(...)
  parent = getmetatable(GL11).__index
  if parent.glGetFloatv
    return parent.glGetFloatv(self, ...)
  error('No method glGetFloatv takes ' .. count .. ' arguments')
  return
GL11.glGetFloatv__jdispatcher = GL11.glGetFloatv
GL11.glGetLightfv_j4 = (light, pname, params, offset) =>
  error('abstract method glGetLightfv')
  return
GL11.glGetLightfv_j3 = (light, pname, params) =>
  error('abstract method glGetLightfv')
  return
GL11.glGetLightfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetLightfv_j4(...)
  if count == 3
    return self\glGetLightfv_j3(...)
  parent = getmetatable(GL11).__index
  if parent.glGetLightfv
    return parent.glGetLightfv(self, ...)
  error('No method glGetLightfv takes ' .. count .. ' arguments')
  return
GL11.glGetLightfv__jdispatcher = GL11.glGetLightfv
GL11.glGetMaterialfv_j4 = (face, pname, params, offset) =>
  error('abstract method glGetMaterialfv')
  return
GL11.glGetMaterialfv_j3 = (face, pname, params) =>
  error('abstract method glGetMaterialfv')
  return
GL11.glGetMaterialfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetMaterialfv_j4(...)
  if count == 3
    return self\glGetMaterialfv_j3(...)
  parent = getmetatable(GL11).__index
  if parent.glGetMaterialfv
    return parent.glGetMaterialfv(self, ...)
  error('No method glGetMaterialfv takes ' .. count .. ' arguments')
  return
GL11.glGetMaterialfv__jdispatcher = GL11.glGetMaterialfv
GL11.glGetTexEnviv_j4 = (env, pname, params, offset) =>
  error('abstract method glGetTexEnviv')
  return
GL11.glGetTexEnviv_j3 = (env, pname, params) =>
  error('abstract method glGetTexEnviv')
  return
GL11.glGetTexEnviv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetTexEnviv_j4(...)
  if count == 3
    return self\glGetTexEnviv_j3(...)
  parent = getmetatable(GL11).__index
  if parent.glGetTexEnviv
    return parent.glGetTexEnviv(self, ...)
  error('No method glGetTexEnviv takes ' .. count .. ' arguments')
  return
GL11.glGetTexEnviv__jdispatcher = GL11.glGetTexEnviv
GL11.glGetTexParameterfv_j4 = (target, pname, params, offset) =>
  error('abstract method glGetTexParameterfv')
  return
GL11.glGetTexParameterfv_j3 = (target, pname, params) =>
  error('abstract method glGetTexParameterfv')
  return
GL11.glGetTexParameterfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetTexParameterfv_j4(...)
  if count == 3
    return self\glGetTexParameterfv_j3(...)
  parent = getmetatable(GL11).__index
  if parent.glGetTexParameterfv
    return parent.glGetTexParameterfv(self, ...)
  error('No method glGetTexParameterfv takes ' .. count .. ' arguments')
  return
GL11.glGetTexParameterfv__jdispatcher = GL11.glGetTexParameterfv
GL11.glGetTexParameteriv_j4 = (target, pname, params, offset) =>
  error('abstract method glGetTexParameteriv')
  return
GL11.glGetTexParameteriv_j3 = (target, pname, params) =>
  error('abstract method glGetTexParameteriv')
  return
GL11.glGetTexParameteriv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glGetTexParameteriv_j4(...)
  if count == 3
    return self\glGetTexParameteriv_j3(...)
  parent = getmetatable(GL11).__index
  if parent.glGetTexParameteriv
    return parent.glGetTexParameteriv(self, ...)
  error('No method glGetTexParameteriv takes ' .. count .. ' arguments')
  return
GL11.glGetTexParameteriv__jdispatcher = GL11.glGetTexParameteriv
GL11.glIsBuffer = (buffer) =>
  error('abstract method glIsBuffer')
  return
GL11.glIsEnabled = (cap) =>
  error('abstract method glIsEnabled')
  return
GL11.glIsTexture = (texture) =>
  error('abstract method glIsTexture')
  return
GL11.glNormalPointer = (type, stride, offset) =>
  error('abstract method glNormalPointer')
  return
GL11.glPointParameterf = (pname, param) =>
  error('abstract method glPointParameterf')
  return
GL11.glPointParameterfv_j3 = (pname, params, offset) =>
  error('abstract method glPointParameterfv')
  return
GL11.glPointParameterfv_j2 = (pname, params) =>
  error('abstract method glPointParameterfv')
  return
GL11.glPointParameterfv = (...) =>
  count = select('#', ...)
  if count == 3
    return self\glPointParameterfv_j3(...)
  if count == 2
    return self\glPointParameterfv_j2(...)
  parent = getmetatable(GL11).__index
  if parent.glPointParameterfv
    return parent.glPointParameterfv(self, ...)
  error('No method glPointParameterfv takes ' .. count .. ' arguments')
  return
GL11.glPointParameterfv__jdispatcher = GL11.glPointParameterfv
GL11.glTexCoordPointer = (size, type, stride, offset) =>
  error('abstract method glTexCoordPointer')
  return
GL11.glTexEnvi = (target, pname, param) =>
  error('abstract method glTexEnvi')
  return
GL11.glTexEnviv_j4 = (target, pname, params, offset) =>
  error('abstract method glTexEnviv')
  return
GL11.glTexEnviv_j3 = (target, pname, params) =>
  error('abstract method glTexEnviv')
  return
GL11.glTexEnviv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glTexEnviv_j4(...)
  if count == 3
    return self\glTexEnviv_j3(...)
  parent = getmetatable(GL11).__index
  if parent.glTexEnviv
    return parent.glTexEnviv(self, ...)
  error('No method glTexEnviv takes ' .. count .. ' arguments')
  return
GL11.glTexEnviv__jdispatcher = GL11.glTexEnviv
GL11.glTexParameterfv_j4 = (target, pname, params, offset) =>
  error('abstract method glTexParameterfv')
  return
GL11.glTexParameterfv_j3 = (target, pname, params) =>
  error('abstract method glTexParameterfv')
  return
GL11.glTexParameterfv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glTexParameterfv_j4(...)
  if count == 3
    return self\glTexParameterfv_j3(...)
  parent = getmetatable(GL11).__index
  if parent.glTexParameterfv
    return parent.glTexParameterfv(self, ...)
  error('No method glTexParameterfv takes ' .. count .. ' arguments')
  return
GL11.glTexParameterfv__jdispatcher = GL11.glTexParameterfv
GL11.glTexParameteri = (target, pname, param) =>
  error('abstract method glTexParameteri')
  return
GL11.glTexParameteriv_j4 = (target, pname, params, offset) =>
  error('abstract method glTexParameteriv')
  return
GL11.glTexParameteriv_j3 = (target, pname, params) =>
  error('abstract method glTexParameteriv')
  return
GL11.glTexParameteriv = (...) =>
  count = select('#', ...)
  if count == 4
    return self\glTexParameteriv_j4(...)
  if count == 3
    return self\glTexParameteriv_j3(...)
  parent = getmetatable(GL11).__index
  if parent.glTexParameteriv
    return parent.glTexParameteriv(self, ...)
  error('No method glTexParameteriv takes ' .. count .. ' arguments')
  return
GL11.glTexParameteriv__jdispatcher = GL11.glTexParameteriv
GL11.glVertexPointer = (size, type, stride, offset) =>
  error('abstract method glVertexPointer')
  return
GL11.GL_ACTIVE_TEXTURE = 34016
GL11.GL_ADD_SIGNED = 34164
GL11.GL_ALPHA_SCALE = 3356
GL11.GL_ALPHA_TEST_FUNC = 3009
GL11.GL_ALPHA_TEST_REF = 3010
GL11.GL_ARRAY_BUFFER = 34962
GL11.GL_ARRAY_BUFFER_BINDING = 34964
GL11.GL_BLEND_DST = 3040
GL11.GL_BLEND_SRC = 3041
GL11.GL_BUFFER_ACCESS = 35003
GL11.GL_BUFFER_SIZE = 34660
GL11.GL_BUFFER_USAGE = 34661
GL11.GL_CLIENT_ACTIVE_TEXTURE = 34017
GL11.GL_CLIP_PLANE0 = 12288
GL11.GL_CLIP_PLANE1 = 12289
GL11.GL_CLIP_PLANE2 = 12290
GL11.GL_CLIP_PLANE3 = 12291
GL11.GL_CLIP_PLANE4 = 12292
GL11.GL_CLIP_PLANE5 = 12293
GL11.GL_COLOR_ARRAY_BUFFER_BINDING = 34968
GL11.GL_COLOR_ARRAY_POINTER = 32912
GL11.GL_COLOR_ARRAY_SIZE = 32897
GL11.GL_COLOR_ARRAY_STRIDE = 32899
GL11.GL_COLOR_ARRAY_TYPE = 32898
GL11.GL_COLOR_CLEAR_VALUE = 3106
GL11.GL_COLOR_WRITEMASK = 3107
GL11.GL_COMBINE = 34160
GL11.GL_COMBINE_ALPHA = 34162
GL11.GL_COMBINE_RGB = 34161
GL11.GL_CONSTANT = 34166
GL11.GL_COORD_REPLACE_OES = 34914
GL11.GL_CULL_FACE_MODE = 2885
GL11.GL_CURRENT_COLOR = 2816
GL11.GL_CURRENT_NORMAL = 2818
GL11.GL_CURRENT_TEXTURE_COORDS = 2819
GL11.GL_DEPTH_CLEAR_VALUE = 2931
GL11.GL_DEPTH_FUNC = 2932
GL11.GL_DEPTH_RANGE = 2928
GL11.GL_DEPTH_WRITEMASK = 2930
GL11.GL_DOT3_RGB = 34478
GL11.GL_DOT3_RGBA = 34479
GL11.GL_DYNAMIC_DRAW = 35048
GL11.GL_ELEMENT_ARRAY_BUFFER = 34963
GL11.GL_ELEMENT_ARRAY_BUFFER_BINDING = 34965
GL11.GL_FRONT_FACE = 2886
GL11.GL_GENERATE_MIPMAP = 33169
GL11.GL_GENERATE_MIPMAP_HINT = 33170
GL11.GL_INTERPOLATE = 34165
GL11.GL_LINE_WIDTH = 2849
GL11.GL_LOGIC_OP_MODE = 3056
GL11.GL_MATRIX_MODE = 2976
GL11.GL_MAX_CLIP_PLANES = 3378
GL11.GL_MODELVIEW_MATRIX = 2982
GL11.GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES = 35213
GL11.GL_MODELVIEW_STACK_DEPTH = 2979
GL11.GL_NORMAL_ARRAY_BUFFER_BINDING = 34967
GL11.GL_NORMAL_ARRAY_POINTER = 32911
GL11.GL_NORMAL_ARRAY_STRIDE = 32895
GL11.GL_NORMAL_ARRAY_TYPE = 32894
GL11.GL_OPERAND0_ALPHA = 34200
GL11.GL_OPERAND0_RGB = 34192
GL11.GL_OPERAND1_ALPHA = 34201
GL11.GL_OPERAND1_RGB = 34193
GL11.GL_OPERAND2_ALPHA = 34202
GL11.GL_OPERAND2_RGB = 34194
GL11.GL_POINT_DISTANCE_ATTENUATION = 33065
GL11.GL_POINT_FADE_THRESHOLD_SIZE = 33064
GL11.GL_POINT_SIZE = 2833
GL11.GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES = 35743
GL11.GL_POINT_SIZE_ARRAY_OES = 35740
GL11.GL_POINT_SIZE_ARRAY_POINTER_OES = 35212
GL11.GL_POINT_SIZE_ARRAY_STRIDE_OES = 35211
GL11.GL_POINT_SIZE_ARRAY_TYPE_OES = 35210
GL11.GL_POINT_SIZE_MAX = 33063
GL11.GL_POINT_SIZE_MIN = 33062
GL11.GL_POINT_SPRITE_OES = 34913
GL11.GL_POLYGON_OFFSET_FACTOR = 32824
GL11.GL_POLYGON_OFFSET_UNITS = 10752
GL11.GL_PREVIOUS = 34168
GL11.GL_PRIMARY_COLOR = 34167
GL11.GL_PROJECTION_MATRIX = 2983
GL11.GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES = 35214
GL11.GL_PROJECTION_STACK_DEPTH = 2980
GL11.GL_RGB_SCALE = 34163
GL11.GL_SAMPLE_BUFFERS = 32936
GL11.GL_SAMPLE_COVERAGE_INVERT = 32939
GL11.GL_SAMPLE_COVERAGE_VALUE = 32938
GL11.GL_SAMPLES = 32937
GL11.GL_SCISSOR_BOX = 3088
GL11.GL_SHADE_MODEL = 2900
GL11.GL_SRC0_ALPHA = 34184
GL11.GL_SRC0_RGB = 34176
GL11.GL_SRC1_ALPHA = 34185
GL11.GL_SRC1_RGB = 34177
GL11.GL_SRC2_ALPHA = 34186
GL11.GL_SRC2_RGB = 34178
GL11.GL_STATIC_DRAW = 35044
GL11.GL_STENCIL_CLEAR_VALUE = 2961
GL11.GL_STENCIL_FAIL = 2964
GL11.GL_STENCIL_FUNC = 2962
GL11.GL_STENCIL_PASS_DEPTH_FAIL = 2965
GL11.GL_STENCIL_PASS_DEPTH_PASS = 2966
GL11.GL_STENCIL_REF = 2967
GL11.GL_STENCIL_VALUE_MASK = 2963
GL11.GL_STENCIL_WRITEMASK = 2968
GL11.GL_SUBTRACT = 34023
GL11.GL_TEXTURE_BINDING_2D = 32873
GL11.GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING = 34970
GL11.GL_TEXTURE_COORD_ARRAY_POINTER = 32914
GL11.GL_TEXTURE_COORD_ARRAY_SIZE = 32904
GL11.GL_TEXTURE_COORD_ARRAY_STRIDE = 32906
GL11.GL_TEXTURE_COORD_ARRAY_TYPE = 32905
GL11.GL_TEXTURE_MATRIX = 2984
GL11.GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES = 35215
GL11.GL_TEXTURE_STACK_DEPTH = 2981
GL11.GL_VERTEX_ARRAY_BUFFER_BINDING = 34966
GL11.GL_VERTEX_ARRAY_POINTER = 32910
GL11.GL_VERTEX_ARRAY_SIZE = 32890
GL11.GL_VERTEX_ARRAY_STRIDE = 32892
GL11.GL_VERTEX_ARRAY_TYPE = 32891
GL11.GL_VIEWPORT = 2978
GL11.GL_WRITE_ONLY = 35001
return GL11

