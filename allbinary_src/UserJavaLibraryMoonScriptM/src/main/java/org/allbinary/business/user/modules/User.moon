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
-- package org.allbinary.business.user.modules
User = {}
package.loaded['org.allbinary.business.user.modules.User'] = User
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
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserData = java_lazy('org.allbinary.business.user.UserData')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
UserConfigurationDomDocumentMapping = java_lazy('org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping')
UserConfigurationInterface = java_lazy('org.allbinary.business.user.modules.configuration.UserConfigurationInterface')
UserConfigurationInterfaceFactory = java_lazy('org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory')
Password = java_lazy('org.allbinary.business.user.password.Password')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
UserRoleB = java_lazy('org.allbinary.business.user.role.UserRoleB')
UserRoleData = java_lazy('org.allbinary.business.user.role.UserRoleData')
UserName = java_lazy('org.allbinary.business.user.username.UserName')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
RequestParams = java_lazy('org.allbinary.logic.communication.http.request.RequestParams')
WeblisketSessionData = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionData')
WeblisketSessionInterface = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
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
User.__index = User
User.className = 'User'
User.javaClassName = 'org.allbinary.business.user.modules.User'
User.java_implements = ' UserInterface '
User.java_interfaces = ->
  return {UserInterface}
User._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.userName == nil
    self.userName = nil
  if self.prefixName == nil
    self.prefixName = nil
  if self.firstName == nil
    self.firstName = nil
  if self.lastName == nil
    self.lastName = nil
  if self.middleName == nil
    self.middleName = nil
  if self.suffixName == nil
    self.suffixName = nil
  if self.company == nil
    self.company = nil
  if self.positionAtCompany == nil
    self.positionAtCompany = nil
  if self.mainEmail == nil
    self.mainEmail = nil
  if self.secondaryEmail == nil
    self.secondaryEmail = nil
  if self.homePhone == nil
    self.homePhone = nil
  if self.cellPhone == nil
    self.cellPhone = nil
  if self.workPhone == nil
    self.workPhone = nil
  if self.otherContact == nil
    self.otherContact = nil
  if self.electronicDevice == nil
    self.electronicDevice = nil
  if self.fax == nil
    self.fax = nil
  if self.role == nil
    self.role = nil
  if self.encryption == nil
    self.encryption = nil
  if self.secret == nil
    self.secret = nil
  if self.password == nil
    self.password = nil
  if self.enable_f == nil
    self.enable_f = nil
  if self.permissions == nil
    self.permissions = nil
  if self.userConfigurationInterface == nil
    self.userConfigurationInterface = nil
  return
User._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return User._new0(self, ...)
  elseif count == 1
    return User._new1(self, ...)
  error('No constructor of User takes ' .. count .. ' arguments')
  return
User.new = (...) ->
  self = setmetatable({}, User)
  User._jinit(self, ...)
  return self
User._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest'))
    return User._new1_1(self, ...)
  return User._new1_2(self, ...)
User._new0 = (self) ->
  User._init_fields(self)
  self.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance()
  self.password = Password.new(StringUtil.getInstance().EMPTY_STRING)
  return self
User._new1_1 = (self, request) ->
  User._init_fields(self)
  self\getFormData(RequestParams.new(request)\toHashMap())
  self.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance(self\getRole())
  return self
User._new1_2 = (self, userHashMap) ->
  User._init_fields(self)
  self\getFormData(userHashMap)
  self.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance(self\getRole())
  return self
