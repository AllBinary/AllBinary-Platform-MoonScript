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
Initializer.__index = Initializer
Initializer.className = 'Initializer'
Initializer.javaClassName = 'org.allbinary.business.installer.Initializer'
Initializer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.userJdbcDriver == nil
    self.userJdbcDriver = nil
  if self.userName == nil
    self.userName = nil
  if self.userUserName == nil
    self.userUserName = nil
  if self.userPassword == nil
    self.userPassword = nil
  if self.userSchema == nil
    self.userSchema = nil
  if self.userServer == nil
    self.userServer = nil
  if self.userPort == nil
    self.userPort = nil
  if self.historyJdbcDriver == nil
    self.historyJdbcDriver = nil
  if self.historyName == nil
    self.historyName = nil
  if self.historyUserName == nil
    self.historyUserName = nil
  if self.historyPassword == nil
    self.historyPassword = nil
  if self.historySchema == nil
    self.historySchema = nil
  if self.historyServer == nil
    self.historyServer = nil
  if self.historyPort == nil
    self.historyPort = nil
  if self.logJdbcDriver == nil
    self.logJdbcDriver = nil
  if self.logName == nil
    self.logName = nil
  if self.logUserName == nil
    self.logUserName = nil
  if self.logPassword == nil
    self.logPassword = nil
  if self.logSchema == nil
    self.logSchema = nil
  if self.logServer == nil
    self.logServer = nil
  if self.logPort == nil
    self.logPort = nil
  if self.inventoryJdbcDriver == nil
    self.inventoryJdbcDriver = nil
  if self.inventoryName == nil
    self.inventoryName = nil
  if self.inventoryUserName == nil
    self.inventoryUserName = nil
  if self.inventoryPassword == nil
    self.inventoryPassword = nil
  if self.inventorySchema == nil
    self.inventorySchema = nil
  if self.inventoryServer == nil
    self.inventoryServer = nil
  if self.inventoryPort == nil
    self.inventoryPort = nil
  if self.staticPagesJdbcDriver == nil
    self.staticPagesJdbcDriver = nil
  if self.staticPagesName == nil
    self.staticPagesName = nil
  if self.staticPagesUserName == nil
    self.staticPagesUserName = nil
  if self.staticPagesPassword == nil
    self.staticPagesPassword = nil
  if self.staticPagesSchema == nil
    self.staticPagesSchema = nil
  if self.staticPagesServer == nil
    self.staticPagesServer = nil
  if self.staticPagesPort == nil
    self.staticPagesPort = nil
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
    self.logUtil\putF(tostring(stringBuffer), self, 'getFormData()')
  self\getFormData(hashMap)
  return self
Initializer._new1_2 = (self, initHashMap) ->
  Initializer._init_fields(self)
  self\getFormData(initHashMap)
  return self
