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
-- package org.allbinary.business.context.modules.storefronts
BasicStoreFront = {}
package.loaded['org.allbinary.business.context.modules.storefronts.BasicStoreFront'] = BasicStoreFront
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
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserData = java_lazy('org.allbinary.business.user.UserData')
Tokenizer = java_lazy('org.allbinary.logic.string.tokens.Tokenizer')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
BasicStoreFrontInterface = require('org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface')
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
BasicStoreFront.__index = BasicStoreFront
BasicStoreFront.className = 'BasicStoreFront'
BasicStoreFront.javaClassName = 'org.allbinary.business.context.modules.storefronts.BasicStoreFront'
BasicStoreFront.java_implements = ' BasicStoreFrontInterface '
BasicStoreFront.java_interfaces = ->
  return {BasicStoreFrontInterface}
BasicStoreFront._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.userName == nil
    self.userName = nil
  if self.basketName == nil
    self.basketName = nil
  if self.homeHostName == nil
    self.homeHostName = nil
  if self.homeHostNamePath == nil
    self.homeHostNamePath = nil
  if self.hostName == nil
    self.hostName = nil
  if self.hostNamePath == nil
    self.hostNamePath = nil
  if self.testHomeHostName == nil
    self.testHomeHostName = nil
  if self.testHomeHostNamePath == nil
    self.testHomeHostNamePath = nil
  if self.testHostName == nil
    self.testHostName = nil
  if self.testHostNamePath == nil
    self.testHostNamePath = nil
  if self.imagePath == nil
    self.imagePath = nil
  if self.staticPath == nil
    self.staticPath = nil
  if self.categoryPath == nil
    self.categoryPath = nil
  if self.inventoryControl == nil
    self.inventoryControl = nil
  if self.subStores == nil
    self.subStores = nil
  if self.tagLocation == nil
    self.tagLocation = nil
  if self.packageLocation == nil
    self.packageLocation = nil
  if self.ftp == nil
    self.ftp = nil
  if self.ftpPath == nil
    self.ftpPath = nil
  if self.ftpUserName == nil
    self.ftpUserName = nil
  if self.ftpPassword == nil
    self.ftpPassword = nil
  if self.testFtp == nil
    self.testFtp = nil
  if self.testFtpPath == nil
    self.testFtpPath = nil
  if self.testFtpUserName == nil
    self.testFtpUserName = nil
  if self.testFtpPassword == nil
    self.testFtpPassword = nil
  if self.timeCreated == nil
    self.timeCreated = nil
  if self.lastModified == nil
    self.lastModified = nil
  return
BasicStoreFront._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return BasicStoreFront._new0(self, ...)
  elseif count == 1
    return BasicStoreFront._new1(self, ...)
  error('No constructor of BasicStoreFront takes ' .. count .. ' arguments')
  return
BasicStoreFront.new = (...) ->
  self = setmetatable({}, BasicStoreFront)
  BasicStoreFront._jinit(self, ...)
  return self
BasicStoreFront._new0 = (self) ->
  BasicStoreFront._init_fields(self)
  return self
BasicStoreFront._new1 = (self, storeHashMap) ->
  BasicStoreFront._init_fields(self)
  storeFrontData = StoreFrontData.getInstance()
  self.name_f = storeHashMap\get(storeFrontData.NAME)
  self.userName = storeHashMap\get(UserData.USERNAME)
  self.basketName = storeHashMap\get(storeFrontData.NAME)
  self.homeHostName = storeHashMap\get(storeFrontData.HOMEHOSTNAME)
  self.homeHostNamePath = storeHashMap\get(storeFrontData.HOMEHOSTNAMEPATH)
  self.hostName = storeHashMap\get(storeFrontData.HOSTNAME)
  self.hostNamePath = storeHashMap\get(storeFrontData.HOSTNAMEPATH)
  self.testHomeHostName = storeHashMap\get(storeFrontData.TESTHOMEHOSTNAME)
  self.testHomeHostNamePath = storeHashMap\get(storeFrontData.TESTHOMEHOSTNAMEPATH)
  self.testHostName = storeHashMap\get(storeFrontData.TESTHOSTNAME)
  self.testHostNamePath = storeHashMap\get(storeFrontData.TESTHOSTNAMEPATH)
  self.imagePath = storeHashMap\get(storeFrontData.IMAGEPATH)
  self.staticPath = storeHashMap\get(storeFrontData.STATICPATH)
  self.categoryPath = storeHashMap\get(storeFrontData.CATEGORYPATH)
  self.inventoryControl = storeHashMap\get(storeFrontData.INVENTORYCONTROL)
  self.subStores = storeHashMap\get(storeFrontData.SUBSTORES)
  self.tagLocation = storeHashMap\get(storeFrontData.TAGLOCATION)
  self.packageLocation = storeHashMap\get(storeFrontData.PACKAGELOCATION)
  self.ftp = storeHashMap\get(storeFrontData.FTP)
  self.ftpPath = storeHashMap\get(storeFrontData.FTPPATH)
  self.ftpUserName = storeHashMap\get(storeFrontData.FTPUSERNAME)
  self.ftpPassword = storeHashMap\get(storeFrontData.FTPPASSWORD)
  self.testFtp = storeHashMap\get(storeFrontData.TESTFTP)
  self.testFtpPath = storeHashMap\get(storeFrontData.TESTFTPPATH)
  self.testFtpUserName = storeHashMap\get(storeFrontData.TESTFTPUSERNAME)
  self.testFtpPassword = storeHashMap\get(storeFrontData.TESTFTPPASSWORD)
  self.timeCreated = storeHashMap\get(EntryData.getInstance().TIMECREATED)
  self.lastModified = storeHashMap\get(EntryData.getInstance().LASTMODIFIED)
  return self
