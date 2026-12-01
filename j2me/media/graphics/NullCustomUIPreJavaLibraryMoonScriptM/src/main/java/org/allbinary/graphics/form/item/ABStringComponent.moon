-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form.item
ABStringComponent = {}
package.loaded['org.allbinary.graphics.form.item.ABStringComponent'] = ABStringComponent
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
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
ABStringComponent.__index = ABStringComponent
ABStringComponent.className = 'ABStringComponent'
ABStringComponent.javaClassName = 'org.allbinary.graphics.form.item.ABStringComponent'
ABStringComponent.getBackgroundBasicColor = =>
  return BasicColorFactory.getInstance().WHITE
ABStringComponent._jinit = (self, backgroundBasicColor, foregroundBasicColor) ->
  return self
ABStringComponent.new = (...) ->
  self = setmetatable({}, ABStringComponent)
  ABStringComponent._jinit(self, ...)
  return self
ABStringComponent.getForegroundBasicColor = =>
  return BasicColorFactory.getInstance().WHITE
ABStringComponent.setForegroundBasicColor = (foregroundBasicColor) =>
  return
ABStringComponent.NULL_STRING_COMPONENT = ABStringComponent.new(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
return ABStringComponent

