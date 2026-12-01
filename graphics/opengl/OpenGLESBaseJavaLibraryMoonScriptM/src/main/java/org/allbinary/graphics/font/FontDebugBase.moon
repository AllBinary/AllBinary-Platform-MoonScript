-- Generated Code Do Not Modify
-- package org.allbinary.graphics.font
FontDebugBase = {}
package.loaded['org.allbinary.graphics.font.FontDebugBase'] = FontDebugBase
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
Font = java_lazy('javax.microedition.lcdui.Font')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
FontDebugBase.__index = FontDebugBase
FontDebugBase.className = 'FontDebugBase'
FontDebugBase.javaClassName = 'org.allbinary.graphics.font.FontDebugBase'
FontDebugBase._init_fields = =>
  self.SET_FONT = 'setFont'
  return
FontDebugBase._jinit = (self) ->
  FontDebugBase._init_fields(self)
  return self
FontDebugBase.new = ->
  return FontDebugBase._jinit(setmetatable({}, FontDebugBase))
FontDebugBase.getInstance = ->
  return FontDebugBase.instanceBase
FontDebugBase.debugMetrics = (currentFont, convertedTextSize, displayMetrics, stringBuffer) =>
  return
FontDebugBase.debugDpi = (densityDpi, stringBuffer) =>
  return
FontDebugBase.debugDimension = (currentFont, convertedTextSize, longestDimensionTotalPixels, stringBuffer) =>
  return
FontDebugBase.instanceBase = FontDebugBase.new()
return FontDebugBase

