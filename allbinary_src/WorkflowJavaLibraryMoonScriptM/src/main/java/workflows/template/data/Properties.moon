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
Properties = {}
package.loaded['workflows.template.data.Properties'] = Properties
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
TagSupport = java_lazy('javax.servlet.jsp.tagext.TagSupport')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
Properties.__index = Properties
Properties.className = 'Properties'
Properties.javaClassName = 'workflows.template.data.Properties'
Properties._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.propertiesHashMap == nil
    self.propertiesHashMap = nil
  return
Properties._jinit = (self) ->
  Properties._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
    self.logUtil\putF('Start/Tag', self, self.commonStrings.CONSTRUCTOR)
  self.propertiesHashMap = StdUtil.getInstance()\createHashMap()
  return self
Properties.new = (...) ->
  self = setmetatable({}, Properties)
  Properties._jinit(self, ...)
  return self
Properties.getPropertiesHashMap = =>
  return self.propertiesHashMap
Properties.doEndTag = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
    self.logUtil\putF('Tag Ended', self, 'doEndTag')
  self.propertiesHashMap = StdUtil.getInstance()\createHashMap()
  return TagSupport.EVAL_PAGE
return Properties

