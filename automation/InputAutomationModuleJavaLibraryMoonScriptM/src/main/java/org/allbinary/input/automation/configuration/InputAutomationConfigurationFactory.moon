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
    logUtil\putF('isInstalled: ' .. require('allbinary_java').to_string(self.inputAutomationConfiguration\isInstalled()) .. ' inputAutomationModuleConfigurationList: ' .. require('allbinary_java').to_string(inputAutomationModuleConfigurationList), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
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