Initializer.getFormData = (hashMap) =>
  jm_fn_3 = ->
    initializerData = InitializerData.getInstance()
    self.userJdbcDriver = hashMap\get(initializerData.CUSTOMERJDBCDRIVER)
    self.userName = hashMap\get(initializerData.CUSTOMERNAME)
    self.userUserName = hashMap\get(initializerData.CUSTOMERUSERNAME)
    self.userPassword = hashMap\get(initializerData.CUSTOMERPASSWORD)
    self.userSchema = hashMap\get(initializerData.CUSTOMERSCHEMA)
    self.userServer = hashMap\get(initializerData.CUSTOMERSERVER)
    self.userPort = hashMap\get(initializerData.CUSTOMERPORT)
    self.historyJdbcDriver = hashMap\get(initializerData.HISTORYJDBCDRIVER)
    self.historyName = hashMap\get(initializerData.HISTORYNAME)
    self.historyUserName = hashMap\get(initializerData.HISTORYUSERNAME)
    self.historyPassword = hashMap\get(initializerData.HISTORYPASSWORD)
    self.historySchema = hashMap\get(initializerData.HISTORYSCHEMA)
    self.historyServer = hashMap\get(initializerData.HISTORYSERVER)
    self.historyPort = hashMap\get(initializerData.HISTORYPORT)
    self.logJdbcDriver = hashMap\get(initializerData.LOGJDBCDRIVER)
    self.logName = hashMap\get(initializerData.LOGNAME)
    self.logUserName = hashMap\get(initializerData.LOGUSERNAME)
    self.logPassword = hashMap\get(initializerData.LOGPASSWORD)
    self.logSchema = hashMap\get(initializerData.LOGSCHEMA)
    self.logServer = hashMap\get(initializerData.LOGSERVER)
    self.logPort = hashMap\get(initializerData.LOGPORT)
    self.inventoryJdbcDriver = hashMap\get(initializerData.INVENTORYJDBCDRIVER)
    self.inventoryName = hashMap\get(initializerData.INVENTORYNAME)
    self.inventoryUserName = hashMap\get(initializerData.INVENTORYUSERNAME)
    self.inventoryPassword = hashMap\get(initializerData.INVENTORYPASSWORD)
    self.inventorySchema = hashMap\get(initializerData.INVENTORYSCHEMA)
    self.inventoryServer = hashMap\get(initializerData.INVENTORYSERVER)
    self.inventoryPort = hashMap\get(initializerData.INVENTORYPORT)
    self.staticPagesJdbcDriver = hashMap\get(initializerData.STATICPAGESJDBCDRIVER)
    self.staticPagesName = hashMap\get(initializerData.STATICPAGESNAME)
    self.staticPagesUserName = hashMap\get(initializerData.STATICPAGESUSERNAME)
    self.staticPagesPassword = hashMap\get(initializerData.STATICPAGESPASSWORD)
    self.staticPagesSchema = hashMap\get(initializerData.STATICPAGESSCHEMA)
    self.staticPagesServer = hashMap\get(initializerData.STATICPAGESSERVER)
    self.staticPagesPort = hashMap\get(initializerData.STATICPAGESPORT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Unable to get form data', self, 'getFormData()', e)
  return
Initializer.isJdbcDriverValid = (jdbcDriverClassPathString) =>
  jm_fn_4 = ->
    require((jdbcDriverClassPathString))\newInstance()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
Initializer.isValid = =>
  isValid = true
  if not (self\isJdbcDriverValid(self.userJdbcDriver))
    isValid = false
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.userName, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.userUserName, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.userPassword, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  if not (self\isJdbcDriverValid(self.historyJdbcDriver))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.historyName, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.historyUserName, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.historyPassword, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  if not (self\isJdbcDriverValid(self.logJdbcDriver))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.logName, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.logUserName, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.logPassword, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  if not (self\isJdbcDriverValid(self.inventoryJdbcDriver))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.inventoryName, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.inventoryUserName, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.inventoryPassword, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  if not (self\isJdbcDriverValid(self.staticPagesJdbcDriver))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.staticPagesName, Initializer.MIN, Initializer.MAXDB))
    isValid = false
  if not (stringValidationUtil\isValidRequired(self.staticPagesUserName, Initializer.MIN, Initializer.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.staticPagesPassword, Initializer.MINPASSWORD, Initializer.MAX))
    isValid = false
  return isValid
Initializer.getJdbcDriverValidationInfo = (jdbcDriver) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('The JDBC driver (')
  stringBuffer\append(jdbcDriver)
  stringBuffer\append(') you have provided is not valid.<br/>')
  return tostring(stringBuffer)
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
  return tostring(stringBuffer)
