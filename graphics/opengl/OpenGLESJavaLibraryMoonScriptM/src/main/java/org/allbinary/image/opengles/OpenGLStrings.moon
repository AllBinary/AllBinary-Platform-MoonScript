-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
OpenGLStrings = {}
package.loaded['org.allbinary.image.opengles.OpenGLStrings'] = OpenGLStrings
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
OpenGLStrings.__index = OpenGLStrings
OpenGLStrings.className = 'OpenGLStrings'
OpenGLStrings.javaClassName = 'org.allbinary.image.opengles.OpenGLStrings'
OpenGLStrings._init_fields = =>
  self.GL_ERROR_LABEL = 'GLError: '
  self.SET = 'set(GL10)'
  return
OpenGLStrings._jinit = (self) ->
  OpenGLStrings._init_fields(self)
  return self
OpenGLStrings.new = ->
  return OpenGLStrings._jinit(setmetatable({}, OpenGLStrings))
OpenGLStrings.getInstance = ->
  return OpenGLStrings.instance_f
OpenGLStrings.instance_f = OpenGLStrings.new()
return OpenGLStrings

