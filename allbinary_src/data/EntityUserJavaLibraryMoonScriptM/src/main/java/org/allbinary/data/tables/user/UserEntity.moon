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
-- package org.allbinary.data.tables.user
UserEntity = {}
package.loaded['org.allbinary.data.tables.user.UserEntity'] = UserEntity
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
CreateUserFactory = java_lazy('org.allbinary.business.user.CreateUserFactory')
UserData = java_lazy('org.allbinary.business.user.UserData')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
User = java_lazy('org.allbinary.business.user.modules.User')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
UserRoleData = java_lazy('org.allbinary.business.user.role.UserRoleData')
UserRoleFactory = java_lazy('org.allbinary.business.user.role.UserRoleFactory')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
SuperCrypt = java_lazy('org.allbinary.logic.control.crypt.SuperCrypt')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
UserEntityInterface = require('org.allbinary.data.tables.user.UserEntityInterface')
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
UserEntity.__index = UserEntity
UserEntity.className = 'UserEntity'
UserEntity.javaClassName = 'org.allbinary.data.tables.user.UserEntity'
setmetatable(UserEntity, {__index: AbSqlBean})
UserEntity.java_implements = ' UserEntityInterface '
UserEntity.java_interfaces = ->
  return {UserEntityInterface}
UserEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName_pUserEntity = 'user'
  self.COMMAND_SUCCESS_FOR_USER_pUserEntity = 'Command Success for user: '
  self.PASSWORD_LABEL_pUserEntity = ' Password: '
  self.EQUALS_pUserEntity = '=='
  self.COMMAND_SUCCESS_BUT_LOGIN_FAILED_pUserEntity = 'Command Success but login failed for user: '
  self.INVALID_PASSWORD_LABEL_pUserEntity = ' Password: \n\"'
  self.NOT_EQUAL_pUserEntity = '\"!=\"'
  self.END_QUOTES_pUserEntity = CommonSeps.getInstance().QUOTE
  return
UserEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  UserEntity._init_fields(self)
  self\setTableName(self.tableName_pUserEntity)
  return self
UserEntity.new = (...) ->
  self = setmetatable({}, UserEntity)
  UserEntity._jinit(self, ...)
  return self
UserEntity.insert = (values) =>
  jm_fn_3 = ->
    java_super(AbSqlBean, 'insert', 1)(self, values)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, self.INSERT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(UserEntity, 'insert', 1, jm_fn_4, 'ClassOrInterfaceType:BasicArrayList')
UserEntity.getAdministrators = =>
  return self\getUsersWithRole(UserRoleFactory.getInstance().ADMINISTRATOR)
java_overload(UserEntity, 'getAdministrators', 0, nil, '')
UserEntity.getStoreManagers = (storeFrontInterface) =>
  keysAndValues = StdUtil.getInstance()\createHashMap()
  usersVector = BasicArrayListD.new()
  keysAndValues\put(UserRoleData.NAME, require('allbinary_java').to_string(UserRoleFactory.getInstance().STOREMANAGER))
  keysAndValues\put(UserData.PERMISSIONS, storeFrontInterface\getName())
  usersHashMapVector = java_super(AbSqlBean, 'getRows', 1)(self, keysAndValues)
  size = usersHashMapVector\size()
  for i = 0, size - 1
    userHashMap = usersHashMapVector\get(i)
    if not rawequal(userHashMap, nil)
      usersVector\add(User.new(userHashMap))
  return usersVector
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StoreFrontInterface'))
  java_overload(UserEntity, 'getStoreManagers', 1, jm_fn_5, 'ClassOrInterfaceType:StoreFrontInterface')
UserEntity.getCustomers = =>
  return self\getUsersWithRole(UserRoleFactory.getInstance().CUSTOMER)
java_overload(UserEntity, 'getCustomers', 0, nil, '')
UserEntity.getUsersWithRole = (userRole) =>
  keysAndValues = StdUtil.getInstance()\createHashMap()
  usersVector = BasicArrayListD.new()
  keysAndValues\put(UserRoleData.NAME, require('allbinary_java').to_string(userRole))
  usersHashMapVector = java_super(AbSqlBean, 'getRows', 1)(self, keysAndValues)
  size = usersHashMapVector\size()
  for index = 0, size - 1
    userHashMap = usersHashMapVector\get(index)
    if not rawequal(userHashMap, nil)
      usersVector\add(User.new(userHashMap))
  return usersVector
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'UserRole'))
  java_overload(UserEntity, 'getUsersWithRole', 1, jm_fn_6, 'ClassOrInterfaceType:UserRole')
UserEntity.getUsers = (storeFrontInterface) =>
  keysAndValues = StdUtil.getInstance()\createHashMap()
  usersVector = BasicArrayListD.new()
  keysAndValues\put(StoreFrontData.getInstance().NAME, storeFrontInterface\getName())
  usersHashMapVector = java_super(AbSqlBean, 'getRows', 1)(self, keysAndValues)
  size = usersHashMapVector\size()
  for index = 0, size - 1
    userHashMap = usersHashMapVector\get(index)
    if not rawequal(userHashMap, nil)
      usersVector\add(User.new(userHashMap))
  return usersVector
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StoreFrontInterface'))
  java_overload(UserEntity, 'getUsers', 1, jm_fn_7, 'ClassOrInterfaceType:StoreFrontInterface')
