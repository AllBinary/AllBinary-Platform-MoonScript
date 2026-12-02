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
-- package admin.tags
AuthenticationTag = {}
package.loaded['admin.tags.AuthenticationTag'] = AuthenticationTag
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
Method = java_lazy('java.lang.reflect.Method')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
TagSupport = java_lazy('javax.servlet.jsp.tagext.TagSupport')
AuthenticationHelperFactory = java_lazy('admin.taghelpers.AuthenticationHelperFactory')
AuthenticationRequestHelperFactory = java_lazy('admin.taghelpers.AuthenticationRequestHelperFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
WeblisketSessionData = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
CustomTagSupport = require('tags.CustomTagSupport')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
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
AuthenticationTag.__index = AuthenticationTag
AuthenticationTag.className = 'AuthenticationTag'
AuthenticationTag.javaClassName = 'admin.tags.AuthenticationTag'
setmetatable(AuthenticationTag, {__index: CustomTagSupport})
AuthenticationTag._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.command == nil
    self.command = nil
  if self.userName == nil
    self.userName = nil
  if self.password == nil
    self.password = nil
  if self.newPassword_f == nil
    self.newPassword_f = nil
  if self.roles == nil
    self.roles = nil
  if self.propertiesHashMap == nil
    self.propertiesHashMap = nil
  return
AuthenticationTag._jinit = (self) ->
  java_super_init(CustomTagSupport, self)
  AuthenticationTag._init_fields(self)
  stringUtil = StringUtil.getInstance()
  self.userName = stringUtil.EMPTY_STRING
  self.password = stringUtil.EMPTY_STRING
  return self
AuthenticationTag.new = (...) ->
  self = setmetatable({}, AuthenticationTag)
  AuthenticationTag._jinit(self, ...)
  return self
AuthenticationTag.setCommand = (command) =>
  self.command = command
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AuthenticationTag, 'setCommand', 1, jm_fn_3)
AuthenticationTag.setUserName = (userName) =>
  self.userName = userName
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AuthenticationTag, 'setUserName', 1, jm_fn_4)
AuthenticationTag.setPassword = (value) =>
  self.password = value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AuthenticationTag, 'setPassword', 1, jm_fn_5)
AuthenticationTag.setNewPassword = (value) =>
  self.newPassword_f = value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AuthenticationTag, 'setNewPassword', 1, jm_fn_6)
AuthenticationTag.setRoles = (values) =>
  self.roles = values
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(AuthenticationTag, 'setRoles', 1, jm_fn_7)
AuthenticationTag.changePassword = =>
  jm_fn_8 = ->
    anyType = AuthenticationRequestHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = getmetatable(anyType)
    method = addressHelperClass\getMethod('changePassword', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'changePassword', 0)
AuthenticationTag.newPassword = =>
  jm_fn_9 = ->
    anyType = AuthenticationRequestHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = getmetatable(anyType)
    method = addressHelperClass\getMethod('newPassword', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'newPassword', 0)
AuthenticationTag.invalidateSession = =>
  jm_fn_10 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = getmetatable(anyType)
    method = addressHelperClass\getMethod('invalidateSession', nil)
    resultInteger = method\invoke(anyType, nil)
    do
      return '__jreturn', require('allbinary_java').number_value(resultInteger, 'intValue')
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'invalidateSession', 0)
AuthenticationTag.isSessionOld = =>
  jm_fn_11 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    helperClass = getmetatable(anyType)
    method = helperClass\getMethod('isSessionOld', nil)
    resultBoolean = method\invoke(anyType, nil)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'isSessionOld', 0)
AuthenticationTag.isRoleValid = =>
  jm_fn_12 = ->
    anyType = AuthenticationRequestHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = getmetatable(anyType)
    methodParams = {getmetatable(self.userName), getmetatable(self.password), getmetatable(self.roles)}
    method = addressHelperClass\getMethod('isRoleValid', methodParams)
    methodArgs = {self.userName, self.password, self.roles}
    resultBoolean = method\invoke(anyType, methodArgs)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'isRoleValid', 0)
AuthenticationTag.validRole = =>
  jm_fn_13 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = getmetatable(anyType)
    method = addressHelperClass\getMethod('validRole', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'validRole', 0)
AuthenticationTag.invalidRole = =>
  jm_fn_14 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = getmetatable(anyType)
    method = addressHelperClass\getMethod('invalidRole', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'invalidRole', 0)
AuthenticationTag.isAuthenticationSessionValid = =>
  jm_fn_15 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = getmetatable(anyType)
    methodParams = {getmetatable(self.roles)}
    method = addressHelperClass\getMethod('isAuthenticationSessionValid', methodParams)
    methodArgs = {self.roles}
    resultBoolean = method\invoke(anyType, methodArgs)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'isAuthenticationSessionValid', 0)
AuthenticationTag.processIfNewLogin = =>
  jm_fn_16 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    helperClass = getmetatable(anyType)
    methodParams = {getmetatable(self.userName), getmetatable(self.password)}
    method = helperClass\getMethod('processIfNewLogin', methodParams)
    methodArgs = {self.userName, self.password}
    resultBoolean = method\invoke(anyType, methodArgs)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_16)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'processIfNewLogin', 0)
AuthenticationTag.processInvalidation = =>
  jm_fn_17 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = getmetatable(anyType)
    method = addressHelperClass\getMethod('processInvalidation', nil)
    resultBoolean = method\invoke(anyType, nil)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_17)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'processInvalidation', 0)
