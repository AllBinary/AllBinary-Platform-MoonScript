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
-- package org.allbinary.logic.control.workflow.request
BasicWorkFlow = {}
package.loaded['org.allbinary.logic.control.workflow.request.BasicWorkFlow'] = BasicWorkFlow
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
Calendar = java_lazy('java.util.Calendar')
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
RequestParams = java_lazy('org.allbinary.logic.communication.http.request.RequestParams')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
WorkFlowData = java_lazy('org.allbinary.logic.control.workflow.WorkFlowData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
BasicWorkFlow.javaClassName = 'org.allbinary.logic.control.workflow.request.BasicWorkFlow'
BasicWorkFlow._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.workFlowDoc == nil
    self.workFlowDoc = nil
  if self.workFlowName == nil
    self.workFlowName = nil
  if self.storeName == nil
    self.storeName = nil
  return
BasicWorkFlow._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return BasicWorkFlow._new0(self, ...)
  elseif count == 2
    return BasicWorkFlow._new2(self, ...)
  elseif count == 1
    return BasicWorkFlow._new1(self, ...)
  error('No constructor of BasicWorkFlow takes ' .. count .. ' arguments')
  return
BasicWorkFlow.new = (...) ->
  self = setmetatable({}, BasicWorkFlow)
  BasicWorkFlow._jinit(self, ...)
  return self
BasicWorkFlow._new0 = (self) ->
  BasicWorkFlow._init_fields(self)
  self.workFlowName = StringUtil.getInstance().EMPTY_STRING
  self.workFlowDoc = DomDocumentHelper.create()
  workFlowNode = self.workFlowDoc\createElement(WorkFlowData.getInstance().WORKFLOW)
  self.workFlowDoc\appendChild(workFlowNode)
  return self
BasicWorkFlow._new2 = (self, hashMap, pageContext) ->
  BasicWorkFlow._init_fields(self)
  weblisketSession = WeblisketSession.new(hashMap, pageContext)
  self.storeName = weblisketSession\getStoreName()
  requestHashMap = RequestParams.new(pageContext)\toHashMap()
  self.workFlowName = requestHashMap\get(WorkFlowData.getInstance().NAME)
  self.workFlowDoc = DomDocumentHelper.create(requestHashMap\get(WorkFlowData.getInstance().DATA))
  return self
BasicWorkFlow._new1 = (self, hashMap) ->
  BasicWorkFlow._init_fields(self)
  self.workFlowName = hashMap\get(WorkFlowData.getInstance().NAME)
  self.storeName = hashMap\get(StoreFrontData.getInstance().NAME)
  self.workFlowDoc = DomDocumentHelper.create(hashMap\get(WorkFlowData.getInstance().DATA))
  return self
BasicWorkFlow.getName = =>
  return self.workFlowName
BasicWorkFlow.getStoreName = =>
  return self.storeName
BasicWorkFlow.getKey = =>
  return self\getName()
BasicWorkFlow.toVector = =>
  values = BasicArrayListD.new()
  values\add(self.workFlowName)
  values\add(self.storeName)
  values\add(XmlDocumentHelper.toString(self.workFlowDoc))
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  values\add(time)
  values\add(time)
  return values
BasicWorkFlow.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(WorkFlowData.getInstance().NAME, self.workFlowName)
  hashMap\put(StoreFrontData.getInstance().NAME, self.storeName)
  hashMap\put(WorkFlowData.getInstance().DATA, XmlDocumentHelper.toString(self.workFlowDoc))
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  hashMap\put(EntryData.getInstance().LASTMODIFIED, time)
  return hashMap
BasicWorkFlow.toXmlNode = (document) =>
  jm_fn_3 = ->
    hashMap = self\toHashMap()
    keySet = hashMap\keySet()
    node = document\createElement(WorkFlowData.getInstance().WORKFLOW)
    nameArray = keySet\toArray()
    size = (nameArray.n or (#nameArray))
    for index = 0, size - 1
      name = nameArray[index + 1]
      value = hashMap\get(name)
      node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
    do
      return '__jreturn', node
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'toXmlNode()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicWorkFlow.toXmlDoc = =>
  jm_fn_4 = ->
    do
      return '__jreturn', self.workFlowDoc
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'toXmlDoc()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicWorkFlow.isValid = =>
  jm_fn_5 = ->
    returnBoolean = true
    if rawequal(self.workFlowName, nil)
      returnBoolean = false
    do
      return '__jreturn', returnBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to validate', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicWorkFlow.validationInfo = =>
  jm_fn_6 = ->
    stringBuffer = StringMaker.new()
    if rawequal(self.workFlowName, nil)
      stringBuffer\append('No WorkFlow name specified.')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
    return 'Error Getting Validation Info'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicWorkFlow.toValidationInfoDoc = =>
  return nil
BasicWorkFlow.toValidationInfoNode = (document) =>
  return nil
return BasicWorkFlow

