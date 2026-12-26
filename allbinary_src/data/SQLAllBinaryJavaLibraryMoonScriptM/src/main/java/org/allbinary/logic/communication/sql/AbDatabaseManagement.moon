-- 
-- To change this license header, choose License Headers in Project Properties.
-- To change this template file, choose Tools | Templates
-- and open the template in the editor.
-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
AbDatabaseManagement = {}
package.loaded['org.allbinary.logic.communication.sql.AbDatabaseManagement'] = AbDatabaseManagement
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
InetAddress = java_lazy('java.net.InetAddress')
DatabaseConnectionInfoInterface = java_lazy('org.allbinary.business.init.db.DatabaseConnectionInfoInterface')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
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
AbDatabaseManagement.__index = AbDatabaseManagement
AbDatabaseManagement.className = 'AbDatabaseManagement'
AbDatabaseManagement.javaClassName = 'org.allbinary.logic.communication.sql.AbDatabaseManagement'
setmetatable(AbDatabaseManagement, {__index: AbSqlBean})
AbDatabaseManagement._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.sqlCommandLog = StringMaker.new()
  self.GRANT_ALL_pAbDatabaseManagement = 'GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON '
  self.DOT_STAR_pAbDatabaseManagement = '.*'
  self.TO_pAbDatabaseManagement = ' TO '
  self.AT_LOCALHOST_pAbDatabaseManagement = '@localhost'
  self.IDENTIFIED_BY_pAbDatabaseManagement = ' IDENTIFIED BY \''
  self.WITH_GRANT_OPTION_pAbDatabaseManagement = '\' WITH GRANT OPTION'
  self.FAILED_pAbDatabaseManagement = 'Failed'
  self.GET_HOST_NAME_pAbDatabaseManagement = 'getHostName()'
  self.METHOD_ADD_USER_pAbDatabaseManagement = 'addUser()'
  self.METHOD_ADD_USERS = 'addUsers()'
  self.METHOD_ADD_DB_pAbDatabaseManagement = 'addDb()'
  self.METHOD_ADD_DATABASES = 'addDatabases()'
  self.METHOD_ADD_TABLES = 'addTables()'
  self.UNABLE_TO_CREATE_USER = 'Unable to Create User: '
  self.UNABLE_TO_CREATE_DATABASE = 'Unable to Create Database: '
  self.UNABLE_TO_CREATE_TABLES = 'Unable to Create Tables'
  self.ADD_TABLES_RESULTS_LABEL = 'Add Table Results: '
  return
AbDatabaseManagement._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return AbDatabaseManagement._new1(self, ...)
  error('No constructor of AbDatabaseManagement takes ' .. count .. ' arguments')
  return
AbDatabaseManagement.new = (...) ->
  self = setmetatable({}, AbDatabaseManagement)
  AbDatabaseManagement._jinit(self, ...)
  return self
AbDatabaseManagement._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'DatabaseConnectionInfoInterface'))
    return AbDatabaseManagement._new1_1(self, ...)
  return AbDatabaseManagement._new1_2(self, ...)
AbDatabaseManagement._new1_1 = (self, databaseConnectionInfoInterface) ->
  java_super_init(AbSqlBean, self, databaseConnectionInfoInterface)
  AbDatabaseManagement._init_fields(self)
  return self
AbDatabaseManagement._new1_2 = (self, connectionInfo) ->
  java_super_init(AbSqlBean, self, connectionInfo)
  AbDatabaseManagement._init_fields(self)
  return self
AbDatabaseManagement.getHostName = =>
  jm_fn_3 = ->
    addr = InetAddress.getLocalHost()
    do
      return '__jreturn', addr\getHostName()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.FAILED_pAbDatabaseManagement, self, self.GET_HOST_NAME_pAbDatabaseManagement, e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AbDatabaseManagement, 'getHostName', 0, nil, '')
AbDatabaseManagement.addDbUser_j4 = (hostName, db, userName, password) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.GRANT_ALL_pAbDatabaseManagement)
  stringBuffer\append(db)
  stringBuffer\append(self.DOT_STAR_pAbDatabaseManagement)
  stringBuffer\append(self.TO_pAbDatabaseManagement)
  stringBuffer\append(userName)
  stringBuffer\append(hostName)
  stringBuffer\append(self.IDENTIFIED_BY_pAbDatabaseManagement)
  stringBuffer\append(password)
  stringBuffer\append(self.WITH_GRANT_OPTION_pAbDatabaseManagement)
  sqlStatement = require('allbinary_java').to_string(stringBuffer)
  self.sqlCommandLog\append(sqlStatement)
  self.sqlCommandLog\append(self.commonSeps.NEW_LINE)
  java_super(AbSqlBean, 'executeSQLStatement', 1)(self, sqlStatement)
  return true
AbDatabaseManagement.addDbUser_j3 = (db, userName, password) =>
  jm_fn_4 = ->
    self\addDbUser(self.AT_LOCALHOST_pAbDatabaseManagement, db, userName, password)
    hostName = self\getHostName()
    if not rawequal(hostName, nil)
      self\addDbUser(hostName, db, userName, password)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_USER) .. require('allbinary_java').to_string(userName), self, self.METHOD_ADD_USER_pAbDatabaseManagement, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbDatabaseManagement.addDbUser = (...) =>
  count = select('#', ...)
  if count == 4
    return self\addDbUser_j4(...)
  if count == 3
    return self\addDbUser_j3(...)
  parent = getmetatable(AbDatabaseManagement).__index
  if parent.addDbUser
    return parent.addDbUser(self, ...)
  error('No method addDbUser takes ' .. count .. ' arguments')
  return
AbDatabaseManagement.addDbUser__jdispatcher = AbDatabaseManagement.addDbUser
AbDatabaseManagement.addDb = (db) =>
  jm_fn_5 = ->
    sqlStatement = require('allbinary_java').to_string(self.sqlStrings.CREATE_DATABASE) .. require('allbinary_java').to_string(db)
    self.sqlCommandLog\append(sqlStatement)
    self.sqlCommandLog\append(self.commonSeps.NEW_LINE)
    java_super(AbSqlBean, 'executeSQLStatement', 1)(self, sqlStatement)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_DATABASE) .. require('allbinary_java').to_string(db), self, self.METHOD_ADD_DB_pAbDatabaseManagement, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AbDatabaseManagement, 'addDb', 1, jm_fn_6, 'ClassOrInterfaceType:String')
return AbDatabaseManagement

