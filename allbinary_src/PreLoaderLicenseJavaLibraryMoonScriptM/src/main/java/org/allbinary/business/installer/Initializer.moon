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
-- package org.allbinary.business.installer
Initializer = {}
package.loaded['org.allbinary.business.installer.Initializer'] = Initializer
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
Map = java_lazy('java.util.Map')
Set = java_lazy('java.util.Set')
HistoryDbInitInfo = java_lazy('org.allbinary.business.init.db.HistoryDbInitInfo')
InventoryDbInitInfo = java_lazy('org.allbinary.business.init.db.InventoryDbInitInfo')
LogDbInitInfo = java_lazy('org.allbinary.business.init.db.LogDbInitInfo')
StaticPagesDbInitInfo = java_lazy('org.allbinary.business.init.db.StaticPagesDbInitInfo')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
InitializerData = java_lazy('org.allbinary.business.installer.InitializerData')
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
Initializer.__index = Initializer
Initializer.className = 'Initializer'
Initializer.javaClassName = 'org.allbinary.business.installer.Initializer'
Initializer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.userJdbcDriver_pInitializer == nil
    self.userJdbcDriver_pInitializer = nil
  if self.userName_pInitializer == nil
    self.userName_pInitializer = nil
  if self.userUserName_pInitializer == nil
    self.userUserName_pInitializer = nil
  if self.userPassword_pInitializer == nil
    self.userPassword_pInitializer = nil
  if self.userSchema_pInitializer == nil
    self.userSchema_pInitializer = nil
  if self.userServer_pInitializer == nil
    self.userServer_pInitializer = nil
  if self.userPort_pInitializer == nil
    self.userPort_pInitializer = nil
  if self.historyJdbcDriver_pInitializer == nil
    self.historyJdbcDriver_pInitializer = nil
  if self.historyName_pInitializer == nil
    self.historyName_pInitializer = nil
  if self.historyUserName_pInitializer == nil
    self.historyUserName_pInitializer = nil
  if self.historyPassword_pInitializer == nil
    self.historyPassword_pInitializer = nil
  if self.historySchema_pInitializer == nil
    self.historySchema_pInitializer = nil
  if self.historyServer_pInitializer == nil
    self.historyServer_pInitializer = nil
  if self.historyPort_pInitializer == nil
    self.historyPort_pInitializer = nil
  if self.logJdbcDriver_pInitializer == nil
    self.logJdbcDriver_pInitializer = nil
  if self.logName_pInitializer == nil
    self.logName_pInitializer = nil
  if self.logUserName_pInitializer == nil
    self.logUserName_pInitializer = nil
  if self.logPassword_pInitializer == nil
    self.logPassword_pInitializer = nil
  if self.logSchema_pInitializer == nil
    self.logSchema_pInitializer = nil
  if self.logServer_pInitializer == nil
    self.logServer_pInitializer = nil
  if self.logPort_pInitializer == nil
    self.logPort_pInitializer = nil
  if self.inventoryJdbcDriver_pInitializer == nil
    self.inventoryJdbcDriver_pInitializer = nil
  if self.inventoryName_pInitializer == nil
    self.inventoryName_pInitializer = nil
  if self.inventoryUserName_pInitializer == nil
    self.inventoryUserName_pInitializer = nil
  if self.inventoryPassword_pInitializer == nil
    self.inventoryPassword_pInitializer = nil
  if self.inventorySchema_pInitializer == nil
    self.inventorySchema_pInitializer = nil
  if self.inventoryServer_pInitializer == nil
    self.inventoryServer_pInitializer = nil
  if self.inventoryPort_pInitializer == nil
    self.inventoryPort_pInitializer = nil
  if self.staticPagesJdbcDriver_pInitializer == nil
    self.staticPagesJdbcDriver_pInitializer = nil
  if self.staticPagesName_pInitializer == nil
    self.staticPagesName_pInitializer = nil
  if self.staticPagesUserName_pInitializer == nil
    self.staticPagesUserName_pInitializer = nil
  if self.staticPagesPassword_pInitializer == nil
    self.staticPagesPassword_pInitializer = nil
  if self.staticPagesSchema_pInitializer == nil
    self.staticPagesSchema_pInitializer = nil
  if self.staticPagesServer_pInitializer == nil
    self.staticPagesServer_pInitializer = nil
  if self.staticPagesPort_pInitializer == nil
    self.staticPagesPort_pInitializer = nil
  return
Initializer._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return Initializer._new1(self, ...)
  error('No constructor of Initializer takes ' .. count .. ' arguments')
  return
