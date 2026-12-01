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
-- package org.allbinary.logic.communication.log.config.type
LogConfigTypes = {}
package.loaded['org.allbinary.logic.communication.log.config.type.LogConfigTypes'] = LogConfigTypes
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
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
LoggingInitInfo = java_lazy('org.allbinary.logic.communication.log.config.LoggingInitInfo')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Node = java_lazy('org.w3c.dom.Node')
LogConfigType = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigType')
LogConfigTypeData = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeData')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
LogConfigTypes.__index = LogConfigTypes
LogConfigTypes.className = 'LogConfigTypes'
LogConfigTypes.javaClassName = 'org.allbinary.logic.communication.log.config.type.LogConfigTypes'
LogConfigTypes._jinit = (self) ->
  return self
LogConfigTypes.new = (...) ->
  self = setmetatable({}, LogConfigTypes)
  LogConfigTypes._jinit(self, ...)
  return self
LogConfigTypes.init = ->
  jm_fn_4 = ->
    PreLogUtil.put('Initialize LogconfigTypes', 'LogConfigTypes', 'init()')
    LogConfigTypeFactory.getInstance()
    loggingInitInfo = LoggingInitInfo.new()
    logConfigTypeVector = loggingInitInfo\getTypeList()
    PreLogUtil.put(require('allbinary_java').to_string('Number Of Log Configs: ') .. require('allbinary_java').to_string(loggingInitInfo\getNumberOfLogConfigs()), 'LogConfigTypes', 'init()')
    PreLogUtil.put(require('allbinary_java').to_string('Number Of Log Config Type Names: ') .. require('allbinary_java').to_string(logConfigTypeVector\size()), 'LogConfigTypes', 'init()')
    LogConfigTypes.LOGGING\addAllList(logConfigTypeVector)
    LogConfigTypes.LOGGING\add(LogConfigTypeFactory.getInstance().NETBEANS_MODULE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putSE('Unable to initialize LogConfigTypes', 'LogConfigTypes', 'init()', e)
  return
LogConfigTypes.getInstance = (node) ->
  nameValueNode = DomSearchHelper.getNode(LogConfigTypeData.getInstance().NAME, node\getChildNodes())
  name = DomNodeHelper.getTextNodeValue(nameValueNode)
  descriptionValueNode = DomSearchHelper.getNodeNoThrow(LogConfigTypeData.getInstance().DESCRIPTION, node\getChildNodes())
  if not rawequal(descriptionValueNode, nil)
    description = DomNodeHelper.getTextNodeValue(descriptionValueNode)
  availableLogConfigTypes = LogConfigType.availableLogConfigTypes
  size = availableLogConfigTypes\size()
  logConfigType = nil
  for index = 0, size - 1
    logConfigType = availableLogConfigTypes\get(index)
    if rawequal(logConfigType\getName()\compareTo(name), 0)
      return logConfigType
  error(require('java.lang.Exception').new(require('allbinary_java').to_string('No Such LogConfigType: ') .. require('allbinary_java').to_string(name)), 0)
  return
LogConfigTypes.JSP_ERROR_NO_FUNCTION = 'in JSP Not In Function'
LogConfigTypes.LOGGING = BasicArrayListD.new()
do
  LogConfigTypes.init()
return LogConfigTypes

