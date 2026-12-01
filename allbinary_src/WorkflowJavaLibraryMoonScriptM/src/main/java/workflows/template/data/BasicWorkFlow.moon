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
-- package workflows.template.data
BasicWorkFlow = {}
package.loaded['workflows.template.data.BasicWorkFlow'] = BasicWorkFlow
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
HashMap = java_lazy('java.util.HashMap')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
TagSupport = java_lazy('javax.servlet.jsp.tagext.TagSupport')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ValidationComponentInterface = java_lazy('org.allbinary.logic.control.validate.ValidationComponentInterface')
WorkFlowData = java_lazy('org.allbinary.logic.control.workflow.WorkFlowData')
WorkFlowInterface = java_lazy('org.allbinary.logic.control.workflow.WorkFlowInterface')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
TransformFactory = java_lazy('org.allbinary.logic.visual.transform.TransformFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
BasicWorkFlow.__index = BasicWorkFlow
BasicWorkFlow.className = 'BasicWorkFlow'
BasicWorkFlow.javaClassName = 'workflows.template.data.BasicWorkFlow'
BasicWorkFlow.java_implements = ' WorkFlowInterface '
BasicWorkFlow.java_interfaces = ->
  return {WorkFlowInterface}
BasicWorkFlow._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  if self.validationDomNodeInterface == nil
    self.validationDomNodeInterface = nil
  if self.propertiesHashMap == nil
    self.propertiesHashMap = nil
  if self.pageContext == nil
    self.pageContext = nil
  return
BasicWorkFlow._jinit = (self, propertiesHashMap, pageContext) ->
  BasicWorkFlow._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().WORKFLOW)
    self.logUtil\putF(require('allbinary_java').to_string('Properties: ') .. require('allbinary_java').to_string(tostring(propertiesHashMap)), self, 'BasicWorkFlow()')
  self.propertiesHashMap = propertiesHashMap
  self.pageContext = pageContext
  self.validationDomNodeInterface = TransformFactory.getInstance()\getInstance(self.abeClientInformation, propertiesHashMap, pageContext)
  return self
BasicWorkFlow.new = (...) ->
  self = setmetatable({}, BasicWorkFlow)
  BasicWorkFlow._jinit(self, ...)
  return self
BasicWorkFlow.getName = =>
  return self\getPropertiesHashMap()\get(WorkFlowData.getInstance().NAME)
BasicWorkFlow.getPropertiesHashMap = =>
  return self.propertiesHashMap
BasicWorkFlow.getPageContext = =>
  return self.pageContext
BasicWorkFlow.process = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().WORKFLOW)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.PROCESS)
  if self.validationDomNodeInterface\isValid()
    self.pageContext\getOut()\print(self.validationDomNodeInterface\view())
    return tostring(TagSupport.EVAL_BODY_INCLUDE)
  else
    self.pageContext\getOut()\print(self.validationDomNodeInterface\validationInfo())
    return tostring(TagSupport.SKIP_BODY)
  return
return BasicWorkFlow

