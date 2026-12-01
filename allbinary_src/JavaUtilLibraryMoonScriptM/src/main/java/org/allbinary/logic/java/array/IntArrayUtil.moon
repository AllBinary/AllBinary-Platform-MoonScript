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
-- package org.allbinary.logic.java.array
IntArrayUtil = {}
package.loaded['org.allbinary.logic.java.array.IntArrayUtil'] = IntArrayUtil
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
IntArrayUtil.__index = IntArrayUtil
IntArrayUtil.className = 'IntArrayUtil'
IntArrayUtil.javaClassName = 'org.allbinary.logic.java.array.IntArrayUtil'
IntArrayUtil._jinit = (self) ->
  return self
IntArrayUtil.new = (...) ->
  self = setmetatable({}, IntArrayUtil)
  IntArrayUtil._jinit(self, ...)
  return self
IntArrayUtil.toString_j1_1 = (array) ->
  stringBuffer = StringMaker.new()
  for index = 0, (array.n or (#array)) - 1
    stringBuffer\appendint(array[index + 1])
    if index < (array.n or (#array))
      stringBuffer\append(', ')
  return tostring(stringBuffer)
IntArrayUtil.toString_j1_2 = (array) ->
  stringBuffer = StringMaker.new()
  for index = 0, (array.n or (#array)) - 1
    stringBuffer\append('{')
    for index2 = 0, (array[index + 1].n or (#array[index + 1])) - 1
      stringBuffer\appendint(java_int(array[index + 1][index2 + 1]))
      if index2 < (array[index + 1].n or (#array[index + 1])) - 1
        stringBuffer\append(', ')
    stringBuffer\append('}')
    if index < (array.n or (#array)) - 1
      stringBuffer\append(', \n')
  return tostring(stringBuffer)
IntArrayUtil.toString_j1_3 = (array) ->
  stringBuffer = StringMaker.new()
  for index = 0, (array.n or (#array)) - 1
    stringBuffer\append('{')
    for index2 = 0, (array[index + 1].n or (#array[index + 1])) - 1
      stringBuffer\append('{')
      for index3 = 0, (array[index + 1][index2 + 1].n or (#array[index + 1][index2 + 1])) - 1
        stringBuffer\appendint(java_int(array[index + 1][index2 + 1][index3 + 1]))
        if index3 < (array[index + 1][index2 + 1].n or (#array[index + 1][index2 + 1])) - 1
          stringBuffer\append(', ')
      stringBuffer\append('}')
      if index2 < (array[index + 1].n or (#array[index + 1])) - 1
        stringBuffer\append(', ')
    stringBuffer\append('}')
    if index < (array.n or (#array)) - 1
      stringBuffer\append(', \n')
  return tostring(stringBuffer)
IntArrayUtil.toString = (...) ->
  count = select('#', ...)
  if count == 1
    return IntArrayUtil.toString_j1(...)
  error('No method toString takes ' .. count .. ' arguments')
  return
IntArrayUtil.toString__jdispatcher = IntArrayUtil.toString
IntArrayUtil.toString_j1 = (...) ->
  java_a1 = ...
  if true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
    return IntArrayUtil.toString_j1_1(...)
  if true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
    return IntArrayUtil.toString_j1_2(...)
  return IntArrayUtil.toString_j1_3(...)
return IntArrayUtil

