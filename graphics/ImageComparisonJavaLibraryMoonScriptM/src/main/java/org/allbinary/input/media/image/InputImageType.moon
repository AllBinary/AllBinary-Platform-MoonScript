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
-- package org.allbinary.input.media.image
InputImageType = {}
package.loaded['org.allbinary.input.media.image.InputImageType'] = InputImageType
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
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
InputImageType.__index = InputImageType
InputImageType.className = 'InputImageType'
InputImageType.javaClassName = 'org.allbinary.input.media.image.InputImageType'
InputImageType._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.index == nil
    self.index = 0
  return
InputImageType._jinit = (self, name, index) ->
  InputImageType._init_fields(self)
  self.name_f = name
  self.index = index
  InputImageType.TYPE_VECTOR\add(self)
  InputImageType.hashMap\put(self\getName(), self)
  return self
InputImageType.new = (...) ->
  self = setmetatable({}, InputImageType)
  InputImageType._jinit(self, ...)
  return self
InputImageType.toString = =>
  return require('allbinary_java').to_string('ImageType: ') .. require('allbinary_java').to_string(self\getName())
InputImageType.__tostring = (self) ->
  return self\toString()
InputImageType.getName = =>
  return self.name_f
InputImageType.getInstance = (imageTypeString) ->
  return InputImageType.hashMap\get(imageTypeString)
InputImageType.getAllAsVector = ->
  return InputImageType.TYPE_VECTOR
InputImageType.getIndex = =>
  return self.index
InputImageType.hashMap = StdUtil.getInstance()\createHashMap()
InputImageType.TYPE_VECTOR = BasicArrayListD.new()
InputImageType.CAPTURE = InputImageType.new('Capture', 0)
InputImageType.COMPARISON = InputImageType.new('Comparison', 1)
InputImageType.MOTION = InputImageType.new('Motion', 2)
return InputImageType

