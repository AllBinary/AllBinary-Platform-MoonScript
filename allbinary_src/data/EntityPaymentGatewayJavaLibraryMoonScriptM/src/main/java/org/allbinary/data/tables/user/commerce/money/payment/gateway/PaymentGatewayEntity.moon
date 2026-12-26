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
PaymentGatewayEntity.__index = PaymentGatewayEntity
PaymentGatewayEntity.className = 'PaymentGatewayEntity'
PaymentGatewayEntity.javaClassName = 'org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity'
setmetatable(PaymentGatewayEntity, {__index: AbSqlBean})
PaymentGatewayEntity.java_implements = ' PaymentGatewayEntityInterface '
PaymentGatewayEntity.java_interfaces = ->
  return {PaymentGatewayEntityInterface}
PaymentGatewayEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName_pPaymentGatewayEntity = 'paymentgateways'
  return
PaymentGatewayEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  PaymentGatewayEntity._init_fields(self)
  self\setTableName(self.tableName_pPaymentGatewayEntity)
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
    time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
    vector\add(time)
    vector\add(time)
    java_super(AbSqlBean, 'insert', 1)(self, vector)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.END, self, 'add')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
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
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PaymentGatewayInterface'))
  java_overload(PaymentGatewayEntity, 'add', 1, jm_fn_5, 'ClassOrInterfaceType:PaymentGatewayInterface')
PaymentGatewayEntity.update = (paymentGatewayInterface) =>
  jm_fn_6 = ->
    calendar = Calendar.getInstance()
    time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
    paymentGatewayInterface\setLastModified(time)
    whereKeyValuePairs = StdUtil.getInstance()\createHashMap()
    whereKeyValuePairs\put(StoreFrontData.getInstance().NAME, paymentGatewayInterface\getStoreName())
    whereKeyValuePairs\put(require('allbinary_java').to_string(PaymentGatewayData.NAME), paymentGatewayInterface\getName())
    if not rawequal(whereKeyValuePairs\get(EntryData.getInstance().TIMECREATED), nil)
      error(require('java.lang.Exception').new('Don\'t update TimeCreated for update'), 0)
    updateHashMap = PaymentGatewayEncryptedMapping.new(paymentGatewayInterface)\toHashMap()
    java_super(AbSqlBean, 'updateWhere', 2)(self, whereKeyValuePairs, updateHashMap)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'update')
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'update', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PaymentGatewayInterface'))
  java_overload(PaymentGatewayEntity, 'update', 1, jm_fn_7, 'ClassOrInterfaceType:PaymentGatewayInterface')
PaymentGatewayEntity.getPaymentGatewayInterface = (storeName, paymentType) =>
  jm_fn_8 = ->
    paymentGatewayHashMap = StdUtil.getInstance()\createHashMap()
    whereKeyAndValue = StdUtil.getInstance()\createHashMap()
    whereKeyAndValue\put(StoreFrontData.getInstance().NAME, storeName)
    whereKeyAndValue\put(require('allbinary_java').to_string(PaymentGatewayData.NAME), paymentType\getName())
    paymentGatewayHashMap = java_super(AbSqlBean, 'getRow', 1)(self, whereKeyAndValue)
    if not rawequal(paymentGatewayHashMap, nil)
      userName = paymentGatewayHashMap\get(UserData.USERNAME)
      password = paymentGatewayHashMap\get(UserData.PASSWORD)
      special1 = paymentGatewayHashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL1))
      special2 = paymentGatewayHashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL2))
      special3 = paymentGatewayHashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL3))
      special4 = paymentGatewayHashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL4))
      special5 = paymentGatewayHashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL5))
      special6 = paymentGatewayHashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL6))
      special7 = paymentGatewayHashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL7))
      special8 = paymentGatewayHashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL8))
      special9 = paymentGatewayHashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL9))
      superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
      paymentGatewayHashMap\put(UserData.USERNAME, superCrypt\decrypt(userName))
      paymentGatewayHashMap\put(UserData.PASSWORD, superCrypt\decrypt(password))
      paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL1), superCrypt\decrypt(special1))
      paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL2), superCrypt\decrypt(special2))
      paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL3), superCrypt\decrypt(special3))
      paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL4), superCrypt\decrypt(special4))
      paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL5), superCrypt\decrypt(special5))
      paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL6), superCrypt\decrypt(special6))
      paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL7), superCrypt\decrypt(special7))
      paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL8), superCrypt\decrypt(special8))
      paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL9), superCrypt\decrypt(special9))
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put('Command Failed for paymentType: ' .. require('allbinary_java').to_string(paymentType\getName()), self, 'getPaymentGatewayInterface', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'BasicPaymentType'))
  java_overload(PaymentGatewayEntity, 'getPaymentGatewayInterface', 2, jm_fn_9, 'ClassOrInterfaceType:String,ClassOrInterfaceType:BasicPaymentType')
