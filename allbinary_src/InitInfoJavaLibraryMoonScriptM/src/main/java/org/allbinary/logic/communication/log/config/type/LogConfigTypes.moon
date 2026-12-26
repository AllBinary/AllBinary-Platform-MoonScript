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
    PreLogUtil.put('Number Of Log Configs: ' .. require('allbinary_java').to_string(loggingInitInfo\getNumberOfLogConfigs()), 'LogConfigTypes', 'init()')
    PreLogUtil.put('Number Of Log Config Type Names: ' .. require('allbinary_java').to_string(logConfigTypeVector\size()), 'LogConfigTypes', 'init()')
    LogConfigTypes.LOGGING\addAllList(logConfigTypeVector)
    LogConfigTypes.LOGGING\add(LogConfigTypeFactory.getInstance().NETBEANS_MODULE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putSE('Unable to initialize LogConfigTypes', 'LogConfigTypes', 'init()', e)
  if not try_ok
    error(try_error, 0)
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
    if rawequal(((logConfigType\getName() < name and (-1)) or (logConfigType\getName() > name and 1) or 0), 0)
      return logConfigType
  error(require('java.lang.Exception').new('No Such LogConfigType: ' .. require('allbinary_java').to_string(name)), 0)
  return
LogConfigTypes.JSP_ERROR_NO_FUNCTION = 'in JSP Not In Function'
LogConfigTypes.LOGGING = BasicArrayListD.new()
do
  LogConfigTypes.init()
return LogConfigTypes

