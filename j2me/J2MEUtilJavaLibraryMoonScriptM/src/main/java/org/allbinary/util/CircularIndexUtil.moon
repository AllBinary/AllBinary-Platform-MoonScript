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
-- package org.allbinary.util
CircularIndexUtil = {}
package.loaded['org.allbinary.util.CircularIndexUtil'] = CircularIndexUtil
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
JsType = java_lazy('jsinterop.annotations.JsType')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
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
CircularIndexUtil.__index = CircularIndexUtil
CircularIndexUtil.className = 'CircularIndexUtil'
CircularIndexUtil.javaClassName = 'org.allbinary.util.CircularIndexUtil'
CircularIndexUtil._init_fields = =>
  self.index = 0
  self.lastIndex = 0
  self.size_f = 0
  return
CircularIndexUtil._jinit = (self, index, size) ->
  CircularIndexUtil._init_fields(self)
  self\setSize(size)
  self\setIndex(index)
  return self
CircularIndexUtil.new = (...) ->
  self = setmetatable({}, CircularIndexUtil)
  CircularIndexUtil._jinit(self, ...)
  return self
CircularIndexUtil.next = =>
  if self.index >= self.lastIndex
    self.index = 0
  else
    self.index = self.index + 1
  return self.index
CircularIndexUtil.previous = =>
  if self.index < 1
    self.index = self.lastIndex
  else
    self.index = self.index - 1
  return self.index
CircularIndexUtil.setIndex = (index) =>
  if index > self.lastIndex
    return
  self.index = index
  return
CircularIndexUtil.getIndex = =>
  return self.index
CircularIndexUtil.createInstance = (max) ->
  return CircularIndexUtil.new(0, max)
CircularIndexUtil.createInstanceAt = (index, max) ->
  return CircularIndexUtil.new(index, max)
CircularIndexUtil.setSize = (size) =>
  self.size_f = size
  self.lastIndex = size - 1
  self.index = 0
  return
CircularIndexUtil.getSize = =>
  return self.size_f
CircularIndexUtil.toString = =>
  return tostring(StringMaker.new()\append(CommonLabels.getInstance().INDEX_LABEL)\appendint(self.index)\append('lastIndex: ')\appendint(self.lastIndex)\append('size: ')\appendint(self.size_f))
CircularIndexUtil.__tostring = (self) ->
  return self\toString()
CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL = CircularIndexUtil.new(0, 0)
return CircularIndexUtil

