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
-- package org.allbinary.logic.system.security.licensing.registration
XmlRpcRemoteLicenseRegistrationClient = {}
package.loaded['org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient'] = XmlRpcRemoteLicenseRegistrationClient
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
IOException = java_lazy('java.io.IOException')
XmlRpcClient = java_lazy('org.apache.xmlrpc.XmlRpcClient')
XmlRpcException = java_lazy('org.apache.xmlrpc.XmlRpcException')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CryptInterface = java_lazy('org.allbinary.init.crypt.jcehelper.CryptInterface')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
XmlRpcAbeClient = require('org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient')
ExceptionUtil = java_lazy('org.allbinary.logic.java.exception.ExceptionUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
XmlRpcRemoteLicenseRegistrationClient.__index = XmlRpcRemoteLicenseRegistrationClient
XmlRpcRemoteLicenseRegistrationClient.className = 'XmlRpcRemoteLicenseRegistrationClient'
XmlRpcRemoteLicenseRegistrationClient.javaClassName = 'org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient'
setmetatable(XmlRpcRemoteLicenseRegistrationClient, {__index: XmlRpcAbeClient})
XmlRpcRemoteLicenseRegistrationClient._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.PAGE = 'licenseregistrationserverssl.php'
  return
XmlRpcRemoteLicenseRegistrationClient._jinit = (self, clientInfo) ->
  java_super_init(XmlRpcAbeClient, self, clientInfo, 'LicenseRegistrationServer.process')
  XmlRpcRemoteLicenseRegistrationClient._init_fields(self)
  self\setServer(0)
  return self
XmlRpcRemoteLicenseRegistrationClient.new = (...) ->
  self = setmetatable({}, XmlRpcRemoteLicenseRegistrationClient)
  XmlRpcRemoteLicenseRegistrationClient._jinit(self, ...)
  return self
XmlRpcRemoteLicenseRegistrationClient.get = (anyType, cryptInterface) =>
  jm_fn_4 = ->
    server = self\getClientInfo()\getLicenseServer(self\getServer())
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.TRYING)
    stringBuffer\appendint(java_int(self\getServer()))
    stringBuffer\append(SEP)
    stringBuffer\append(server)
    self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START_LABEL) .. require('allbinary_java').to_string(tostring(stringBuffer)), self, self.commonStrings.GET)
    param = BasicArrayListD.new()
    serverUrl = self\getClientInfo()\getLicenseServer(self\getServer())
    index = serverUrl\lastIndexOf('/')
    serverUrl = require('allbinary_java').to_string(string.sub(serverUrl, (0) + 1, index + 1)) .. require('allbinary_java').to_string(self.PAGE)
    xmlRpcClient = XmlRpcClient.new(serverUrl)
    self\setClient(xmlRpcClient)
    xmlRpcClient\setBasicAuthentication(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING)
    hashtable = anyType
    self.logUtil\putF(require('allbinary_java').to_string(self.CLIENT_INFO) .. require('allbinary_java').to_string(tostring(hashtable)), self, self.commonStrings.GET)
    param\add(hashtable)
    result = xmlRpcClient\executeWithCrypt(self\getRemoteMethod(), param, cryptInterface)
    self.logUtil\putF(require('allbinary_java').to_string(self.RESULT) .. require('allbinary_java').to_string(tostring(result)), self, self.commonStrings.GET)
    self.isOnline = true
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF(self.TRYING_OTHER_SERVERS + ExceptionUtil.getInstance()\getStackTrace(e), self, self.commonStrings.GET)
    if not (tostring(e)\startsWith(self.HOST_NOT_RESOLVED))
      return self\tryAnother(anyType)
    else
      error(require('java.lang.Exception').new(self.HOST_NOT_RESOLVED_MSG), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a2 == nil or java_is(java_a2, 'CryptInterface'))
  java_overload(XmlRpcRemoteLicenseRegistrationClient, 'get', 2, jm_fn_5)
return XmlRpcRemoteLicenseRegistrationClient

