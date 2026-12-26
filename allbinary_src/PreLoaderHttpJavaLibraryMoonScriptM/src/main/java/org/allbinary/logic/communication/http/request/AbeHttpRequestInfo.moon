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
AbeHttpRequestInfo.__index = AbeHttpRequestInfo
AbeHttpRequestInfo.className = 'AbeHttpRequestInfo'
AbeHttpRequestInfo.javaClassName = 'org.allbinary.logic.communication.http.request.AbeHttpRequestInfo'
AbeHttpRequestInfo._init_fields = =>
  self.NAME_pAbeHttpRequestInfo = 'AbeHttpRequestInfo'
  self.abeHttpRequestInfoData_pAbeHttpRequestInfo = AbeHttpRequestInfoData.getInstance()
  self.commonSeps_pAbeHttpRequestInfo = CommonSeps.getInstance()
  if self.httpUserAgent_pAbeHttpRequestInfo == nil
    self.httpUserAgent_pAbeHttpRequestInfo = nil
  if self.remoteAddress_pAbeHttpRequestInfo == nil
    self.remoteAddress_pAbeHttpRequestInfo = nil
  if self.remoteHost_pAbeHttpRequestInfo == nil
    self.remoteHost_pAbeHttpRequestInfo = nil
  if self.remoteHostByAddr_pAbeHttpRequestInfo == nil
    self.remoteHostByAddr_pAbeHttpRequestInfo = nil
  if self.remotePort_pAbeHttpRequestInfo == nil
    self.remotePort_pAbeHttpRequestInfo = nil
  if self.requestedFilePath_pAbeHttpRequestInfo == nil
    self.requestedFilePath_pAbeHttpRequestInfo = nil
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
  self.httpUserAgent_pAbeHttpRequestInfo = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.HTTP_USER_AGENT))
  self.remoteAddress_pAbeHttpRequestInfo = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_ADDRESS))
  self.remoteHost_pAbeHttpRequestInfo = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST))
  self.remoteHostByAddr_pAbeHttpRequestInfo = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST_BY_ADDRESS))
  self.remotePort_pAbeHttpRequestInfo = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_PORT))
  self.requestedFilePath_pAbeHttpRequestInfo = stringUtil\getNonNull(hashMap\get(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REQUEST_FILE_PATH))
  return self
AbeHttpRequestInfo._new1_2 = (self, httpServletRequest) ->
  AbeHttpRequestInfo._init_fields(self)
  stringUtil = StringUtil.getInstance()
  self.httpUserAgent_pAbeHttpRequestInfo = stringUtil.EMPTY_STRING
  enumuration = httpServletRequest\getHeaderNames()
  while enumuration\hasMoreElements()
    key = enumuration\nextElement()
    value = httpServletRequest\getHeader(key)
    if ((string.find(key, 'user', 1, true) or 0) - 1) >= 0
      self.httpUserAgent_pAbeHttpRequestInfo = 'key: ' .. require('allbinary_java').to_string(key) .. ' value: ' .. require('allbinary_java').to_string(value)
  self.remoteHostByAddr_pAbeHttpRequestInfo = stringUtil.EMPTY_STRING
  self.remoteAddress_pAbeHttpRequestInfo = httpServletRequest\getRemoteAddr()
  self.remoteHost_pAbeHttpRequestInfo = httpServletRequest\getRemoteHost()
  self.requestedFilePath_pAbeHttpRequestInfo = httpServletRequest\getServletPath()
  self.remotePort_pAbeHttpRequestInfo = require('java.lang.Integer').toString(httpServletRequest\getRemotePort())
  return self
AbeHttpRequestInfo.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.HTTP_USER_AGENT, self.httpUserAgent_pAbeHttpRequestInfo)
  hashMap\put(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_ADDRESS, self.remoteAddress_pAbeHttpRequestInfo)
  hashMap\put(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST, self.remoteHost_pAbeHttpRequestInfo)
  hashMap\put(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST_BY_ADDRESS, self.remoteHostByAddr_pAbeHttpRequestInfo)
  hashMap\put(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_PORT, self.remotePort_pAbeHttpRequestInfo)
  hashMap\put(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REQUEST_FILE_PATH, self.requestedFilePath_pAbeHttpRequestInfo)
  return hashMap
AbeHttpRequestInfo.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self.httpUserAgent_pAbeHttpRequestInfo)
  vector\add(self.remoteAddress_pAbeHttpRequestInfo)
  vector\add(self.remoteHost_pAbeHttpRequestInfo)
  vector\add(self.remoteHostByAddr_pAbeHttpRequestInfo)
  vector\add(self.remotePort_pAbeHttpRequestInfo)
  vector\add(self.requestedFilePath_pAbeHttpRequestInfo)
  return vector
AbeHttpRequestInfo.toString = =>
  return require('allbinary_java').to_string(StringMaker.new()\append(self.NAME_pAbeHttpRequestInfo)\append(self.commonSeps_pAbeHttpRequestInfo.COLON_SEP)\append(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.HTTP_USER_AGENT)\append(self.commonSeps_pAbeHttpRequestInfo.COLON_SEP)\append(self.httpUserAgent_pAbeHttpRequestInfo)\append(self.commonSeps_pAbeHttpRequestInfo.SPACE)\append(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_ADDRESS)\append(self.commonSeps_pAbeHttpRequestInfo.COLON_SEP)\append(self.remoteAddress_pAbeHttpRequestInfo)\append(self.commonSeps_pAbeHttpRequestInfo.SPACE)\append(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST)\append(self.commonSeps_pAbeHttpRequestInfo.COLON_SEP)\append(self.remoteHost_pAbeHttpRequestInfo)\append(self.commonSeps_pAbeHttpRequestInfo.SPACE)\append(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST_BY_ADDRESS)\append(self.commonSeps_pAbeHttpRequestInfo.COLON_SEP)\append(self.remoteHostByAddr_pAbeHttpRequestInfo)\append(self.commonSeps_pAbeHttpRequestInfo.SPACE)\append(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_PORT)\append(self.commonSeps_pAbeHttpRequestInfo.COLON_SEP)\append(self.remotePort_pAbeHttpRequestInfo)\append(self.commonSeps_pAbeHttpRequestInfo.SPACE)\append(self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REQUEST_FILE_PATH)\append(self.commonSeps_pAbeHttpRequestInfo.COLON_SEP)\append(self.requestedFilePath_pAbeHttpRequestInfo))
AbeHttpRequestInfo.__tostring = (self) ->
  return self\toString()
return AbeHttpRequestInfo

