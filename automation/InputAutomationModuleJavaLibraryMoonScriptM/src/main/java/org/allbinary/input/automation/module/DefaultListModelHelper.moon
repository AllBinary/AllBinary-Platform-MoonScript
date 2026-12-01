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
-- package org.allbinary.input.automation.module
DefaultListModelHelper = {}
package.loaded['org.allbinary.input.automation.module.DefaultListModelHelper'] = DefaultListModelHelper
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DefaultListModel = java_lazy('javax.swing.DefaultListModel')
ListModel = java_lazy('javax.swing.ListModel')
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
DefaultListModelHelper.__index = DefaultListModelHelper
DefaultListModelHelper.className = 'DefaultListModelHelper'
DefaultListModelHelper.javaClassName = 'org.allbinary.input.automation.module.DefaultListModelHelper'
DefaultListModelHelper._init_fields = =>
  if self.defaultListModel == nil
    self.defaultListModel = nil
  if self.vector == nil
    self.vector = nil
  return
DefaultListModelHelper._jinit = (self) ->
  DefaultListModelHelper._init_fields(self)
  self.vector = BasicArrayListD.new()
  self.defaultListModel = DefaultListModel.new()
  return self
DefaultListModelHelper.new = (...) ->
  self = setmetatable({}, DefaultListModelHelper)
  DefaultListModelHelper._jinit(self, ...)
  return self
DefaultListModelHelper.initDefaultModelList = =>
  self.defaultListModel = DefaultListModel.new()
  size = self.vector\size()
  for index = 0, size - 1
    moduleName = self.vector\get(index)
    self.defaultListModel\addElement(moduleName)
  return
DefaultListModelHelper.getListModel = =>
  return self.defaultListModel
DefaultListModelHelper.add = (string_) =>
  self.vector\add(string_)
  return
DefaultListModelHelper.remove = (string_) =>
  self.vector\remove(string_)
  return
return DefaultListModelHelper

