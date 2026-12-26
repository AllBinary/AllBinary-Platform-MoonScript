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
-- package org.allbinary.business.init
InitInfoEntity = {}
package.loaded['org.allbinary.business.init.InitInfoEntity'] = InitInfoEntity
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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
InitSql = require('org.allbinary.business.init.InitSql')
InitInfo = java_lazy('org.allbinary.business.init.InitInfo')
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
InitInfoEntity.__index = InitInfoEntity
InitInfoEntity.className = 'InitInfoEntity'
InitInfoEntity.javaClassName = 'org.allbinary.business.init.InitInfoEntity'
setmetatable(InitInfoEntity, {__index: InitSql})
InitInfoEntity._init_fields = =>
  self.NAME_pInitInfoEntity = 'InitInfoEntity'
  self.NOTHING_pInitInfoEntity = 'NOTHING'
  self.tableName_pInitInfoEntity = 'initdata'
  if self.tableData_pInitInfoEntity == nil
    self.tableData_pInitInfoEntity = nil
  self.NOT_IN_DB_pInitInfoEntity = 'Not In DB'
  self.METHOD_GET_pInitInfoEntity = 'get()'
  self.METHOD_IS_pInitInfoEntity = 'is()'
  self.METHOD_ADD_pInitInfoEntity = 'add()'
  self.CREATED_SUCCESS_pInitInfoEntity = ' Created Successfully'
  self.FAILED_TO_CREATE_pInitInfoEntity = 'Failed to create '
  return
InitInfoEntity._jinit = (self) ->
  java_super_init(InitSql, self, UserDbInitInfo.new())
  InitInfoEntity._init_fields(self)
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)
  stringBuffer\append(self.tableName_pInitInfoEntity)
  stringBuffer\append(self.sqlStrings.START)
  stringBuffer\append(self.NOTHING_pInitInfoEntity)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(InitInfo.getInstance().TESTING)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(InitInfo.getInstance().TESTHTMLPATH)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(InitInfo.getInstance().MAINPATH)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.sqlStrings.PRIMARY_KEY)
  stringBuffer\append(self.NOTHING_pInitInfoEntity)
  stringBuffer\append(self.sqlStrings.END)
  self.tableData_pInitInfoEntity = require('allbinary_java').to_string(stringBuffer)
  self\setTable(self.tableName_pInitInfoEntity)
  return self
InitInfoEntity.new = (...) ->
  self = setmetatable({}, InitInfoEntity)
  InitInfoEntity._jinit(self, ...)
  return self
InitInfoEntity.get = =>
  jm_fn_3 = ->
    keyAndValue = StdUtil.getInstance()\createHashMap()
    keyAndValue\put(self.NOTHING_pInitInfoEntity, self.NOTHING_pInitInfoEntity)
    hashMap = self\getRow(keyAndValue)
    if not rawequal(hashMap, nil)
      InitInfo.getInstance()\set(hashMap)
      do
        return '__jreturn', true
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
        PreLogUtil.put(self.NOT_IN_DB_pInitInfoEntity, self.NAME_pInitInfoEntity, self.METHOD_GET_pInitInfoEntity)
      do
        return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.NAME_pInitInfoEntity, self.METHOD_GET_pInitInfoEntity, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InitInfoEntity, 'get', 0, nil, '')
InitInfoEntity.is = =>
  jm_fn_4 = ->
    keyAndValue = StdUtil.getInstance()\createHashMap()
    keyAndValue\put(self.NOTHING_pInitInfoEntity, self.NOTHING_pInitInfoEntity)
    hashMap = self\getRow(keyAndValue)
    if not rawequal(hashMap, nil)
      do
        return '__jreturn', true
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
        PreLogUtil.put(self.NOT_IN_DB_pInitInfoEntity, self.NAME_pInitInfoEntity, self.METHOD_IS_pInitInfoEntity)
      do
        return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.NAME_pInitInfoEntity, self.METHOD_IS_pInitInfoEntity, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InitInfoEntity, 'is', 0, nil, '')
InitInfoEntity.update = =>
  self\updateWhere(self.NOTHING_pInitInfoEntity, self.NOTHING_pInitInfoEntity, InitInfo.getInstance()\toHashMap())
  return
java_overload(InitInfoEntity, 'update', 0, nil, '')
InitInfoEntity.add = =>
  jm_fn_5 = ->
    values = BasicArrayListD.new()
    values\add(self.NOTHING_pInitInfoEntity)
    values\add(InitInfo.getInstance()\getTesting())
    values\add(InitInfo.getInstance()\getTestHtmlPath())
    values\add(InitInfo.getInstance()\getMainPath())
    self\insert(values)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.NAME_pInitInfoEntity, self.METHOD_ADD_pInitInfoEntity, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(InitInfoEntity, 'add', 0, nil, '')
InitInfoEntity.createTable = =>
  if java_super(InitSql, 'createTable', 1)(self, self.tableData_pInitInfoEntity)
    return require('allbinary_java').to_string(self.tableName_pInitInfoEntity) .. require('allbinary_java').to_string(self.CREATED_SUCCESS_pInitInfoEntity)
  else
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.FAILED_TO_CREATE_pInitInfoEntity)
    stringBuffer\append(self.tableData_pInitInfoEntity)
    stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
    return require('allbinary_java').to_string(stringBuffer)
  return
java_overload(InitInfoEntity, 'createTable', 0, nil, '')
return InitInfoEntity

