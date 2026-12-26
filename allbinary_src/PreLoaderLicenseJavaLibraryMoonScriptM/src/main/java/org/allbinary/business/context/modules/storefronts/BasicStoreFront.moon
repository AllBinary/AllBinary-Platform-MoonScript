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
BasicStoreFront.__index = BasicStoreFront
BasicStoreFront.className = 'BasicStoreFront'
BasicStoreFront.javaClassName = 'org.allbinary.business.context.modules.storefronts.BasicStoreFront'
BasicStoreFront.java_implements = ' BasicStoreFrontInterface '
BasicStoreFront.java_interfaces = ->
  return {BasicStoreFrontInterface}
BasicStoreFront._init_fields = =>
  if self.name_f_pBasicStoreFront == nil
    self.name_f_pBasicStoreFront = nil
  if self.userName_pBasicStoreFront == nil
    self.userName_pBasicStoreFront = nil
  if self.basketName_pBasicStoreFront == nil
    self.basketName_pBasicStoreFront = nil
  if self.homeHostName_pBasicStoreFront == nil
    self.homeHostName_pBasicStoreFront = nil
  if self.homeHostNamePath_pBasicStoreFront == nil
    self.homeHostNamePath_pBasicStoreFront = nil
  if self.hostName_pBasicStoreFront == nil
    self.hostName_pBasicStoreFront = nil
  if self.hostNamePath_pBasicStoreFront == nil
    self.hostNamePath_pBasicStoreFront = nil
  if self.testHomeHostName_pBasicStoreFront == nil
    self.testHomeHostName_pBasicStoreFront = nil
  if self.testHomeHostNamePath_pBasicStoreFront == nil
    self.testHomeHostNamePath_pBasicStoreFront = nil
  if self.testHostName_pBasicStoreFront == nil
    self.testHostName_pBasicStoreFront = nil
  if self.testHostNamePath_pBasicStoreFront == nil
    self.testHostNamePath_pBasicStoreFront = nil
  if self.imagePath_pBasicStoreFront == nil
    self.imagePath_pBasicStoreFront = nil
  if self.staticPath_pBasicStoreFront == nil
    self.staticPath_pBasicStoreFront = nil
  if self.categoryPath_pBasicStoreFront == nil
    self.categoryPath_pBasicStoreFront = nil
  if self.inventoryControl_pBasicStoreFront == nil
    self.inventoryControl_pBasicStoreFront = nil
  if self.subStores_pBasicStoreFront == nil
    self.subStores_pBasicStoreFront = nil
  if self.tagLocation_pBasicStoreFront == nil
    self.tagLocation_pBasicStoreFront = nil
  if self.packageLocation_pBasicStoreFront == nil
    self.packageLocation_pBasicStoreFront = nil
  if self.ftp_pBasicStoreFront == nil
    self.ftp_pBasicStoreFront = nil
  if self.ftpPath_pBasicStoreFront == nil
    self.ftpPath_pBasicStoreFront = nil
  if self.ftpUserName_pBasicStoreFront == nil
    self.ftpUserName_pBasicStoreFront = nil
  if self.ftpPassword_pBasicStoreFront == nil
    self.ftpPassword_pBasicStoreFront = nil
  if self.testFtp_pBasicStoreFront == nil
    self.testFtp_pBasicStoreFront = nil
  if self.testFtpPath_pBasicStoreFront == nil
    self.testFtpPath_pBasicStoreFront = nil
  if self.testFtpUserName_pBasicStoreFront == nil
    self.testFtpUserName_pBasicStoreFront = nil
  if self.testFtpPassword_pBasicStoreFront == nil
    self.testFtpPassword_pBasicStoreFront = nil
  if self.timeCreated_pBasicStoreFront == nil
    self.timeCreated_pBasicStoreFront = nil
  if self.lastModified_pBasicStoreFront == nil
    self.lastModified_pBasicStoreFront = nil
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
  self.name_f_pBasicStoreFront = storeHashMap\get(storeFrontData.NAME)
  self.userName_pBasicStoreFront = storeHashMap\get(UserData.USERNAME)
  self.basketName_pBasicStoreFront = storeHashMap\get(storeFrontData.NAME)
  self.homeHostName_pBasicStoreFront = storeHashMap\get(storeFrontData.HOMEHOSTNAME)
  self.homeHostNamePath_pBasicStoreFront = storeHashMap\get(storeFrontData.HOMEHOSTNAMEPATH)
  self.hostName_pBasicStoreFront = storeHashMap\get(storeFrontData.HOSTNAME)
  self.hostNamePath_pBasicStoreFront = storeHashMap\get(storeFrontData.HOSTNAMEPATH)
  self.testHomeHostName_pBasicStoreFront = storeHashMap\get(storeFrontData.TESTHOMEHOSTNAME)
  self.testHomeHostNamePath_pBasicStoreFront = storeHashMap\get(storeFrontData.TESTHOMEHOSTNAMEPATH)
  self.testHostName_pBasicStoreFront = storeHashMap\get(storeFrontData.TESTHOSTNAME)
  self.testHostNamePath_pBasicStoreFront = storeHashMap\get(storeFrontData.TESTHOSTNAMEPATH)
  self.imagePath_pBasicStoreFront = storeHashMap\get(storeFrontData.IMAGEPATH)
  self.staticPath_pBasicStoreFront = storeHashMap\get(storeFrontData.STATICPATH)
  self.categoryPath_pBasicStoreFront = storeHashMap\get(storeFrontData.CATEGORYPATH)
  self.inventoryControl_pBasicStoreFront = storeHashMap\get(storeFrontData.INVENTORYCONTROL)
  self.subStores_pBasicStoreFront = storeHashMap\get(storeFrontData.SUBSTORES)
  self.tagLocation_pBasicStoreFront = storeHashMap\get(storeFrontData.TAGLOCATION)
  self.packageLocation_pBasicStoreFront = storeHashMap\get(storeFrontData.PACKAGELOCATION)
  self.ftp_pBasicStoreFront = storeHashMap\get(storeFrontData.FTP)
  self.ftpPath_pBasicStoreFront = storeHashMap\get(storeFrontData.FTPPATH)
  self.ftpUserName_pBasicStoreFront = storeHashMap\get(storeFrontData.FTPUSERNAME)
  self.ftpPassword_pBasicStoreFront = storeHashMap\get(storeFrontData.FTPPASSWORD)
  self.testFtp_pBasicStoreFront = storeHashMap\get(storeFrontData.TESTFTP)
  self.testFtpPath_pBasicStoreFront = storeHashMap\get(storeFrontData.TESTFTPPATH)
  self.testFtpUserName_pBasicStoreFront = storeHashMap\get(storeFrontData.TESTFTPUSERNAME)
  self.testFtpPassword_pBasicStoreFront = storeHashMap\get(storeFrontData.TESTFTPPASSWORD)
  self.timeCreated_pBasicStoreFront = storeHashMap\get(EntryData.getInstance().TIMECREATED)
  self.lastModified_pBasicStoreFront = storeHashMap\get(EntryData.getInstance().LASTMODIFIED)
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
  return self.name_f_pBasicStoreFront