PaymentGatewayEntity.findPaymentTypeVectorByStore = (storeName) =>
  jm_fn_10 = ->
    paymentGatewayNameVector = BasicArrayListD.new()
    paymentGatewayNameVector = java_super(AbSqlBean, 'getColumnWhere', 3)(self, require('allbinary_java').to_string(PaymentGatewayData.NAME), StoreFrontData.getInstance().NAME, storeName)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'findPaymentTypeVectorByStore', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(PaymentGatewayEntity, 'findPaymentTypeVectorByStore', 1, jm_fn_11, 'ClassOrInterfaceType:String')
PaymentGatewayEntity.remove = (storeName, paymentType) =>
  jm_fn_12 = ->
    whereHashMap = StdUtil.getInstance()\createHashMap()
    whereHashMap\put(StoreFrontData.getInstance().NAME, storeName)
    whereHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.NAME), paymentType\getName())
    java_super(AbSqlBean, 'deleteWhere', 1)(self, whereHashMap)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'remove')
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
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
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'BasicPaymentType'))
  java_overload(PaymentGatewayEntity, 'remove', 2, jm_fn_13, 'ClassOrInterfaceType:String,ClassOrInterfaceType:BasicPaymentType')
PaymentGatewayEntity.createTableStatement = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)
  stringBuffer\append(self.tableName_pPaymentGatewayEntity)
  stringBuffer\append(self.sqlStrings.START)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.ID))
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
  stringBuffer\append(EntryData.getInstance().ENABLE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(StoreFrontData.getInstance().NAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.NAME))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(PaymentData.METHOD)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.MODE))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.TESTPROTOCOL))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.TESTSERVER))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.TESTPORT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.TESTPATH))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SERVERPROTOCOL))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SERVER))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SERVERPORT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SERVERPATH))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(UserData.USERNAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(UserData.PASSWORD)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.TIMEOUT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.PROXYPROTOCOL))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.PROXYSERVER))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.PROXYPORT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.PROXYPATH))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.PROXYUSERNAME))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.PROXYPASSWORD))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.PROXYTIMEOUT))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL1))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL2))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL3))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL4))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL5))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL6))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL7))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL8))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL9))
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(EntryData.getInstance().LASTMODIFIED)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(EntryData.getInstance().TIMECREATED)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(self.sqlStrings.PRIMARY_KEY)
  stringBuffer\append(require('allbinary_java').to_string(PaymentGatewayData.ID))
  stringBuffer\append(self.sqlStrings.END)
  return require('allbinary_java').to_string(stringBuffer)
java_overload(PaymentGatewayEntity, 'createTableStatement', 0, nil, '')
PaymentGatewayEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(PaymentGatewayEntity, 'createTable', 0, nil, '')
PaymentGatewayEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(PaymentGatewayEntity, 'dropTable', 0, nil, '')
return PaymentGatewayEntity

