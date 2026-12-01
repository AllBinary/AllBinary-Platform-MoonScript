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
-- package org.allbinary.logic.control.workflow
StoreTagWorkFlowFactory = {}
package.loaded['org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory'] = StoreTagWorkFlowFactory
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
DynamicObjectData = java_lazy('org.allbinary.business.DynamicObjectData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeFactory = java_lazy('org.allbinary.logic.system.loader.AbeFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
StoreWorkFlowInterface = java_lazy('org.allbinary.logic.control.workflow.StoreWorkFlowInterface')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
StoreTagWorkFlowFactory.__index = StoreTagWorkFlowFactory
StoreTagWorkFlowFactory.className = 'StoreTagWorkFlowFactory'
StoreTagWorkFlowFactory.javaClassName = 'org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory'
StoreTagWorkFlowFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
StoreTagWorkFlowFactory.getInstance = ->
  return StoreTagWorkFlowFactory.instance_f
StoreTagWorkFlowFactory.getInstance__static = StoreTagWorkFlowFactory.getInstance
StoreTagWorkFlowFactory._jinit = (self) ->
  StoreTagWorkFlowFactory._init_fields(self)
  return self
StoreTagWorkFlowFactory.new = (...) ->
  self = setmetatable({}, StoreTagWorkFlowFactory)
  StoreTagWorkFlowFactory._jinit(self, ...)
  return self
StoreTagWorkFlowFactory.getInstance = (abeClientInformation, propertiesHashMap, pageContext) =>
  jm_fn_3 = ->
    workFlowClassName = propertiesHashMap\get(DynamicObjectData.NAME)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Creating WorkFlow: ')
      stringBuffer\append(workFlowClassName)
      stringBuffer\append('->')
      stringBuffer\append((getmetatable(StoreTagWorkFlowFactory.instance_f).javaClassName or getmetatable(StoreTagWorkFlowFactory.instance_f).className))
      commonStrings = CommonStrings.getInstance()
      self.logUtil\putF(tostring(stringBuffer), self, commonStrings.GET_INSTANCE)
    params = java_new_array(nil, 2)
    classes = java_new_array(nil, 2)
    classes[1] = getmetatable(propertiesHashMap)
    classes[2] = AbeFactory.getInstance()\getClass(abeClientInformation, 'javax.servlet.jsp.PageContext')
    params[1] = propertiesHashMap
    params[2] = pageContext
    do
      return '__jreturn', AbeFactory.getInstance()\getInstance(abeClientInformation, workFlowClassName, classes, params)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      workFlowClassName = propertiesHashMap\get(DynamicObjectData.NAME)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Error Creating WorkFlow: ')
      stringBuffer\append(workFlowClassName)
      stringBuffer\append('->')
      stringBuffer\append((getmetatable(StoreTagWorkFlowFactory.instance_f).javaClassName or getmetatable(StoreTagWorkFlowFactory.instance_f).className))
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(tostring(stringBuffer), self, commonStrings.GET_INSTANCE, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreTagWorkFlowFactory.getInstance__instance = StoreTagWorkFlowFactory.getInstance
StoreTagWorkFlowFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return StoreTagWorkFlowFactory.getInstance__static()
  return StoreTagWorkFlowFactory.getInstance__instance(...)
StoreTagWorkFlowFactory.instance_f = StoreTagWorkFlowFactory.new()
return StoreTagWorkFlowFactory

