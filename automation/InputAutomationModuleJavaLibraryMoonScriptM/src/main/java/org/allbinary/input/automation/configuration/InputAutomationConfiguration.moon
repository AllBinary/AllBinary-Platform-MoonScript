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
-- package org.allbinary.input.automation.configuration
InputAutomationConfiguration = {}
package.loaded['org.allbinary.input.automation.configuration.InputAutomationConfiguration'] = InputAutomationConfiguration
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
File = java_lazy('java.io.File')
List = java_lazy('java.util.List')
JAXBContext = java_lazy('javax.xml.bind.JAXBContext')
Marshaller = java_lazy('javax.xml.bind.Marshaller')
XmlAccessType = java_lazy('javax.xml.bind.annotation.XmlAccessType')
XmlAccessorType = java_lazy('javax.xml.bind.annotation.XmlAccessorType')
XmlElement = java_lazy('javax.xml.bind.annotation.XmlElement')
XmlRootElement = java_lazy('javax.xml.bind.annotation.XmlRootElement')
XmlType = java_lazy('javax.xml.bind.annotation.XmlType')
DomDocumentFileHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentFileHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
InputAutomationModuleConfiguration = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
FileWrapperUtil = java_lazy('org.allbinary.logic.io.file.FileWrapperUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Document = java_lazy('org.w3c.dom.Document')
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
InputAutomationConfiguration.__index = InputAutomationConfiguration
InputAutomationConfiguration.className = 'InputAutomationConfiguration'
InputAutomationConfiguration.javaClassName = 'org.allbinary.input.automation.configuration.InputAutomationConfiguration'
InputAutomationConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.installed_pInputAutomationConfiguration == nil
    self.installed_pInputAutomationConfiguration = false
  if self.inputAutomationModuleConfigurationList_pInputAutomationConfiguration == nil
    self.inputAutomationModuleConfigurationList_pInputAutomationConfiguration = nil
  return
InputAutomationConfiguration._jinit = (self) ->
  InputAutomationConfiguration._init_fields(self)
  return self
InputAutomationConfiguration.new = (...) ->
  self = setmetatable({}, InputAutomationConfiguration)
  InputAutomationConfiguration._jinit(self, ...)
  return self
InputAutomationConfiguration.getFile = ->
  return File.new(InputAutomationConfiguration.FILENAME)
InputAutomationConfiguration.isInstalled = =>
  return self.installed_pInputAutomationConfiguration
InputAutomationConfiguration.setInstalled = (installed) =>
  self.installed_pInputAutomationConfiguration = installed
  self.logUtil\putF('Installed: ' .. require('allbinary_java').to_string(installed), self, 'setIntalled')
  return
InputAutomationConfiguration.getInputAutomationModuleConfigurationList = =>
  return self.inputAutomationModuleConfigurationList_pInputAutomationConfiguration
InputAutomationConfiguration.save = =>
  document = DomDocumentHelper.create()
  file = File.new(InputAutomationConfiguration.FILENAME)
  FileUtil.getInstance()\copy(AbPath.new(file\getAbsolutePath(), StringUtil.getInstance().EMPTY_STRING), AbPath.new(require('allbinary_java').to_string(file\getAbsolutePath()) .. '.bak.xml', StringUtil.getInstance().EMPTY_STRING))
  jaxbContext = JAXBContext.newInstance(InputAutomationConfiguration)
  marshaller = jaxbContext\createMarshaller()
  marshaller\setProperty(Marshaller.JAXB_FORMATTED_OUTPUT, true)
  marshaller\marshal(self, document)
  DomDocumentFileHelper.save(FileWrapperUtil.wrapFile(file), document)
  return
InputAutomationConfiguration.FILENAME = 'InputAutomationConfig.xml'
return InputAutomationConfiguration

