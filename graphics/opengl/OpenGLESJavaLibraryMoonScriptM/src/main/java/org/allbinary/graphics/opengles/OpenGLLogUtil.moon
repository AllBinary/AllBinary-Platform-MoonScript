-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
OpenGLLogUtil = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLLogUtil'] = OpenGLLogUtil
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
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
Image = java_lazy('javax.microedition.lcdui.Image')
OpenGLStrings = java_lazy('org.allbinary.image.opengles.OpenGLStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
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
OpenGLLogUtil.__index = OpenGLLogUtil
OpenGLLogUtil.className = 'OpenGLLogUtil'
OpenGLLogUtil.javaClassName = 'org.allbinary.graphics.opengles.OpenGLLogUtil'
OpenGLLogUtil._init_fields = =>
  self.MAX_TEXTURE = ' Max Texture Size: '
  self.LOG_ERROR = 'logError'
  self.IMAGE = ' Image: '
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
      stringBuffer\append(self.MAX_TEXTURE)
      maxTextureSize = java_typed_array('I', java_new_array(0, 1))
      gl\glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
      stringBuffer\appendint(maxTextureSize[1])
    if rawequal(error, 1280)
      PreLogUtil.put(tostring(stringBuffer), self, OpenGLStrings.getInstance().SET)
    else
      ForcedLogUtil.log(tostring(stringBuffer), self)
  return
OpenGLLogUtil.logError_j2 = (gl, image) =>
  error = gl\glGetError()
  if not rawequal(error, GL10.GL_NO_ERROR)
    stringBuffer = StringMaker.new()
    stringBuffer\append(OpenGLStrings.getInstance().GL_ERROR_LABEL)
    stringBuffer\appendint(error)
    if rawequal(error, 1281)
      stringBuffer\append(self.MAX_TEXTURE)
      maxTextureSize = java_typed_array('I', java_new_array(0, 1))
      gl\glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
      stringBuffer\appendint(maxTextureSize[1])
    stringBuffer\append(self.IMAGE)
    stringBuffer\append(tostring(image))
    PreLogUtil.put(tostring(stringBuffer), self, self.LOG_ERROR)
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