BasicStoreFront.getTestHtmlPath = =>
  return URLGLOBALS.getTestHtmlPath() + self\getCurrentHostNamePath()
BasicStoreFront.getCurrentHostName = =>
  location = nil
  if URLGLOBALS.isTestingMode()
    location = self\getTestHostName()
  else
    location = self\getHostName()
  return location
BasicStoreFront.getCurrentHostNamePath = =>
  location = nil
  if URLGLOBALS.isTestingMode()
    location = self\getTestHostNamePath()
  else
    location = self\getHostNamePath()
  return location
BasicStoreFront.getCurrentHomeHostName = =>
  location = nil
  if URLGLOBALS.isTestingMode()
    location = self\getTestHomeHostName()
  else
    location = self\getHomeHostName()
  return location
BasicStoreFront.getCurrentHomeHostNamePath = =>
  location = nil
  if URLGLOBALS.isTestingMode()
    location = self\getTestHomeHostNamePath()
  else
    location = self\getHomeHostNamePath()
  return location
BasicStoreFront.getName = =>
  return self.name_f
BasicStoreFront.getUserName = =>
  return self.userName
BasicStoreFront.getBasketName = =>
  return self.basketName
BasicStoreFront.getHomeHostName = =>
  return self.homeHostName
BasicStoreFront.getHomeHostNamePath = =>
  return self.homeHostNamePath
BasicStoreFront.getHostName = =>
  return self.hostName
BasicStoreFront.getHostNamePath = =>
  return self.hostNamePath
BasicStoreFront.getTestHomeHostName = =>
  return self.testHomeHostName
BasicStoreFront.getTestHomeHostNamePath = =>
  return self.testHomeHostNamePath
BasicStoreFront.getTestHostName = =>
  return self.testHostName
BasicStoreFront.getTestHostNamePath = =>
  return self.testHostNamePath
BasicStoreFront.getStaticPath = =>
  return self.staticPath
BasicStoreFront.getCategoryPath = =>
  return self.categoryPath
BasicStoreFront.getInventoryControl = =>
  return self.inventoryControl
BasicStoreFront.getSubStores = =>
  jm_fn_3 = ->
    tokenizer = Tokenizer.new(CommonSeps.getInstance().SEMICOLON)
    subStoreVector = tokenizer\getTokensFromString(self.subStores, BasicArrayListD.new())
    do
      return '__jreturn', subStoreVector
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicStoreFront.getTagLocation = =>
  return self.tagLocation
BasicStoreFront.getPackageLocation = =>
  return self.packageLocation
BasicStoreFront.getFtp = =>
  return self.ftp
BasicStoreFront.getFtpUserName = =>
  return self.ftpUserName
BasicStoreFront.getFtpPassword = =>
  return self.ftpPassword
BasicStoreFront.getTestFtp = =>
  return self.testFtp
BasicStoreFront.getTestFtpUserName = =>
  return self.testFtpUserName
BasicStoreFront.getTestFtpPassword = =>
  return self.testFtpPassword
BasicStoreFront.getFtpPath = =>
  return self.ftpPath
BasicStoreFront.getTestFtpPath = =>
  return self.testFtpPath
BasicStoreFront.getTimeCreated = =>
  return self.timeCreated
BasicStoreFront.getLastModified = =>
  return self.lastModified
return BasicStoreFront

