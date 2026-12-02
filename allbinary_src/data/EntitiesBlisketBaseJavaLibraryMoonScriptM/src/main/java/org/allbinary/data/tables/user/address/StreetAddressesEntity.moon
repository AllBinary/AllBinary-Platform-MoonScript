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
-- package org.allbinary.data.tables.user.address
StreetAddressesEntity = {}
package.loaded['org.allbinary.data.tables.user.address.StreetAddressesEntity'] = StreetAddressesEntity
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
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
UserData = java_lazy('org.allbinary.business.user.UserData')
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
StreetAddressData = java_lazy('org.allbinary.business.user.address.StreetAddressData')
TableDataFactory = java_lazy('org.allbinary.data.tables.TableDataFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
StreetAddressesEntityInterface = require('org.allbinary.data.tables.user.address.StreetAddressesEntityInterface')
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
StreetAddressesEntity.__index = StreetAddressesEntity
StreetAddressesEntity.className = 'StreetAddressesEntity'
StreetAddressesEntity.javaClassName = 'org.allbinary.data.tables.user.address.StreetAddressesEntity'
setmetatable(StreetAddressesEntity, {__index: AbSqlBean})
StreetAddressesEntity.java_implements = ' StreetAddressesEntityInterface '
StreetAddressesEntity.java_interfaces = ->
  return {StreetAddressesEntityInterface}
StreetAddressesEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.userName == nil
    self.userName = nil
  return
StreetAddressesEntity._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return StreetAddressesEntity._new0(self, ...)
  elseif count == 1
    return StreetAddressesEntity._new1(self, ...)
  error('No constructor of StreetAddressesEntity takes ' .. count .. ' arguments')
  return
StreetAddressesEntity.new = (...) ->
  self = setmetatable({}, StreetAddressesEntity)
  StreetAddressesEntity._jinit(self, ...)
  return self
StreetAddressesEntity._new0 = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  StreetAddressesEntity._init_fields(self)
  return self
StreetAddressesEntity._new1 = (self, userName) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  StreetAddressesEntity._init_fields(self)
  self.userName = userName
  return self
StreetAddressesEntity.remove = (index) =>
  jm_fn_3 = ->
    whereHashMap = StdUtil.getInstance()\createHashMap()
    whereHashMap\put(UserData.USERNAME, self.userName)
    whereHashMap\put(StreetAddressData.ID, tostring(index))
    java_super(AbSqlBean, 'deleteWhere', 1)(self, whereHashMap)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'remove')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'remove', e)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(StreetAddressesEntity, 'remove', 1, jm_fn_4)
StreetAddressesEntity.add_j1 = (address) =>
  self\add(address, TableDataFactory.getInstance().INTEGER_MAX_VALUE_STRING)
  return
StreetAddressesEntity.add_j2 = (address, index) =>
  jm_fn_5 = ->
    values = BasicArrayListD.new()
    values\add(index)
    values\add(self.userName)
    values\add(StringUtil.getInstance().EMPTY_STRING)
    values\add(address\getName())
    values\add(address\getStreet())
    values\add(address\getCity())
    values\add(address\getState())
    values\add(address\getCode())
    values\add(address\getCountry())
    calendar = Calendar.getInstance()
    time = tostring(tostring(calendar\getTimeInMillis()))
    values\add(time)
    java_super(AbSqlBean, 'insert', 1)(self, values)
    self\setDefault(self\getLastId())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'add')
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'add', e)
  return
StreetAddressesEntity.add = (...) =>
  count = select('#', ...)
  if count == 1
    return self\add_j1(...)
  if count == 2
    return self\add_j2(...)
  parent = getmetatable(StreetAddressesEntity).__index
  if parent.add
    return parent.add(self, ...)
  error('No method add takes ' .. count .. ' arguments')
  return
StreetAddressesEntity.add__jdispatcher = StreetAddressesEntity.add
StreetAddressesEntity.update = (address) =>
  jm_fn_6 = ->
    addressHashMap = address\toHashMap()
    whereKeyValuePairs = StdUtil.getInstance()\createHashMap()
    whereKeyValuePairs\put(StreetAddressData.ID, address\getId())
    whereKeyValuePairs\put(UserData.USERNAME, self.userName)
    java_super(AbSqlBean, 'updateWhere', 2)(self, whereKeyValuePairs, addressHashMap)
    self\setDefault(address\getId())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'update')
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'add', e)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StreetAddress'))
  java_overload(StreetAddressesEntity, 'update', 1, jm_fn_7)
StreetAddressesEntity.getLastId = =>
  return java_super(AbSqlBean, 'getLargestIntegerInColumnWhere', 3)(self, StreetAddressData.ID, UserData.USERNAME, self.userName)
