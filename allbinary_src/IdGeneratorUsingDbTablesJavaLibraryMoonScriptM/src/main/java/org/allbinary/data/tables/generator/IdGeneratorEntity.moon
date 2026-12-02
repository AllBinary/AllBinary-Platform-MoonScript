-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2002 AllBinary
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
-- package org.allbinary.data.tables.generator
IdGeneratorEntity = {}
package.loaded['org.allbinary.data.tables.generator.IdGeneratorEntity'] = IdGeneratorEntity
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
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
IdGeneratorEntityInterface = require('org.allbinary.data.tables.generator.IdGeneratorEntityInterface')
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
IdGeneratorEntity.__index = IdGeneratorEntity
IdGeneratorEntity.className = 'IdGeneratorEntity'
IdGeneratorEntity.javaClassName = 'org.allbinary.data.tables.generator.IdGeneratorEntity'
setmetatable(IdGeneratorEntity, {__index: AbSqlBean})
IdGeneratorEntity.java_implements = ' IdGeneratorEntityInterface '
IdGeneratorEntity.java_interfaces = ->
  return {IdGeneratorEntityInterface}
IdGeneratorEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName = 'idgenerator'
  if self.tableData == nil
    self.tableData = nil
  self.NAME = 'NAME'
  self.VALUE = 'VALUE'
  return
IdGeneratorEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  IdGeneratorEntity._init_fields(self)
  self.tableData = tostring(StringMaker.new()\append(self.sqlStrings.CREATE_TABLE)\append(self.tableName)\append(self.sqlStrings.START)\append(self.NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(self.VALUE)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(self.NAME)\append(self.sqlStrings.END))
  java_super(AbSqlBean, 'setTableName', 1)(self, self.tableName)
  return self
IdGeneratorEntity.new = (...) ->
  self = setmetatable({}, IdGeneratorEntity)
  IdGeneratorEntity._jinit(self, ...)
  return self
IdGeneratorEntity.get = (name) =>
  keysAndValues = StdUtil.getInstance()\createHashMap()
  keysAndValues\put(self.NAME, name)
  hashMap = java_super(AbSqlBean, 'getRow', 1)(self, keysAndValues)
  if not rawequal((hashMap\get(self.NAME))\compareTo(name), 0)
    error(require('java.lang.Exception').new('results do not match'), 0)
  value = hashMap\get(self.VALUE)
  return math.tointeger(tonumber(value))
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(IdGeneratorEntity, 'get', 1, jm_fn_4)
IdGeneratorEntity.insert = (values) =>
  jm_fn_5 = ->
    java_super(AbSqlBean, 'insert', 1)(self, values)
    self.logUtil\putF(self.commonStrings.SUCCESS, self, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.FAILURE, self, self.INSERT, e)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(IdGeneratorEntity, 'insert', 1, jm_fn_6)
IdGeneratorEntity.delete = (value) =>
  jm_fn_7 = ->
    java_super(AbSqlBean, 'deleteWhere', 2)(self, self.NAME, value)
    self.logUtil\putF(self.commonStrings.SUCCESS, self, self.commonStrings.delete)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.delete, e)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(IdGeneratorEntity, 'delete', 1, jm_fn_8)
IdGeneratorEntity.update_j2 = (name, value) =>
  map = StdUtil.getInstance()\createHashMap()
  map\put(self.NAME, name)
  map\put(self.VALUE, value)
  self\update(map)
  return
IdGeneratorEntity.update_j1 = (hashMap) =>
  java_super(AbSqlBean, 'updateWhere', 3)(self, self.NAME, hashMap\get(self.NAME), hashMap)
  return
IdGeneratorEntity.update = (...) =>
  count = select('#', ...)
  if count == 2
    return self\update_j2(...)
  if count == 1
    return self\update_j1(...)
  parent = getmetatable(IdGeneratorEntity).__index
  if parent.update
    return parent.update(self, ...)
  error('No method update takes ' .. count .. ' arguments')
  return
IdGeneratorEntity.update__jdispatcher = IdGeneratorEntity.update
IdGeneratorEntity.createTable = =>
  returnStr = java_super(AbSqlBean, 'createTable', 1)(self, self.tableData)
  return returnStr
java_overload(IdGeneratorEntity, 'createTable', 0)
IdGeneratorEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(IdGeneratorEntity, 'dropTable', 0)
IdGeneratorEntity.deleteWhere = (key, value) =>
  java_super(AbSqlBean, 'deleteWhere', 2)(self, key, value)
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(IdGeneratorEntity, 'deleteWhere', 2, jm_fn_9)
return IdGeneratorEntity

