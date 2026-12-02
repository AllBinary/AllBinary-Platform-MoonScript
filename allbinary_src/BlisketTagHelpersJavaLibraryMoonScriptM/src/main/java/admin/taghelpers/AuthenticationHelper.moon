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
-- package admin.taghelpers
AuthenticationHelper = {}
package.loaded['admin.taghelpers.AuthenticationHelper'] = AuthenticationHelper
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
PageContext = java_lazy('javax.servlet.jsp.PageContext')
TagSupport = java_lazy('javax.servlet.jsp.tagext.TagSupport')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
BasicUserRole = java_lazy('org.allbinary.business.user.role.BasicUserRole')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
UserRoleFactory = java_lazy('org.allbinary.business.user.role.UserRoleFactory')
UserEntityFactory = java_lazy('org.allbinary.data.tables.user.UserEntityFactory')
UserEntityInterface = java_lazy('org.allbinary.data.tables.user.UserEntityInterface')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
BooleanUtil = java_lazy('org.allbinary.logic.java.bool.BooleanUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TagHelper = require('admin.taghelpers.TagHelper')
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
AuthenticationHelper.__index = AuthenticationHelper
AuthenticationHelper.className = 'AuthenticationHelper'
AuthenticationHelper.javaClassName = 'admin.taghelpers.AuthenticationHelper'
setmetatable(AuthenticationHelper, {__index: TagHelper})
AuthenticationHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.weblisketSession == nil
    self.weblisketSession = nil
  if self.authenticated == nil
    self.authenticated = nil
  if self.sessionUserName == nil
    self.sessionUserName = nil
  if self.role == nil
    self.role = nil
  if self.timeout == nil
    self.timeout = nil
  if self.attemptsInteger == nil
    self.attemptsInteger = nil
  return
AuthenticationHelper._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return AuthenticationHelper._new2(self, ...)
  error('No constructor of AuthenticationHelper takes ' .. count .. ' arguments')
  return
AuthenticationHelper.new = (...) ->
  self = setmetatable({}, AuthenticationHelper)
  AuthenticationHelper._jinit(self, ...)
  return self
AuthenticationHelper._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HashMap')) and (java_a2 == nil or java_is(java_a2, 'PageContext'))
    return AuthenticationHelper._new2_1(self, ...)
  return AuthenticationHelper._new2_2(self, ...)
AuthenticationHelper._new2_1 = (self, hashMap, pageContext) ->
  AuthenticationHelper._jinit(self, hashMap, pageContext\getRequest())
  return self
AuthenticationHelper._new2_2 = (self, hashMap, httpServletRequest) ->
  java_super_init(TagHelper, self)
  AuthenticationHelper._init_fields(self)
  self.weblisketSession = WeblisketSession.new(hashMap, httpServletRequest)
  self\getFormData()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATION)
    self.logUtil\putF(self\outputSessionInfo(), self, self.commonStrings.CONSTRUCTOR)
  return self
AuthenticationHelper.getFormData = =>
  self.authenticated = self.weblisketSession\getAuthentication()
  self.sessionUserName = self.weblisketSession\getUserName()
  self.role = self.weblisketSession\getRole()
  self.attemptsInteger = self.weblisketSession\getAttempts()
  self.timeout = self.weblisketSession\getTimeout()
  return
java_overload(AuthenticationHelper, 'getFormData', 0)
AuthenticationHelper.invalidateSession = =>
  jm_fn_3 = ->
    self.weblisketSession\clear()
    do
      return '__jreturn', TagSupport.EVAL_BODY_INCLUDE
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'invalidateSession()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationHelper, 'invalidateSession', 0)
AuthenticationHelper.isSessionOld = =>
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
      return true
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATION)
      self.logUtil\putF('Role Is Not In Session', self, 'isSessionOld()')
  return self\isRarelyUsedSession()
java_overload(AuthenticationHelper, 'isSessionOld', 0)
AuthenticationHelper.isRarelyUsedSession = =>
  if not rawequal(self.role, nil)
    timeCreated = self.weblisketSession\getCreationTime()
    lastAccess = self.weblisketSession\getLastAccessedTime()
    inactivityAllowed = self.role\getSessionInactivityTimeout()
    calendar = Calendar.getInstance()
    timeFirst = calendar\getTimeInMillis() - lastAccess
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATION)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Session Is Rarely Used - Timeout: ')
      stringBuffer\appendlong(lastAccess)
      stringBuffer\append(' Eval: ')
      stringBuffer\appendlong(timeFirst)
      stringBuffer\append(' > ')
      stringBuffer\appendlong(inactivityAllowed)
      self.logUtil\putF(tostring(stringBuffer), self, 'isRarelyUsedSession()')
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATION)
      self.logUtil\putF('Role Is Not In Session', self, 'isRarelyUsedSession()')
  return false
java_overload(AuthenticationHelper, 'isRarelyUsedSession', 0)
AuthenticationHelper.validRole = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Trying New login<p/>')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to set valid role'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'validRole()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationHelper, 'validRole', 0)
AuthenticationHelper.invalidRole = =>
  jm_fn_5 = ->
    self.weblisketSession\setAuthenticated(false)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Sorry your username and password is invalid on this page. ')
    stringBuffer\append('Trying New login<p/>')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to set role invalid'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'invalidRole()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationHelper, 'invalidRole', 0)
