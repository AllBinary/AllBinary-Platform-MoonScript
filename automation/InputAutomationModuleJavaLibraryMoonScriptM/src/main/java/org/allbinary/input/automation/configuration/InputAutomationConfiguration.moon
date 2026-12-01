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
InputAutomationConfiguration.__index = InputAutomationConfiguration
InputAutomationConfiguration.className = 'InputAutomationConfiguration'
InputAutomationConfiguration.javaClassName = 'org.allbinary.input.automation.configuration.InputAutomationConfiguration'
InputAutomationConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.installed == nil
    self.installed = false
  if self.inputAutomationModuleConfigurationList == nil
    self.inputAutomationModuleConfigurationList = nil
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
  return self.installed
InputAutomationConfiguration.setInstalled = (installed) =>
  self.installed = installed
  self.logUtil\putF(require('allbinary_java').to_string('Installed: ') .. require('allbinary_java').to_string(installed), self, 'setIntalled')
  return
InputAutomationConfiguration.getInputAutomationModuleConfigurationList = =>
  return self.inputAutomationModuleConfigurationList
InputAutomationConfiguration.save = =>
  document = DomDocumentHelper.create()
  file = File.new(InputAutomationConfiguration.FILENAME)
  FileUtil.getInstance()\copy(AbPath.new(file\getAbsolutePath(), StringUtil.getInstance().EMPTY_STRING), AbPath.new(require('allbinary_java').to_string(file\getAbsolutePath()) .. require('allbinary_java').to_string('.bak.xml'), StringUtil.getInstance().EMPTY_STRING))
  jaxbContext = JAXBContext.newInstance(InputAutomationConfiguration)
  marshaller = jaxbContext\createMarshaller()
  marshaller\setProperty(Marshaller.JAXB_FORMATTED_OUTPUT, true)
  marshaller\marshal(self, document)
  DomDocumentFileHelper.save(FileWrapperUtil.wrapFile(file), document)
  return
InputAutomationConfiguration.FILENAME = 'InputAutomationConfig.xml'
return InputAutomationConfiguration

