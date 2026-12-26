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
InitDbCrypted = {}
package.loaded['org.allbinary.business.installer.InitDbCrypted'] = InitDbCrypted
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
InitInfoEntity = java_lazy('org.allbinary.business.init.InitInfoEntity')
DatabaseConnectionInfoInterface = java_lazy('org.allbinary.business.init.db.DatabaseConnectionInfoInterface')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
HistoryDbInitInfo = java_lazy('org.allbinary.business.init.db.HistoryDbInitInfo')
InventoryDbInitInfo = java_lazy('org.allbinary.business.init.db.InventoryDbInitInfo')
LogDbInitInfo = java_lazy('org.allbinary.business.init.db.LogDbInitInfo')
StaticPagesDbInitInfo = java_lazy('org.allbinary.business.init.db.StaticPagesDbInitInfo')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
StoreFrontsEntityFactory = java_lazy('org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory')
LogTableEntityFactory = java_lazy('org.allbinary.data.tables.log.LogTableEntityFactory')
StaticPagesEntityFactory = java_lazy('org.allbinary.data.tables.staticpages.StaticPagesEntityFactory')
TransformInfoEntityBuilder = java_lazy('org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder')
UserEntityFactory = java_lazy('org.allbinary.data.tables.user.UserEntityFactory')
BillingAddressesEntityFactory = java_lazy('org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory')
ShippingAddressesEntityFactory = java_lazy('org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory')
InventoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory')
OrderHistoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory')
OrderItemsEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory')
PaymentEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory')
PaymentGatewayEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory')
TransactionEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityFactory')
TransactionResultEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityFactory')
QuoteRequestEntityFactory = java_lazy('org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbDatabaseManagement = require('org.allbinary.logic.communication.sql.AbDatabaseManagement')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
DataOutputStreamFactory = java_lazy('org.allbinary.logic.io.DataOutputStreamFactory')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileFactory = java_lazy('org.allbinary.logic.io.file.FileFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
InitDbCrypted.__index = InitDbCrypted
InitDbCrypted.className = 'InitDbCrypted'
InitDbCrypted.javaClassName = 'org.allbinary.business.installer.InitDbCrypted'
setmetatable(InitDbCrypted, {__index: AbDatabaseManagement})
InitDbCrypted._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.userDbInitInfo_pInitDbCrypted == nil
    self.userDbInitInfo_pInitDbCrypted = nil
  if self.inventoryDbInitInfo_pInitDbCrypted == nil
    self.inventoryDbInitInfo_pInitDbCrypted = nil
  if self.historyDbInitInfo_pInitDbCrypted == nil
    self.historyDbInitInfo_pInitDbCrypted = nil
  if self.staticpagesDbInitInfo_pInitDbCrypted == nil
    self.staticpagesDbInitInfo_pInitDbCrypted = nil
  if self.logDbInitInfo_pInitDbCrypted == nil
    self.logDbInitInfo_pInitDbCrypted = nil
  self.SQL_FILE_pInitDbCrypted = 'initWeblisket.sql'
  return
InitDbCrypted._jinit = (self, databaseConnectionInfoInterface) ->
  java_super_init(AbDatabaseManagement, self, databaseConnectionInfoInterface)
  InitDbCrypted._init_fields(self)
  return self
InitDbCrypted.new = (...) ->
  self = setmetatable({}, InitDbCrypted)
  InitDbCrypted._jinit(self, ...)
  return self
InitDbCrypted.addUsers = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.METHOD_ADD_USERS)
    self.userDbInitInfo_pInitDbCrypted = UserDbInitInfo.new()
    self.inventoryDbInitInfo_pInitDbCrypted = InventoryDbInitInfo.new()
    self.historyDbInitInfo_pInitDbCrypted = HistoryDbInitInfo.new()
    self.staticpagesDbInitInfo_pInitDbCrypted = StaticPagesDbInitInfo.new()
    self.logDbInitInfo_pInitDbCrypted = LogDbInitInfo.new()
    CUSTOMERDB = self.userDbInitInfo_pInitDbCrypted\getName()
    CUSTOMERDBUSER = self.userDbInitInfo_pInitDbCrypted\getUserName()
    CUSTOMERDBPASSWORD = self.userDbInitInfo_pInitDbCrypted\getPassword()
    if not (self\addDbUser(CUSTOMERDB, CUSTOMERDBUSER, CUSTOMERDBPASSWORD))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_USER) .. require('allbinary_java').to_string(CUSTOMERDBUSER), self, self.METHOD_ADD_USERS)
      do
        return '__jreturn', false
    INVENTORYDB = self.inventoryDbInitInfo_pInitDbCrypted\getName()
    INVENTORYDBUSER = self.inventoryDbInitInfo_pInitDbCrypted\getUserName()
    INVENTORYDBPASSWORD = self.inventoryDbInitInfo_pInitDbCrypted\getPassword()
    if not (self\addDbUser(INVENTORYDB, INVENTORYDBUSER, INVENTORYDBPASSWORD))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_USER) .. require('allbinary_java').to_string(INVENTORYDBUSER), self, self.METHOD_ADD_USERS)
      do
        return '__jreturn', false
    HISTORYDB = self.historyDbInitInfo_pInitDbCrypted\getName()
    HISTORYDBUSER = self.historyDbInitInfo_pInitDbCrypted\getUserName()
    HISTORYDBPASSWORD = self.historyDbInitInfo_pInitDbCrypted\getPassword()
    if not (self\addDbUser(HISTORYDB, HISTORYDBUSER, HISTORYDBPASSWORD))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_USER) .. require('allbinary_java').to_string(HISTORYDBUSER), self, self.METHOD_ADD_USERS)
      do
        return '__jreturn', false
    STATICPAGESDB = self.staticpagesDbInitInfo_pInitDbCrypted\getName()
    STATICPAGESDBUSER = self.staticpagesDbInitInfo_pInitDbCrypted\getUserName()
    STATICPAGESDBPASSWORD = self.staticpagesDbInitInfo_pInitDbCrypted\getPassword()
    if not (self\addDbUser(STATICPAGESDB, STATICPAGESDBUSER, STATICPAGESDBPASSWORD))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_USER) .. require('allbinary_java').to_string(STATICPAGESDBUSER), self, self.METHOD_ADD_USERS)
      do
        return '__jreturn', false
    LOGDB = self.logDbInitInfo_pInitDbCrypted\getName()
    LOGDBUSER = self.logDbInitInfo_pInitDbCrypted\getUserName()
    LOGDBPASSWORD = self.logDbInitInfo_pInitDbCrypted\getPassword()
    if not (self\addDbUser(LOGDB, LOGDBUSER, LOGDBPASSWORD))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_USER) .. require('allbinary_java').to_string(LOGDBUSER), self, self.METHOD_ADD_USERS)
      do
        return '__jreturn', false
    self.logUtil\putF(self.commonStrings.END, self, self.METHOD_ADD_USERS)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.METHOD_ADD_USERS, e)
      return true
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InitDbCrypted, 'addUsers', 0, nil, '')
InitDbCrypted.addDatabases = =>
  jm_fn_4 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.METHOD_ADD_DATABASES)
    self.userDbInitInfo_pInitDbCrypted = UserDbInitInfo.new()
    self.inventoryDbInitInfo_pInitDbCrypted = InventoryDbInitInfo.new()
    self.historyDbInitInfo_pInitDbCrypted = HistoryDbInitInfo.new()
    self.staticpagesDbInitInfo_pInitDbCrypted = StaticPagesDbInitInfo.new()
    self.logDbInitInfo_pInitDbCrypted = LogDbInitInfo.new()
    CUSTOMERDB = self.userDbInitInfo_pInitDbCrypted\getName()
    if not (self\addDb(CUSTOMERDB))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_DATABASE) .. require('allbinary_java').to_string(CUSTOMERDB), self, self.METHOD_ADD_DATABASES)
      do
        return '__jreturn', false
    INVENTORYDB = self.inventoryDbInitInfo_pInitDbCrypted\getName()
    if not (self\addDb(INVENTORYDB))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_DATABASE) .. require('allbinary_java').to_string(INVENTORYDB), self, self.METHOD_ADD_DATABASES)
      do
        return '__jreturn', false
    HISTORYDB = self.historyDbInitInfo_pInitDbCrypted\getName()
    if not (self\addDb(HISTORYDB))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_DATABASE) .. require('allbinary_java').to_string(HISTORYDB), self, self.METHOD_ADD_DATABASES)
      do
        return '__jreturn', false
    STATICPAGESDB = self.staticpagesDbInitInfo_pInitDbCrypted\getName()
    if not (self\addDb(STATICPAGESDB))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_DATABASE) .. require('allbinary_java').to_string(STATICPAGESDB), self, self.METHOD_ADD_DATABASES)
      do
        return '__jreturn', false
    LOGDB = self.logDbInitInfo_pInitDbCrypted\getName()
    if not (self\addDb(LOGDB))
      self.logUtil\putF(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_DATABASE) .. require('allbinary_java').to_string(LOGDB), self, self.METHOD_ADD_DATABASES)
      do
        return '__jreturn', false
    file = FileFactory.getInstance()\getInstance(self.SQL_FILE_pInitDbCrypted)
    file\createNewFile()
    idOutData = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(file)
    idOutData\writeBytes(require('allbinary_java').to_string(self.sqlCommandLog))
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.METHOD_ADD_DATABASES, e)
      return true
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InitDbCrypted, 'addDatabases', 0, nil, '')
InitDbCrypted.addTables = =>
  jm_fn_5 = ->
    stringBuffer = StringMaker.new()
    self.logUtil\putF(self.commonStrings.START, self, self.METHOD_ADD_TABLES)
    stringBuffer\append(UserEntityFactory.getInstance()\createTable())
    stringBuffer\append(StoreFrontsEntityFactory.getInstance()\getStoreFrontsEntityInstance()\createTable())
    stringBuffer\append(BillingAddressesEntityFactory.getInstance()\getInstance(self.stringUtil.EMPTY_STRING)\createTable())
    stringBuffer\append(ShippingAddressesEntityFactory.getInstance()\getInstance(self.stringUtil.EMPTY_STRING)\createTable())
    stringBuffer\append(PaymentEntityFactory.getInstance()\getPaymentEntityInstance()\createTable())
    stringBuffer\append(QuoteRequestEntityFactory.getInstance()\getQuoteRequestEntityInstance()\createTable())
    stringBuffer\append(OrderHistoryEntityFactory.getInstance()\createTable())
    stringBuffer\append(OrderItemsEntityFactory.getInstance()\createTable())
    stringBuffer\append(TransactionEntityFactory.getInstance()\getTransactionEntityInstance()\createTable())
    stringBuffer\append(TransactionResultEntityFactory.getInstance()\getTransactionResultEntityInstance()\createTable())
    stringBuffer\append(PaymentGatewayEntityFactory.getInstance()\createTable())
    stringBuffer\append(InventoryEntityFactory.getInstance()\getInventoryEntityInstance()\createTable())
    stringBuffer\append(InitInfoEntity.new()\createTable())
    stringBuffer\append(LogTableEntityFactory.getInstance()\getLogTableEntityInstance()\createTable())
    stringBuffer\append(StaticPagesEntityFactory.getInstance()\getStaticPagesEntityInstance()\createTable())
    stringBuffer\append(TransformInfoEntityBuilder.getInstance()\createTable())
    self.logUtil\putF(require('allbinary_java').to_string(self.ADD_TABLES_RESULTS_LABEL) .. require('allbinary_java').to_string(require('allbinary_java').to_string(stringBuffer)), self, self.METHOD_ADD_TABLES)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.METHOD_ADD_TABLES, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InitDbCrypted, 'addTables', 0, nil, '')
return InitDbCrypted