User.getFormData = (userHashMap) =>
  self.userName = UserName.new(userHashMap)\get()
  stringUtil = StringUtil.getInstance()
  passwordString = stringUtil\getNonNull(userHashMap\get(UserData.PASSWORD))
  stringValidationUtil = StringValidationUtil.getInstance()
  if stringValidationUtil\isEmpty(self.userName) and stringValidationUtil\isEmpty(passwordString)
    self.userName = stringUtil\getNonNull(userHashMap\get(WeblisketSessionData.REMOVABLEUSERNAME))
    passwordString = stringUtil\getNonNull(userHashMap\get(WeblisketSessionData.REMOVABLEPASSWORD))
  encryption = stringUtil\getNonNull(userHashMap\get(EntryData.getInstance().ENCRYPTION))
  secret = stringUtil\getNonNull(userHashMap\get(UserData.SECRET))
  self.password = Password.new(passwordString)
  self.prefixName = stringUtil\getNonNull(userHashMap\get(UserData.PREFIXNAME))
  self.firstName = stringUtil\getNonNull(userHashMap\get(UserData.FIRSTNAME))
  self.lastName = stringUtil\getNonNull(userHashMap\get(UserData.LASTNAME))
  self.middleName = stringUtil\getNonNull(userHashMap\get(UserData.MIDDLENAME))
  self.suffixName = stringUtil\getNonNull(userHashMap\get(UserData.SUFFIXNAME))
  self.company = stringUtil\getNonNull(userHashMap\get(UserData.COMPANY))
  self.positionAtCompany = stringUtil\getNonNull(userHashMap\get(UserData.POSITIONATCOMPANY))
  self.mainEmail = stringUtil\getNonNull(userHashMap\get(UserData.MAINEMAIL))
  self.secondaryEmail = stringUtil\getNonNull(userHashMap\get(UserData.SECONDARYEMAIL))
  self.homePhone = stringUtil\getNonNull(userHashMap\get(UserData.HOMEPHONE))
  self.cellPhone = stringUtil\getNonNull(userHashMap\get(UserData.CELLPHONE))
  self.workPhone = stringUtil\getNonNull(userHashMap\get(UserData.WORKPHONE))
  self.otherContact = stringUtil\getNonNull(userHashMap\get(UserData.OTHERCONTACT))
  self.electronicDevice = stringUtil\getNonNull(userHashMap\get(UserData.ELECTRONICDEVICE))
  self.fax = stringUtil\getNonNull(userHashMap\get(UserData.FAX))
  self.role = UserRoleB.getRole(userHashMap\get(tostring(UserRoleData.NAME)))
  self.permissions = stringUtil\getNonNull(userHashMap\get(UserData.PERMISSIONS))
  if (not (stringValidationUtil\isEmpty(self.permissions))) and rawequal(((self.permissions < StoreFrontData.getInstance().NAME and (-1)) or (self.permissions > StoreFrontData.getInstance().NAME and 1) or 0), 0)
    self.permissions = stringUtil\getNonNull(userHashMap\get(StoreFrontData.getInstance().NAME))
  elseif rawequal(self.permissions, nil)
    self.permissions = 'No Permissions'
  self.enable_f = stringUtil\getNonNull(userHashMap\get(EntryData.getInstance().ENABLE))
  return
