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
-- package org.allbinary.logic.io.file.visitor
BooleanFileVisitor = {}
package.loaded['org.allbinary.logic.io.file.visitor.BooleanFileVisitor'] = BooleanFileVisitor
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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
VisitorInterface = java_lazy('org.allbinary.logic.util.visitor.VisitorInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
BooleanFileVisitor.__index = BooleanFileVisitor
BooleanFileVisitor.className = 'BooleanFileVisitor'
BooleanFileVisitor.javaClassName = 'org.allbinary.logic.io.file.visitor.BooleanFileVisitor'
BooleanFileVisitor.java_implements = ' VisitorInterface '
BooleanFileVisitor.java_interfaces = ->
  return {VisitorInterface}
BooleanFileVisitor._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  if self.filterStringBasicArrayList == nil
    self.filterStringBasicArrayList = nil
  return
BooleanFileVisitor._jinit = (self, filterStringBasicArrayList) ->
  BooleanFileVisitor._init_fields(self)
  self\setFilterStringBasicArrayList(filterStringBasicArrayList)
  PreLogUtil.put(require('allbinary_java').to_string('Filter BasicArrayList: ') .. require('allbinary_java').to_string(tostring(self\getFilterStringBasicArrayList())), self, self.commonStrings.CONSTRUCTOR)
  return self
BooleanFileVisitor.new = (...) ->
  self = setmetatable({}, BooleanFileVisitor)
  BooleanFileVisitor._jinit(self, ...)
  return self
BooleanFileVisitor.visit_j1_1 = (anyType) =>
  return self\visit(anyType)
BooleanFileVisitor.visit_j1_2 = (file) =>
  list = self\getFilterStringBasicArrayList()
  size = list\size()
  nextFileFilterString = nil
  for index = 0, size - 1
    nextFileFilterString = list\get(index)
    if self\visit(file, nextFileFilterString)
      return true
  return false
BooleanFileVisitor.getFilterStringBasicArrayList = =>
  return self.filterStringBasicArrayList
BooleanFileVisitor.setFilterStringBasicArrayList = (filterStringBasicArrayList) =>
  self.filterStringBasicArrayList = filterStringBasicArrayList
  return
BooleanFileVisitor.visit_j2 = (file, fileNameString) =>
  return false
BooleanFileVisitor.visit = (...) =>
  count = select('#', ...)
  if count == 1
    return self\visit_j1(...)
  if count == 2
    return self\visit_j2(...)
  error('No method visit takes ' .. count .. ' arguments')
  return
BooleanFileVisitor.visit__jdispatcher = BooleanFileVisitor.visit
BooleanFileVisitor.visit_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbFile'))
    return BooleanFileVisitor.visit_j1_2(self, ...)
  return BooleanFileVisitor.visit_j1_1(self, ...)
return BooleanFileVisitor

