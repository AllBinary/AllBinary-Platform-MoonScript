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
FileAuthenticationTag = {}
package.loaded['admin.tags.FileAuthenticationTag'] = FileAuthenticationTag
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
TagSupport = java_lazy('javax.servlet.jsp.tagext.TagSupport')
InstallerInfo = java_lazy('org.allbinary.business.init.InstallerInfo')
BasicUserRole = java_lazy('org.allbinary.business.user.role.BasicUserRole')
BasicUserRoleFactory = java_lazy('org.allbinary.business.user.role.BasicUserRoleFactory')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
BasicWeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.BasicWeblisketSession')
WeblisketSessionData = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
BooleanUtil = java_lazy('org.allbinary.logic.java.bool.BooleanUtil')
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
FileAuthenticationTag.__index = FileAuthenticationTag
FileAuthenticationTag.className = 'FileAuthenticationTag'
FileAuthenticationTag.javaClassName = 'admin.tags.FileAuthenticationTag'
setmetatable(FileAuthenticationTag, {__index: CustomTagSupport})
FileAuthenticationTag._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.attemptsInteger == nil
    self.attemptsInteger = nil
  if self.weblisketSession == nil
    self.weblisketSession = nil
  if self.request == nil
    self.request = nil
  if self.command == nil
    self.command = nil
  if self.userName == nil
    self.userName = nil
  if self.password == nil
    self.password = nil
  if self.newPassword_f == nil
    self.newPassword_f = nil
  if self.authenticated == nil
    self.authenticated = nil
  if self.sessionUserName == nil
    self.sessionUserName = nil
  if self.role == nil
    self.role = nil
  if self.timeout == nil
    self.timeout = nil
  if self.roles == nil
    self.roles = nil
  return
FileAuthenticationTag._jinit = (self) ->
  java_super_init(CustomTagSupport, self)
  FileAuthenticationTag._init_fields(self)
  return self
FileAuthenticationTag.new = (...) ->
  self = setmetatable({}, FileAuthenticationTag)
  FileAuthenticationTag._jinit(self, ...)
  return self
FileAuthenticationTag.setCommand = (command) =>
  self.command = command
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(FileAuthenticationTag, 'setCommand', 1, jm_fn_3)
FileAuthenticationTag.setUserName = (userName) =>
  self.userName = userName
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(FileAuthenticationTag, 'setUserName', 1, jm_fn_4)
FileAuthenticationTag.setPassword = (value) =>
  self.password = value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(FileAuthenticationTag, 'setPassword', 1, jm_fn_5)
FileAuthenticationTag.setNewPassword = (value) =>
  self.newPassword_f = value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(FileAuthenticationTag, 'setNewPassword', 1, jm_fn_6)
FileAuthenticationTag.setRoles = (values) =>
  self.roles = values
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(FileAuthenticationTag, 'setRoles', 1, jm_fn_7)
FileAuthenticationTag.makeSessionValid = (storedRole, userName) =>
  self.weblisketSession\setAuthenticated()
  self.weblisketSession\setRole(storedRole)
  self.weblisketSession\setUserName(userName)
  self.request\removeAttribute(WeblisketSessionData.REMOVABLEUSERNAME)
  self.request\removeAttribute(WeblisketSessionData.REMOVABLEPASSWORD)
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicUserRole')) and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(FileAuthenticationTag, 'makeSessionValid', 2, jm_fn_8)
FileAuthenticationTag.getFormData = =>
  self.authenticated = self.weblisketSession\getAuthentication()
  self.sessionUserName = self.weblisketSession\getUserName()
  self.role = self.weblisketSession\getRole()
  self.attemptsInteger = self.weblisketSession\getAttempts()
  self.timeout = self.weblisketSession\getTimeout()
  return
java_overload(FileAuthenticationTag, 'getFormData', 0)
FileAuthenticationTag.nextAttempt = =>
  if (not rawequal(self.attemptsInteger, nil)) and require('allbinary_java').number_value(self.attemptsInteger, 'intValue') > 0
    self.weblisketSession\setAttempts(require('allbinary_java').number_value(self.attemptsInteger, 'intValue') + 1)
  else
    self.weblisketSession\setAttempts(1)
  return
