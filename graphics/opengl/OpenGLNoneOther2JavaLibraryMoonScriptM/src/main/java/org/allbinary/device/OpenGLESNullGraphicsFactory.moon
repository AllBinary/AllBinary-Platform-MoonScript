-- Generated Code Do Not Modify
-- package org.allbinary.device
OpenGLESNullGraphicsFactory = {}
package.loaded['org.allbinary.device.OpenGLESNullGraphicsFactory'] = OpenGLESNullGraphicsFactory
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
OpenGLESGraphics = java_lazy('org.allbinary.device.OpenGLESGraphics')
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
OpenGLESNullGraphicsFactory.__index = OpenGLESNullGraphicsFactory
OpenGLESNullGraphicsFactory.className = 'OpenGLESNullGraphicsFactory'
OpenGLESNullGraphicsFactory.javaClassName = 'org.allbinary.device.OpenGLESNullGraphicsFactory'
OpenGLESNullGraphicsFactory._jinit = (self) ->
  return self
OpenGLESNullGraphicsFactory.new = ->
  return OpenGLESNullGraphicsFactory._jinit(setmetatable({}, OpenGLESNullGraphicsFactory))
OpenGLESNullGraphicsFactory.getInstance = ->
  return OpenGLESNullGraphicsFactory.instance_f
OpenGLESNullGraphicsFactory.instance_f = OpenGLESGraphics.new()
return OpenGLESNullGraphicsFactory

