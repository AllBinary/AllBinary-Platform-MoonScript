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
XmlRpcAbeClient.__index = XmlRpcAbeClient
XmlRpcAbeClient.className = 'XmlRpcAbeClient'
XmlRpcAbeClient.javaClassName = 'org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient'
XmlRpcAbeClient._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.remoteMethod == nil
    self.remoteMethod = nil
  if self.clientInfo == nil
    self.clientInfo = nil
  self.client = NullXmlRpcHandler.NULL_XML_RPC_HANDLER
  if self.server == nil
    self.server = 0
  if self.start == nil
    self.start = 0
  if self.maxServers == nil
    self.maxServers = 0
  if self.isDone == nil
    self.isDone = false
  self.START_SERVER = 'Start With Server #'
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
  self.myRandomFactory = MyRandomFactory.getInstance()
  return
XmlRpcAbeClient._jinit = (self, clientInfo, remoteMethod) ->
  XmlRpcAbeClient._init_fields(self)
  self.remoteMethod = remoteMethod
  self.clientInfo = clientInfo
  if clientInfo\getNumberOfLicenseServers() > 1
    self.maxServers = clientInfo\getNumberOfLicenseServers() - 2
    self.start = self.myRandomFactory\getAbsoluteNextInt(self.maxServers) + 1
  elseif rawequal(clientInfo\getNumberOfLicenseServers(), 1)
    self.maxServers = 0
    self.start = 0
  self.isDone = false
  self.server = self.start
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.START_SERVER)
  stringBuffer\appendint(self\getServer())
  stringBuffer\append(self.SEP)
  stringBuffer\append(clientInfo\getLicenseServer(self\getServer()))
  self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.CONSTRUCTOR)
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
    self\setServer(self\getServer() + 1)
  else
    self\setServer(0)
  if (not rawequal(self\getServer(), self\getStart())) and (not (self\isIsDone()))
    return self\get(anyType)
  else
    self\setIsDone(true)
  error(require('java.lang.Exception').new('Tried All Servers But Still Failed'), 0)
  return
XmlRpcAbeClient.getClientInfo = =>
  return self.clientInfo
XmlRpcAbeClient.getClient = =>
  return self.client
XmlRpcAbeClient.setClient = (client) =>
  self.client = client
  return
XmlRpcAbeClient.getServer = =>
  return self.server
XmlRpcAbeClient.setServer = (server) =>
  self.server = server
  return
XmlRpcAbeClient.getStart = =>
  return self.start
XmlRpcAbeClient.setStart = (start) =>
  self.start = start
  return
XmlRpcAbeClient.getMaxServers = =>
  return self.maxServers
XmlRpcAbeClient.setMaxServers = (maxServers) =>
  self.maxServers = maxServers
  return
XmlRpcAbeClient.isIsDone = =>
  return self.isDone
XmlRpcAbeClient.setIsDone = (isDone) =>
  self.isDone = isDone
  return
XmlRpcAbeClient.getRemoteMethod = =>
  return self.remoteMethod
XmlRpcAbeClient.isOnline = true
return XmlRpcAbeClient

