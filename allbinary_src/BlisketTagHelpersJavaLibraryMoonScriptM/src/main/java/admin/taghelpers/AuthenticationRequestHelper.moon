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
AuthenticationRequestHelper = {}
package.loaded['admin.taghelpers.AuthenticationRequestHelper'] = AuthenticationRequestHelper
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
UserData = java_lazy('org.allbinary.business.user.UserData')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
Password = java_lazy('org.allbinary.business.user.password.Password')
BasicUserRole = java_lazy('org.allbinary.business.user.role.BasicUserRole')
UserEntityFactory = java_lazy('org.allbinary.data.tables.user.UserEntityFactory')
UserEntityInterface = java_lazy('org.allbinary.data.tables.user.UserEntityInterface')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
WeblisketSessionData = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionData')
WeblisketSessionInterface = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
NewPasswordEmail = java_lazy('org.allbinary.logic.communication.smtp.email.NewPasswordEmail')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TagHelper = require('admin.taghelpers.TagHelper')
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
AuthenticationRequestHelper.__index = AuthenticationRequestHelper
AuthenticationRequestHelper.className = 'AuthenticationRequestHelper'
AuthenticationRequestHelper.javaClassName = 'admin.taghelpers.AuthenticationRequestHelper'
setmetatable(AuthenticationRequestHelper, {__index: TagHelper})
AuthenticationRequestHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  if self.weblisketSession == nil
    self.weblisketSession = nil
  if self.request == nil
    self.request = nil
  return
AuthenticationRequestHelper._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return AuthenticationRequestHelper._new2(self, ...)
  error('No constructor of AuthenticationRequestHelper takes ' .. count .. ' arguments')
  return
AuthenticationRequestHelper.new = (...) ->
  self = setmetatable({}, AuthenticationRequestHelper)
  AuthenticationRequestHelper._jinit(self, ...)
  return self
AuthenticationRequestHelper._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HashMap')) and (java_a2 == nil or java_is(java_a2, 'PageContext'))
    return AuthenticationRequestHelper._new2_1(self, ...)
  return AuthenticationRequestHelper._new2_2(self, ...)
AuthenticationRequestHelper._new2_1 = (self, hashMap, pageContext) ->
  java_super_init(TagHelper, self)
  AuthenticationRequestHelper._init_fields(self)
  self.weblisketSession = WeblisketSession.new(hashMap, pageContext)
  self.request = pageContext\getRequest()
  return self
AuthenticationRequestHelper._new2_2 = (self, hashMap, httpServletRequest) ->
  java_super_init(TagHelper, self)
  AuthenticationRequestHelper._init_fields(self)
  self.weblisketSession = WeblisketSession.new(hashMap, httpServletRequest)
  self.request = httpServletRequest
  return self
AuthenticationRequestHelper.generateNewPassword = =>
  if (not rawequal(self.weblisketSession, nil)) and (not rawequal(self.weblisketSession\getId(), nil))
    startIndex = self.weblisketSession\getId()\length()
    if startIndex >= 8
      return self.weblisketSession\getId()\substring(startIndex - 8)
    else
      error(require('java.lang.Exception').new('Error Generating New Password'), 0)
  else
    error(require('java.lang.Exception').new('No Session Available For Generating New Password'), 0)
  return
