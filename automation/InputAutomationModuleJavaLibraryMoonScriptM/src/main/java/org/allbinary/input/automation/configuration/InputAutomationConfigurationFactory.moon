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
InputAutomationConfigurationFactory = {}
package.loaded['org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory'] = InputAutomationConfigurationFactory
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
FileInputStream = java_lazy('java.io.FileInputStream')
List = java_lazy('java.util.List')
JAXBContext = java_lazy('javax.xml.bind.JAXBContext')
JAXBElement = java_lazy('javax.xml.bind.JAXBElement')
Unmarshaller = java_lazy('javax.xml.bind.Unmarshaller')
StreamSource = java_lazy('javax.xml.transform.stream.StreamSource')
InputAutomationModuleConfiguration = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
InputAutomationConfiguration = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfiguration')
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
InputAutomationConfigurationFactory.__index = InputAutomationConfigurationFactory
InputAutomationConfigurationFactory.className = 'InputAutomationConfigurationFactory'
InputAutomationConfigurationFactory.javaClassName = 'org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory'
InputAutomationConfigurationFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.inputAutomationConfiguration = nil
  return
InputAutomationConfigurationFactory.getInstance = ->
  return InputAutomationConfigurationFactory.instance_f
InputAutomationConfigurationFactory._jinit = (self) ->
  InputAutomationConfigurationFactory._init_fields(self)
  return self
InputAutomationConfigurationFactory.new = (...) ->
  self = setmetatable({}, InputAutomationConfigurationFactory)
  InputAutomationConfigurationFactory._jinit(self, ...)
  return self
InputAutomationConfigurationFactory.init = (abeClientInformation) =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  INPUT_AUTOMATION_CONFIGURATION = 'InputAutomationConfiguration'
  file = InputAutomationConfiguration.getFile()
  if file\isFile()
    logUtil\putF('LoadingConfiguration', INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
    jaxbContext = JAXBContext.newInstance(InputAutomationConfiguration)
    unmarshaller = jaxbContext\createUnmarshaller()
    root = unmarshaller\unmarshal(StreamSource.new(FileInputStream.new(file)), InputAutomationConfiguration)
    self.inputAutomationConfiguration = root\getValue()
    inputAutomationModuleConfigurationList = self.inputAutomationConfiguration\getInputAutomationModuleConfigurationList()
    logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('isInstalled: ') .. require('allbinary_java').to_string(self.inputAutomationConfiguration\isInstalled())) .. require('allbinary_java').to_string(' inputAutomationModuleConfigurationList: ')) .. require('allbinary_java').to_string(inputAutomationModuleConfigurationList), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
    if not rawequal(inputAutomationModuleConfigurationList, nil)
      size = inputAutomationModuleConfigurationList\size()
      inputAutomationModuleConfiguration = nil
      for index = 0, size - 1
        inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList\get(index)
        inputAutomationModuleConfiguration\init(abeClientInformation)
    logUtil\putF('LoadedConfiguration', INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
  else
    logUtil\putF('New Configuration', INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
    self.inputAutomationConfiguration = InputAutomationConfiguration.new()
  return
InputAutomationConfigurationFactory.instance_f = InputAutomationConfigurationFactory.new()
return InputAutomationConfigurationFactory