BasicStoreFront.getUserName = =>
  return self.userName_pBasicStoreFront
BasicStoreFront.getBasketName = =>
  return self.basketName_pBasicStoreFront
BasicStoreFront.getHomeHostName = =>
  return self.homeHostName_pBasicStoreFront
BasicStoreFront.getHomeHostNamePath = =>
  return self.homeHostNamePath_pBasicStoreFront
BasicStoreFront.getHostName = =>
  return self.hostName_pBasicStoreFront
BasicStoreFront.getHostNamePath = =>
  return self.hostNamePath_pBasicStoreFront
BasicStoreFront.getTestHomeHostName = =>
  return self.testHomeHostName_pBasicStoreFront
BasicStoreFront.getTestHomeHostNamePath = =>
  return self.testHomeHostNamePath_pBasicStoreFront
BasicStoreFront.getTestHostName = =>
  return self.testHostName_pBasicStoreFront
BasicStoreFront.getTestHostNamePath = =>
  return self.testHostNamePath_pBasicStoreFront
BasicStoreFront.getStaticPath = =>
  return self.staticPath_pBasicStoreFront
BasicStoreFront.getCategoryPath = =>
  return self.categoryPath_pBasicStoreFront
BasicStoreFront.getInventoryControl = =>
  return self.inventoryControl_pBasicStoreFront
BasicStoreFront.getSubStores = =>
  jm_fn_3 = ->
    tokenizer = Tokenizer.new(CommonSeps.getInstance().SEMICOLON)
    subStoreVector = tokenizer\getTokensFromString(self.subStores_pBasicStoreFront, BasicArrayListD.new())
    do
      return '__jreturn', subStoreVector
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicStoreFront.getTagLocation = =>
  return self.tagLocation_pBasicStoreFront
BasicStoreFront.getPackageLocation = =>
  return self.packageLocation_pBasicStoreFront
BasicStoreFront.getFtp = =>
  return self.ftp_pBasicStoreFront
BasicStoreFront.getFtpUserName = =>
  return self.ftpUserName_pBasicStoreFront
BasicStoreFront.getFtpPassword = =>
  return self.ftpPassword_pBasicStoreFront
BasicStoreFront.getTestFtp = =>
  return self.testFtp_pBasicStoreFront
BasicStoreFront.getTestFtpUserName = =>
  return self.testFtpUserName_pBasicStoreFront
BasicStoreFront.getTestFtpPassword = =>
  return self.testFtpPassword_pBasicStoreFront
BasicStoreFront.getFtpPath = =>
  return self.ftpPath_pBasicStoreFront
BasicStoreFront.getTestFtpPath = =>
  return self.testFtpPath_pBasicStoreFront
BasicStoreFront.getTimeCreated = =>
  return self.timeCreated_pBasicStoreFront
BasicStoreFront.getLastModified = =>
  return self.lastModified_pBasicStoreFront
return BasicStoreFront

