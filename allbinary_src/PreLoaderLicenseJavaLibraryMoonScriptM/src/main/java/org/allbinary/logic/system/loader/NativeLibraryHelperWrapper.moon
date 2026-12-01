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
-- package org.allbinary.logic.system.loader
NativeLibraryHelperWrapper = {}
package.loaded['org.allbinary.logic.system.loader.NativeLibraryHelperWrapper'] = NativeLibraryHelperWrapper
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
Constructor = java_lazy('java.lang.reflect.Constructor')
Method = java_lazy('java.lang.reflect.Method')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
NativeLibraryClassLoader = java_lazy('org.allbinary.logic.system.loader.NativeLibraryClassLoader')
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
NativeLibraryHelperWrapper.__index = NativeLibraryHelperWrapper
NativeLibraryHelperWrapper.className = 'NativeLibraryHelperWrapper'
NativeLibraryHelperWrapper.javaClassName = 'org.allbinary.logic.system.loader.NativeLibraryHelperWrapper'
NativeLibraryHelperWrapper._init_fields = =>
  if self.libraryName == nil
    self.libraryName = nil
  if self.loader == nil
    self.loader = nil
  if self.anyType == nil
    self.anyType = nil
  return
NativeLibraryHelperWrapper._jinit = (self, libraryName) ->
  NativeLibraryHelperWrapper._init_fields(self)
  self\setLibraryName(libraryName)
  return self
NativeLibraryHelperWrapper.new = (...) ->
  self = setmetatable({}, NativeLibraryHelperWrapper)
  NativeLibraryHelperWrapper._jinit(self, ...)
  return self
NativeLibraryHelperWrapper.load = =>
  params = java_new_array(nil, 1)
  params[1] = self\getLibraryName()
  classes = java_new_array(nil, 1)
  classes[1] = getmetatable(self\getLibraryName())
  self.loader = NativeLibraryClassLoader.new(require('java.lang.ClassLoader').getSystemClassLoader())
  myClass = self.loader\loadClass('dynamic.NativeLibraryHelper')
  constructor = myClass\getConstructor(classes)
  self.anyType = constructor\newInstance(params)
  commonStrings = CommonStrings.getInstance()
  method = getmetatable(self.anyType)\getMethod(commonStrings.LOAD, nil)
  method\invoke(self.anyType, nil)
  return
NativeLibraryHelperWrapper.unload = =>
  self.anyType = nil
  self.loader = nil
  collectgarbage()
  collectgarbage()
  return
NativeLibraryHelperWrapper.toString = =>
  return require('allbinary_java').to_string('Library: ') .. require('allbinary_java').to_string(self\getLibraryName())
NativeLibraryHelperWrapper.__tostring = (self) ->
  return self\toString()
NativeLibraryHelperWrapper.getLibraryName = =>
  return self.libraryName
NativeLibraryHelperWrapper.setLibraryName = (libraryName) =>
  self.libraryName = libraryName
  return
return NativeLibraryHelperWrapper

