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
InitializerData = {}
package.loaded['org.allbinary.business.installer.InitializerData'] = InitializerData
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
InitializerData.__index = InitializerData
InitializerData.className = 'InitializerData'
InitializerData.javaClassName = 'org.allbinary.business.installer.InitializerData'
InitializerData._init_fields = =>
  self.DBUSER = 'DBUSER'
  self.DBPASSWORD = 'DBPASSWORD'
  self.ADMINJDBCDRIVER = 'ADMIN_JDBCDRIVER'
  self.ADMINSCHEMA = 'ADMINSCHEMA'
  self.ADMINSERVER = 'ADMINSERVER'
  self.ADMINPORT = 'ADMINPORT'
  self.CUSTOMERJDBCDRIVER = 'CUSTOMER_JDBCDRIVER'
  self.CUSTOMERNAME = 'CUSTOMERNAME'
  self.CUSTOMERUSERNAME = 'CUSTOMERUSERNAME'
  self.CUSTOMERPASSWORD = 'CUSTOMERPASSWORD'
  self.CUSTOMERSCHEMA = 'CUSTOMERSCHEMA'
  self.CUSTOMERSERVER = 'CUSTOMERSERVER'
  self.CUSTOMERPORT = 'CUSTOMERPORT'
  self.HISTORYJDBCDRIVER = 'HISTORY_JDBCDRIVER'
  self.HISTORYNAME = 'HISTORYNAME'
  self.HISTORYUSERNAME = 'HISTORYUSERNAME'
  self.HISTORYPASSWORD = 'HISTORYPASSWORD'
  self.HISTORYSCHEMA = 'HISTORYSCHEMA'
  self.HISTORYSERVER = 'HISTORYSERVER'
  self.HISTORYPORT = 'HISTORYPORT'
  self.LOGJDBCDRIVER = 'LOG_JDBCDRIVER'
  self.LOGNAME = 'LOGNAME'
  self.LOGUSERNAME = 'LOGUSERNAME'
  self.LOGPASSWORD = 'LOGPASSWORD'
  self.LOGSCHEMA = 'LOGSCHEMA'
  self.LOGSERVER = 'LOGSERVER'
  self.LOGPORT = 'LOGPORT'
  self.INVENTORYJDBCDRIVER = 'INVENTORY_JDBCDRIVER'
  self.INVENTORYNAME = 'INVENTORYNAME'
  self.INVENTORYUSERNAME = 'INVENTORYUSERNAME'
  self.INVENTORYPASSWORD = 'INVENTORYPASSWORD'
  self.INVENTORYSCHEMA = 'INVENTORYSCHEMA'
  self.INVENTORYSERVER = 'INVENTORYSERVER'
  self.INVENTORYPORT = 'INVENTORYPORT'
  self.STATICPAGESJDBCDRIVER = 'STATICPAGES_JDBCDRIVER'
  self.STATICPAGESNAME = 'STATICPAGESNAME'
  self.STATICPAGESUSERNAME = 'STATICPAGESUSERNAME'
  self.STATICPAGESPASSWORD = 'STATICPAGESPASSWORD'
  self.STATICPAGESSCHEMA = 'STATICPAGESSCHEMA'
  self.STATICPAGESSERVER = 'STATICPAGESSERVER'
  self.STATICPAGESPORT = 'STATICPAGESPORT'
  return
InitializerData._jinit = (self) ->
  InitializerData._init_fields(self)
  return self
InitializerData.new = ->
  return InitializerData._jinit(setmetatable({}, InitializerData))
InitializerData.getInstance = ->
  return InitializerData.instance_f
InitializerData.getJdbcDriverSolutionInfo = =>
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
InitializerData.instance_f = InitializerData.new()
return InitializerData

