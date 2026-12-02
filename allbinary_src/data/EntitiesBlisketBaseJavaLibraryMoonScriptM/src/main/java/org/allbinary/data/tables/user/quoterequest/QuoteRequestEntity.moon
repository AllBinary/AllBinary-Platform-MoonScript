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
-- package org.allbinary.data.tables.user.quoterequest
QuoteRequestEntity = {}
package.loaded['org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity'] = QuoteRequestEntity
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
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
QuoteRequestData = java_lazy('org.allbinary.business.quoterequest.QuoteRequestData')
UserData = java_lazy('org.allbinary.business.user.UserData')
QuoteRequest = java_lazy('org.allbinary.business.user.quoterequest.QuoteRequest')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
QuoteRequestEntityInterface = require('org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityInterface')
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
QuoteRequestEntity.__index = QuoteRequestEntity
QuoteRequestEntity.className = 'QuoteRequestEntity'
QuoteRequestEntity.javaClassName = 'org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity'
setmetatable(QuoteRequestEntity, {__index: AbSqlBean})
QuoteRequestEntity.java_implements = ' QuoteRequestEntityInterface '
QuoteRequestEntity.java_interfaces = ->
  return {QuoteRequestEntityInterface}
QuoteRequestEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName = 'quoterequest'
  return
QuoteRequestEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  QuoteRequestEntity._init_fields(self)
  self\setTableName(self.tableName)
  return self
QuoteRequestEntity.new = (...) ->
  self = setmetatable({}, QuoteRequestEntity)
  QuoteRequestEntity._jinit(self, ...)
  return self
QuoteRequestEntity.insert = (values) =>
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
  java_overload(QuoteRequestEntity, 'insert', 1, jm_fn_4)
QuoteRequestEntity.get = (userName, id) =>
  row = StdUtil.getInstance()\createHashMap()
  row\put(UserData.USERNAME, userName)
  row\put(QuoteRequestData.getInstance().ID, tostring(id))
  quoteRequestHashMap = java_super(AbSqlBean, 'getRow', 1)(self, row)
  if not rawequal(quoteRequestHashMap, nil)
    return QuoteRequest.new(quoteRequestHashMap)
  else
    return nil
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number'
  java_overload(QuoteRequestEntity, 'get', 2, jm_fn_5)
QuoteRequestEntity.getIds = (userName) =>
  return java_super(AbSqlBean, 'getColumnWhere', 3)(self, QuoteRequestData.getInstance().ID, UserData.USERNAME, userName)
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(QuoteRequestEntity, 'getIds', 1, jm_fn_6)
QuoteRequestEntity.deleteWhere = (key, value) =>
  jm_fn_7 = ->
    java_super(AbSqlBean, 'deleteWhere', 2)(self, key, value)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, 'deleteWhere')
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'deleteWhere', e)
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(QuoteRequestEntity, 'deleteWhere', 2, jm_fn_8)
QuoteRequestEntity.createTableStatement = =>
  quoteRequestData = QuoteRequestData.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)\append(self.tableName)\append(self.sqlStrings.START)
  stringBuffer\append(quoteRequestData.ID)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(UserData.USERNAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(quoteRequestData.PROJECT_INFO)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(quoteRequestData.CUSTOMER_COMMENTS)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(quoteRequestData.BUDGET)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(quoteRequestData.TIMEFRAME)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(quoteRequestData.COMMENTS)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(EntryData.getInstance().TIMECREATED)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(EntryData.getInstance().LASTMODIFIED)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(self.sqlStrings.PRIMARY_KEY)
  stringBuffer\append(quoteRequestData.ID)
  stringBuffer\append(self.sqlStrings.END)
  return tostring(stringBuffer)
java_overload(QuoteRequestEntity, 'createTableStatement', 0)
QuoteRequestEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(QuoteRequestEntity, 'createTable', 0)
QuoteRequestEntity.dropTable = =>
  result = tostring(java_super(AbSqlBean, 'dropTable', 0)(self))
  return result
java_overload(QuoteRequestEntity, 'dropTable', 0)
QuoteRequestEntity.update = (userName, updatedValues) =>
  java_super(AbSqlBean, 'updateWhere', 3)(self, UserData.USERNAME, userName, updatedValues)
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'HashMap'))
  java_overload(QuoteRequestEntity, 'update', 2, jm_fn_9)
return QuoteRequestEntity