Initializer.new = (...) ->
  self = setmetatable({}, Initializer)
  Initializer._jinit(self, ...)
  return self
Initializer._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Map'))
    return Initializer._new1_1(self, ...)
  return Initializer._new1_2(self, ...)
Initializer._new1_1 = (self, map) ->
  Initializer._init_fields(self)
  stringBuffer = StringMaker.new()
  hashMap = StdUtil.getInstance()\createHashMap()
  keys = map\keySet()
  keyArray = keys\toArray()
  size = (keyArray.n or (#keyArray))
  for index = 0, size - 1
    key = keyArray[index + 1]
    values = map\get(key)
    hashMap\put(tostring(key), tostring(values[1]))
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append('key: ')
    stringBuffer\append(key)
    stringBuffer\append(' Value: ')
    stringBuffer\append(values[1])
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'getFormData()')
  self\getFormData(hashMap)
  return self
Initializer._new1_2 = (self, initHashMap) ->
  Initializer._init_fields(self)
  self\getFormData(initHashMap)
  return self
Initializer.getFormData = (hashMap) =>
  jm_fn_3 = ->
    initializerData = InitializerData.getInstance()
    self.userJdbcDriver_pInitializer = hashMap\get(initializerData.CUSTOMERJDBCDRIVER)
    self.userName_pInitializer = hashMap\get(initializerData.CUSTOMERNAME)
    self.userUserName_pInitializer = hashMap\get(initializerData.CUSTOMERUSERNAME)
    self.userPassword_pInitializer = hashMap\get(initializerData.CUSTOMERPASSWORD)
    self.userSchema_pInitializer = hashMap\get(initializerData.CUSTOMERSCHEMA)
    self.userServer_pInitializer = hashMap\get(initializerData.CUSTOMERSERVER)
    self.userPort_pInitializer = hashMap\get(initializerData.CUSTOMERPORT)
    self.historyJdbcDriver_pInitializer = hashMap\get(initializerData.HISTORYJDBCDRIVER)
    self.historyName_pInitializer = hashMap\get(initializerData.HISTORYNAME)
    self.historyUserName_pInitializer = hashMap\get(initializerData.HISTORYUSERNAME)
    self.historyPassword_pInitializer = hashMap\get(initializerData.HISTORYPASSWORD)
    self.historySchema_pInitializer = hashMap\get(initializerData.HISTORYSCHEMA)
    self.historyServer_pInitializer = hashMap\get(initializerData.HISTORYSERVER)
    self.historyPort_pInitializer = hashMap\get(initializerData.HISTORYPORT)
    self.logJdbcDriver_pInitializer = hashMap\get(initializerData.LOGJDBCDRIVER)
    self.logName_pInitializer = hashMap\get(initializerData.LOGNAME)
    self.logUserName_pInitializer = hashMap\get(initializerData.LOGUSERNAME)
    self.logPassword_pInitializer = hashMap\get(initializerData.LOGPASSWORD)
    self.logSchema_pInitializer = hashMap\get(initializerData.LOGSCHEMA)
    self.logServer_pInitializer = hashMap\get(initializerData.LOGSERVER)
    self.logPort_pInitializer = hashMap\get(initializerData.LOGPORT)
    self.inventoryJdbcDriver_pInitializer = hashMap\get(initializerData.INVENTORYJDBCDRIVER)
    self.inventoryName_pInitializer = hashMap\get(initializerData.INVENTORYNAME)
    self.inventoryUserName_pInitializer = hashMap\get(initializerData.INVENTORYUSERNAME)
    self.inventoryPassword_pInitializer = hashMap\get(initializerData.INVENTORYPASSWORD)
    self.inventorySchema_pInitializer = hashMap\get(initializerData.INVENTORYSCHEMA)
    self.inventoryServer_pInitializer = hashMap\get(initializerData.INVENTORYSERVER)
    self.inventoryPort_pInitializer = hashMap\get(initializerData.INVENTORYPORT)
    self.staticPagesJdbcDriver_pInitializer = hashMap\get(initializerData.STATICPAGESJDBCDRIVER)
    self.staticPagesName_pInitializer = hashMap\get(initializerData.STATICPAGESNAME)
    self.staticPagesUserName_pInitializer = hashMap\get(initializerData.STATICPAGESUSERNAME)
    self.staticPagesPassword_pInitializer = hashMap\get(initializerData.STATICPAGESPASSWORD)
    self.staticPagesSchema_pInitializer = hashMap\get(initializerData.STATICPAGESSCHEMA)
    self.staticPagesServer_pInitializer = hashMap\get(initializerData.STATICPAGESSERVER)
    self.staticPagesPort_pInitializer = hashMap\get(initializerData.STATICPAGESPORT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Unable to get form data', self, 'getFormData()', e)
  if not try_ok
    error(try_error, 0)
  return
Initializer.isJdbcDriverValid = (jdbcDriverClassPathString) =>
  jm_fn_4 = ->
    require((jdbcDriverClassPathString))\newInstance()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        commonStrings = CommonStrings.getInstance()
        self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
Initializer.isValid = =>
  isValid = true
  if not (self\isJdbcDriverValid(self.userJdbcDriver_pInitializer))
    isValid = false
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.userName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.userUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.userPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  if not (self\isJdbcDriverValid(self.historyJdbcDriver_pInitializer))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.historyName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.historyUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.historyPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  if not (self\isJdbcDriverValid(self.logJdbcDriver_pInitializer))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.logName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.logUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.logPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  if not (self\isJdbcDriverValid(self.inventoryJdbcDriver_pInitializer))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.inventoryName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.inventoryUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.inventoryPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  if not (self\isJdbcDriverValid(self.staticPagesJdbcDriver_pInitializer))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.staticPagesName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.staticPagesUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.staticPagesPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  return isValid
Initializer.getJdbcDriverValidationInfo = (jdbcDriver) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('The JDBC driver (')
  stringBuffer\append(jdbcDriver)
  stringBuffer\append(') you have provided is not valid.<br/>')
  return require('allbinary_java').to_string(stringBuffer)
Initializer.getJdbcDriverSolutionInfo = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>')
  stringBuffer\append('1. A JDBC driver you specified is not in your classpath.<br/>')
  stringBuffer\append('Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>')
  stringBuffer\append('Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>')
  stringBuffer\append('Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>')
  stringBuffer\append('2. The JDBC driver you specified does not exit.<br/>')
  stringBuffer\append('Solution: Get a JDBC driver. <br/>')
  stringBuffer\append('3. The JDBC driver you specified is not valid.<br/>')
  stringBuffer\append('Solution: Use a valid JDBC driver.<p/>')
  return require('allbinary_java').to_string(stringBuffer)
Initializer.getInvalidInfo = =>
  isJdbcDriversValid = true
  stringBuffer = StringMaker.new()
  if not (self\isJdbcDriverValid(self.userJdbcDriver_pInitializer))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.userJdbcDriver_pInitializer))
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.userName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append('User db name should be < ' .. require('allbinary_java').to_string(Initializer.MAXDB) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidRequired(self.userUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    stringBuffer\append('User db username should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidNotRequired(self.userPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append('User DB password should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MINPASSWORD) .. ' characters in length.<br />')
  if not (self\isJdbcDriverValid(self.historyJdbcDriver_pInitializer))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.historyJdbcDriver_pInitializer))
  if not (stringValidationUtil\isValidRequired(self.historyName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append('History db should be < ' .. require('allbinary_java').to_string(Initializer.MAXDB) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidRequired(self.historyUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    stringBuffer\append('History db username should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidNotRequired(self.historyPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append('History db password should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MINPASSWORD) .. ' characters in length.<br />')
  if not (self\isJdbcDriverValid(self.logJdbcDriver_pInitializer))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.logJdbcDriver_pInitializer))
  if not (stringValidationUtil\isValidRequired(self.logName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append('Log db should be < ' .. require('allbinary_java').to_string(Initializer.MAXDB) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidRequired(self.logUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    stringBuffer\append('Log db username should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidNotRequired(self.logPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append('Log db password should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MINPASSWORD) .. ' characters in length.<br />')
  if not (self\isJdbcDriverValid(self.inventoryJdbcDriver_pInitializer))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.inventoryJdbcDriver_pInitializer))
  if not (stringValidationUtil\isValidRequired(self.inventoryName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append('Inventory db should be < ' .. require('allbinary_java').to_string(Initializer.MAXDB) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidRequired(self.inventoryUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    stringBuffer\append('Inventory db username should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidNotRequired(self.inventoryPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append('Inventory DB password should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MINPASSWORD) .. ' characters in length.<br />')
  if not (self\isJdbcDriverValid(self.staticPagesJdbcDriver_pInitializer))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.staticPagesJdbcDriver_pInitializer))
  if not (stringValidationUtil\isValidRequired(self.staticPagesName_pInitializer, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append('Static Pages db should be < ' .. require('allbinary_java').to_string(Initializer.MAXDB) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidRequired(self.staticPagesUserName_pInitializer, Initializer.MIN, Initializer.MAX))
    stringBuffer\append('Static Pages db username should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidNotRequired(self.staticPagesPassword_pInitializer, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append('Static Pages DB password should be < ' .. require('allbinary_java').to_string(Initializer.MAX) .. ' and > ' .. require('allbinary_java').to_string(Initializer.MINPASSWORD) .. ' characters in length.<br />')
  if not (isJdbcDriversValid)
    stringBuffer\append(self\getJdbcDriverSolutionInfo())
  return require('allbinary_java').to_string(stringBuffer)
Initializer.set = =>
  self.logUtil\putF('Creating DB connection files', self, 'set()')
  userDbInitInfo = UserDbInitInfo.new(false)
  userDbInitInfo\setJdbcDriver(self.userJdbcDriver_pInitializer)
  userDbInitInfo\setName(self.userName_pInitializer)
  userDbInitInfo\setUserName(self.userUserName_pInitializer)
  userDbInitInfo\setPassword(self.userPassword_pInitializer)
  userDbInitInfo\setSchema(self.userSchema_pInitializer)
  userDbInitInfo\setServer(self.userServer_pInitializer)
  userDbInitInfo\setPort(self.userPort_pInitializer)
  userDbInitInfo\setHasRead(true)
  userDbInitInfo\write()
  historyDbInitInfo = HistoryDbInitInfo.new(false)
  historyDbInitInfo\setJdbcDriver(self.historyJdbcDriver_pInitializer)
  historyDbInitInfo\setName(self.historyName_pInitializer)
  historyDbInitInfo\setUserName(self.historyUserName_pInitializer)
  historyDbInitInfo\setPassword(self.historyPassword_pInitializer)
  historyDbInitInfo\setSchema(self.historySchema_pInitializer)
  historyDbInitInfo\setServer(self.historyServer_pInitializer)
  historyDbInitInfo\setPort(self.historyPort_pInitializer)
  historyDbInitInfo\setHasRead(true)
  historyDbInitInfo\write()
  logDbInitInfo = LogDbInitInfo.new(false)
  logDbInitInfo\setJdbcDriver(self.logJdbcDriver_pInitializer)
  logDbInitInfo\setName(self.logName_pInitializer)
  logDbInitInfo\setUserName(self.logUserName_pInitializer)
  logDbInitInfo\setPassword(self.logPassword_pInitializer)
  logDbInitInfo\setSchema(self.logSchema_pInitializer)
  logDbInitInfo\setServer(self.logServer_pInitializer)
  logDbInitInfo\setPort(self.logPort_pInitializer)
  logDbInitInfo\setHasRead(true)
  logDbInitInfo\write()
  staticPagesDbInitInfo = StaticPagesDbInitInfo.new(false)
  staticPagesDbInitInfo\setJdbcDriver(self.staticPagesJdbcDriver_pInitializer)
  staticPagesDbInitInfo\setName(self.staticPagesName_pInitializer)
  staticPagesDbInitInfo\setUserName(self.staticPagesUserName_pInitializer)
  staticPagesDbInitInfo\setPassword(self.staticPagesPassword_pInitializer)
  staticPagesDbInitInfo\setSchema(self.staticPagesSchema_pInitializer)
  staticPagesDbInitInfo\setServer(self.staticPagesServer_pInitializer)
  staticPagesDbInitInfo\setPort(self.staticPagesPort_pInitializer)
  staticPagesDbInitInfo\setHasRead(true)
  staticPagesDbInitInfo\write()
  inventoryDbInitInfo = InventoryDbInitInfo.new(false)
  inventoryDbInitInfo\setJdbcDriver(self.inventoryJdbcDriver_pInitializer)
  inventoryDbInitInfo\setName(self.inventoryName_pInitializer)
  inventoryDbInitInfo\setUserName(self.inventoryUserName_pInitializer)
  inventoryDbInitInfo\setPassword(self.inventoryPassword_pInitializer)
  inventoryDbInitInfo\setSchema(self.inventorySchema_pInitializer)
  inventoryDbInitInfo\setServer(self.inventoryServer_pInitializer)
  inventoryDbInitInfo\setPort(self.inventoryPort_pInitializer)
  inventoryDbInitInfo\setHasRead(true)
  inventoryDbInitInfo\write()
  self.logUtil\putF('Created DB connection files', self, 'set()')
  return
Initializer.MAXDB = 30
Initializer.MAX = 16
Initializer.MIN = 4
Initializer.MINPASSWORD = 0
return Initializer

