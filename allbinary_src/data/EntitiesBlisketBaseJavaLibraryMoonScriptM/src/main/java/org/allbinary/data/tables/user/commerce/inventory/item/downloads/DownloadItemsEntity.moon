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
-- package org.allbinary.data.tables.user.commerce.inventory.item.downloads
DownloadItemsEntity = {}
package.loaded['org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity'] = DownloadItemsEntity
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
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
InventoryDbInitInfo = java_lazy('org.allbinary.business.init.db.InventoryDbInitInfo')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
DownloadItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData')
DownloadableItem = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
DownloadItemsEntityInterface = require('org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityInterface')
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
DownloadItemsEntity.__index = DownloadItemsEntity
DownloadItemsEntity.className = 'DownloadItemsEntity'
DownloadItemsEntity.javaClassName = 'org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity'
setmetatable(DownloadItemsEntity, {__index: AbSqlBean})
DownloadItemsEntity.java_implements = ' DownloadItemsEntityInterface '
DownloadItemsEntity.java_interfaces = ->
  return {DownloadItemsEntityInterface}
DownloadItemsEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  self.tableName = 'downloaditems'
  return
DownloadItemsEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, InventoryDbInitInfo.new())
  DownloadItemsEntity._init_fields(self)
  self\setTableName(self.tableName)
  return self
DownloadItemsEntity.new = (...) ->
  self = setmetatable({}, DownloadItemsEntity)
  DownloadItemsEntity._jinit(self, ...)
  return self
DownloadItemsEntity.insert = (values) =>
  jm_fn_3 = ->
    java_super(AbSqlBean, 'insert', 1)(self, values)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.INSERT, e)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(DownloadItemsEntity, 'insert', 1, jm_fn_4)
DownloadItemsEntity.delete = (value) =>
  jm_fn_5 = ->
    java_super(AbSqlBean, 'deleteWhere', 2)(self, DownloadItemData.ID, value)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, self.commonStrings.delete)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.delete, e)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(DownloadItemsEntity, 'delete', 1, jm_fn_6)
DownloadItemsEntity.update = (updatedValues) =>
  java_super(AbSqlBean, 'updateWhere', 3)(self, DownloadItemData.ID, updatedValues\get(DownloadItemData.ID), updatedValues)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(DownloadItemsEntity, 'update', 1, jm_fn_7)
DownloadItemsEntity.getForItem_j1 = (id) =>
  returnVector = BasicArrayListD.new()
  keysAndValues = StdUtil.getInstance()\createHashMap()
  keysAndValues\put(self.basicItemData.ID, id)
  vector = java_super(AbSqlBean, 'getRows', 1)(self, keysAndValues)
  size = vector\size()
  for index = 0, size - 1
    hashMap = vector\get(index)
    returnVector\add(DownloadableItem.new(hashMap))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
    self.logUtil\putF(require('allbinary_java').to_string('Found: ') .. require('allbinary_java').to_string(size), self, 'getForItem')
  return returnVector
DownloadItemsEntity.getForItem_j2 = (id, downloadItemId) =>
  returnVector = BasicArrayListD.new()
  keysAndValues = StdUtil.getInstance()\createHashMap()
  keysAndValues\put(self.basicItemData.ID, id)
  keysAndValues\put(DownloadItemData.ID, downloadItemId)
  vector = java_super(AbSqlBean, 'getRows', 1)(self, keysAndValues)
  size = vector\size()
  for index = 0, size - 1
    hashMap = vector\get(index)
    returnVector\add(DownloadableItem.new(hashMap))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
    self.logUtil\putF(require('allbinary_java').to_string('Found: ') .. require('allbinary_java').to_string(size), self, 'getForItem')
  return returnVector
DownloadItemsEntity.getForItem = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getForItem_j1(...)
  if count == 2
    return self\getForItem_j2(...)
  parent = getmetatable(DownloadItemsEntity).__index
  if parent.getForItem
    return parent.getForItem(self, ...)
  error('No method getForItem takes ' .. count .. ' arguments')
  return
DownloadItemsEntity.getForItem__jdispatcher = DownloadItemsEntity.getForItem
DownloadItemsEntity.createTableStatement = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)\append(self.tableName)\append(self.sqlStrings.START)\append(DownloadItemData.ID)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.basicItemData.ID)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(EntryData.getInstance().ENABLE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(DownloadItemData.SPECIAL_NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(DownloadItemData.VERSION)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(DownloadItemData.CHANGES)\append(self.sqlTypeStrings.BLOB_NOT_NULL)\append(DownloadItemData.SYSTEM)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(DownloadItemData.PLATFORM)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(DownloadItemData.LICENSE_FILE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(DownloadItemData.FILE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(DownloadItemData.SIZE)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(DownloadItemData.VALID_TIME)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(DownloadItemData.RETRIES)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(EntryData.getInstance().TIMECREATED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(EntryData.getInstance().LASTMODIFIED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(DownloadItemData.ID)\append(self.sqlStrings.END)
  return tostring(stringBuffer)
java_overload(DownloadItemsEntity, 'createTableStatement', 0)
DownloadItemsEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(DownloadItemsEntity, 'createTable', 0)
DownloadItemsEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(DownloadItemsEntity, 'dropTable', 0)
return DownloadItemsEntity