AuthenticationHelper.isAuthenticated = =>
  if BooleanUtil.getInstance()\getFromString(self.authenticated)
    return true
  else
    return false
  return
java_overload(AuthenticationHelper, 'isAuthenticated', 0)
AuthenticationHelper.isAuthenticationSessionValid = (roles) =>
  jm_fn_6 = ->
    if not rawequal(self.role, nil)
      if self\isAuthenticated()
        if not rawequal(self.sessionUserName, nil)
          basicUserRole = self.role\getBasicUserRole()
          basicUserRoleArray = roles\toArray()
          size = (basicUserRoleArray.n or (#basicUserRoleArray))
          for index = 0, size - 1
            mustBeOfRole = basicUserRoleArray[index + 1]
            if require('allbinary_java').equals(basicUserRole, mustBeOfRole)
              if require('allbinary_java').equals(basicUserRole, UserRoleFactory.getInstance().CUSTOMER)
                userEntityInterface = UserEntityFactory.getInstance()
                userInterface = userEntityInterface\getUser(self.sessionUserName)
                if not (userInterface\isSessionValid())
                  do
                    return '__jreturn', false
              do
                return '__jreturn', true
        do
          return '__jreturn', false
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATION)
        self.logUtil\putF('Role Is Not In Session', self, 'isAuthenticationSessionValid()')
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isAuthenticatedSessionValid()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(AuthenticationHelper, 'isAuthenticationSessionValid', 1, jm_fn_7)
AuthenticationHelper.nextAttempt = =>
  if (not rawequal(self.attemptsInteger, nil)) and require('allbinary_java').number_value(self.attemptsInteger, 'intValue') > 0
    self.weblisketSession\setAttempts(require('allbinary_java').number_value(self.attemptsInteger, 'intValue') + 1)
  else
    self.weblisketSession\setAttempts(1)
  return
java_overload(AuthenticationHelper, 'nextAttempt', 0)
AuthenticationHelper.processIfNewLogin = (userName, password) =>
  jm_fn_8 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR)
      self.logUtil\putF(require('allbinary_java').to_string('Starting: ') .. require('allbinary_java').to_string(userName), self, 'processIfNewLogin()')
    if (not rawequal(userName, nil)) and (not rawequal(((userName < StringUtil.getInstance().EMPTY_STRING and (-1)) or (userName > StringUtil.getInstance().EMPTY_STRING and 1) or 0), 0)) and (not rawequal(password, nil)) and (not rawequal(((password < StringUtil.getInstance().EMPTY_STRING and (-1)) or (password > StringUtil.getInstance().EMPTY_STRING and 1) or 0), 0))
      login = nil
      userEntityInterface = UserEntityFactory.getInstance()
      login = userEntityInterface\login(userName, password)
      if rawequal(((login < GLOBALS2.LOGINSUCCESS and (-1)) or (login > GLOBALS2.LOGINSUCCESS and 1) or 0), 0)
        userInterface = userEntityInterface\getUser(userName)
        if userInterface\isSessionValid()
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
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'processIfNewLogin()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(AuthenticationHelper, 'processIfNewLogin', 2, jm_fn_9)
AuthenticationHelper.processInvalidation = =>
  jm_fn_10 = ->
    if BooleanUtil.getInstance()\getFromString(self.timeout)
      self\invalidateSession()
      do
        return '__jreturn', true
    do
      self.weblisketSession\setTimeout(BooleanFactory.getInstance().TRUE_STRING)
      do
        return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'processInvalidation()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationHelper, 'processInvalidation', 0)
AuthenticationHelper.outputSessionInfo = =>
  jm_fn_11 = ->
    calendar = Calendar.getInstance()
    timeCreated = self.weblisketSession\getCreationTime()
    stringBuffer = StringMaker.new()
    lastAccess = self.weblisketSession\getLastAccessedTime()
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Time Since Last Access: ') .. require('allbinary_java').to_string((calendar\getTimeInMillis() - lastAccess))) .. require('allbinary_java').to_string('<br/>\n'))
    if not rawequal(self.role, nil)
      stringBuffer\append('Auth: ')
      stringBuffer\append(self.authenticated)
      stringBuffer\append(' UserName: ')
      stringBuffer\append(self.sessionUserName)
      stringBuffer\append(' Role: ')
      stringBuffer\append(tostring(self.role))
      stringBuffer\append('<br/>\n')
      stringBuffer\append('Time Left: ')
      stringBuffer\appendlong(java_int((self.role\getSessionTimeout() - (calendar\getTimeInMillis() - timeCreated))))
      stringBuffer\append('<br/>\n')
      stringBuffer\append('Inactivity Time Allowed: ')
      stringBuffer\appendlong(java_int(self.role\getSessionTimeout()))
      stringBuffer\append('<br/>\n')
      stringBuffer\append('Inactivity Time Allowed: ')
      stringBuffer\appendlong(java_int(self.role\getSessionInactivityTimeout()))
      stringBuffer\append('<br/>\n')
    else
      stringBuffer\append('Role Is Not Set<br/>\n')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return 'Error'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationHelper, 'outputSessionInfo', 0)
AuthenticationHelper.getRole = =>
  return self.role
java_overload(AuthenticationHelper, 'getRole', 0)
return AuthenticationHelper