AuthenticationTag.doStartTag = =>
  jm_fn_18 = ->
    stringUtil = StringUtil.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
      request = self.pageContext\getRequest()
      stringBuffer = StringMaker.new()
      stringBuffer\append(' Request URI: ')
      stringBuffer\append(request\getRequestURI())
      self.logUtil\putF(tostring(stringBuffer), self, self.tagStrings.DO_START_TAG)
    if not rawequal(self.command, nil)
      self.propertiesHashMap = StdUtil.getInstance()\createHashMap()
      if rawequal(((self.command < GLOBALS2.NEWPASSWORD and (-1)) or (self.command > GLOBALS2.NEWPASSWORD and 1) or 0), 0)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          self.logUtil\putF('New Password', self, self.tagStrings.DO_START_TAG)
        if not (self\newPassword())
          self.pageContext\getOut()\print('New Password Request Failed.<p/>')
          do
            return '__jreturn', self.EVAL_BODY_INCLUDE
        else
          self.pageContext\getOut()\print('New Password Was Sent.<p/>')
          do
            return '__jreturn', self.SKIP_BODY
      elseif rawequal(((self.command < GLOBALS2.CHANGEPASSWORD and (-1)) or (self.command > GLOBALS2.CHANGEPASSWORD and 1) or 0), 0)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          self.logUtil\putF('Change Password', self, self.tagStrings.DO_START_TAG)
        if not (self\changePassword())
          self.pageContext\getOut()\print('Password Change Attempt Failed.<p/>')
          do
            return '__jreturn', self.EVAL_BODY_INCLUDE
        else
          self.pageContext\getOut()\print('Password Changed Successfully.<p/>')
          do
            return '__jreturn', self.SKIP_BODY
      elseif rawequal(((self.command < WeblisketSessionData.INVALIDATESESSION and (-1)) or (self.command > WeblisketSessionData.INVALIDATESESSION and 1) or 0), 0)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          self.logUtil\putF('INVALIDATESESSION', self, self.tagStrings.DO_START_TAG)
        do
          return '__jreturn', self\invalidateSession()
      else
        if self\isSessionOld()
          if self\processInvalidation()
            if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
              self.logUtil\putF('Processing Invalidation', self, self.tagStrings.DO_START_TAG)
            self.pageContext\getOut()\print('Please login again.<p>')
            if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
              do
                return '__jreturn', TagSupport.SKIP_BODY
            else
              do
                return '__jreturn', TagSupport.EVAL_BODY_INCLUDE
          else
            if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
              self.logUtil\putF('Preparing session for invalidation', self, self.tagStrings.DO_START_TAG)
            if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
              do
                return '__jreturn', TagSupport.SKIP_BODY
            else
              do
                return '__jreturn', TagSupport.EVAL_BODY_INCLUDE
        if (rawequal(self.userName, nil) or rawequal(((self.userName < stringUtil.EMPTY_STRING and (-1)) or (self.userName > stringUtil.EMPTY_STRING and 1) or 0), 0)) and (rawequal(self.password, nil) or rawequal(((self.password < stringUtil.EMPTY_STRING and (-1)) or (self.password > stringUtil.EMPTY_STRING and 1) or 0), 0)) and (not rawequal(self.roles, nil)) and self\isAuthenticationSessionValid()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
            self.logUtil\putF('Authenticated session is valid', self, self.tagStrings.DO_START_TAG)
          if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
            do
              return '__jreturn', TagSupport.EVAL_BODY_INCLUDE
          else
            do
              return '__jreturn', TagSupport.SKIP_BODY
        if (not rawequal(self.userName, nil)) and (not rawequal(self.password, nil)) and self\processIfNewLogin()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
            self.logUtil\putF('Processing new login.', self, self.tagStrings.DO_START_TAG)
          if self\isRoleValid()
            if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
              self.logUtil\putF('Role is valid - Processing new login', self, self.tagStrings.DO_START_TAG)
            self.pageContext\getOut()\print(self\validRole())
            if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
              do
                return '__jreturn', self.EVAL_BODY_INCLUDE
            else
              do
                return '__jreturn', self.SKIP_BODY
          else
            if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
              self.logUtil\putF('Role is not valid - Processing new login', self, self.tagStrings.DO_START_TAG)
            self.pageContext\getOut()\print(self\invalidRole())
            if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
              do
                return '__jreturn', self.SKIP_BODY
            else
              do
                return '__jreturn', self.EVAL_BODY_INCLUDE
        else
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
            self.logUtil\putF('Invalid Login', self, self.tagStrings.DO_START_TAG)
          if (not rawequal(self.userName, nil)) and (not rawequal(((self.userName < stringUtil.EMPTY_STRING and (-1)) or (self.userName > stringUtil.EMPTY_STRING and 1) or 0), 0)) and (not rawequal(self.password, nil)) and (not rawequal(((self.password < stringUtil.EMPTY_STRING and (-1)) or (self.password > stringUtil.EMPTY_STRING and 1) or 0), 0))
            self.pageContext\getOut()\print('Sorry your username and/or password is invalid.<p/>')
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          self.logUtil\putF(tostring(StringMaker.new()\append('Major authentication error - userName: ')\append(self.userName)\append(' Password: ')\append(self.password)\append(' Command: ')\append(self.command)), self, self.tagStrings.DO_START_TAG)
        if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
          do
            return '__jreturn', TagSupport.SKIP_BODY
        else
          do
            return '__jreturn', TagSupport.EVAL_BODY_INCLUDE
    do
      return '__jreturn', self.SKIP_BODY
    return
  try_ok, try_error, try_value = pcall(jm_fn_18)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    AbResponseHandler.sendJspTagLicensingRedirect(self.pageContext, e)
    return self.SKIP_BODY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'doStartTag', 0)
return AuthenticationTag