User.isValid = =>
  jm_fn_3 = ->
    valid = true
    if not (UserName.getInstance()\isValid(self.userName))
      valid = false
    if not (self.password\isValid())
      valid = false
    stringValidationUtil = StringValidationUtil.getInstance()
    if not (stringValidationUtil\isValidRequired(self.firstName, 1, UserData.MAXLEN))
      valid = false
    if not (stringValidationUtil\isValidRequired(self.lastName, 1, UserData.MAXLEN))
      valid = false
    if (not (stringValidationUtil\isValidRequired(self.mainEmail, 1, UserData.MAXLEN))) or rawequal(((string.find(self.mainEmail, '@', 1, true) or 0) - 1), -1)
      valid = false
    do
      return '__jreturn', valid
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VALIDATIONERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put('Failed to validate form', self, commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
User.validationInfo = =>
  jm_fn_4 = ->
    stringValidationUtil = StringValidationUtil.getInstance()
    stringBuffer = StringMaker.new()
    stringBuffer\append(UserName.getValidationInfo(self.userName))
    stringBuffer\append(self.password\getValidationInfo())
    if not (stringValidationUtil\isValidRequired(self.firstName, 1, UserData.MAXLEN))
      stringBuffer\append('Please enter a valid First Name.<br />')
    if not (stringValidationUtil\isValidRequired(self.lastName, 1, UserData.MAXLEN))
      stringBuffer\append('Please enter a valid Last Name.<br />')
    if (not (stringValidationUtil\isValidRequired(self.mainEmail, 1, UserData.MAXLEN))) or rawequal(((string.find(self.mainEmail, '@', 1, true) or 0) - 1), -1)
      stringBuffer\append('Please enter a valid email address.<br />')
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
User.setUserName = (value) =>
  self.userName = value
  return
User.setPrefixName = (value) =>
  self.prefixName = value
  return
User.setFirstName = (value) =>
  self.firstName = value
  return
User.setLastName = (value) =>
  self.lastName = value
  return
User.setMiddleName = (value) =>
  self.middleName = value
  return
User.setSuffixName = (value) =>
  self.suffixName = value
  return
User.setCompany = (value) =>
  self.company = value
  return
User.setPositionAtCompany = (value) =>
  self.positionAtCompany = value
  return
User.setMainEmail = (value) =>
  self.mainEmail = value
  return
User.setSecondaryEmail = (value) =>
  self.secondaryEmail = value
  return
User.setHomePhone = (value) =>
  self.homePhone = value
  return
User.setCellPhone = (value) =>
  self.cellPhone = value
  return
User.setWorkPhone = (value) =>
  self.workPhone = value
  return
User.setOtherContact = (value) =>
  self.otherContact = value
  return
User.setElectronicContact = (value) =>
  self.electronicDevice = value
  return
User.setFax = (value) =>
  self.fax = value
  return
User.setRole = (role) =>
  self.role = role
  return
User.setPermissions = (value) =>
  self.permissions = value
  return
User.setEncryption = (value) =>
  self.encryption = value
  return
User.setSecret = (value) =>
  self.secret = value
  return
User.setPassword = (value) =>
  self.password\set(value)
  return
User.enable = =>
  self\setEnable('Yes')
  return
User.disable = =>
  self\setEnable('No')
  return
User.setEnable = (enable) =>
  self.enable_f = enable
  return
User.getUserName = =>
  return self.userName
User.getPrefixName = =>
  return self.prefixName
User.getFirstName = =>
  return self.firstName
User.getLastName = =>
  return self.lastName
User.getMiddleName = =>
  return self.middleName
User.getSuffixName = =>
  return self.suffixName
User.getCompany = =>
  return self.company
User.getPositionAtCompany = =>
  return self.positionAtCompany
User.getMainEmail = =>
  return self.mainEmail
User.getSecondaryEmail = =>
  return self.secondaryEmail
User.getHomePhone = =>
  return self.homePhone
User.getCellPhone = =>
  return self.cellPhone
User.getWorkPhone = =>
  return self.workPhone
User.getOtherContact = =>
  return self.otherContact
User.getElectronicContact = =>
  return self.electronicDevice
User.getFax = =>
  return self.fax
User.getRole = =>
  return self.role
User.getPermissions = =>
  return self.permissions
User.getEncryption = =>
  return self.encryption
User.getSecret = =>
  return self.secret
User.getPassword = =>
  return self.password\get()
User.toVector = =>
  values = BasicArrayListD.new()
  values\add(self.userName)
  values\add(self.prefixName)
  values\add(self.firstName)
  values\add(self.lastName)
  values\add(self.middleName)
  values\add(self.suffixName)
  values\add(self.company)
  values\add(self.positionAtCompany)
  values\add(self.mainEmail)
  values\add(self.secondaryEmail)
  values\add(self.homePhone)
  values\add(self.cellPhone)
  values\add(self.workPhone)
  values\add(self.otherContact)
  values\add(self.electronicDevice)
  values\add(self.fax)
  values\add(tostring(self\getRole()))
  userConfigurationDomDocumentMapping = UserConfigurationDomDocumentMapping.new(self\getUserConfigurationInterface())
  values\add(userConfigurationDomDocumentMapping\toDomDocumentString())
  values\add(self.permissions)
  values\addAllList(self.password\toVector(self.secret))
  values\add(self.enable_f)
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  values\add(time)
  values\add(time)
  return values
User.toHashMap = =>
  values = StdUtil.getInstance()\createHashMap()
  values\put(UserData.USERNAME, self.userName)
  values\put(UserData.PREFIXNAME, self.prefixName)
  values\put(UserData.FIRSTNAME, self.firstName)
  values\put(UserData.LASTNAME, self.lastName)
  values\put(UserData.MIDDLENAME, self.middleName)
  values\put(UserData.SUFFIXNAME, self.suffixName)
  values\put(UserData.COMPANY, self.company)
  values\put(UserData.POSITIONATCOMPANY, self.positionAtCompany)
  values\put(UserData.MAINEMAIL, self.mainEmail)
  values\put(UserData.SECONDARYEMAIL, self.secondaryEmail)
  values\put(UserData.HOMEPHONE, self.homePhone)
  values\put(UserData.CELLPHONE, self.cellPhone)
  values\put(UserData.WORKPHONE, self.workPhone)
  values\put(UserData.OTHERCONTACT, self.otherContact)
  values\put(UserData.ELECTRONICDEVICE, self.electronicDevice)
  values\put(UserData.FAX, self.fax)
  if not rawequal(self\getRole(), nil)
    values\put(tostring(UserRoleData.NAME), tostring(self\getRole()))
  userConfigurationDomDocumentMapping = UserConfigurationDomDocumentMapping.new(self\getUserConfigurationInterface())
  values\put(UserData.CONFIGURATION, userConfigurationDomDocumentMapping\toDomDocumentString())
  values\put(UserData.PERMISSIONS, self.permissions)
  values\putAll(self.password\toHashMap(self.secret))
  values\put(EntryData.getInstance().ENABLE, self.enable_f)
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  values\put(EntryData.getInstance().LASTMODIFIED, time)
  return values
User.toPasswordHashMap = =>
  return self.password\toHashMap(self.secret)
User.validateSession = (weblisketSession) =>
  weblisketSession\setAuthenticated()
  weblisketSession\setRole(self\getRole())
  weblisketSession\setUserName(self\getUserName())
  return
User.updateSession = (weblisketSession) =>
  return
User.isSessionValid = =>
  return true
User.getKey = =>
  return self.userName
User.toValidationInfoDoc = =>
  return nil
User.toValidationInfoNode = (document) =>
  return nil
User.getUserConfigurationInterface = =>
  return self.userConfigurationInterface
User.setUserConfigurationInterface = (userConfigurationInterface) =>
  self.userConfigurationInterface = userConfigurationInterface
  return
return User

