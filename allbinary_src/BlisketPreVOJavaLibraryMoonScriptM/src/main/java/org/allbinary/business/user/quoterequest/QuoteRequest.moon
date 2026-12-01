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
QuoteRequest.__index = QuoteRequest
QuoteRequest.className = 'QuoteRequest'
QuoteRequest.javaClassName = 'org.allbinary.business.user.quoterequest.QuoteRequest'
QuoteRequest._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.id == nil
    self.id = nil
  if self.userName == nil
    self.userName = nil
  if self.projectInfo == nil
    self.projectInfo = nil
  if self.userComments == nil
    self.userComments = nil
  if self.budget == nil
    self.budget = nil
  if self.timeFrame == nil
    self.timeFrame = nil
  if self.comments == nil
    self.comments = nil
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
  self.id = QuoteRequestIdGenerator.new()\getNext()
  self\setUserName(userName)
  self\setProjectInfo(request\getParameter(quoteRequestData.PROJECT_INFO))
  self\setUserComments(request\getParameter(quoteRequestData.CUSTOMER_COMMENTS))
  self\setBudget(request\getParameter(quoteRequestData.BUDGET))
  self\setTimeFrame(request\getParameter(quoteRequestData.TIMEFRAME))
  self\setComments(request\getParameter(quoteRequestData.COMMENTS))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
    self.logUtil\putF(require('allbinary_java').to_string('Created with: ') .. require('allbinary_java').to_string(self\toHashMap()), self, self.commonStrings.CONSTRUCTOR)
  return self
QuoteRequest._new1 = (self, hashMap) ->
  QuoteRequest._init_fields(self)
  quoteRequestData = QuoteRequestData.getInstance()
  self.id = hashMap\get(quoteRequestData.ID)
  self\setUserName(hashMap\get(UserData.USERNAME))
  self\setProjectInfo(hashMap\get(quoteRequestData.PROJECT_INFO))
  self\setUserComments(hashMap\get(quoteRequestData.CUSTOMER_COMMENTS))
  self\setBudget(hashMap\get(quoteRequestData.BUDGET))
  self\setTimeFrame(hashMap\get(quoteRequestData.TIMEFRAME))
  self\setComments(hashMap\get(quoteRequestData.COMMENTS))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
    self.logUtil\putF(require('allbinary_java').to_string('Created with: ') .. require('allbinary_java').to_string(self\toHashMap()), self, self.commonStrings.CONSTRUCTOR)
  return self
QuoteRequest.isValid = =>
  jm_fn_3 = ->
    valid = true
    if rawequal(self.userName, nil) or (#self.userName) < 4 or (#self.userName) > 250
      valid = false
    if rawequal(self.projectInfo, nil) or (#self.projectInfo) < 0 or (#self.projectInfo) > AbSqlData.MAXBLOB
      valid = false
    if rawequal(self.userComments, nil) or (#self.userComments) < 0 or (#self.userComments) > AbSqlData.MAXBLOB
      valid = false
    if rawequal(self.budget, nil) or (#self.budget) < 0 or (#self.budget) > AbSqlData.MAXBLOB
      valid = false
    if rawequal(self.timeFrame, nil) or (#self.timeFrame) < 0 or (#self.timeFrame) > AbSqlData.MAXBLOB
      valid = false
    if rawequal(self.comments, nil) or (#self.comments) < 0 or (#self.comments) > AbSqlData.MAXBLOB
      valid = false
    do
      return '__jreturn', valid
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to validate form', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
QuoteRequest.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    if rawequal(self.userName, nil) or (#self.userName) < 4 or (#self.userName) > 250
      stringBuffer\append('Please enter a User Name with more than 4 characters.<br>')
    if rawequal(self.projectInfo, nil) or (#self.projectInfo) < 0 or (#self.projectInfo) > AbSqlData.MAXBLOB
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Please enter Project Info with less than ') .. require('allbinary_java').to_string(AbSqlData.MAXBLOB)) .. require('allbinary_java').to_string(' characters.<br>'))
    if rawequal(self.userComments, nil) or (#self.userComments) < 0 or (#self.userComments) > AbSqlData.MAXBLOB
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Please enter User Comments with less than ') .. require('allbinary_java').to_string(AbSqlData.MAXBLOB)) .. require('allbinary_java').to_string(' characters.<br>'))
    if rawequal(self.budget, nil) or (#self.budget) < 0 or (#self.budget) > AbSqlData.MAXBLOB
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Please enter Budget with less than ') .. require('allbinary_java').to_string(AbSqlData.MAXBLOB)) .. require('allbinary_java').to_string(' characters.<br>'))
    if rawequal(self.timeFrame, nil) or (#self.timeFrame) < 0 or (#self.timeFrame) > AbSqlData.MAXBLOB
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Please enter time frame with less than ') .. require('allbinary_java').to_string(AbSqlData.MAXBLOB)) .. require('allbinary_java').to_string(' characters.<br>'))
    if rawequal(self.comments, nil) or (#self.comments) < 0 or (#self.comments) > AbSqlData.MAXBLOB
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Please enter comments with less than ') .. require('allbinary_java').to_string(AbSqlData.MAXBLOB)) .. require('allbinary_java').to_string(' characters.<br>'))
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
    return 'Error Validating Form'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
QuoteRequest.toVector = =>
  values = BasicArrayListD.new()
  values\add(self.id)
  values\add(self.userName)
  values\add(self.projectInfo)
  values\add(self.userComments)
  values\add(self.budget)
  values\add(self.timeFrame)
  values\add(self.comments)
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  values\add(time)
  values\add(time)
  return values
QuoteRequest.toHashMap = =>
  quoteRequestData = QuoteRequestData.getInstance()
  values = StdUtil.getInstance()\createHashMap()
  values\put(UserData.USERNAME, self.userName)
  values\put(quoteRequestData.PROJECT_INFO, self.projectInfo)
  values\put(quoteRequestData.CUSTOMER_COMMENTS, self.userComments)
  values\put(quoteRequestData.BUDGET, self.budget)
  values\put(quoteRequestData.TIMEFRAME, self.timeFrame)
  values\put(quoteRequestData.COMMENTS, self.comments)
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  values\put(EntryData.getInstance().LASTMODIFIED, time)
  return values
QuoteRequest.setUserName = (value) =>
  self.userName = value
  return
QuoteRequest.setProjectInfo = (value) =>
  self.projectInfo = value
  return
QuoteRequest.setUserComments = (value) =>
  self.userComments = value
  return
QuoteRequest.setBudget = (value) =>
  self.budget = value
  return
QuoteRequest.setTimeFrame = (value) =>
  self.timeFrame = value
  return
QuoteRequest.setComments = (value) =>
  self.comments = value
  stringUtil = StringUtil.getInstance()
  if rawequal(self.comments, nil)
    self.comments = stringUtil.EMPTY_STRING
  return
QuoteRequest.getUserName = =>
  return self.userName
QuoteRequest.getProjectInfo = =>
  return self.projectInfo
QuoteRequest.getUserComments = =>
  return self.userComments
QuoteRequest.getBudget = =>
  return self.budget
QuoteRequest.getTimeFrame = =>
  return self.timeFrame
QuoteRequest.getComments = =>
  return self.comments
return QuoteRequest

