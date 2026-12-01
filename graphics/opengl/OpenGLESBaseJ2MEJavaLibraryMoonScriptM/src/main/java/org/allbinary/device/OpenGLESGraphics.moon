-- Generated Code Do Not Modify
-- package org.allbinary.device
OpenGLESGraphics = {}
package.loaded['org.allbinary.device.OpenGLESGraphics'] = OpenGLESGraphics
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
GL = java_lazy('javax.microedition.khronos.opengles.GL')
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
Font = java_lazy('javax.microedition.lcdui.Font')
FontDebugBase = java_lazy('org.allbinary.graphics.font.FontDebugBase')
OpenGLSurfaceChangedInterface = java_lazy('org.allbinary.image.opengles.OpenGLSurfaceChangedInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GraphicsInterface = require('org.allbinary.device.GraphicsInterface')
NullGL10 = java_lazy('org.allbinary.device.NullGL10')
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
OpenGLESGraphics.__index = OpenGLESGraphics
OpenGLESGraphics.className = 'OpenGLESGraphics'
OpenGLESGraphics.javaClassName = 'org.allbinary.device.OpenGLESGraphics'
OpenGLESGraphics.java_implements = ' OpenGLSurfaceChangedInterface GraphicsInterface '
OpenGLESGraphics.java_interfaces = ->
  return {OpenGLSurfaceChangedInterface, GraphicsInterface}
OpenGLESGraphics._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.gl = NullGL10.NULL_GL10
  return
OpenGLESGraphics._jinit = (self) ->
  OpenGLESGraphics._init_fields(self)
  return self
OpenGLESGraphics.new = (...) ->
  self = setmetatable({}, OpenGLESGraphics)
  OpenGLESGraphics._jinit(self, ...)
  return self
OpenGLESGraphics.updateGL = (gl) =>
  return
OpenGLESGraphics.set = (gl) =>
  return
OpenGLESGraphics.init = =>
  return
OpenGLESGraphics.update = =>
  return
OpenGLESGraphics.setOrthoginalMode = =>
  return
OpenGLESGraphics.setCameraMode = =>
  return
OpenGLESGraphics.getGlP = =>
  return self.gl
OpenGLESGraphics.setFontDebug = (font, fontDebug) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
return OpenGLESGraphics

