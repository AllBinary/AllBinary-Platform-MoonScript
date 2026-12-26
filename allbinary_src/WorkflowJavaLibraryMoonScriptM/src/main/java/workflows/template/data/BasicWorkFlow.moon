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
    self.logUtil\putF('Properties: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(propertiesHashMap)), self, 'BasicWorkFlow()')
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
    return require('java.lang.Integer').valueOf(TagSupport.EVAL_BODY_INCLUDE)
  else
    self.pageContext\getOut()\print(self.validationDomNodeInterface\validationInfo())
    return require('java.lang.Integer').valueOf(TagSupport.SKIP_BODY)
  return
return BasicWorkFlow

