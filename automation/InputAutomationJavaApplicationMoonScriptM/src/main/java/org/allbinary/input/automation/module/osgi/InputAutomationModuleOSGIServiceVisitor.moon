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
-- package org.allbinary.input.automation.module.osgi
InputAutomationModuleOSGIServiceVisitor = {}
package.loaded['org.allbinary.input.automation.module.osgi.InputAutomationModuleOSGIServiceVisitor'] = InputAutomationModuleOSGIServiceVisitor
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
InputAutomationModuleService = java_lazy('bundle.input.automation.module.InputAutomationModuleService')
InputAutomationJFrame = java_lazy('org.allbinary.input.automation.InputAutomationJFrame')
InputAutomationConfigurationUtil = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil')
InputAutomationModuleFactoryInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
OSGIServiceInterface = java_lazy('org.allbinary.osgi.OSGIServiceInterface')
OSGIServiceVisitorInterface = java_lazy('org.allbinary.osgi.OSGIServiceVisitorInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
InputAutomationModuleOSGIServiceVisitor.__index = InputAutomationModuleOSGIServiceVisitor
InputAutomationModuleOSGIServiceVisitor.className = 'InputAutomationModuleOSGIServiceVisitor'
InputAutomationModuleOSGIServiceVisitor.javaClassName = 'org.allbinary.input.automation.module.osgi.InputAutomationModuleOSGIServiceVisitor'
InputAutomationModuleOSGIServiceVisitor.java_implements = ' OSGIServiceVisitorInterface '
InputAutomationModuleOSGIServiceVisitor.java_interfaces = ->
  return {OSGIServiceVisitorInterface}
InputAutomationModuleOSGIServiceVisitor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
InputAutomationModuleOSGIServiceVisitor._jinit = (self) ->
  InputAutomationModuleOSGIServiceVisitor._init_fields(self)
  return self
InputAutomationModuleOSGIServiceVisitor.new = (...) ->
  self = setmetatable({}, InputAutomationModuleOSGIServiceVisitor)
  InputAutomationModuleOSGIServiceVisitor._jinit(self, ...)
  return self
InputAutomationModuleOSGIServiceVisitor.visit_j1_1 = (anyType) =>
  return self\visit(anyType)
InputAutomationModuleOSGIServiceVisitor.visit_j1_2 = (osgiServiceInterface) =>
  jm_fn_3 = ->
    inputAutomationModuleService = osgiServiceInterface
    inputAutomationModuleInterfaceArray = inputAutomationModuleService\getInputAutomationModuleInterfaceArray()
    for index = 0, (inputAutomationModuleInterfaceArray.n or (#inputAutomationModuleInterfaceArray)) - 1
      InputAutomationJFrame.getInstance()\onAdd(InputAutomationConfigurationUtil.getChangeEvent(inputAutomationModuleInterfaceArray[index + 1]))
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'visit', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InputAutomationModuleOSGIServiceVisitor.visit = (...) =>
  count = select('#', ...)
  if count == 1
    return self\visit_j1(...)
  error('No method visit takes ' .. count .. ' arguments')
  return
InputAutomationModuleOSGIServiceVisitor.visit__jdispatcher = InputAutomationModuleOSGIServiceVisitor.visit
InputAutomationModuleOSGIServiceVisitor.visit_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'OSGIServiceInterface'))
    return InputAutomationModuleOSGIServiceVisitor.visit_j1_2(self, ...)
  return InputAutomationModuleOSGIServiceVisitor.visit_j1_1(self, ...)
return InputAutomationModuleOSGIServiceVisitor