UserEntity.getUser = (userName) =>
  row = StdUtil.getInstance()\createHashMap()
  row\put(UserData.USERNAME, userName)
  userHashMap = java_super(AbSqlBean, 'getRow', 1)(self, row)
  if not rawequal(userHashMap, nil)
    return CreateUserFactory.getInstance(userHashMap)
  else
    return nil
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(UserEntity, 'getUser', 1, jm_fn_8, 'ClassOrInterfaceType:String')
UserEntity.deleteWhere = (key, value) =>
  jm_fn_9 = ->
    java_super(AbSqlBean, 'deleteWhere', 2)(self, key, value)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'deleteWhere')
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'deleteWhere', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(UserEntity, 'deleteWhere', 2, jm_fn_10, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String')
UserEntity.login = (userName, password) =>
  jm_fn_11 = ->
    isUserNameAndPasswordCorrect = 0
    result = java_super(AbSqlBean, 'getField', 3)(self, UserData.USERNAME, userName, UserData.PASSWORD)
    encryption = java_super(AbSqlBean, 'getField', 3)(self, UserData.USERNAME, userName, EntryData.getInstance().ENCRYPTION)
    if (not rawequal(encryption, nil)) and (not rawequal(((encryption < self.stringUtil.EMPTY_STRING and (-1)) or (encryption > self.stringUtil.EMPTY_STRING and 1) or 0), 0))
      isUserNameAndPasswordCorrect = ((result < SuperCrypt.new(require('allbinary_java').number_value(encryption, 'intValue'))\encrypt(password) and (-1)) or (result > SuperCrypt.new(require('allbinary_java').number_value(encryption, 'intValue'))\encrypt(password) and 1) or 0)
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF('Command Success but login failed for user: ' .. require('allbinary_java').to_string(userName) .. ' because user did not exist', self, 'login')
      do
        return '__jreturn', GLOBALS2.LOGINFAILED
    if rawequal(isUserNameAndPasswordCorrect, 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        stringBuffer = StringMaker.new()
        stringBuffer\append(self.COMMAND_SUCCESS_FOR_USER_pUserEntity)
        stringBuffer\append(userName)
        stringBuffer\append(self.PASSWORD_LABEL_pUserEntity)
        stringBuffer\append(password)
        stringBuffer\append(self.EQUALS_pUserEntity)
        stringBuffer\append(result)
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'login')
      do
        return '__jreturn', GLOBALS2.LOGINSUCCESS
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        stringBuffer = StringMaker.new()
        stringBuffer\append(self.COMMAND_SUCCESS_BUT_LOGIN_FAILED_pUserEntity)
        stringBuffer\append(userName)
        stringBuffer\append(self.INVALID_PASSWORD_LABEL_pUserEntity)
        stringBuffer\append(SuperCrypt.new(require('allbinary_java').number_value(encryption, 'intValue'))\encrypt(password))
        stringBuffer\append(self.NOT_EQUAL_pUserEntity)
        stringBuffer\append(result)
        stringBuffer\append(self.END_QUOTES_pUserEntity)
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'login')
      do
        return '__jreturn', GLOBALS2.LOGINFAILED
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'login', e)
      return 'Error'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(UserEntity, 'login', 2, jm_fn_12, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String')
UserEntity.update = (userName, updatedValues) =>
  java_super(AbSqlBean, 'updateWhere', 3)(self, UserData.USERNAME, userName, updatedValues)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'HashMap'))
  java_overload(UserEntity, 'update', 2, jm_fn_13, 'ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap')
UserEntity.dropTables = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(UserEntity, 'dropTables', 0, nil, '')
UserEntity.createTableStatement = =>
  entryData = EntryData.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)\append(self.tableName_pUserEntity)\append(self.sqlStrings.START)\append(UserData.USERNAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(UserData.PREFIXNAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.FIRSTNAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.LASTNAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.MIDDLENAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.SUFFIXNAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.COMPANY)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.POSITIONATCOMPANY)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.MAINEMAIL)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(UserData.SECONDARYEMAIL)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.HOMEPHONE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.CELLPHONE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.WORKPHONE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.OTHERCONTACT)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.ELECTRONICDEVICE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.FAX)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserRoleData.NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(UserData.CONFIGURATION)\append(self.sqlTypeStrings.BLOB_NOT_NULL)\append(UserData.PERMISSIONS)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(entryData.ENCRYPTION)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(UserData.SECRET)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(UserData.PASSWORD)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(entryData.ENABLE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(entryData.TIMECREATED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(entryData.LASTMODIFIED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(UserData.USERNAME)\append(self.sqlStrings.END)
  return require('allbinary_java').to_string(stringBuffer)
java_overload(UserEntity, 'createTableStatement', 0, nil, '')
UserEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(UserEntity, 'createTable', 0, nil, '')
UserEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(UserEntity, 'dropTable', 0, nil, '')
return UserEntity

