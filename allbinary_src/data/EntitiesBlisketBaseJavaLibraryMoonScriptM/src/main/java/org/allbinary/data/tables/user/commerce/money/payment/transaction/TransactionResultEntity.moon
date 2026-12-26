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
-- package org.allbinary.data.tables.user.commerce.money.payment.transaction
TransactionResultEntity = {}
package.loaded['org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntity'] = TransactionResultEntity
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
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
UserData = java_lazy('org.allbinary.business.user.UserData')
OrderData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderData')
PaymentTransactionKeysFactory = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory')
TransactionResult = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult')
TransactionResultInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransactionResultEntityInterface = require('org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityInterface')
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
TransactionResultEntity.__index = TransactionResultEntity
TransactionResultEntity.className = 'TransactionResultEntity'
TransactionResultEntity.javaClassName = 'org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntity'
setmetatable(TransactionResultEntity, {__index: AbSqlBean})
TransactionResultEntity.java_implements = ' TransactionResultEntityInterface '
TransactionResultEntity.java_interfaces = ->
  return {TransactionResultEntityInterface}
TransactionResultEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName_pTransactionResultEntity = 'vresults'
  return
TransactionResultEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  TransactionResultEntity._init_fields(self)
  self\setTableName(self.tableName_pTransactionResultEntity)
  return self
TransactionResultEntity.new = (...) ->
  self = setmetatable({}, TransactionResultEntity)
  TransactionResultEntity._jinit(self, ...)
  return self
TransactionResultEntity.remove = (userName, orderNumber) =>
  jm_fn_3 = ->
    whereHashMap = StdUtil.getInstance()\createHashMap()
    whereHashMap\put(OrderData.ID, orderNumber)
    whereHashMap\put(UserData.USERNAME, userName)
    java_super(AbSqlBean, 'deleteWhere', 1)(self, whereHashMap)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'remove')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'remove', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(TransactionResultEntity, 'remove', 2, jm_fn_4, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String')
TransactionResultEntity.add = (userName, orderNumber, transactionResultInterface) =>
  jm_fn_5 = ->
    values = BasicArrayListD.new()
    values\add(orderNumber)
    values\add(userName)
    values\addAllList(transactionResultInterface\getValues())
    calendar = Calendar.getInstance()
    time = require('allbinary_java').to_string(calendar\getTimeInMillis())
    values\add(time)
    values\add(time)
    java_super(AbSqlBean, 'insert', 1)(self, values)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'add')
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'add', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or java_is(java_a3, 'TransactionResultInterface'))
  java_overload(TransactionResultEntity, 'add', 3, jm_fn_6, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:TransactionResultInterface')
TransactionResultEntity.getTransactionResultInterface = (orderNumber) =>
  jm_fn_7 = ->
    resultHashMap = StdUtil.getInstance()\createHashMap()
    updateKeyAndValue = StdUtil.getInstance()\createHashMap()
    updateKeyAndValue\put(OrderData.ID, orderNumber)
    resultHashMap = java_super(AbSqlBean, 'getRow', 1)(self, updateKeyAndValue)
    if not rawequal(resultHashMap, nil)
      transactionResult = TransactionResult.new(resultHashMap)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(self.commonStrings.SUCCESS, self, 'getTransactionResultInterface')
      do
        return '__jreturn', transactionResult
    else
      do
        return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'getTransactionResultInterface', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransactionResultEntity, 'getTransactionResultInterface', 1, jm_fn_8, 'ClassOrInterfaceType:String')
TransactionResultEntity.createTableStatement = =>
  paymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)\append(self.tableName_pTransactionResultEntity)\append(self.sqlStrings.START)\append(OrderData.ID)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(UserData.USERNAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.RESULT))\append(self.sqlTypeStrings.MAX_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.PNREF))\append(self.sqlTypeStrings.TWELVE_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.RESPMSG))\append(self.sqlTypeStrings.BLOB_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.AUTHCODE))\append(self.sqlTypeStrings.SIX_CHAR_COLUMN_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.AVSADDR))\append(self.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.AVSZIP))\append(self.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.ORIGRESULT))\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.STATUS))\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.FRAUDCODE))\append(self.sqlTypeStrings.TWO_INT_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.FRAUDMSG))\append(self.sqlTypeStrings.MAX_INT_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.ERRCODE))\append(self.sqlTypeStrings.MAX_INT_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.SCORE))\append(self.sqlTypeStrings.THREE_INT_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.REASON1))\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.REASON2))\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.REASON3))
  stringBuffer\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION1))\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION2))\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION3))\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION4))\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION5))\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION6))\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION7))\append(self.sqlTypeStrings.FOUR_INT_NOT_NULL)\append(EntryData.getInstance().LASTMODIFIED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(EntryData.getInstance().TIMECREATED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(OrderData.ID)\append(self.sqlStrings.END)
  return require('allbinary_java').to_string(stringBuffer)
java_overload(TransactionResultEntity, 'createTableStatement', 0, nil, '')
TransactionResultEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(TransactionResultEntity, 'createTable', 0, nil, '')
TransactionResultEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(TransactionResultEntity, 'dropTable', 0, nil, '')
return TransactionResultEntity

