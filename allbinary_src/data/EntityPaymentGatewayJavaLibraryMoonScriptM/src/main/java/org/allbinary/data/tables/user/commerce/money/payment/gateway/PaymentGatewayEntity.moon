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
-- package org.allbinary.data.tables.user.commerce.money.payment.gateway
PaymentGatewayEntity = {}
package.loaded['org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity'] = PaymentGatewayEntity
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
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
UserData = java_lazy('org.allbinary.business.user.UserData')
PaymentData = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentData')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
PaymentGatewayEncryptedMapping = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping')
PaymentGatewayInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface')
PaymentGatewayInterfaceFactory = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory')
BasicPaymentType = java_lazy('org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType')
BasicPaymentTypeUtil = java_lazy('org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil')
PaymentGatewayIdGenerator = java_lazy('org.allbinary.data.generator.PaymentGatewayIdGenerator')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
SuperCrypt = java_lazy('org.allbinary.logic.control.crypt.SuperCrypt')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
PaymentGatewayEntityInterface = require('org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
PaymentGatewayEntity.__index = PaymentGatewayEntity
PaymentGatewayEntity.className = 'PaymentGatewayEntity'
PaymentGatewayEntity.javaClassName = 'org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity'
setmetatable(PaymentGatewayEntity, {__index: AbSqlBean})
PaymentGatewayEntity.java_implements = ' PaymentGatewayEntityInterface '
PaymentGatewayEntity.java_interfaces = ->
  return {PaymentGatewayEntityInterface}
PaymentGatewayEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName = 'paymentgateways'
  return
PaymentGatewayEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  PaymentGatewayEntity._init_fields(self)
  self\setTableName(self.tableName)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
    self.logUtil\putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
  return self
PaymentGatewayEntity.new = (...) ->
  self = setmetatable({}, PaymentGatewayEntity)
  PaymentGatewayEntity._jinit(self, ...)
  return self
PaymentGatewayEntity.add = (paymentGatewayInterface) =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.START, self, 'add')
    vector = BasicArrayListD.new()
    vector\add(PaymentGatewayIdGenerator.new()\getNext())
    vector\addAllList(PaymentGatewayEncryptedMapping.new(paymentGatewayInterface)\toVector())
    calendar = Calendar.getInstance()
    time = tostring(tostring(calendar\getTimeInMillis()))
    vector\add(time)
    vector\add(time)
    java_super(AbSqlBean, 'insert', 1)(self, vector)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.END, self, 'add')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'add', e)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PaymentGatewayInterface'))
  java_overload(PaymentGatewayEntity, 'add', 1, jm_fn_5)
PaymentGatewayEntity.update = (paymentGatewayInterface) =>
  jm_fn_6 = ->
    calendar = Calendar.getInstance()
    time = tostring(tostring(calendar\getTimeInMillis()))
    paymentGatewayInterface\setLastModified(time)
    whereKeyValuePairs = StdUtil.getInstance()\createHashMap()
    whereKeyValuePairs\put(tostring(StoreFrontData.getInstance().NAME), paymentGatewayInterface\getStoreName())
    whereKeyValuePairs\put(tostring(PaymentGatewayData.NAME), paymentGatewayInterface\getName())
    if not rawequal(whereKeyValuePairs\get(EntryData.getInstance().TIMECREATED), nil)
      error(require('java.lang.Exception').new('Don\'t update TimeCreated for update'), 0)
    updateHashMap = PaymentGatewayEncryptedMapping.new(paymentGatewayInterface)\toHashMap()
    java_super(AbSqlBean, 'updateWhere', 2)(self, whereKeyValuePairs, updateHashMap)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'update')
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'update', e)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PaymentGatewayInterface'))
  java_overload(PaymentGatewayEntity, 'update', 1, jm_fn_7)
