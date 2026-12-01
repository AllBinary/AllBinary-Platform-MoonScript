-- Generated Code Do Not Modify
-- package org.platform.opengl
OpenGLGLUUtils = {}
package.loaded['org.platform.opengl.OpenGLGLUUtils'] = OpenGLGLUUtils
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
ByteBuffer = java_lazy('java.nio.ByteBuffer')
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
OpenGLBitmap = java_lazy('org.allbinary.graphics.OpenGLBitmap')
OpenGLESImage = java_lazy('org.allbinary.image.opengles.OpenGLESImage')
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
OpenGLGLUUtils.__index = OpenGLGLUUtils
OpenGLGLUUtils.className = 'OpenGLGLUUtils'
OpenGLGLUUtils.javaClassName = 'org.platform.opengl.OpenGLGLUUtils'
OpenGLGLUUtils._jinit = (self) ->
  return self
OpenGLGLUUtils.new = ->
  return OpenGLGLUUtils._jinit(setmetatable({}, OpenGLGLUUtils))
OpenGLGLUUtils.getInstance = ->
  return OpenGLGLUUtils.instance_f
OpenGLGLUUtils.makeByteBuffer = (bmp, flip) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
OpenGLGLUUtils.texImage2D_j8_1 = (gl, glVersion, target, level, generateMipMap, openGLESImage, border, flip) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
OpenGLGLUUtils.texImage2D_j8_2 = (gl, glVersion, target, level, generateMipMap, bitmap, border, flip) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
OpenGLGLUUtils.texImage2D = (...) =>
  count = select('#', ...)
  if count == 8
    return self\texImage2D_j8(...)
  error('No method texImage2D takes ' .. count .. ' arguments')
  return
OpenGLGLUUtils.texImage2D__jdispatcher = OpenGLGLUUtils.texImage2D
OpenGLGLUUtils.texImage2D_j8 = (...) =>
  java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7, java_a8 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'GL10')) and (java_a2 == nil or type(java_a2) == 'string') and math.type(java_a3) == 'integer' and math.type(java_a4) == 'integer' and type(java_a5) == 'boolean' and (java_a6 == nil or java_is(java_a6, 'OpenGLESImage')) and math.type(java_a7) == 'integer' and type(java_a8) == 'boolean'
    return OpenGLGLUUtils.texImage2D_j8_1(self, ...)
  return OpenGLGLUUtils.texImage2D_j8_2(self, ...)
OpenGLGLUUtils.instance_f = OpenGLGLUUtils.new()
return OpenGLGLUUtils

