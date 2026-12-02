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
-- package org.allbinary.data.tables.staticpages
StaticPagesEntity = {}
package.loaded['org.allbinary.data.tables.staticpages.StaticPagesEntity'] = StaticPagesEntity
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
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StaticPagesDbInitInfo = java_lazy('org.allbinary.business.init.db.StaticPagesDbInitInfo')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
SearchData = java_lazy('org.allbinary.logic.control.search.SearchData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
StaticPagesEntityInterface = require('org.allbinary.data.tables.staticpages.StaticPagesEntityInterface')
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
StaticPagesEntity.__index = StaticPagesEntity
StaticPagesEntity.className = 'StaticPagesEntity'
StaticPagesEntity.javaClassName = 'org.allbinary.data.tables.staticpages.StaticPagesEntity'
setmetatable(StaticPagesEntity, {__index: AbSqlBean})
StaticPagesEntity.java_implements = ' StaticPagesEntityInterface '
StaticPagesEntity.java_interfaces = ->
  return {StaticPagesEntityInterface}
StaticPagesEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  self.TABLENAME = 'staticpages'
  return
StaticPagesEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, StaticPagesDbInitInfo.new())
  StaticPagesEntity._init_fields(self)
  self\setTableName(self.TABLENAME)
  return self
StaticPagesEntity.new = (...) ->
  self = setmetatable({}, StaticPagesEntity)
  StaticPagesEntity._jinit(self, ...)
  return self
StaticPagesEntity.insert = (values) =>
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
  java_overload(StaticPagesEntity, 'insert', 1, jm_fn_4)
StaticPagesEntity.getFile = (store, keywords) =>
  whereHashMap = StdUtil.getInstance()\createHashMap()
  whereHashMap\put(StoreFrontData.getInstance().NAME, store)
  whereHashMap\put(self.basicItemData.KEYWORDS, keywords)
  file = java_super(AbSqlBean, 'getField', 2)(self, whereHashMap, SearchData.PAGE)
  return file
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(StaticPagesEntity, 'getFile', 2, jm_fn_5)
StaticPagesEntity.delete = (keywords) =>
  java_super(AbSqlBean, 'deleteWhere', 2)(self, self.basicItemData.KEYWORDS, keywords)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(StaticPagesEntity, 'delete', 1, jm_fn_6)
StaticPagesEntity.dropTable = =>
  returnStr = java_super(AbSqlBean, 'dropTable', 0)(self)
  return returnStr
java_overload(StaticPagesEntity, 'dropTable', 0)
StaticPagesEntity.update = (updatedValues) =>
  java_super(AbSqlBean, 'updateWhere', 3)(self, self.basicItemData.KEYWORDS, updatedValues\get(self.basicItemData.KEYWORDS), updatedValues)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(StaticPagesEntity, 'update', 1, jm_fn_7)
StaticPagesEntity.createTableStatement = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)\append(self.TABLENAME)\append(self.sqlStrings.START)\append(StoreFrontData.getInstance().NAME)\append(self.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL)\append(self.basicItemData.KEYWORDS)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(SearchData.PAGE)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(StoreFrontData.getInstance().NAME)\append(CommonSeps.getInstance().COMMA_SEP)\append(self.basicItemData.KEYWORDS)\append(self.sqlStrings.END)
  return tostring(stringBuffer)
java_overload(StaticPagesEntity, 'createTableStatement', 0)
StaticPagesEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(StaticPagesEntity, 'createTable', 0)
return StaticPagesEntity

