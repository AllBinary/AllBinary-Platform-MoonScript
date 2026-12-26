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
-- package org.allbinary.business.user.quoterequest
QuoteRequest = {}
package.loaded['org.allbinary.business.user.quoterequest.QuoteRequest'] = QuoteRequest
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
Calendar = java_lazy('java.util.Calendar')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
QuoteRequestData = java_lazy('org.allbinary.business.quoterequest.QuoteRequestData')
UserData = java_lazy('org.allbinary.business.user.UserData')
QuoteRequestIdGenerator = java_lazy('org.allbinary.data.generator.QuoteRequestIdGenerator')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlData = java_lazy('org.allbinary.logic.communication.sql.AbSqlData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
QuoteRequest.__index = QuoteRequest
QuoteRequest.className = 'QuoteRequest'
QuoteRequest.javaClassName = 'org.allbinary.business.user.quoterequest.QuoteRequest'
QuoteRequest._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.id_pQuoteRequest == nil
    self.id_pQuoteRequest = nil
  if self.userName_pQuoteRequest == nil
    self.userName_pQuoteRequest = nil
  if self.projectInfo_pQuoteRequest == nil
    self.projectInfo_pQuoteRequest = nil
  if self.userComments_pQuoteRequest == nil
    self.userComments_pQuoteRequest = nil
  if self.budget_pQuoteRequest == nil
    self.budget_pQuoteRequest = nil
  if self.timeFrame_pQuoteRequest == nil
    self.timeFrame_pQuoteRequest = nil
  if self.comments_pQuoteRequest == nil
    self.comments_pQuoteRequest = nil
  return
QuoteRequest._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return QuoteRequest._new2(self, ...)
  elseif count == 1
    return QuoteRequest._new1(self, ...)
  error('No constructor of QuoteRequest takes ' .. count .. ' arguments')
  return
QuoteRequest.new = (...) ->
  self = setmetatable({}, QuoteRequest)
  QuoteRequest._jinit(self, ...)
  return self
QuoteRequest._new2 = (self, userName, request) ->
  QuoteRequest._init_fields(self)
  quoteRequestData = QuoteRequestData.getInstance()
  self.id_pQuoteRequest = QuoteRequestIdGenerator.new()\getNext()
  self\setUserName(userName)
  self\setProjectInfo(request\getParameter(quoteRequestData.PROJECT_INFO))
  self\setUserComments(request\getParameter(quoteRequestData.CUSTOMER_COMMENTS))
  self\setBudget(request\getParameter(quoteRequestData.BUDGET))
  self\setTimeFrame(request\getParameter(quoteRequestData.TIMEFRAME))
  self\setComments(request\getParameter(quoteRequestData.COMMENTS))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
    self.logUtil\putF('Created with: ' .. require('allbinary_java').to_string(self\toHashMap()), self, self.commonStrings.CONSTRUCTOR)
  return self
QuoteRequest._new1 = (self, hashMap) ->
  QuoteRequest._init_fields(self)
  quoteRequestData = QuoteRequestData.getInstance()
  self.id_pQuoteRequest = hashMap\get(quoteRequestData.ID)
  self\setUserName(hashMap\get(UserData.USERNAME))
  self\setProjectInfo(hashMap\get(quoteRequestData.PROJECT_INFO))
  self\setUserComments(hashMap\get(quoteRequestData.CUSTOMER_COMMENTS))
  self\setBudget(hashMap\get(quoteRequestData.BUDGET))
  self\setTimeFrame(hashMap\get(quoteRequestData.TIMEFRAME))
  self\setComments(hashMap\get(quoteRequestData.COMMENTS))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
    self.logUtil\putF('Created with: ' .. require('allbinary_java').to_string(self\toHashMap()), self, self.commonStrings.CONSTRUCTOR)
  return self
QuoteRequest.isValid = =>
  jm_fn_3 = ->
    valid = true
    if rawequal(self.userName_pQuoteRequest, nil) or (#self.userName_pQuoteRequest) < 4 or (#self.userName_pQuoteRequest) > 250
      valid = false
    if rawequal(self.projectInfo_pQuoteRequest, nil) or (#self.projectInfo_pQuoteRequest) < 0 or (#self.projectInfo_pQuoteRequest) > AbSqlData.MAXBLOB
      valid = false
    if rawequal(self.userComments_pQuoteRequest, nil) or (#self.userComments_pQuoteRequest) < 0 or (#self.userComments_pQuoteRequest) > AbSqlData.MAXBLOB
      valid = false
    if rawequal(self.budget_pQuoteRequest, nil) or (#self.budget_pQuoteRequest) < 0 or (#self.budget_pQuoteRequest) > AbSqlData.MAXBLOB
      valid = false
    if rawequal(self.timeFrame_pQuoteRequest, nil) or (#self.timeFrame_pQuoteRequest) < 0 or (#self.timeFrame_pQuoteRequest) > AbSqlData.MAXBLOB
      valid = false
    if rawequal(self.comments_pQuoteRequest, nil) or (#self.comments_pQuoteRequest) < 0 or (#self.comments_pQuoteRequest) > AbSqlData.MAXBLOB
      valid = false
    do
      return '__jreturn', valid
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put('Failed to validate form', self, self.commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
QuoteRequest.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    if rawequal(self.userName_pQuoteRequest, nil) or (#self.userName_pQuoteRequest) < 4 or (#self.userName_pQuoteRequest) > 250
      stringBuffer\append('Please enter a User Name with more than 4 characters.<br>')
    if rawequal(self.projectInfo_pQuoteRequest, nil) or (#self.projectInfo_pQuoteRequest) < 0 or (#self.projectInfo_pQuoteRequest) > AbSqlData.MAXBLOB
      stringBuffer\append('Please enter Project Info with less than ' .. require('allbinary_java').to_string(AbSqlData.MAXBLOB) .. ' characters.<br>')
    if rawequal(self.userComments_pQuoteRequest, nil) or (#self.userComments_pQuoteRequest) < 0 or (#self.userComments_pQuoteRequest) > AbSqlData.MAXBLOB
      stringBuffer\append('Please enter User Comments with less than ' .. require('allbinary_java').to_string(AbSqlData.MAXBLOB) .. ' characters.<br>')
    if rawequal(self.budget_pQuoteRequest, nil) or (#self.budget_pQuoteRequest) < 0 or (#self.budget_pQuoteRequest) > AbSqlData.MAXBLOB
      stringBuffer\append('Please enter Budget with less than ' .. require('allbinary_java').to_string(AbSqlData.MAXBLOB) .. ' characters.<br>')
    if rawequal(self.timeFrame_pQuoteRequest, nil) or (#self.timeFrame_pQuoteRequest) < 0 or (#self.timeFrame_pQuoteRequest) > AbSqlData.MAXBLOB
      stringBuffer\append('Please enter time frame with less than ' .. require('allbinary_java').to_string(AbSqlData.MAXBLOB) .. ' characters.<br>')
    if rawequal(self.comments_pQuoteRequest, nil) or (#self.comments_pQuoteRequest) < 0 or (#self.comments_pQuoteRequest) > AbSqlData.MAXBLOB
      stringBuffer\append('Please enter comments with less than ' .. require('allbinary_java').to_string(AbSqlData.MAXBLOB) .. ' characters.<br>')
    do
      return '__jreturn', require('allbinary_java').to_string(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
      return 'Error Validating Form'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
QuoteRequest.toVector = =>
  values = BasicArrayListD.new()
  values\add(self.id_pQuoteRequest)
  values\add(self.userName_pQuoteRequest)
  values\add(self.projectInfo_pQuoteRequest)
  values\add(self.userComments_pQuoteRequest)
  values\add(self.budget_pQuoteRequest)
  values\add(self.timeFrame_pQuoteRequest)
  values\add(self.comments_pQuoteRequest)
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  values\add(time)
  values\add(time)
  return values
QuoteRequest.toHashMap = =>
  quoteRequestData = QuoteRequestData.getInstance()
  values = StdUtil.getInstance()\createHashMap()
  values\put(UserData.USERNAME, self.userName_pQuoteRequest)
  values\put(quoteRequestData.PROJECT_INFO, self.projectInfo_pQuoteRequest)
  values\put(quoteRequestData.CUSTOMER_COMMENTS, self.userComments_pQuoteRequest)
  values\put(quoteRequestData.BUDGET, self.budget_pQuoteRequest)
  values\put(quoteRequestData.TIMEFRAME, self.timeFrame_pQuoteRequest)
  values\put(quoteRequestData.COMMENTS, self.comments_pQuoteRequest)
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  values\put(EntryData.getInstance().LASTMODIFIED, time)
  return values
QuoteRequest.setUserName = (value) =>
  self.userName_pQuoteRequest = value
  return
QuoteRequest.setProjectInfo = (value) =>
  self.projectInfo_pQuoteRequest = value
  return
QuoteRequest.setUserComments = (value) =>
  self.userComments_pQuoteRequest = value
  return
QuoteRequest.setBudget = (value) =>
  self.budget_pQuoteRequest = value
  return
QuoteRequest.setTimeFrame = (value) =>
  self.timeFrame_pQuoteRequest = value
  return
QuoteRequest.setComments = (value) =>
  self.comments_pQuoteRequest = value
  stringUtil = StringUtil.getInstance()
  if rawequal(self.comments_pQuoteRequest, nil)
    self.comments_pQuoteRequest = stringUtil.EMPTY_STRING
  return
QuoteRequest.getUserName = =>
  return self.userName_pQuoteRequest
QuoteRequest.getProjectInfo = =>
  return self.projectInfo_pQuoteRequest
QuoteRequest.getUserComments = =>
  return self.userComments_pQuoteRequest
QuoteRequest.getBudget = =>
  return self.budget_pQuoteRequest
QuoteRequest.getTimeFrame = =>
  return self.timeFrame_pQuoteRequest
QuoteRequest.getComments = =>
  return self.comments_pQuoteRequest
return QuoteRequest

