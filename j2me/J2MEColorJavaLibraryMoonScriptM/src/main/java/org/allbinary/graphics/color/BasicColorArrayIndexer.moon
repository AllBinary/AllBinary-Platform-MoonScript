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
BasicColorArrayIndexer = {}
package.loaded['org.allbinary.graphics.color.BasicColorArrayIndexer'] = BasicColorArrayIndexer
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
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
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
BasicColorArrayIndexer.__index = BasicColorArrayIndexer
BasicColorArrayIndexer.className = 'BasicColorArrayIndexer'
BasicColorArrayIndexer.javaClassName = 'org.allbinary.graphics.color.BasicColorArrayIndexer'
BasicColorArrayIndexer._init_fields = =>
  if self.basicColorArray == nil
    self.basicColorArray = nil
  if self.circularIndexUtil == nil
    self.circularIndexUtil = nil
  return
BasicColorArrayIndexer._jinit = (self, basicColorArray) ->
  BasicColorArrayIndexer._init_fields(self)
  self.basicColorArray = basicColorArray
  self.circularIndexUtil = CircularIndexUtil.createInstance((self.basicColorArray.n or (#self.basicColorArray)))
  return self
BasicColorArrayIndexer.new = (...) ->
  self = setmetatable({}, BasicColorArrayIndexer)
  BasicColorArrayIndexer._jinit(self, ...)
  return self
BasicColorArrayIndexer.next = =>
  self.circularIndexUtil\next()
  return
BasicColorArrayIndexer.get = =>
  return self.basicColorArray[self.circularIndexUtil\getIndex() + 1]
BasicColorArrayIndexer.getBasicColorArray = =>
  return self.basicColorArray
return BasicColorArrayIndexer

