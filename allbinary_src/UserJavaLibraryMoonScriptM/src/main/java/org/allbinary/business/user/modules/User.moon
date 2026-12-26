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
User.__index = User
User.className = 'User'
User.javaClassName = 'org.allbinary.business.user.modules.User'
User.java_implements = ' UserInterface '
User.java_interfaces = ->
  return {UserInterface}
User._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.userName_pUser == nil
    self.userName_pUser = nil
  if self.prefixName_pUser == nil
    self.prefixName_pUser = nil
  if self.firstName_pUser == nil
    self.firstName_pUser = nil
  if self.lastName_pUser == nil
    self.lastName_pUser = nil
  if self.middleName_pUser == nil
    self.middleName_pUser = nil
  if self.suffixName_pUser == nil
    self.suffixName_pUser = nil
  if self.company_pUser == nil
    self.company_pUser = nil
  if self.positionAtCompany_pUser == nil
    self.positionAtCompany_pUser = nil
  if self.mainEmail_pUser == nil
    self.mainEmail_pUser = nil
  if self.secondaryEmail_pUser == nil
    self.secondaryEmail_pUser = nil
  if self.homePhone_pUser == nil
    self.homePhone_pUser = nil
  if self.cellPhone_pUser == nil
    self.cellPhone_pUser = nil
  if self.workPhone_pUser == nil
    self.workPhone_pUser = nil
  if self.otherContact_pUser == nil
    self.otherContact_pUser = nil
  if self.electronicDevice_pUser == nil
    self.electronicDevice_pUser = nil
  if self.fax_pUser == nil
    self.fax_pUser = nil
  if self.role_pUser == nil
    self.role_pUser = nil
  if self.encryption_pUser == nil
    self.encryption_pUser = nil
  if self.secret_pUser == nil
    self.secret_pUser = nil
  if self.password_pUser == nil
    self.password_pUser = nil
  if self.enable_f_pUser == nil
    self.enable_f_pUser = nil
  if self.permissions_pUser == nil
    self.permissions_pUser = nil
  if self.userConfigurationInterface_pUser == nil
    self.userConfigurationInterface_pUser = nil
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
  self.userConfigurationInterface_pUser = UserConfigurationInterfaceFactory.getInstance()
  self.password_pUser = Password.new(StringUtil.getInstance().EMPTY_STRING)
  return self
User._new1_1 = (self, request) ->
  User._init_fields(self)
  self\getFormData(RequestParams.new(request)\toHashMap())
  self.userConfigurationInterface_pUser = UserConfigurationInterfaceFactory.getInstance(self\getRole())
  return self
User._new1_2 = (self, userHashMap) ->
  User._init_fields(self)
  self\getFormData(userHashMap)
  self.userConfigurationInterface_pUser = UserConfigurationInterfaceFactory.getInstance(self\getRole())
  return self
User.getFormData = (userHashMap) =>
  self.userName_pUser = UserName.new(userHashMap)\get()
  stringUtil = StringUtil.getInstance()
  passwordString = stringUtil\getNonNull(userHashMap\get(UserData.PASSWORD))
  stringValidationUtil = StringValidationUtil.getInstance()
  if stringValidationUtil\isEmpty(self.userName_pUser) and stringValidationUtil\isEmpty(passwordString)
    self.userName_pUser = stringUtil\getNonNull(userHashMap\get(WeblisketSessionData.REMOVABLEUSERNAME))
    passwordString = stringUtil\getNonNull(userHashMap\get(WeblisketSessionData.REMOVABLEPASSWORD))
  encryption = stringUtil\getNonNull(userHashMap\get(EntryData.getInstance().ENCRYPTION))
  secret = stringUtil\getNonNull(userHashMap\get(UserData.SECRET))
  self.password_pUser = Password.new(passwordString)
  self.prefixName_pUser = stringUtil\getNonNull(userHashMap\get(UserData.PREFIXNAME))
  self.firstName_pUser = stringUtil\getNonNull(userHashMap\get(UserData.FIRSTNAME))
  self.lastName_pUser = stringUtil\getNonNull(userHashMap\get(UserData.LASTNAME))
  self.middleName_pUser = stringUtil\getNonNull(userHashMap\get(UserData.MIDDLENAME))
  self.suffixName_pUser = stringUtil\getNonNull(userHashMap\get(UserData.SUFFIXNAME))
  self.company_pUser = stringUtil\getNonNull(userHashMap\get(UserData.COMPANY))
  self.positionAtCompany_pUser = stringUtil\getNonNull(userHashMap\get(UserData.POSITIONATCOMPANY))
  self.mainEmail_pUser = stringUtil\getNonNull(userHashMap\get(UserData.MAINEMAIL))
  self.secondaryEmail_pUser = stringUtil\getNonNull(userHashMap\get(UserData.SECONDARYEMAIL))
  self.homePhone_pUser = stringUtil\getNonNull(userHashMap\get(UserData.HOMEPHONE))
  self.cellPhone_pUser = stringUtil\getNonNull(userHashMap\get(UserData.CELLPHONE))
  self.workPhone_pUser = stringUtil\getNonNull(userHashMap\get(UserData.WORKPHONE))
  self.otherContact_pUser = stringUtil\getNonNull(userHashMap\get(UserData.OTHERCONTACT))
  self.electronicDevice_pUser = stringUtil\getNonNull(userHashMap\get(UserData.ELECTRONICDEVICE))
  self.fax_pUser = stringUtil\getNonNull(userHashMap\get(UserData.FAX))
  self.role_pUser = UserRoleB.getRole(userHashMap\get(UserRoleData.NAME))
  self.permissions_pUser = stringUtil\getNonNull(userHashMap\get(UserData.PERMISSIONS))
  if (not (stringValidationUtil\isEmpty(self.permissions_pUser))) and rawequal(((self.permissions_pUser < StoreFrontData.getInstance().NAME and (-1)) or (self.permissions_pUser > StoreFrontData.getInstance().NAME and 1) or 0), 0)
    self.permissions_pUser = stringUtil\getNonNull(userHashMap\get(StoreFrontData.getInstance().NAME))
  elseif rawequal(self.permissions_pUser, nil)
    self.permissions_pUser = 'No Permissions'
  self.enable_f_pUser = stringUtil\getNonNull(userHashMap\get(EntryData.getInstance().ENABLE))
  return
