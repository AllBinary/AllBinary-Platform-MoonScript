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
IdGeneratorEntity.__index = IdGeneratorEntity
IdGeneratorEntity.className = 'IdGeneratorEntity'
IdGeneratorEntity.javaClassName = 'org.allbinary.data.tables.generator.IdGeneratorEntity'
setmetatable(IdGeneratorEntity, {__index: AbSqlBean})
IdGeneratorEntity.java_implements = ' IdGeneratorEntityInterface '
IdGeneratorEntity.java_interfaces = ->
  return {IdGeneratorEntityInterface}
IdGeneratorEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName_pIdGeneratorEntity = 'idgenerator'
  if self.tableData_pIdGeneratorEntity == nil
    self.tableData_pIdGeneratorEntity = nil
  self.NAME = 'NAME'
  self.VALUE = 'VALUE'
  return
IdGeneratorEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  IdGeneratorEntity._init_fields(self)
  self.tableData_pIdGeneratorEntity = require('allbinary_java').to_string(StringMaker.new()\append(self.sqlStrings.CREATE_TABLE)\append(self.tableName_pIdGeneratorEntity)\append(self.sqlStrings.START)\append(self.NAME)\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)\append(self.VALUE)\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)\append(self.sqlStrings.PRIMARY_KEY)\append(self.NAME)\append(self.sqlStrings.END))
  java_super(AbSqlBean, 'setTableName', 1)(self, self.tableName_pIdGeneratorEntity)
  return self
IdGeneratorEntity.new = (...) ->
  self = setmetatable({}, IdGeneratorEntity)
  IdGeneratorEntity._jinit(self, ...)
  return self
IdGeneratorEntity.get = (name) =>
  keysAndValues = StdUtil.getInstance()\createHashMap()
  keysAndValues\put(self.NAME, name)
  hashMap = java_super(AbSqlBean, 'getRow', 1)(self, keysAndValues)
  if not rawequal((((hashMap\get(self.NAME)) < name and (-1)) or ((hashMap\get(self.NAME)) > name and 1) or 0), 0)
    error(require('java.lang.Exception').new('results do not match'), 0)
  value = hashMap\get(self.VALUE)
  return require('java.lang.Long').parseLong(value)
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(IdGeneratorEntity, 'get', 1, jm_fn_4, 'ClassOrInterfaceType:String')
IdGeneratorEntity.insert = (values) =>
  jm_fn_5 = ->
    java_super(AbSqlBean, 'insert', 1)(self, values)
    self.logUtil\putF(self.commonStrings.SUCCESS, self, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.FAILURE, self, self.INSERT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(IdGeneratorEntity, 'insert', 1, jm_fn_6, 'ClassOrInterfaceType:BasicArrayList')
IdGeneratorEntity.delete = (value) =>
  jm_fn_7 = ->
    java_super(AbSqlBean, 'deleteWhere', 2)(self, self.NAME, value)
    self.logUtil\putF(self.commonStrings.SUCCESS, self, self.commonStrings.delete)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.delete, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(IdGeneratorEntity, 'delete', 1, jm_fn_8, 'ClassOrInterfaceType:String')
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
  returnStr = java_super(AbSqlBean, 'createTable', 1)(self, self.tableData_pIdGeneratorEntity)
  return returnStr
java_overload(IdGeneratorEntity, 'createTable', 0, nil, '')
IdGeneratorEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(IdGeneratorEntity, 'dropTable', 0, nil, '')
IdGeneratorEntity.deleteWhere = (key, value) =>
  java_super(AbSqlBean, 'deleteWhere', 2)(self, key, value)
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(IdGeneratorEntity, 'deleteWhere', 2, jm_fn_9, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String')
return IdGeneratorEntity

