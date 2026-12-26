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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
InputAutomationModuleConfiguration.__index = InputAutomationModuleConfiguration
InputAutomationModuleConfiguration.className = 'InputAutomationModuleConfiguration'
InputAutomationModuleConfiguration.javaClassName = 'org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration'
InputAutomationModuleConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pInputAutomationModuleConfiguration = CommonStrings.getInstance()
  if self.className_pInputAutomationModuleConfiguration == nil
    self.className_pInputAutomationModuleConfiguration = nil
  if self.name_f_pInputAutomationModuleConfiguration == nil
    self.name_f_pInputAutomationModuleConfiguration = nil
  if self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration == nil
    self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration = nil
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
  self\setClassName((require('allbinary_java').get_class(self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration).javaClassName or require('allbinary_java').get_class(self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration).className))
  return self
InputAutomationModuleConfiguration.init_j2 = (abeClientInformation, node) =>
  nodeList = node\getChildNodes()
  if not rawequal(nodeList, nil)
    classNameNode = DomSearchHelper.getNode(DynamicObjectData.NAME, nodeList)
    if not rawequal(classNameNode, nil)
      self\setClassName(DomNodeHelper.getTextNodeValue(classNameNode))
      self\init(abeClientInformation)
    else
      self.logUtil\putF('Class Node Null', self, self.commonStrings_pInputAutomationModuleConfiguration.INIT)
  else
    self.logUtil\putF(require('allbinary_java').to_string(InputAutomationData.NAME) .. ' Node Has No Children', self, 'Contructor')
  return
InputAutomationModuleConfiguration.init_j1 = (abeClientInformation) =>
  jm_fn_4 = ->
    self.logUtil\putF('Name: ' .. require('allbinary_java').to_string(self\getName()), self, self.commonStrings_pInputAutomationModuleConfiguration.INIT)
    self.logUtil\putF('ClassName: ' .. require('allbinary_java').to_string(self.className_pInputAutomationModuleConfiguration), self, self.commonStrings_pInputAutomationModuleConfiguration.INIT)
    self\setInputAutomationModuleInterface(AbeFactory.getInstance()\getInstance()\getInstance(abeClientInformation, self\getClassName()))
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pInputAutomationModuleConfiguration.EXCEPTION, self, self.commonStrings_pInputAutomationModuleConfiguration.INIT, e)
      error(require('java.lang.RuntimeException').new(), 0)
  if not try_ok
    error(try_error, 0)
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
  return self.name_f_pInputAutomationModuleConfiguration
InputAutomationModuleConfiguration.setName = (name) =>
  self.logUtil\putF('Name: ' .. require('allbinary_java').to_string(name), self, 'setName')
  self.name_f_pInputAutomationModuleConfiguration = name
  return
InputAutomationModuleConfiguration.getClassName = =>
  return self.className_pInputAutomationModuleConfiguration
InputAutomationModuleConfiguration.setClassName = (className) =>
  self.logUtil\putF('ClassName : ' .. require('allbinary_java').to_string(className), self, 'setClassName')
  self.className_pInputAutomationModuleConfiguration = className
  return
InputAutomationModuleConfiguration.getInputAutomationModuleInterface = =>
  return self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration
InputAutomationModuleConfiguration.setInputAutomationModuleInterface = (inputAutomationModuleInterface) =>
  self.logUtil\putF('InputAutomationModuleFactoryInterface : ' .. require('allbinary_java').to_string(inputAutomationModuleInterface), self, 'setInputAutomationModuleInterface')
  self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration = inputAutomationModuleInterface
  self\setName(self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration\getName())
  return
return InputAutomationModuleConfiguration

