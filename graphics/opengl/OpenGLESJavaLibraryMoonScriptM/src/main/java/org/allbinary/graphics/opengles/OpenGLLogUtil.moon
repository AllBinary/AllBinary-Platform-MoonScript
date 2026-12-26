-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
OpenGLLogUtil = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLLogUtil'] = OpenGLLogUtil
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
Image = java_lazy('javax.microedition.lcdui.Image')
OpenGLStrings = java_lazy('org.allbinary.image.opengles.OpenGLStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
OpenGLLogUtil.__index = OpenGLLogUtil
OpenGLLogUtil.className = 'OpenGLLogUtil'
OpenGLLogUtil.javaClassName = 'org.allbinary.graphics.opengles.OpenGLLogUtil'
OpenGLLogUtil._init_fields = =>
  self.MAX_TEXTURE_pOpenGLLogUtil = ' Max Texture Size: '
  self.LOG_ERROR_pOpenGLLogUtil = 'logError'
  self.IMAGE_pOpenGLLogUtil = ' Image: '
  return
OpenGLLogUtil._jinit = (self) ->
  OpenGLLogUtil._init_fields(self)
  return self
OpenGLLogUtil.new = ->
  return OpenGLLogUtil._jinit(setmetatable({}, OpenGLLogUtil))
OpenGLLogUtil.getInstance = ->
  return OpenGLLogUtil.instance_f
OpenGLLogUtil.logError_j1 = (gl) =>
  error = gl\glGetError()
  if not rawequal(error, GL10.GL_NO_ERROR)
    stringBuffer = StringMaker.new()
    stringBuffer\append(OpenGLStrings.getInstance().GL_ERROR_LABEL)
    stringBuffer\appendint(error)
    if rawequal(error, 1281)
      stringBuffer\append(self.MAX_TEXTURE_pOpenGLLogUtil)
      maxTextureSize = java_typed_array('I', java_new_array(0, 1))
      gl\glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
      stringBuffer\appendint(maxTextureSize[1])
    if rawequal(error, 1280)
      PreLogUtil.put(require('allbinary_java').to_string(stringBuffer), self, OpenGLStrings.getInstance().SET)
    else
      ForcedLogUtil.log(require('allbinary_java').to_string(stringBuffer), self)
  return
OpenGLLogUtil.logError_j2 = (gl, image) =>
  error = gl\glGetError()
  if not rawequal(error, GL10.GL_NO_ERROR)
    stringBuffer = StringMaker.new()
    stringBuffer\append(OpenGLStrings.getInstance().GL_ERROR_LABEL)
    stringBuffer\appendint(error)
    if rawequal(error, 1281)
      stringBuffer\append(self.MAX_TEXTURE_pOpenGLLogUtil)
      maxTextureSize = java_typed_array('I', java_new_array(0, 1))
      gl\glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
      stringBuffer\appendint(maxTextureSize[1])
    stringBuffer\append(self.IMAGE_pOpenGLLogUtil)
    stringBuffer\append(require('allbinary_java').to_string(image))
    PreLogUtil.put(require('allbinary_java').to_string(stringBuffer), self, self.LOG_ERROR_pOpenGLLogUtil)
  return
OpenGLLogUtil.logError = (...) =>
  count = select('#', ...)
  if count == 1
    return self\logError_j1(...)
  if count == 2
    return self\logError_j2(...)
  error('No method logError takes ' .. count .. ' arguments')
  return
OpenGLLogUtil.logError__jdispatcher = OpenGLLogUtil.logError
OpenGLLogUtil.instance_f = OpenGLLogUtil.new()
return OpenGLLogUtil