PaymentGatewayEntity.getPaymentGatewayInterface = (storeName, paymentType) =>
  jm_fn_8 = ->
    paymentGatewayHashMap = StdUtil.getInstance()\createHashMap()
    whereKeyAndValue = StdUtil.getInstance()\createHashMap()
    whereKeyAndValue\put(tostring(StoreFrontData.getInstance().NAME), storeName)
    whereKeyAndValue\put(tostring(PaymentGatewayData.NAME), paymentType\getName())
    paymentGatewayHashMap = java_super(AbSqlBean, 'getRow', 1)(self, whereKeyAndValue)
    if not rawequal(paymentGatewayHashMap, nil)
      userName = paymentGatewayHashMap\get(tostring(UserData.USERNAME))
      password = paymentGatewayHashMap\get(tostring(UserData.PASSWORD))
      special1 = paymentGatewayHashMap\get(tostring(PaymentGatewayData.SPECIAL1))
      special2 = paymentGatewayHashMap\get(tostring(PaymentGatewayData.SPECIAL2))
      special3 = paymentGatewayHashMap\get(tostring(PaymentGatewayData.SPECIAL3))
      special4 = paymentGatewayHashMap\get(tostring(PaymentGatewayData.SPECIAL4))
      special5 = paymentGatewayHashMap\get(tostring(PaymentGatewayData.SPECIAL5))
      special6 = paymentGatewayHashMap\get(tostring(PaymentGatewayData.SPECIAL6))
      special7 = paymentGatewayHashMap\get(tostring(PaymentGatewayData.SPECIAL7))
      special8 = paymentGatewayHashMap\get(tostring(PaymentGatewayData.SPECIAL8))
      special9 = paymentGatewayHashMap\get(tostring(PaymentGatewayData.SPECIAL9))
      superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
      paymentGatewayHashMap\put(tostring(UserData.USERNAME), superCrypt\decrypt(userName))
      paymentGatewayHashMap\put(tostring(UserData.PASSWORD), superCrypt\decrypt(password))
      paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL1), superCrypt\decrypt(special1))
      paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL2), superCrypt\decrypt(special2))
      paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL3), superCrypt\decrypt(special3))
      paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL4), superCrypt\decrypt(special4))
      paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL5), superCrypt\decrypt(special5))
      paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL6), superCrypt\decrypt(special6))
      paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL7), superCrypt\decrypt(special7))
      paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL8), superCrypt\decrypt(special8))
      paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL9), superCrypt\decrypt(special9))
      paymentGatewayInterface = PaymentGatewayInterfaceFactory.new()\getInstance(paymentGatewayHashMap)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(self.commonStrings.SUCCESS, self, 'getPaymentGatewayInterface()')
      do
        return '__jreturn', paymentGatewayInterface
    else
      do
        return '__jreturn', PaymentGatewayInterfaceFactory.new()\getInstance(paymentType)
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(require('allbinary_java').to_string('Command Failed for paymentType: ') .. require('allbinary_java').to_string(paymentType\getName()), self, 'getPaymentGatewayInterface', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'BasicPaymentType'))
  java_overload(PaymentGatewayEntity, 'getPaymentGatewayInterface', 2, jm_fn_9)
PaymentGatewayEntity.findPaymentTypeVectorByStore = (storeName) =>
  jm_fn_10 = ->
    paymentGatewayNameVector = BasicArrayListD.new()
    paymentGatewayNameVector = java_super(AbSqlBean, 'getColumnWhere', 3)(self, tostring(PaymentGatewayData.NAME), tostring(StoreFrontData.getInstance().NAME), storeName)
    if not rawequal(paymentGatewayNameVector, nil)
      paymentGatewayVector = BasicArrayListD.new()
      size = paymentGatewayNameVector\size()
      for i = 0, size - 1
        paymentTypeString = paymentGatewayNameVector\get(i)
        paymentType = BasicPaymentTypeUtil.getInstance()\get(paymentTypeString)
        paymentGatewayVector\add(paymentType)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(self.commonStrings.SUCCESS, self, 'findPaymentTypeVectorByStore()')
      do
        return '__jreturn', paymentGatewayVector
    else
      do
        return '__jreturn', BasicArrayListD.new()
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'findPaymentTypeVectorByStore', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(PaymentGatewayEntity, 'findPaymentTypeVectorByStore', 1, jm_fn_11)
PaymentGatewayEntity.remove = (storeName, paymentType) =>
  jm_fn_12 = ->
    whereHashMap = StdUtil.getInstance()\createHashMap()
    whereHashMap\put(tostring(StoreFrontData.getInstance().NAME), storeName)
    whereHashMap\put(tostring(PaymentGatewayData.NAME), paymentType\getName())
    java_super(AbSqlBean, 'deleteWhere', 1)(self, whereHashMap)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'remove')
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'remove', e)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'BasicPaymentType'))
  java_overload(PaymentGatewayEntity, 'remove', 2, jm_fn_13)
PaymentGatewayEntity.createTableStatement = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)
  stringBuffer\append(self.tableName)
  stringBuffer\append(self.sqlStrings.START)
  stringBuffer\append(tostring(PaymentGatewayData.ID))
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
  stringBuffer\append(EntryData.getInstance().ENABLE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(StoreFrontData.getInstance().NAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.NAME))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(PaymentData.METHOD)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.MODE))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.TESTPROTOCOL))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.TESTSERVER))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.TESTPORT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.TESTPATH))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SERVERPROTOCOL))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SERVER))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SERVERPORT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SERVERPATH))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(UserData.USERNAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(UserData.PASSWORD)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.TIMEOUT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.PROXYPROTOCOL))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.PROXYSERVER))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.PROXYPORT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.PROXYPATH))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.PROXYUSERNAME))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.PROXYPASSWORD))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.PROXYTIMEOUT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SPECIAL1))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SPECIAL2))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SPECIAL3))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SPECIAL4))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SPECIAL5))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SPECIAL6))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SPECIAL7))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SPECIAL8))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(tostring(PaymentGatewayData.SPECIAL9))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(EntryData.getInstance().LASTMODIFIED)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(EntryData.getInstance().TIMECREATED)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(self.sqlStrings.PRIMARY_KEY)
  stringBuffer\append(tostring(PaymentGatewayData.ID))
  stringBuffer\append(self.sqlStrings.END)
  return tostring(stringBuffer)
java_overload(PaymentGatewayEntity, 'createTableStatement', 0)
PaymentGatewayEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(PaymentGatewayEntity, 'createTable', 0)
PaymentGatewayEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(PaymentGatewayEntity, 'dropTable', 0)
return PaymentGatewayEntity