Initializer.getInvalidInfo = =>
  isJdbcDriversValid = true
  stringBuffer = StringMaker.new()
  if not (self\isJdbcDriverValid(self.userJdbcDriver))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.userJdbcDriver))
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.userName, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('User db name should be < ') .. require('allbinary_java').to_string(Initializer.MAXDB)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidRequired(self.userUserName, Initializer.MIN, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('User db username should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidNotRequired(self.userPassword, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('User DB password should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MINPASSWORD)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (self\isJdbcDriverValid(self.historyJdbcDriver))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.historyJdbcDriver))
  if not (stringValidationUtil\isValidRequired(self.historyName, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('History db should be < ') .. require('allbinary_java').to_string(Initializer.MAXDB)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidRequired(self.historyUserName, Initializer.MIN, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('History db username should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidNotRequired(self.historyPassword, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('History db password should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MINPASSWORD)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (self\isJdbcDriverValid(self.logJdbcDriver))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.logJdbcDriver))
  if not (stringValidationUtil\isValidRequired(self.logName, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Log db should be < ') .. require('allbinary_java').to_string(Initializer.MAXDB)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidRequired(self.logUserName, Initializer.MIN, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Log db username should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidNotRequired(self.logPassword, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Log db password should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MINPASSWORD)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (self\isJdbcDriverValid(self.inventoryJdbcDriver))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.inventoryJdbcDriver))
  if not (stringValidationUtil\isValidRequired(self.inventoryName, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Inventory db should be < ') .. require('allbinary_java').to_string(Initializer.MAXDB)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidRequired(self.inventoryUserName, Initializer.MIN, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Inventory db username should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidNotRequired(self.inventoryPassword, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Inventory DB password should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MINPASSWORD)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (self\isJdbcDriverValid(self.staticPagesJdbcDriver))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self.staticPagesJdbcDriver))
  if not (stringValidationUtil\isValidRequired(self.staticPagesName, Initializer.MIN, Initializer.MAXDB))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Static Pages db should be < ') .. require('allbinary_java').to_string(Initializer.MAXDB)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidRequired(self.staticPagesUserName, Initializer.MIN, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Static Pages db username should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidNotRequired(self.staticPagesPassword, Initializer.MINPASSWORD, Initializer.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Static Pages DB password should be < ') .. require('allbinary_java').to_string(Initializer.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(Initializer.MINPASSWORD)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (isJdbcDriversValid)
    stringBuffer\append(self\getJdbcDriverSolutionInfo())
  return tostring(stringBuffer)
Initializer.set = =>
  self.logUtil\putF('Creating DB connection files', self, 'set()')
  userDbInitInfo = UserDbInitInfo.new(false)
  userDbInitInfo\setJdbcDriver(self.userJdbcDriver)
  userDbInitInfo\setName(self.userName)
  userDbInitInfo\setUserName(self.userUserName)
  userDbInitInfo\setPassword(self.userPassword)
  userDbInitInfo\setSchema(self.userSchema)
  userDbInitInfo\setServer(self.userServer)
  userDbInitInfo\setPort(self.userPort)
  userDbInitInfo\setHasRead(true)
  userDbInitInfo\write()
  historyDbInitInfo = HistoryDbInitInfo.new(false)
  historyDbInitInfo\setJdbcDriver(self.historyJdbcDriver)
  historyDbInitInfo\setName(self.historyName)
  historyDbInitInfo\setUserName(self.historyUserName)
  historyDbInitInfo\setPassword(self.historyPassword)
  historyDbInitInfo\setSchema(self.historySchema)
  historyDbInitInfo\setServer(self.historyServer)
  historyDbInitInfo\setPort(self.historyPort)
  historyDbInitInfo\setHasRead(true)
  historyDbInitInfo\write()
  logDbInitInfo = LogDbInitInfo.new(false)
  logDbInitInfo\setJdbcDriver(self.logJdbcDriver)
  logDbInitInfo\setName(self.logName)
  logDbInitInfo\setUserName(self.logUserName)
  logDbInitInfo\setPassword(self.logPassword)
  logDbInitInfo\setSchema(self.logSchema)
  logDbInitInfo\setServer(self.logServer)
  logDbInitInfo\setPort(self.logPort)
  logDbInitInfo\setHasRead(true)
  logDbInitInfo\write()
  staticPagesDbInitInfo = StaticPagesDbInitInfo.new(false)
  staticPagesDbInitInfo\setJdbcDriver(self.staticPagesJdbcDriver)
  staticPagesDbInitInfo\setName(self.staticPagesName)
  staticPagesDbInitInfo\setUserName(self.staticPagesUserName)
  staticPagesDbInitInfo\setPassword(self.staticPagesPassword)
  staticPagesDbInitInfo\setSchema(self.staticPagesSchema)
  staticPagesDbInitInfo\setServer(self.staticPagesServer)
  staticPagesDbInitInfo\setPort(self.staticPagesPort)
  staticPagesDbInitInfo\setHasRead(true)
  staticPagesDbInitInfo\write()
  inventoryDbInitInfo = InventoryDbInitInfo.new(false)
  inventoryDbInitInfo\setJdbcDriver(self.inventoryJdbcDriver)
  inventoryDbInitInfo\setName(self.inventoryName)
  inventoryDbInitInfo\setUserName(self.inventoryUserName)
  inventoryDbInitInfo\setPassword(self.inventoryPassword)
  inventoryDbInitInfo\setSchema(self.inventorySchema)
  inventoryDbInitInfo\setServer(self.inventoryServer)
  inventoryDbInitInfo\setPort(self.inventoryPort)
  inventoryDbInitInfo\setHasRead(true)
  inventoryDbInitInfo\write()
  self.logUtil\putF('Created DB connection files', self, 'set()')
  return
Initializer.MAXDB = 30
Initializer.MAX = 16
Initializer.MIN = 4
Initializer.MINPASSWORD = 0
return Initializer

