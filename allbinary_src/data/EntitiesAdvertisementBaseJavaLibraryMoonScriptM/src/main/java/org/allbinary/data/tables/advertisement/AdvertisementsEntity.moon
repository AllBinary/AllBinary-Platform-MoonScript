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
-- package org.allbinary.data.tables.advertisement
AdvertisementsEntity = {}
package.loaded['org.allbinary.data.tables.advertisement.AdvertisementsEntity'] = AdvertisementsEntity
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DynamicObjectData = java_lazy('org.allbinary.business.DynamicObjectData')
AdvertisementData = java_lazy('org.allbinary.business.advertisement.AdvertisementData')
AdvertisementInterface = java_lazy('org.allbinary.business.advertisement.AdvertisementInterface')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AdvertisementsEntityInterface = require('org.allbinary.data.tables.advertisement.AdvertisementsEntityInterface')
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
AdvertisementsEntity.__index = AdvertisementsEntity
AdvertisementsEntity.className = 'AdvertisementsEntity'
AdvertisementsEntity.javaClassName = 'org.allbinary.data.tables.advertisement.AdvertisementsEntity'
setmetatable(AdvertisementsEntity, {__index: AbSqlBean})
AdvertisementsEntity.java_implements = ' AdvertisementsEntityInterface '
AdvertisementsEntity.java_interfaces = ->
  return {AdvertisementsEntityInterface}
AdvertisementsEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName = 'advertisements'
  self._INDEX = '_index'
  return
AdvertisementsEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  AdvertisementsEntity._init_fields(self)
  self\setTableName(self.tableName)
  return self
AdvertisementsEntity.new = (...) ->
  self = setmetatable({}, AdvertisementsEntity)
  AdvertisementsEntity._jinit(self, ...)
  return self
AdvertisementsEntity.delete = (value) =>
  jm_fn_3 = ->
    java_super(AbSqlBean, 'deleteWhere', 2)(self, EntryData.getInstance().ID, value)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, self.commonStrings.delete)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.delete, e)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AdvertisementsEntity, 'delete', 1, jm_fn_4)
AdvertisementsEntity.get_j1 = (storeName) =>
  keysAndValues = StdUtil.getInstance()\createHashMap()
  keysAndValues\put(StoreFrontData.getInstance().NAME, storeName)
  hashMapVector = java_super(AbSqlBean, 'getRows', 1)(self, keysAndValues)
  vector = BasicArrayListD.new()
  size = hashMapVector\size()
  for index = 0, size - 1
    hashMap = hashMapVector\get(index)
  return vector
AdvertisementsEntity.get_j2 = (storeName, advertismentName) =>
  keysAndValues = StdUtil.getInstance()\createHashMap()
  keysAndValues\put(StoreFrontData.getInstance().NAME, storeName)
  keysAndValues\put(AdvertisementData.getInstance().NAME, advertismentName)
  hashMap = java_super(AbSqlBean, 'getRow', 1)(self, keysAndValues)
  return nil
AdvertisementsEntity.get = (...) =>
  count = select('#', ...)
  if count == 1
    return self\get_j1(...)
  if count == 2
    return self\get_j2(...)
  parent = getmetatable(AdvertisementsEntity).__index
  if parent.get
    return parent.get(self, ...)
  error('No method get takes ' .. count .. ' arguments')
  return
AdvertisementsEntity.get__jdispatcher = AdvertisementsEntity.get
AdvertisementsEntity.createTableStatement = =>
  advertisementData = AdvertisementData.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)
  stringBuffer\append(self\getTableName())\append(self.sqlStrings.START)\append(advertisementData.NAME)\append(self._INDEX)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(advertisementData.NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(StoreFrontData.getInstance().NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(advertisementData.DESCRIPTION)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(DynamicObjectData.NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(EntryData.getInstance().TIMECREATED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(EntryData.getInstance().LASTMODIFIED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(advertisementData.NAME)\append(self.sqlStrings.END)
  return tostring(stringBuffer)
java_overload(AdvertisementsEntity, 'createTableStatement', 0)
AdvertisementsEntity.createTable = =>
  returnStr = java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
  return returnStr
java_overload(AdvertisementsEntity, 'createTable', 0)
AdvertisementsEntity.update = (updatedValues) =>
  java_super(AbSqlBean, 'updateWhere', 3)(self, EntryData.getInstance().ID, updatedValues\get(EntryData.getInstance().ID), updatedValues)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(AdvertisementsEntity, 'update', 1, jm_fn_5)
AdvertisementsEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(AdvertisementsEntity, 'dropTable', 0)
AdvertisementsEntity.insert = (values) =>
  java_super(AbSqlBean, 'insert', 1)(self, values)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(AdvertisementsEntity, 'insert', 1, jm_fn_6)
return AdvertisementsEntity