User.isValid = =>
  jm_fn_3 = ->
    valid = true
    if not (UserName.getInstance()\isValid(self.userName_pUser))
      valid = false
    if not (self.password_pUser\isValid())
      valid = false
    stringValidationUtil = StringValidationUtil.getInstance()
    if not (stringValidationUtil\isValidRequired(self.firstName_pUser, 1, UserData.MAXLEN))
      valid = false
    if not (stringValidationUtil\isValidRequired(self.lastName_pUser, 1, UserData.MAXLEN))
      valid = false
    if (not (stringValidationUtil\isValidRequired(self.mainEmail_pUser, 1, UserData.MAXLEN))) or rawequal(((string.find(self.mainEmail_pUser, '@', 1, true) or 0) - 1), -(1))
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
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VALIDATIONERROR)
        commonStrings = CommonStrings.getInstance()
        self.logUtil\put('Failed to validate form', self, commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
User.validationInfo = =>
  jm_fn_4 = ->
    stringValidationUtil = StringValidationUtil.getInstance()
    stringBuffer = StringMaker.new()
    stringBuffer\append(UserName.getValidationInfo(self.userName_pUser))
    stringBuffer\append(self.password_pUser\getValidationInfo())
    if not (stringValidationUtil\isValidRequired(self.firstName_pUser, 1, UserData.MAXLEN))
      stringBuffer\append('Please enter a valid First Name.<br />')
    if not (stringValidationUtil\isValidRequired(self.lastName_pUser, 1, UserData.MAXLEN))
      stringBuffer\append('Please enter a valid Last Name.<br />')
    if (not (stringValidationUtil\isValidRequired(self.mainEmail_pUser, 1, UserData.MAXLEN))) or rawequal(((string.find(self.mainEmail_pUser, '@', 1, true) or 0) - 1), -(1))
      stringBuffer\append('Please enter a valid email address.<br />')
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
User.setUserName = (value) =>
  self.userName_pUser = value
  return
User.setPrefixName = (value) =>
  self.prefixName_pUser = value
  return
User.setFirstName = (value) =>
  self.firstName_pUser = value
  return
User.setLastName = (value) =>
  self.lastName_pUser = value
  return
User.setMiddleName = (value) =>
  self.middleName_pUser = value
  return
User.setSuffixName = (value) =>
  self.suffixName_pUser = value
  return
User.setCompany = (value) =>
  self.company_pUser = value
  return
User.setPositionAtCompany = (value) =>
  self.positionAtCompany_pUser = value
  return
User.setMainEmail = (value) =>
  self.mainEmail_pUser = value
  return
User.setSecondaryEmail = (value) =>
  self.secondaryEmail_pUser = value
  return
User.setHomePhone = (value) =>
  self.homePhone_pUser = value
  return
User.setCellPhone = (value) =>
  self.cellPhone_pUser = value
  return
User.setWorkPhone = (value) =>
  self.workPhone_pUser = value
  return
User.setOtherContact = (value) =>
  self.otherContact_pUser = value
  return
User.setElectronicContact = (value) =>
  self.electronicDevice_pUser = value
  return
User.setFax = (value) =>
  self.fax_pUser = value
  return
User.setRole = (role) =>
  self.role_pUser = role
  return
User.setPermissions = (value) =>
  self.permissions_pUser = value
  return
User.setEncryption = (value) =>
  self.encryption_pUser = value
  return
User.setSecret = (value) =>
  self.secret_pUser = value
  return
User.setPassword = (value) =>
  self.password_pUser\set(value)
  return
User.enable = =>
  self\setEnable('Yes')
  return
User.disable = =>
  self\setEnable('No')
  return
User.setEnable = (enable) =>
  self.enable_f_pUser = enable
  return
User.getUserName = =>
  return self.userName_pUser
User.getPrefixName = =>
  return self.prefixName_pUser
User.getFirstName = =>
  return self.firstName_pUser
User.getLastName = =>
  return self.lastName_pUser
User.getMiddleName = =>
  return self.middleName_pUser
User.getSuffixName = =>
  return self.suffixName_pUser
User.getCompany = =>
  return self.company_pUser
User.getPositionAtCompany = =>
  return self.positionAtCompany_pUser
User.getMainEmail = =>
  return self.mainEmail_pUser
User.getSecondaryEmail = =>
  return self.secondaryEmail_pUser
User.getHomePhone = =>
  return self.homePhone_pUser
User.getCellPhone = =>
  return self.cellPhone_pUser
User.getWorkPhone = =>
  return self.workPhone_pUser
User.getOtherContact = =>
  return self.otherContact_pUser
User.getElectronicContact = =>
  return self.electronicDevice_pUser
User.getFax = =>
  return self.fax_pUser
User.getRole = =>
  return self.role_pUser
User.getPermissions = =>
  return self.permissions_pUser
User.getEncryption = =>
  return self.encryption_pUser
User.getSecret = =>
  return self.secret_pUser
User.getPassword = =>
  return self.password_pUser\get()
User.toVector = =>
  values = BasicArrayListD.new()
  values\add(self.userName_pUser)
  values\add(self.prefixName_pUser)
  values\add(self.firstName_pUser)
  values\add(self.lastName_pUser)
  values\add(self.middleName_pUser)
  values\add(self.suffixName_pUser)
  values\add(self.company_pUser)
  values\add(self.positionAtCompany_pUser)
  values\add(self.mainEmail_pUser)
  values\add(self.secondaryEmail_pUser)
  values\add(self.homePhone_pUser)
  values\add(self.cellPhone_pUser)
  values\add(self.workPhone_pUser)
  values\add(self.otherContact_pUser)
  values\add(self.electronicDevice_pUser)
  values\add(self.fax_pUser)
  values\add(require('allbinary_java').to_string(self\getRole()))
  userConfigurationDomDocumentMapping = UserConfigurationDomDocumentMapping.new(self\getUserConfigurationInterface())
  values\add(userConfigurationDomDocumentMapping\toDomDocumentString())
  values\add(self.permissions_pUser)
  values\addAllList(self.password_pUser\toVector(self.secret_pUser))
  values\add(self.enable_f_pUser)
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  values\add(time)
  values\add(time)
  return values
User.toHashMap = =>
  values = StdUtil.getInstance()\createHashMap()
  values\put(UserData.USERNAME, self.userName_pUser)
  values\put(UserData.PREFIXNAME, self.prefixName_pUser)
  values\put(UserData.FIRSTNAME, self.firstName_pUser)
  values\put(UserData.LASTNAME, self.lastName_pUser)
  values\put(UserData.MIDDLENAME, self.middleName_pUser)
  values\put(UserData.SUFFIXNAME, self.suffixName_pUser)
  values\put(UserData.COMPANY, self.company_pUser)
  values\put(UserData.POSITIONATCOMPANY, self.positionAtCompany_pUser)
  values\put(UserData.MAINEMAIL, self.mainEmail_pUser)
  values\put(UserData.SECONDARYEMAIL, self.secondaryEmail_pUser)
  values\put(UserData.HOMEPHONE, self.homePhone_pUser)
  values\put(UserData.CELLPHONE, self.cellPhone_pUser)
  values\put(UserData.WORKPHONE, self.workPhone_pUser)
  values\put(UserData.OTHERCONTACT, self.otherContact_pUser)
  values\put(UserData.ELECTRONICDEVICE, self.electronicDevice_pUser)
  values\put(UserData.FAX, self.fax_pUser)
  if not rawequal(self\getRole(), nil)
    values\put(UserRoleData.NAME, require('allbinary_java').to_string(self\getRole()))
  userConfigurationDomDocumentMapping = UserConfigurationDomDocumentMapping.new(self\getUserConfigurationInterface())
  values\put(UserData.CONFIGURATION, userConfigurationDomDocumentMapping\toDomDocumentString())
  values\put(UserData.PERMISSIONS, self.permissions_pUser)
  values\putAll(self.password_pUser\toHashMap(self.secret_pUser))
  values\put(EntryData.getInstance().ENABLE, self.enable_f_pUser)
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  values\put(EntryData.getInstance().LASTMODIFIED, time)
  return values
User.toPasswordHashMap = =>
  return self.password_pUser\toHashMap(self.secret_pUser)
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
  return self.userName_pUser
User.toValidationInfoDoc = =>
  return nil
User.toValidationInfoNode = (document) =>
  return nil
User.getUserConfigurationInterface = =>
  return self.userConfigurationInterface_pUser
User.setUserConfigurationInterface = (userConfigurationInterface) =>
  self.userConfigurationInterface_pUser = userConfigurationInterface
  return
return User

