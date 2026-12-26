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
InputAutomationModuleFactoryFactory = {}
package.loaded['org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory'] = InputAutomationModuleFactoryFactory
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
Collection = java_lazy('java.util.Collection')
HashMap = java_lazy('java.util.HashMap')
Iterator = java_lazy('java.util.Iterator')
HelpSet = java_lazy('javax.help.HelpSet')
HelpSetEvent = java_lazy('javax.help.event.HelpSetEvent')
HelpSetListener = java_lazy('javax.help.event.HelpSetListener')
ListModel = java_lazy('javax.swing.ListModel')
InputAutomationModuleConfiguration = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration')
InputAutomationModuleConfigurations = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
JavaHelpSetNotifier = java_lazy('org.allbinary.logic.java.help.JavaHelpSetNotifier')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
DefaultListModelHelper = java_lazy('org.allbinary.input.automation.module.DefaultListModelHelper')
InputAutomationModuleFactoryInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface')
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
InputAutomationModuleFactoryFactory.__index = InputAutomationModuleFactoryFactory
InputAutomationModuleFactoryFactory.className = 'InputAutomationModuleFactoryFactory'
InputAutomationModuleFactoryFactory.javaClassName = 'org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory'
InputAutomationModuleFactoryFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.hashMap_pInputAutomationModuleFactoryFactory == nil
    self.hashMap_pInputAutomationModuleFactoryFactory = nil
  if self.defaultListModelHelper_pInputAutomationModuleFactoryFactory == nil
    self.defaultListModelHelper_pInputAutomationModuleFactoryFactory = nil
  if self.helpSetListenerInterface_pInputAutomationModuleFactoryFactory == nil
    self.helpSetListenerInterface_pInputAutomationModuleFactoryFactory = nil
  return
InputAutomationModuleFactoryFactory._jinit = (self, inputAutomationModuleConfigurations, helpSetListenerInterface) ->
  InputAutomationModuleFactoryFactory._init_fields(self)
  self.helpSetListenerInterface_pInputAutomationModuleFactoryFactory = helpSetListenerInterface
  self.defaultListModelHelper_pInputAutomationModuleFactoryFactory = DefaultListModelHelper.new()
  self.hashMap_pInputAutomationModuleFactoryFactory = StdUtil.getInstance()\createHashMap()
  collection = inputAutomationModuleConfigurations\getHashMap()\values()
  iterator = collection\iterator()
  inputAutomationModuleConfiguration = nil
  while iterator\hasNext()
    inputAutomationModuleConfiguration = iterator\next()
    self\add(inputAutomationModuleConfiguration)
  self.defaultListModelHelper_pInputAutomationModuleFactoryFactory\initDefaultModelList()
  self.logUtil\putF('Loaded ' .. require('allbinary_java').to_string(self.hashMap_pInputAutomationModuleFactoryFactory\size()) .. '/' .. require('allbinary_java').to_string(self.defaultListModelHelper_pInputAutomationModuleFactoryFactory\getListModel()\getSize()) .. ' Input Automation Modules', self, 'Contructor')
  return self
InputAutomationModuleFactoryFactory.new = (...) ->
  self = setmetatable({}, InputAutomationModuleFactoryFactory)
  InputAutomationModuleFactoryFactory._jinit(self, ...)
  return self
InputAutomationModuleFactoryFactory.add = (inputAutomationModuleConfiguration) =>
  inputAutomationModuleInterface = inputAutomationModuleConfiguration\getInputAutomationModuleInterface()
  self.hashMap_pInputAutomationModuleFactoryFactory\put(inputAutomationModuleConfiguration\getName(), inputAutomationModuleInterface)
  self.defaultListModelHelper_pInputAutomationModuleFactoryFactory\add(inputAutomationModuleConfiguration\getName())
  helpSet = inputAutomationModuleInterface\getHelpSet()
  if not (JavaHelpSetNotifier.isNotified(helpSet))
    helpSetEvent = HelpSetEvent.new(self, helpSet, HelpSetEvent.HELPSET_ADDED)
    self.helpSetListenerInterface_pInputAutomationModuleFactoryFactory\helpSetAdded(helpSetEvent)
  return
InputAutomationModuleFactoryFactory.getListModel = =>
  return self.defaultListModelHelper_pInputAutomationModuleFactoryFactory\getListModel()
InputAutomationModuleFactoryFactory.getInstance = (moduleName) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF('Getting Module: ' .. require('allbinary_java').to_string(moduleName), self, commonStrings.GET_INSTANCE)
  inputAutomationModuleFactoryInterface = self.hashMap_pInputAutomationModuleFactoryFactory\get(moduleName)
  if rawequal(inputAutomationModuleFactoryInterface, nil)
    self.logUtil\putF('Module: ' .. require('allbinary_java').to_string(moduleName) .. ' was null', self, commonStrings.GET_INSTANCE)
  return inputAutomationModuleFactoryInterface
return InputAutomationModuleFactoryFactory