java_overload(FileAuthenticationTag, 'nextAttempt', 0)
FileAuthenticationTag.changePassword = =>
  jm_fn_9 = ->
    userName = self.request\getParameter(WeblisketSessionData.REMOVABLEUSERNAME)
    password = self.request\getParameter(WeblisketSessionData.REMOVABLEPASSWORD)
    newPassword = self.request\getParameter(WeblisketSessionData.REMOVABLENEWPASSWORD)
    newReenteredPassword = self.request\getParameter(WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD)
    if not rawequal(((newPassword < newReenteredPassword and (-1)) or (newPassword > newReenteredPassword and 1) or 0), 0)
      do
        return '__jreturn', false
    installerInfo = InstallerInfo.new()
    if installerInfo\isValid(userName, password)
      installerInfo\setPassword(newPassword)
      installerInfo\write()
      self.weblisketSession\setUserName(userName)
      self.weblisketSession\setPassword(newPassword)
      do
        return '__jreturn', true
    do
      return '__jreturn', false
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
java_overload(FileAuthenticationTag, 'changePassword', 0)
FileAuthenticationTag.invalidateSession = =>
  jm_fn_10 = ->
    self.weblisketSession\clear()
    do
      return '__jreturn', require('allbinary_java').number_value(TagSupport.EVAL_BODY_INCLUDE, 'intValue')
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'invalidateSession()', e)
    return TagSupport.SKIP_BODY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(FileAuthenticationTag, 'invalidateSession', 0)
FileAuthenticationTag.isSessionOld = =>
  jm_fn_11 = ->
    if not rawequal(self.role, nil)
      timeCreated = self.weblisketSession\getCreationTime()
      sessionTimout = self.role\getSessionTimeout()
      calendar = Calendar.getInstance()
      timeFirst = calendar\getTimeInMillis() - sessionTimout
      if timeFirst > timeCreated
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATION)
          stringBuffer = StringMaker.new()
          stringBuffer\append('Session Is Old - Timeout: ')
          stringBuffer\appendlong(sessionTimout)
          stringBuffer\append(' Eval: ')
          stringBuffer\appendlong(timeFirst)
          stringBuffer\append(' > ')
          stringBuffer\appendlong(timeCreated)
          self.logUtil\putF(tostring(stringBuffer), self, 'isSessionOld()')
        do
          return '__jreturn', true
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATION)
        self.logUtil\putF('Role Is Not In Session', self, 'isSessionOld()')
    do
      return '__jreturn', self\isRarelyUsedSession()
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isSessionOld()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(FileAuthenticationTag, 'isSessionOld', 0)
FileAuthenticationTag.isRarelyUsedSession = =>
  if not rawequal(self.role, nil)
    timeCreated = self.weblisketSession\getCreationTime()
    lastAccess = self.weblisketSession\getLastAccessedTime()
    timePassed = self.role\getSessionInactivityTimeout()
    calendar = Calendar.getInstance()
    timeFirst = calendar\getTimeInMillis() - lastAccess
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATION)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Session Is Rarely Used - Timeout: ')
      stringBuffer\appendlong(lastAccess)
      stringBuffer\append(' Eval: ')
      stringBuffer\appendlong(timeFirst)
      stringBuffer\append(' > ')
      stringBuffer\appendlong(timePassed)
      self.logUtil\putF(tostring(stringBuffer), self, 'isRarelyUsedSession()')
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATION)
      self.logUtil\putF('Role Is Not In Session', self, 'isRarelyUsedSession()')
  return false
java_overload(FileAuthenticationTag, 'isRarelyUsedSession', 0)
FileAuthenticationTag.isRoleValid = =>
  jm_fn_12 = ->
    self\makeSessionValid(BasicUserRoleFactory.getInstance().INSTALLER, self.userName)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isRoleValid()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(FileAuthenticationTag, 'isRoleValid', 0)
FileAuthenticationTag.validRole = =>
  jm_fn_13 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Trying New login<p>')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to set valid role'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'validRole()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(FileAuthenticationTag, 'validRole', 0)
FileAuthenticationTag.invalidRole = =>
  jm_fn_14 = ->
    self.weblisketSession\setAuthenticated(false)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Sorry your username and password is invalid on this page.')
    stringBuffer\append('Trying New login<p>')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to set role invalid'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'invalidRole()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(FileAuthenticationTag, 'invalidRole', 0)
