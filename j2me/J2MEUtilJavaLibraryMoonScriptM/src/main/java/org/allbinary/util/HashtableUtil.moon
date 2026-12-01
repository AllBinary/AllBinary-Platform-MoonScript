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
HashtableUtil = {}
package.loaded['org.allbinary.util.HashtableUtil'] = HashtableUtil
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
Enumeration = java_lazy('java.util.Enumeration')
JsType = java_lazy('jsinterop.annotations.JsType')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
EnumerationUtil = java_lazy('org.allbinary.util.EnumerationUtil')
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
HashtableUtil.__index = HashtableUtil
HashtableUtil.className = 'HashtableUtil'
HashtableUtil.javaClassName = 'org.allbinary.util.HashtableUtil'
HashtableUtil._init_fields = =>
  self.enumerationUtil = EnumerationUtil.getInstance()
  return
HashtableUtil._jinit = (self) ->
  HashtableUtil._init_fields(self)
  return self
HashtableUtil.new = ->
  return HashtableUtil._jinit(setmetatable({}, HashtableUtil))
HashtableUtil.getInstance = ->
  return HashtableUtil.instance_f
HashtableUtil.putAll = (fromHashtable, hashtable) =>
  enumeration = fromHashtable\keys()
  keyCanBeNull = nil
  valueCanBeNull = nil
  while self.enumerationUtil\hasMoreElements(enumeration)
    keyCanBeNull = self.enumerationUtil\nextElement(enumeration)
    valueCanBeNull = hashtable\get(keyCanBeNull)
    if rawequal(valueCanBeNull, nil)
      nil
    else
      hashtable\put(keyCanBeNull, valueCanBeNull)
  return
HashtableUtil.getKeysAsArray = (hashtable) =>
  objectArray = java_new_array(nil, hashtable\size())
  index = 0
  enumeration = hashtable\keys()
  while self.enumerationUtil\hasMoreElements(enumeration)
    jm_fn_3 = ->
      value = index
      index = value + 1
      return value
    objectArray[(jm_fn_3)() + 1] = self.enumerationUtil\nextElement(enumeration)
  return objectArray
HashtableUtil.getKeysAsList = (hashtable) =>
  list = BasicArrayListS.new(hashtable\size())
  enumeration = hashtable\keys()
  while self.enumerationUtil\hasMoreElements(enumeration)
    list\add(self.enumerationUtil\nextElement(enumeration))
  return list
HashtableUtil.instance_f = HashtableUtil.new()
return HashtableUtil

