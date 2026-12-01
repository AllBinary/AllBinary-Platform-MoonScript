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
-- package org.allbinary.logic.java.anyType
InterfaceUtil = {}
package.loaded['org.allbinary.logic.java.anyType.InterfaceUtil'] = InterfaceUtil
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
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
InterfaceUtil.__index = InterfaceUtil
InterfaceUtil.className = 'InterfaceUtil'
InterfaceUtil.javaClassName = 'org.allbinary.logic.java.anyType.InterfaceUtil'
InterfaceUtil._jinit = (self) ->
  return self
InterfaceUtil.new = (...) ->
  self = setmetatable({}, InterfaceUtil)
  InterfaceUtil._jinit(self, ...)
  return self
InterfaceUtil.viewAll = (myClass, lineBreak) ->
  stringBuffer = StringMaker.new()
  interfaces = myClass\getInterfaces()
  stringBuffer\append(lineBreak)
  stringBuffer\append('Interfaces: ')
  stringBuffer\append(lineBreak)
  for index = 0, (interfaces.n or (#interfaces)) - 1
    stringBuffer\append('Interface: ')
    stringBuffer\append(interfaces[index + 1]\getName())
    stringBuffer\append(lineBreak)
  return tostring(stringBuffer)
InterfaceUtil.getClass = (interfaceName, interfaces) ->
  if (not rawequal(interfaceName, nil)) and (not rawequal(interfaces, nil)) and (interfaces.n or (#interfaces)) > 0
    for index = 0, (interfaces.n or (#interfaces)) - 1
      if interfaces[index + 1]\getName()\indexOf(interfaceName) >= 0
        return interfaces[index + 1]
  return nil
InterfaceUtil.isImplemented_j2_1 = (clazz, anyType) ->
  classes = getmetatable(anyType)\getInterfaces()
  for index = 0, (classes.n or (#classes)) - 1
    if rawequal((clazz.javaClassName or clazz.className)\compareTo(classes[index + 1]\getName()), 0)
      return true
  return false
InterfaceUtil.isImplemented_j2_2 = (className, anyType) ->
  classes = getmetatable(anyType)\getInterfaces()
  for index = 0, (classes.n or (#classes)) - 1
    if rawequal(classes[index + 1]\getName()\indexOf(className), 0)
      return true
  return false
InterfaceUtil.isImplemented = (...) ->
  count = select('#', ...)
  if count == 2
    return InterfaceUtil.isImplemented_j2(...)
  error('No method isImplemented takes ' .. count .. ' arguments')
  return
InterfaceUtil.isImplemented__jdispatcher = InterfaceUtil.isImplemented
InterfaceUtil.isImplemented_j2 = (...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Class'))
    return InterfaceUtil.isImplemented_j2_1(...)
  return InterfaceUtil.isImplemented_j2_2(...)
InterfaceUtil.isImplementedView = (clazz, anyType) ->
  stringBuffer = StringMaker.new()
  classes = getmetatable(anyType)\getInterfaces()
  stringBuffer\append('isImplementedView: \n')
  for index = 0, (classes.n or (#classes)) - 1
    stringBuffer\append((clazz.javaClassName or clazz.className))
    stringBuffer\append(' should be = ')
    stringBuffer\append(classes[index + 1]\getName())
    stringBuffer\append(classes[index + 1]\getName())
    stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  return tostring(stringBuffer)
return InterfaceUtil

