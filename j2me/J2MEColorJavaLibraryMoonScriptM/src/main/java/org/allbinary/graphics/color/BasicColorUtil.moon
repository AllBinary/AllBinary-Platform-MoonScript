-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.color
BasicColorUtil = {}
package.loaded['org.allbinary.graphics.color.BasicColorUtil'] = BasicColorUtil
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
BasicColorUtil.__index = BasicColorUtil
BasicColorUtil.className = 'BasicColorUtil'
BasicColorUtil.javaClassName = 'org.allbinary.graphics.color.BasicColorUtil'
BasicColorUtil._init_fields = =>
  self.ZERO_ARRAY = java_new_array(nil, 0)
  self.ALPHA = (0xFF000000 - 0x100000000)
  self.isAlpha = true
  self.ffOpaque = true
  return
BasicColorUtil._jinit = (self) ->
  BasicColorUtil._init_fields(self)
  return self
BasicColorUtil.new = ->
  return BasicColorUtil._jinit(setmetatable({}, BasicColorUtil))
BasicColorUtil.getInstance = ->
  return BasicColorUtil.instance_f
BasicColorUtil.getRGB = (red, green, blue) =>
  value = 0
  if self.isAlpha
    if self.ffOpaque
      value = self.ALPHA
  value = ((((((red) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | value
  value = ((((((green) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | value
  value = blue | value
  return value
BasicColorUtil.getARGB = (alphaValue, r, g, b) =>
  return (((((((alphaValue) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & self.ALPHA) + (((((((r) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & 0x00FF0000) + (((((((g) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & 0x0000FF00) + (b & 0x000000FF)
BasicColorUtil.get = (alphaValue, color) =>
  return (((((((alphaValue) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & self.ALPHA) + color
BasicColorUtil.invert = (color) =>
  return (0xFFFFFF - color) | self.ALPHA
BasicColorUtil.instance_f = BasicColorUtil.new()
return BasicColorUtil