FileAuthenticationTag.isAuthenticationSessionValid = =>
  jm_fn_15 = ->
    if BooleanUtil.getInstance()\getFromString(self.authenticated)
      size = self.roles\size()
      for index = 0, size - 1
        mustBeOfRole = self.roles\get(index)
        if (not rawequal(self.sessionUserName, nil)) and require('allbinary_java').equals(self.role, mustBeOfRole)
          do
            return '__jreturn', true
      do
        return '__jreturn', false
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isAuthenticationSessionValid()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(FileAuthenticationTag, 'isAuthenticationSessionValid', 0)
FileAuthenticationTag.processIfNewLogin = =>
  jm_fn_16 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Starting for User: ') .. require('allbinary_java').to_string(self.userName)) .. require('allbinary_java').to_string(' Attempt: ')) .. require('allbinary_java').to_string(self.weblisketSession\getAttempts()), self, 'processIfNewLogin()')
    if (not rawequal(self.userName, nil)) and (not rawequal(((self.userName < StringUtil.getInstance().EMPTY_STRING and (-1)) or (self.userName > StringUtil.getInstance().EMPTY_STRING and 1) or 0), 0)) and (not rawequal(self.password, nil)) and (not rawequal(((self.password < StringUtil.getInstance().EMPTY_STRING and (-1)) or (self.password > StringUtil.getInstance().EMPTY_STRING and 1) or 0), 0))
      login = nil
      installerInfo = InstallerInfo.new()
      if installerInfo\isValid(self.userName, self.password)
        login = GLOBALS2.LOGINSUCCESS
      else
        login = GLOBALS2.LOGINFAILED
      if rawequal(((login < GLOBALS2.LOGINSUCCESS and (-1)) or (login > GLOBALS2.LOGINSUCCESS and 1) or 0), 0)
        self.weblisketSession\setAttempts(0)
        do
          return '__jreturn', true
      self\nextAttempt()
      do
        return '__jreturn', false
    self\nextAttempt()
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_16)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'processIfNewLogin()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(FileAuthenticationTag, 'processIfNewLogin', 0)
FileAuthenticationTag.processInvalidation = =>
  jm_fn_17 = ->
    if BooleanUtil.getInstance()\getFromString(self.timeout)
      self\invalidateSession()
      do
        return '__jreturn', true
    do
      self.weblisketSession\setTimeout(BooleanFactory.getInstance().TRUE_STRING)
      do
        return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_17)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isSetToInvalidate()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(FileAuthenticationTag, 'processInvalidation', 0)
FileAuthenticationTag.doStartTag = =>
  jm_fn_18 = ->
    stringUtil = StringUtil.getInstance()
    self.request = self.pageContext\getRequest()
    self.weblisketSession = BasicWeblisketSession.new(self.pageContext)
    self\getFormData()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
      self.logUtil\putF('Started', self, self.tagStrings.DO_START_TAG)
    if not rawequal(self.command, nil)
      if rawequal(((self.command < GLOBALS2.CHANGEPASSWORD and (-1)) or (self.command > GLOBALS2.CHANGEPASSWORD and 1) or 0), 0)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          self.logUtil\putF('Change Password', self, self.tagStrings.DO_START_TAG)
        if not (self\changePassword())
          self.pageContext\getOut()\print('Password Change Attempt Failed.<p>')
          do
            return '__jreturn', self.EVAL_BODY_INCLUDE
        else
          self.pageContext\getOut()\print('Password Changed Successfully.<p>')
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
          if (not rawequal(self.userName, nil)) and (not rawequal(((self.userName < StringUtil.getInstance().EMPTY_STRING and (-1)) or (self.userName > StringUtil.getInstance().EMPTY_STRING and 1) or 0), 0)) and (not rawequal(self.password, nil)) and (not rawequal(((self.password < StringUtil.getInstance().EMPTY_STRING and (-1)) or (self.password > StringUtil.getInstance().EMPTY_STRING and 1) or 0), 0))
            self.pageContext\getOut()\print('Sorry your username and/or password is invalid.<p>')
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          stringBuffer = StringMaker.new()
          stringBuffer\append('Major authentication error - userName: ')
          stringBuffer\append(self.userName)
          stringBuffer\append(' Password: ')
          stringBuffer\append(self.password)
          stringBuffer\append(' Command: ')
          stringBuffer\append(self.command)
          self.logUtil\putF(tostring(stringBuffer), self, self.tagStrings.DO_START_TAG)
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
java_overload(FileAuthenticationTag, 'doStartTag', 0)
return FileAuthenticationTag

