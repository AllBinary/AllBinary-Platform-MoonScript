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
-- package org.allbinary.logic.communication.http.request
AbeHttpRequestInfo = {}
package.loaded['org.allbinary.logic.communication.http.request.AbeHttpRequestInfo'] = AbeHttpRequestInfo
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
Enumeration = java_lazy('java.util.Enumeration')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
AbeHttpRequestInfoData = java_lazy('org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData')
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
AbeHttpRequestInfo.__index = AbeHttpRequestInfo
AbeHttpRequestInfo.className = 'AbeHttpRequestInfo'
AbeHttpRequestInfo.javaClassName = 'org.allbinary.logic.communication.http.request.AbeHttpRequestInfo'
AbeHttpRequestInfo._init_fields = =>
  self.NAME = 'AbeHttpRequestInfo'
  self.abeHttpRequestInfoData = AbeHttpRequestInfoData.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  if self.httpUserAgent == nil
    self.httpUserAgent = nil
  if self.remoteAddress == nil
    self.remoteAddress = nil
  if self.remoteHost == nil
    self.remoteHost = nil
  if self.remoteHostByAddr == nil
    self.remoteHostByAddr = nil
  if self.remotePort == nil
    self.remotePort = nil
  if self.requestedFilePath == nil
    self.requestedFilePath = nil
  return
AbeHttpRequestInfo._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return AbeHttpRequestInfo._new1(self, ...)
  error('No constructor of AbeHttpRequestInfo takes ' .. count .. ' arguments')
  return
AbeHttpRequestInfo.new = (...) ->
  self = setmetatable({}, AbeHttpRequestInfo)
  AbeHttpRequestInfo._jinit(self, ...)
  return self
AbeHttpRequestInfo._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
    return AbeHttpRequestInfo._new1_1(self, ...)
  return AbeHttpRequestInfo._new1_2(self, ...)
AbeHttpRequestInfo._new1_1 = (self, hashMap) ->
  AbeHttpRequestInfo._init_fields(self)
  stringUtil = StringUtil.getInstance()
  self.httpUserAgent = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData.HTTP_USER_AGENT))
  self.remoteAddress = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData.REMOTE_ADDRESS))
  self.remoteHost = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData.REMOTE_HOST))
  self.remoteHostByAddr = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS))
  self.remotePort = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData.REMOTE_PORT))
  self.requestedFilePath = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData.REQUEST_FILE_PATH))
  return self
AbeHttpRequestInfo._new1_2 = (self, httpServletRequest) ->
  AbeHttpRequestInfo._init_fields(self)
  stringUtil = StringUtil.getInstance()
  self.httpUserAgent = stringUtil.EMPTY_STRING
  enumuration = httpServletRequest\getHeaderNames()
  while enumuration\hasMoreElements()
    key = enumuration\nextElement()
    value = httpServletRequest\getHeader(key)
    if ((string.find(key, 'user', 1, true) or 0) - 1) >= 0
      self.httpUserAgent = require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('key: ') .. require('allbinary_java').to_string(key)) .. require('allbinary_java').to_string(' value: ')) .. require('allbinary_java').to_string(value)
  self.remoteHostByAddr = stringUtil.EMPTY_STRING
  self.remoteAddress = httpServletRequest\getRemoteAddr()
  self.remoteHost = httpServletRequest\getRemoteHost()
  self.requestedFilePath = httpServletRequest\getServletPath()
  self.remotePort = tostring(httpServletRequest\getRemotePort())
  return self
AbeHttpRequestInfo.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(self.abeHttpRequestInfoData.HTTP_USER_AGENT, self.httpUserAgent)
  hashMap\put(self.abeHttpRequestInfoData.REMOTE_ADDRESS, self.remoteAddress)
  hashMap\put(self.abeHttpRequestInfoData.REMOTE_HOST, self.remoteHost)
  hashMap\put(self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS, self.remoteHostByAddr)
  hashMap\put(self.abeHttpRequestInfoData.REMOTE_PORT, self.remotePort)
  hashMap\put(self.abeHttpRequestInfoData.REQUEST_FILE_PATH, self.requestedFilePath)
  return hashMap
AbeHttpRequestInfo.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self.httpUserAgent)
  vector\add(self.remoteAddress)
  vector\add(self.remoteHost)
  vector\add(self.remoteHostByAddr)
  vector\add(self.remotePort)
  vector\add(self.requestedFilePath)
  return vector
AbeHttpRequestInfo.toString = =>
  return tostring(StringMaker.new()\append(self.NAME)\append(self.commonSeps.COLON_SEP)\append(self.abeHttpRequestInfoData.HTTP_USER_AGENT)\append(self.commonSeps.COLON_SEP)\append(self.httpUserAgent)\append(self.commonSeps.SPACE)\append(self.abeHttpRequestInfoData.REMOTE_ADDRESS)\append(self.commonSeps.COLON_SEP)\append(self.remoteAddress)\append(self.commonSeps.SPACE)\append(self.abeHttpRequestInfoData.REMOTE_HOST)\append(self.commonSeps.COLON_SEP)\append(self.remoteHost)\append(self.commonSeps.SPACE)\append(self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS)\append(self.commonSeps.COLON_SEP)\append(self.remoteHostByAddr)\append(self.commonSeps.SPACE)\append(self.abeHttpRequestInfoData.REMOTE_PORT)\append(self.commonSeps.COLON_SEP)\append(self.remotePort)\append(self.commonSeps.SPACE)\append(self.abeHttpRequestInfoData.REQUEST_FILE_PATH)\append(self.commonSeps.COLON_SEP)\append(self.requestedFilePath))
AbeHttpRequestInfo.__tostring = (self) ->
  return self\toString()
return AbeHttpRequestInfo