java_overload(AuthenticationRequestHelper, 'generateNewPassword', 0)
AuthenticationRequestHelper.newPassword = =>
  jm_fn_4 = ->
    userName = self.request\getParameter(WeblisketSessionData.REMOVABLEUSERNAME)
    email = self.request\getParameter(UserData.MAINEMAIL)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
      self.logUtil\putF(require('allbinary_java').to_string('Generating New Password For: ') .. require('allbinary_java').to_string(userName), self, 'newPassword()')
    userEntityInterface = UserEntityFactory.getInstance()
    userInterface = userEntityInterface\getUser(userName)
    if not rawequal(userInterface\getMainEmail()\compareTo(email), 0)
      if (not rawequal(userInterface\getSecondaryEmail(), nil)) and (not rawequal(userInterface\getSecondaryEmail()\compareTo(email), 0))
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
          self.logUtil\putF('Requested Email Is Not In User Profile', self, 'newPassword()')
        do
          return '__jreturn', false
    newPassword = self\generateNewPassword()
    userInterface\setPassword(newPassword)
    newPasswordHashMap = userInterface\toPasswordHashMap()
    UserEntityFactory.getInstance()\update(userName, newPasswordHashMap)
    NewPasswordEmail.new(self.abeClientInformation, userInterface, newPassword)\process()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
      self.logUtil\putF(require('allbinary_java').to_string('Generated New Password For: ') .. require('allbinary_java').to_string(userName), self, 'newPassword()')
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'newPassword()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationRequestHelper, 'newPassword', 0)
AuthenticationRequestHelper.changePassword = =>
  jm_fn_5 = ->
    userName = self.request\getParameter(WeblisketSessionData.REMOVABLEUSERNAME)
    passwordString = self.request\getParameter(WeblisketSessionData.REMOVABLEPASSWORD)
    newPassword = self.request\getParameter(WeblisketSessionData.REMOVABLENEWPASSWORD)
    newReenteredPassword = self.request\getParameter(WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
      self.logUtil\putF(require('allbinary_java').to_string('Changing Password For User: ') .. require('allbinary_java').to_string(userName), self, 'changePassword()')
    password = Password.new(newPassword)
    if not (password\isValid())
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
        self.logUtil\putF('New Password Is Not Valid', self, 'changePassword()')
      do
        return '__jreturn', false
    if not rawequal(((newPassword < newReenteredPassword and (-1)) or (newPassword > newReenteredPassword and 1) or 0), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
        self.logUtil\putF('New Password Fields Do Not Match', self, 'changePassword()')
      do
        return '__jreturn', false
    sessionPassword = self.weblisketSession\getPassword()
    userEntityInterface = UserEntityFactory.getInstance()
    userInterface = userEntityInterface\getUser(userName)
    login = userEntityInterface\login(userName, passwordString)
    if rawequal(((login < GLOBALS2.LOGINSUCCESS and (-1)) or (login > GLOBALS2.LOGINSUCCESS and 1) or 0), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
        self.logUtil\putF('Authentication Successful', self, 'changePassword()')
      newPasswordHashMap = password\toHashMap(nil)
      UserEntityFactory.getInstance()\update(userName, newPasswordHashMap)
      NewPasswordEmail.new(self.abeClientInformation, userInterface, newPassword)\process()
      do
        return '__jreturn', true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
      self.logUtil\putF('Authentication Failed', self, 'changePassword()')
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put('Authentication Failed', self, 'changePassword()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationRequestHelper, 'changePassword', 0)
AuthenticationRequestHelper.isRoleValid = (userName, password, roles) =>
  jm_fn_6 = ->
    userEntityInterface = UserEntityFactory.getInstance()
    userInterface = userEntityInterface\getUser(userName)
    if rawequal(userInterface\getRole(), nil)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
        self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Role is null: ') .. require('allbinary_java').to_string(userInterface\getRole())) .. require('allbinary_java').to_string(' Valid Roles: ')) .. require('allbinary_java').to_string(tostring(roles)), self, 'isRoleValid()')
      do
        return '__jreturn', false
    basicUserRoleArray = roles\toArray()
    size = (basicUserRoleArray.n or (#basicUserRoleArray))
    for index = 0, size - 1
      nextRole = basicUserRoleArray[index + 1]
      if require('allbinary_java').equals(userInterface\getRole()\getBasicUserRole(), nextRole)
        userInterface\validateSession(self.weblisketSession)
        self.request\removeAttribute(WeblisketSessionData.REMOVABLEUSERNAME)
        self.request\removeAttribute(WeblisketSessionData.REMOVABLEPASSWORD)
        do
          return '__jreturn', true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Role is not valid: ')
      stringBuffer\append(tostring(userInterface\getRole()))
      stringBuffer\append(' Valid Roles: ')
      stringBuffer\append(tostring(roles))
      self.logUtil\putF(tostring(stringBuffer), self, 'isRoleValid()')
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isRoleValid()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or java_is(java_a3, 'BasicArrayList'))
  java_overload(AuthenticationRequestHelper, 'isRoleValid', 3, jm_fn_7)
return AuthenticationRequestHelper

