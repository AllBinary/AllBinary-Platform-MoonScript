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
-- package org.allbinary.input.automation.module.configuration
InputAutomationModuleConfiguration = {}
package.loaded['org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration'] = InputAutomationModuleConfiguration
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
XmlAccessType = java_lazy('javax.xml.bind.annotation.XmlAccessType')
XmlAccessorType = java_lazy('javax.xml.bind.annotation.XmlAccessorType')
XmlElement = java_lazy('javax.xml.bind.annotation.XmlElement')
XmlRootElement = java_lazy('javax.xml.bind.annotation.XmlRootElement')
XmlType = java_lazy('javax.xml.bind.annotation.XmlType')
DynamicObjectData = java_lazy('org.allbinary.business.DynamicObjectData')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
InputAutomationData = java_lazy('org.allbinary.input.automation.InputAutomationData')
InputAutomationModuleData = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleData')
InputAutomationModuleFactoryInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeFactory = java_lazy('org.allbinary.logic.system.loader.AbeFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
InputAutomationModuleConfiguration.__index = InputAutomationModuleConfiguration
InputAutomationModuleConfiguration.className = 'InputAutomationModuleConfiguration'
InputAutomationModuleConfiguration.javaClassName = 'org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration'
InputAutomationModuleConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.className == nil
    self.className = nil
  if self.name_f == nil
    self.name_f = nil
  if self.inputAutomationModuleInterface == nil
    self.inputAutomationModuleInterface = nil
  return
InputAutomationModuleConfiguration._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return InputAutomationModuleConfiguration._new0(self, ...)
  elseif count == 2
    return InputAutomationModuleConfiguration._new2(self, ...)
  elseif count == 3
    return InputAutomationModuleConfiguration._new3(self, ...)
  elseif count == 1
    return InputAutomationModuleConfiguration._new1(self, ...)
  error('No constructor of InputAutomationModuleConfiguration takes ' .. count .. ' arguments')
  return
InputAutomationModuleConfiguration.new = (...) ->
  self = setmetatable({}, InputAutomationModuleConfiguration)
  InputAutomationModuleConfiguration._jinit(self, ...)
  return self
InputAutomationModuleConfiguration._new0 = (self) ->
  InputAutomationModuleConfiguration._init_fields(self)
  return self
InputAutomationModuleConfiguration._new2 = (self, abeClientInformation, node) ->
  InputAutomationModuleConfiguration._init_fields(self)
  self\init(abeClientInformation, node)
  return self
InputAutomationModuleConfiguration._new3 = (self, abeClientInformation, name, className) ->
  InputAutomationModuleConfiguration._init_fields(self)
  self\setName(name)
  self\setClassName(className)
  self\init(abeClientInformation)
  return self
InputAutomationModuleConfiguration._new1 = (self, inputAutomationModuleInterface) ->
  InputAutomationModuleConfiguration._init_fields(self)
  self\setInputAutomationModuleInterface(inputAutomationModuleInterface)
  self\setClassName((getmetatable(self.inputAutomationModuleInterface).javaClassName or getmetatable(self.inputAutomationModuleInterface).className))
  return self
InputAutomationModuleConfiguration.init_j2 = (abeClientInformation, node) =>
  nodeList = node\getChildNodes()
  if not rawequal(nodeList, nil)
    classNameNode = DomSearchHelper.getNode(DynamicObjectData.NAME, nodeList)
    if not rawequal(classNameNode, nil)
      self\setClassName(DomNodeHelper.getTextNodeValue(classNameNode))
      self\init(abeClientInformation)
    else
      self.logUtil\putF('Class Node Null', self, self.commonStrings.INIT)
  else
    self.logUtil\putF(require('allbinary_java').to_string(InputAutomationData.NAME) .. require('allbinary_java').to_string(' Node Has No Children'), self, 'Contructor')
  return
InputAutomationModuleConfiguration.init_j1 = (abeClientInformation) =>
  jm_fn_4 = ->
    self.logUtil\putF(require('allbinary_java').to_string('Name: ') .. require('allbinary_java').to_string(self\getName()), self, self.commonStrings.INIT)
    self.logUtil\putF(require('allbinary_java').to_string('ClassName: ') .. require('allbinary_java').to_string(self.className), self, self.commonStrings.INIT)
    self\setInputAutomationModuleInterface(AbeFactory.getInstance()\getInstance()\getInstance(abeClientInformation, self\getClassName()))
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
    error(require('java.lang.RuntimeException').new(), 0)
  return
InputAutomationModuleConfiguration.init = (...) =>
  count = select('#', ...)
  if count == 2
    return self\init_j2(...)
  if count == 1
    return self\init_j1(...)
  error('No method init takes ' .. count .. ' arguments')
  return
InputAutomationModuleConfiguration.init__jdispatcher = InputAutomationModuleConfiguration.init
InputAutomationModuleConfiguration.toDomNode = (document) =>
  node = document\createElement(InputAutomationModuleData.NAME)
  classNameNode = ModDomHelper.createTextNode(document, DynamicObjectData.NAME, self\getClassName())
  node\appendChild(classNameNode)
  return node
InputAutomationModuleConfiguration.getName = =>
  return self.name_f
InputAutomationModuleConfiguration.setName = (name) =>
  self.logUtil\putF(require('allbinary_java').to_string('Name: ') .. require('allbinary_java').to_string(name), self, 'setName')
  self.name_f = name
  return
InputAutomationModuleConfiguration.getClassName = =>
  return self.className
InputAutomationModuleConfiguration.setClassName = (className) =>
  self.logUtil\putF(require('allbinary_java').to_string('ClassName : ') .. require('allbinary_java').to_string(className), self, 'setClassName')
  self.className = className
  return
InputAutomationModuleConfiguration.getInputAutomationModuleInterface = =>
  return self.inputAutomationModuleInterface
InputAutomationModuleConfiguration.setInputAutomationModuleInterface = (inputAutomationModuleInterface) =>
  self.logUtil\putF(require('allbinary_java').to_string('InputAutomationModuleFactoryInterface : ') .. require('allbinary_java').to_string(inputAutomationModuleInterface), self, 'setInputAutomationModuleInterface')
  self.inputAutomationModuleInterface = inputAutomationModuleInterface
  self\setName(self.inputAutomationModuleInterface\getName())
  return
return InputAutomationModuleConfiguration

