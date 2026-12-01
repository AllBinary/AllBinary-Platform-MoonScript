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
InputAutomationModuleFactoryFactory.__index = InputAutomationModuleFactoryFactory
InputAutomationModuleFactoryFactory.className = 'InputAutomationModuleFactoryFactory'
InputAutomationModuleFactoryFactory.javaClassName = 'org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory'
InputAutomationModuleFactoryFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.hashMap == nil
    self.hashMap = nil
  if self.defaultListModelHelper == nil
    self.defaultListModelHelper = nil
  if self.helpSetListenerInterface == nil
    self.helpSetListenerInterface = nil
  return
InputAutomationModuleFactoryFactory._jinit = (self, inputAutomationModuleConfigurations, helpSetListenerInterface) ->
  InputAutomationModuleFactoryFactory._init_fields(self)
  self.helpSetListenerInterface = helpSetListenerInterface
  self.defaultListModelHelper = DefaultListModelHelper.new()
  self.hashMap = StdUtil.getInstance()\createHashMap()
  collection = inputAutomationModuleConfigurations\getHashMap()\values()
  iterator = collection\iterator()
  inputAutomationModuleConfiguration = nil
  while iterator\hasNext()
    inputAutomationModuleConfiguration = iterator\next()
    self\add(inputAutomationModuleConfiguration)
  self.defaultListModelHelper\initDefaultModelList()
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Loaded ') .. require('allbinary_java').to_string(self.hashMap\size())) .. require('allbinary_java').to_string('/')) .. require('allbinary_java').to_string(self.defaultListModelHelper\getListModel()\getSize())) .. require('allbinary_java').to_string(' Input Automation Modules'), self, 'Contructor')
  return self
InputAutomationModuleFactoryFactory.new = (...) ->
  self = setmetatable({}, InputAutomationModuleFactoryFactory)
  InputAutomationModuleFactoryFactory._jinit(self, ...)
  return self
InputAutomationModuleFactoryFactory.add = (inputAutomationModuleConfiguration) =>
  inputAutomationModuleInterface = inputAutomationModuleConfiguration\getInputAutomationModuleInterface()
  self.hashMap\put(inputAutomationModuleConfiguration\getName(), inputAutomationModuleInterface)
  self.defaultListModelHelper\add(inputAutomationModuleConfiguration\getName())
  helpSet = inputAutomationModuleInterface\getHelpSet()
  if not (JavaHelpSetNotifier.isNotified(helpSet))
    helpSetEvent = HelpSetEvent.new(self, helpSet, HelpSetEvent.HELPSET_ADDED)
    self.helpSetListenerInterface\helpSetAdded(helpSetEvent)
  return
InputAutomationModuleFactoryFactory.getListModel = =>
  return self.defaultListModelHelper\getListModel()
InputAutomationModuleFactoryFactory.getInstance = (moduleName) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(require('allbinary_java').to_string('Getting Module: ') .. require('allbinary_java').to_string(moduleName), self, commonStrings.GET_INSTANCE)
  inputAutomationModuleFactoryInterface = self.hashMap\get(moduleName)
  if rawequal(inputAutomationModuleFactoryInterface, nil)
    self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string('Module: ') .. require('allbinary_java').to_string(moduleName)) .. require('allbinary_java').to_string(' was null'), self, commonStrings.GET_INSTANCE)
  return inputAutomationModuleFactoryInterface
return InputAutomationModuleFactoryFactory

