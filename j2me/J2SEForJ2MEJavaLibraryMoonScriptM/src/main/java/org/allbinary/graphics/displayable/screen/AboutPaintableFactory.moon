-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.graphics.displayable.screen
AboutPaintableFactory = {}
package.loaded['org.allbinary.graphics.displayable.screen.AboutPaintableFactory'] = AboutPaintableFactory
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
AboutPaintable = java_lazy('org.allbinary.game.paint.AboutPaintable')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
AboutPaintableFactory.__index = AboutPaintableFactory
AboutPaintableFactory.className = 'AboutPaintableFactory'
AboutPaintableFactory.javaClassName = 'org.allbinary.graphics.displayable.screen.AboutPaintableFactory'
AboutPaintableFactory._init_fields = =>
  self.paintableArray = {NullPaintable.getInstance()}
  return
AboutPaintableFactory.getInstance = ->
  return AboutPaintableFactory.instance_f
AboutPaintableFactory._jinit = (self) ->
  AboutPaintableFactory._init_fields(self)
  INFO = {'Built with the', 'AllBinary Platform', StringUtil.getInstance().EMPTY_STRING, 'Comments or Questions:', 'support@allbinary.com'}
  DEVELOPERS = {'Developed By:', 'Travis Berthelot'}
  self.paintableArray = AboutPaintable.getInstance(INFO, DEVELOPERS)\getPaintableArrayInstance()
  return self
AboutPaintableFactory.new = (...) ->
  self = setmetatable({}, AboutPaintableFactory)
  AboutPaintableFactory._jinit(self, ...)
  return self
AboutPaintableFactory.instance_f = AboutPaintableFactory.new()
return AboutPaintableFactory

