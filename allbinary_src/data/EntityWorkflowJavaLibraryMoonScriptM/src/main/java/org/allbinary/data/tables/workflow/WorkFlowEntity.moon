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
-- package org.allbinary.data.tables.workflow
WorkFlowEntity = {}
package.loaded['org.allbinary.data.tables.workflow.WorkFlowEntity'] = WorkFlowEntity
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
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
DbWorkFlowFactory = java_lazy('org.allbinary.logic.control.workflow.DbWorkFlowFactory')
WorkFlowData = java_lazy('org.allbinary.logic.control.workflow.WorkFlowData')
WorkFlowInterface = java_lazy('org.allbinary.logic.control.workflow.WorkFlowInterface')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
WorkFlowEntityInterface = require('org.allbinary.data.tables.workflow.WorkFlowEntityInterface')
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
WorkFlowEntity.__index = WorkFlowEntity
WorkFlowEntity.className = 'WorkFlowEntity'
WorkFlowEntity.javaClassName = 'org.allbinary.data.tables.workflow.WorkFlowEntity'
setmetatable(WorkFlowEntity, {__index: AbSqlBean})
WorkFlowEntity.java_implements = ' WorkFlowEntityInterface '
WorkFlowEntity.java_interfaces = ->
  return {WorkFlowEntityInterface}
WorkFlowEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  self.tableName = 'workflows'
  self.METHOD_GET = 'get()'
  self.METHOD_UPDATE = 'update'
  return
WorkFlowEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  WorkFlowEntity._init_fields(self)
  self\setTableName(self.tableName)
  return self
WorkFlowEntity.new = (...) ->
  self = setmetatable({}, WorkFlowEntity)
  WorkFlowEntity._jinit(self, ...)
  return self
WorkFlowEntity.insert = (values) =>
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
  java_overload(WorkFlowEntity, 'insert', 1, jm_fn_4)
WorkFlowEntity.delete = (name, storeName) =>
  jm_fn_5 = ->
    keysAndValues = StdUtil.getInstance()\createHashMap()
    keysAndValues\put(WorkFlowData.getInstance().NAME, name)
    keysAndValues\put(StoreFrontData.getInstance().NAME, storeName)
    java_super(AbSqlBean, 'deleteWhere', 1)(self, keysAndValues)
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
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(WorkFlowEntity, 'delete', 2, jm_fn_6)
WorkFlowEntity.get_j2 = (name, storeName) =>
  jm_fn_7 = ->
    keysAndValues = StdUtil.getInstance()\createHashMap()
    keysAndValues\put(WorkFlowData.getInstance().NAME, name)
    keysAndValues\put(StoreFrontData.getInstance().NAME, storeName)
    hashMap = java_super(AbSqlBean, 'getRow', 1)(self, keysAndValues)
    do
      return '__jreturn', DbWorkFlowFactory.getInstance()\getInstance(self.abeClientInformation, hashMap)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.METHOD_GET, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WorkFlowEntity.get_j1 = (storeName) =>
  jm_fn_8 = ->
    workFlowsVector = BasicArrayListD.new()
    keysAndValues = StdUtil.getInstance()\createHashMap()
    keysAndValues\put(StoreFrontData.getInstance().NAME, storeName)
    hashMapVector = java_super(AbSqlBean, 'getRows', 1)(self, keysAndValues)
    size = hashMapVector\size()
    for i = 0, size - 1
      workFlowHashMap = hashMapVector\get(i)
      if not rawequal(workFlowHashMap, nil)
        workFlowsVector\add(DbWorkFlowFactory.getInstance()\getInstance(self.abeClientInformation, workFlowHashMap))
    do
      return '__jreturn', workFlowsVector
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.METHOD_GET, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WorkFlowEntity.get = (...) =>
  count = select('#', ...)
  if count == 2
    return self\get_j2(...)
  if count == 1
    return self\get_j1(...)
  parent = getmetatable(WorkFlowEntity).__index
  if parent.get
    return parent.get(self, ...)
  error('No method get takes ' .. count .. ' arguments')
  return
WorkFlowEntity.get__jdispatcher = WorkFlowEntity.get
WorkFlowEntity.update = (updatedValues) =>
  jm_fn_9 = ->
    wherekeysAndValues = StdUtil.getInstance()\createHashMap()
    wherekeysAndValues\put(WorkFlowData.getInstance().NAME, updatedValues\get(WorkFlowData.getInstance().NAME))
    wherekeysAndValues\put(StoreFrontData.getInstance().NAME, updatedValues\get(StoreFrontData.getInstance().NAME))
    java_super(AbSqlBean, 'updateWhere', 2)(self, wherekeysAndValues, updatedValues)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.METHOD_UPDATE, e)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(WorkFlowEntity, 'update', 1, jm_fn_10)
WorkFlowEntity.createTableStatement = =>
  workFlowData = WorkFlowData.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)\append(self.tableName)\append(self.sqlStrings.START)\append(workFlowData.NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(StoreFrontData.getInstance().NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(DynamicObjectData.NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(workFlowData.DATA)\append(self.sqlTypeStrings.BLOB_NOT_NULL)\append(EntryData.getInstance().TIMECREATED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(EntryData.getInstance().LASTMODIFIED)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(workFlowData.NAME)\append(self.sqlStrings.END)
  return tostring(stringBuffer)
java_overload(WorkFlowEntity, 'createTableStatement', 0)
WorkFlowEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(WorkFlowEntity, 'createTable', 0)
WorkFlowEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(WorkFlowEntity, 'dropTable', 0)
return WorkFlowEntity