java_overload(StreetAddressesEntity, 'getLastId', 0)
StreetAddressesEntity.get_j0 = =>
  jm_fn_8 = ->
    streetAddressVector = BasicArrayListD.new()
    keyAndValue = StdUtil.getInstance()\createHashMap()
    keyAndValue\put(UserData.USERNAME, self.userName)
    addressList = java_super(AbSqlBean, 'getRows', 1)(self, keyAndValue)
    size = addressList\size()
    for index = 0, size - 1
      addressHashMap = addressList\get(index)
      streetAddress = StreetAddress.new(addressHashMap)
      if not rawequal(streetAddress, nil)
        streetAddressVector\add(streetAddress)
    do
      return '__jreturn', streetAddressVector
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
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
StreetAddressesEntity.get_j1 = (index) =>
  jm_fn_9 = ->
    keyAndValue = StdUtil.getInstance()\createHashMap()
    keyAndValue\put(UserData.USERNAME, self.userName)
    keyAndValue\put(StreetAddressData.ID, tostring(index))
    addressHashMap = java_super(AbSqlBean, 'getRow', 1)(self, keyAndValue)
    if not rawequal(addressHashMap, nil)
      do
        return '__jreturn', StreetAddress.new(addressHashMap)
    else
      do
        return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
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
StreetAddressesEntity.get = (...) =>
  count = select('#', ...)
  if count == 0
    return self\get_j0(...)
  if count == 1
    return self\get_j1(...)
  parent = getmetatable(StreetAddressesEntity).__index
  if parent.get
    return parent.get(self, ...)
  error('No method get takes ' .. count .. ' arguments')
  return
StreetAddressesEntity.get__jdispatcher = StreetAddressesEntity.get
StreetAddressesEntity.getDefault = =>
  jm_fn_10 = ->
    addressHashMap = StdUtil.getInstance()\createHashMap()
    updateKeyAndValue = StdUtil.getInstance()\createHashMap()
    updateKeyAndValue\put(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT)
    updateKeyAndValue\put(UserData.USERNAME, self.userName)
    addressHashMap = java_super(AbSqlBean, 'getRow', 1)(self, updateKeyAndValue)
    if not rawequal(addressHashMap, nil)
      streetAddress = StreetAddress.new(addressHashMap)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(self.commonStrings.SUCCESS, self, 'getDefault')
      do
        return '__jreturn', streetAddress
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF('No Default Address Found', self, 'getDefault')
      do
        return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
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
java_overload(StreetAddressesEntity, 'getDefault', 0)
StreetAddressesEntity.setDefault = (value) =>
  jm_fn_11 = ->
    updateKeyAndValue = StdUtil.getInstance()\createHashMap()
    whereKeyAndValue = StdUtil.getInstance()\createHashMap()
    whereKeyAndValue\put(UserData.USERNAME, self.userName)
    streetAddress = self\getDefault()
    if not rawequal(streetAddress, nil)
      updateKeyAndValue\put(StreetAddressData.DEFAULT, StringUtil.getInstance().EMPTY_STRING)
      whereKeyAndValue\put(StreetAddressData.ID, streetAddress\getId())
      java_super(AbSqlBean, 'updateWhere', 2)(self, whereKeyAndValue, updateKeyAndValue)
    whereKeyAndValue\put(StreetAddressData.ID, value)
    updateKeyAndValue\put(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT)
    java_super(AbSqlBean, 'updateWhere', 2)(self, whereKeyAndValue, updateKeyAndValue)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'setDefault')
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'setShippingAddress', e)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(StreetAddressesEntity, 'setDefault', 1, jm_fn_12)
StreetAddressesEntity.getUserName = =>
  return self.userName
java_overload(StreetAddressesEntity, 'getUserName', 0)
StreetAddressesEntity.createTableStatement = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)\append(self\getTableName())\append(self.sqlStrings.START)\append(StreetAddressData.ID)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)\append(UserData.USERNAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(StreetAddressData.DEFAULT)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(StreetAddressData.NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(StreetAddressData.STREET)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(StreetAddressData.CITY)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(StreetAddressData.STATE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(StreetAddressData.CODE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(StreetAddressData.COUNTRY)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN)\append(EntryData.getInstance().TIMECREATED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(StreetAddressData.ID)\append(self.sqlStrings.END)
  return tostring(stringBuffer)
java_overload(StreetAddressesEntity, 'createTableStatement', 0)
StreetAddressesEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(StreetAddressesEntity, 'createTable', 0)
StreetAddressesEntity.drop = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(StreetAddressesEntity, 'drop', 0)
StreetAddressesEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(StreetAddressesEntity, 'dropTable', 0)
return StreetAddressesEntity

