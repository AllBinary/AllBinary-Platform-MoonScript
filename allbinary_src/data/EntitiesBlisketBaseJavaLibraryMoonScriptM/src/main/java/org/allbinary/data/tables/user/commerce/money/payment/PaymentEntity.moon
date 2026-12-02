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
-- package org.allbinary.data.tables.user.commerce.money.payment
PaymentEntity = {}
package.loaded['org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity'] = PaymentEntity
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
Random = java_lazy('java.util.Random')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
UserData = java_lazy('org.allbinary.business.user.UserData')
Payment = java_lazy('org.allbinary.business.user.commerce.money.payment.Payment')
PaymentData = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentData')
PaymentInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentInterface')
PaymentIdGenerator = java_lazy('org.allbinary.data.generator.PaymentIdGenerator')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
SuperCrypt = java_lazy('org.allbinary.logic.control.crypt.SuperCrypt')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
PaymentEntityInterface = require('org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityInterface')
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
PaymentEntity.__index = PaymentEntity
PaymentEntity.className = 'PaymentEntity'
PaymentEntity.javaClassName = 'org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity'
setmetatable(PaymentEntity, {__index: AbSqlBean})
PaymentEntity.java_implements = ' PaymentEntityInterface '
PaymentEntity.java_interfaces = ->
  return {PaymentEntityInterface}
PaymentEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName = 'payment'
  return
PaymentEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  PaymentEntity._init_fields(self)
  self\setTableName(self.tableName)
  return self
PaymentEntity.new = (...) ->
  self = setmetatable({}, PaymentEntity)
  PaymentEntity._jinit(self, ...)
  return self
PaymentEntity.getLastId = (userName) =>
  return java_super(AbSqlBean, 'getLargestIntegerInColumnWhere', 3)(self, PaymentData.ID, UserData.USERNAME, userName)
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(PaymentEntity, 'getLastId', 1, jm_fn_3)
PaymentEntity.setDefault = (userName, index) =>
  jm_fn_4 = ->
    updateKeyAndValue = StdUtil.getInstance()\createHashMap()
    whereKeyAndValue = StdUtil.getInstance()\createHashMap()
    whereKeyAndValue\put(UserData.USERNAME, userName)
    paymentInterface = self\getDefault(userName)
    if not rawequal(paymentInterface, nil)
      updateKeyAndValue\put(EntryData.getInstance().DEFAULT, StringUtil.getInstance().EMPTY_STRING)
      whereKeyAndValue\put(PaymentData.ID, paymentInterface\getId())
      java_super(AbSqlBean, 'updateWhere', 2)(self, whereKeyAndValue, updateKeyAndValue)
    updateKeyAndValue\put(EntryData.getInstance().DEFAULT, EntryData.getInstance().DEFAULT)
    whereKeyAndValue\put(PaymentData.ID, tostring(index))
    java_super(AbSqlBean, 'updateWhere', 2)(self, whereKeyAndValue, updateKeyAndValue)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'setDefault')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'setDefault', e)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or math.type(java_a2) == 'integer')
  java_overload(PaymentEntity, 'setDefault', 2, jm_fn_5)
PaymentEntity.get = (userName) =>
  jm_fn_6 = ->
    paymentVector = BasicArrayListD.new()
    keyAndValue = StdUtil.getInstance()\createHashMap()
    keyAndValue\put(UserData.USERNAME, userName)
    paymentList = java_super(AbSqlBean, 'getRows', 1)(self, keyAndValue)
    size = paymentList\size()
    for index = 0, size - 1
      paymentHashMap = paymentList\get(index)
      payment = Payment.new(paymentHashMap)
      if not rawequal(payment, nil)
        paymentVector\add(payment)
    do
      return '__jreturn', paymentVector
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(PaymentEntity, 'get', 1, jm_fn_7)
PaymentEntity.getDefault = (userName) =>
  jm_fn_8 = ->
    paymentHashMap = StdUtil.getInstance()\createHashMap()
    updateKeyAndValue = StdUtil.getInstance()\createHashMap()
    updateKeyAndValue\put(EntryData.getInstance().DEFAULT, EntryData.getInstance().DEFAULT)
    updateKeyAndValue\put(UserData.USERNAME, userName)
    paymentHashMap = java_super(AbSqlBean, 'getRow', 1)(self, updateKeyAndValue)
    if not rawequal(paymentHashMap, nil)
      payment = Payment.new(paymentHashMap)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(self.commonStrings.SUCCESS, self, 'getDefault')
      do
        return '__jreturn', payment
    else
      do
        return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'getDefault', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(PaymentEntity, 'getDefault', 1, jm_fn_9)
PaymentEntity.remove = (userName, index) =>
  jm_fn_10 = ->
    whereHashMap = StdUtil.getInstance()\createHashMap()
    whereHashMap\put(UserData.USERNAME, userName)
    whereHashMap\put(PaymentData.ID, tostring(index))
    java_super(AbSqlBean, 'deleteWhere', 1)(self, whereHashMap)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'remove')
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'remove', e)
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or math.type(java_a2) == 'integer')
  java_overload(PaymentEntity, 'remove', 2, jm_fn_11)
PaymentEntity.add = (userName, paymentInterface) =>
  jm_fn_12 = ->
    vector = BasicArrayListD.new()
    vector\add(PaymentIdGenerator.new()\getNext())
    vector\add(userName)
    vector\add(StringUtil.getInstance().EMPTY_STRING)
    vector\add(paymentInterface\getName())
    vector\add(paymentInterface\getType())
    vector\add(paymentInterface\getExpiration())
    random = Random.new()\nextInt(SuperCrypt.KEYMAX)
    vector\add(SuperCrypt.new(random)\encrypt(paymentInterface\getNumber()))
    vector\add(tostring(random))
    calendar = Calendar.getInstance()
    time = tostring(tostring(calendar\getTimeInMillis()))
    vector\add(time)
    java_super(AbSqlBean, 'insert', 1)(self, vector)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'add')
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'add', e)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'PaymentInterface'))
  java_overload(PaymentEntity, 'add', 2, jm_fn_13)
PaymentEntity.createTableStatement = =>
  entryData = EntryData.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)\append(self.tableName)\append(self.sqlStrings.START)\append(PaymentData.ID)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)\append(UserData.USERNAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(entryData.DEFAULT)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(PaymentData.NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(PaymentData.TYPE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(PaymentData.EXPIRATION)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(PaymentData.NUMBER)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(entryData.ENCRYPTION)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(entryData.TIMECREATED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(PaymentData.ID)\append(self.sqlStrings.END)
  return tostring(stringBuffer)
java_overload(PaymentEntity, 'createTableStatement', 0)
PaymentEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(PaymentEntity, 'createTable', 0)
PaymentEntity.drop = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(PaymentEntity, 'drop', 0)
PaymentEntity.insert = (values) =>
  java_super(AbSqlBean, 'insert', 1)(self, values)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(PaymentEntity, 'insert', 1, jm_fn_14)
PaymentEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(PaymentEntity, 'dropTable', 0)
return PaymentEntity

