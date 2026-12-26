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
-- package org.allbinary.logic.communication.xmlrpc
XmlRpcAbeClient = {}
package.loaded['org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient'] = XmlRpcAbeClient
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
MyRandomFactory = java_lazy('org.allbinary.game.rand.MyRandomFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
NullXmlRpcHandler = java_lazy('org.apache.xmlrpc.NullXmlRpcHandler')
XmlRpcClient = java_lazy('org.apache.xmlrpc.XmlRpcClient')
XmlRpcHandler = java_lazy('org.apache.xmlrpc.XmlRpcHandler')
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
XmlRpcAbeClient.__index = XmlRpcAbeClient
XmlRpcAbeClient.className = 'XmlRpcAbeClient'
XmlRpcAbeClient.javaClassName = 'org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient'
XmlRpcAbeClient._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.remoteMethod_pXmlRpcAbeClient == nil
    self.remoteMethod_pXmlRpcAbeClient = nil
  if self.clientInfo_pXmlRpcAbeClient == nil
    self.clientInfo_pXmlRpcAbeClient = nil
  self.client_pXmlRpcAbeClient = NullXmlRpcHandler.NULL_XML_RPC_HANDLER
  if self.server_pXmlRpcAbeClient == nil
    self.server_pXmlRpcAbeClient = 0
  if self.start_pXmlRpcAbeClient == nil
    self.start_pXmlRpcAbeClient = 0
  if self.maxServers_pXmlRpcAbeClient == nil
    self.maxServers_pXmlRpcAbeClient = 0
  if self.isDone_pXmlRpcAbeClient == nil
    self.isDone_pXmlRpcAbeClient = false
  self.START_SERVER_pXmlRpcAbeClient = 'Start With Server #'
  self.TRYING = 'Trying Server #'
  self.SEP = CommonLabels.getInstance().COLON_SEP
  self.CLIENT_INFO = 'Client Info: \n'
  self.RESULT = CommonLabels.getInstance().RESULT_ + CommonSeps.getInstance().NEW_LINE
  self.INVALID = 'License data is Invalid Trying Other Servers'
  self.EXCEPTION_IN_CLIENT = 'Exception in client'
  self.SERVER_REPORTED_ERROR = 'Server reported error'
  self.UNKNOWN_ERROR = 'Unknown License Retrieval Failure'
  self.TRYING_OTHER_SERVERS = 'IOException Trying Other Servers'
  self.HOST_NOT_RESOLVED_MSG = 'Not Trying Again Since Host Unresolved'
  self.HOST_NOT_RESOLVED = 'Host is unresolved'
  self.myRandomFactory_pXmlRpcAbeClient = MyRandomFactory.getInstance()
  return
XmlRpcAbeClient._jinit = (self, clientInfo, remoteMethod) ->
  XmlRpcAbeClient._init_fields(self)
  self.remoteMethod_pXmlRpcAbeClient = remoteMethod
  self.clientInfo_pXmlRpcAbeClient = clientInfo
  if clientInfo\getNumberOfLicenseServers() > 1
    self.maxServers_pXmlRpcAbeClient = (((clientInfo\getNumberOfLicenseServers() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.start_pXmlRpcAbeClient = (((self.myRandomFactory_pXmlRpcAbeClient\getAbsoluteNextInt(self.maxServers_pXmlRpcAbeClient) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  elseif rawequal(clientInfo\getNumberOfLicenseServers(), 1)
    self.maxServers_pXmlRpcAbeClient = 0
    self.start_pXmlRpcAbeClient = 0
  self.isDone_pXmlRpcAbeClient = false
  self.server_pXmlRpcAbeClient = self.start_pXmlRpcAbeClient
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.START_SERVER_pXmlRpcAbeClient)
  stringBuffer\appendint(self\getServer())
  stringBuffer\append(self.SEP)
  stringBuffer\append(clientInfo\getLicenseServer(self\getServer()))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings.CONSTRUCTOR)
  return self
XmlRpcAbeClient.new = (...) ->
  self = setmetatable({}, XmlRpcAbeClient)
  XmlRpcAbeClient._jinit(self, ...)
  return self
XmlRpcAbeClient.get = (anyType) =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return NullUtil.getInstance().NULL_OBJECT
XmlRpcAbeClient.tryAnother = (anyType) =>
  if self\getServer() < self\getMaxServers()
    self\setServer((((self\getServer() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  else
    self\setServer(0)
  if (not rawequal(self\getServer(), self\getStart())) and (not (self\isIsDone()))
    return self\get(anyType)
  else
    self\setIsDone(true)
  error(require('java.lang.Exception').new('Tried All Servers But Still Failed'), 0)
  return
XmlRpcAbeClient.getClientInfo = =>
  return self.clientInfo_pXmlRpcAbeClient
XmlRpcAbeClient.getClient = =>
  return self.client_pXmlRpcAbeClient
XmlRpcAbeClient.setClient = (client) =>
  self.client_pXmlRpcAbeClient = client
  return
XmlRpcAbeClient.getServer = =>
  return self.server_pXmlRpcAbeClient
XmlRpcAbeClient.setServer = (server) =>
  self.server_pXmlRpcAbeClient = server
  return
XmlRpcAbeClient.getStart = =>
  return self.start_pXmlRpcAbeClient
XmlRpcAbeClient.setStart = (start) =>
  self.start_pXmlRpcAbeClient = start
  return
XmlRpcAbeClient.getMaxServers = =>
  return self.maxServers_pXmlRpcAbeClient
XmlRpcAbeClient.setMaxServers = (maxServers) =>
  self.maxServers_pXmlRpcAbeClient = maxServers
  return
XmlRpcAbeClient.isIsDone = =>
  return self.isDone_pXmlRpcAbeClient
XmlRpcAbeClient.setIsDone = (isDone) =>
  self.isDone_pXmlRpcAbeClient = isDone
  return
XmlRpcAbeClient.getRemoteMethod = =>
  return self.remoteMethod_pXmlRpcAbeClient
XmlRpcAbeClient.isOnline = true
return XmlRpcAbeClient

