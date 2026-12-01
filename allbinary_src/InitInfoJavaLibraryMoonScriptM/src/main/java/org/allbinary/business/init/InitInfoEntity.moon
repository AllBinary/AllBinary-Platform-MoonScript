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
InitInfoEntity.__index = InitInfoEntity
InitInfoEntity.className = 'InitInfoEntity'
InitInfoEntity.javaClassName = 'org.allbinary.business.init.InitInfoEntity'
setmetatable(InitInfoEntity, {__index: InitSql})
InitInfoEntity._init_fields = =>
  self.NAME = 'InitInfoEntity'
  self.NOTHING = 'NOTHING'
  self.tableName = 'initdata'
  if self.tableData == nil
    self.tableData = nil
  self.NOT_IN_DB = 'Not In DB'
  self.METHOD_GET = 'get()'
  self.METHOD_IS = 'is()'
  self.METHOD_ADD = 'add()'
  self.CREATED_SUCCESS = ' Created Successfully'
  self.FAILED_TO_CREATE = 'Failed to create '
  return
InitInfoEntity._jinit = (self) ->
  java_super_init(InitSql, self, UserDbInitInfo.new())
  InitInfoEntity._init_fields(self)
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)
  stringBuffer\append(self.tableName)
  stringBuffer\append(self.sqlStrings.START)
  stringBuffer\append(self.NOTHING)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(InitInfo.getInstance().TESTING)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(InitInfo.getInstance().TESTHTMLPATH)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(InitInfo.getInstance().MAINPATH)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.sqlStrings.PRIMARY_KEY)
  stringBuffer\append(self.NOTHING)
  stringBuffer\append(self.sqlStrings.END)
  self.tableData = tostring(stringBuffer)
  self\setTable(self.tableName)
  return self
InitInfoEntity.new = (...) ->
  self = setmetatable({}, InitInfoEntity)
  InitInfoEntity._jinit(self, ...)
  return self
InitInfoEntity.get = =>
  jm_fn_3 = ->
    keyAndValue = StdUtil.getInstance()\createHashMap()
    keyAndValue\put(self.NOTHING, self.NOTHING)
    hashMap = self\getRow(keyAndValue)
    if not rawequal(hashMap, nil)
      InitInfo.getInstance()\set(hashMap)
      do
        return '__jreturn', true
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
        PreLogUtil.put(self.NOT_IN_DB, self.NAME, self.METHOD_GET)
      do
        return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.NAME, self.METHOD_GET, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InitInfoEntity, 'get', 0)
InitInfoEntity.is = =>
  jm_fn_4 = ->
    keyAndValue = StdUtil.getInstance()\createHashMap()
    keyAndValue\put(self.NOTHING, self.NOTHING)
    hashMap = self\getRow(keyAndValue)
    if not rawequal(hashMap, nil)
      do
        return '__jreturn', true
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
        PreLogUtil.put(self.NOT_IN_DB, self.NAME, self.METHOD_IS)
      do
        return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.NAME, self.METHOD_IS, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InitInfoEntity, 'is', 0)
InitInfoEntity.update = =>
  self\updateWhere(self.NOTHING, self.NOTHING, InitInfo.getInstance()\toHashMap())
  return
java_overload(InitInfoEntity, 'update', 0)
InitInfoEntity.add = =>
  jm_fn_5 = ->
    values = BasicArrayListD.new()
    values\add(self.NOTHING)
    values\add(InitInfo.getInstance()\getTesting())
    values\add(InitInfo.getInstance()\getTestHtmlPath())
    values\add(InitInfo.getInstance()\getMainPath())
    self\insert(values)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.NAME, self.METHOD_ADD, e)
  return
java_overload(InitInfoEntity, 'add', 0)
InitInfoEntity.createTable = =>
  if java_super(InitSql, 'createTable', 1)(self, self.tableData)
    return require('allbinary_java').to_string(self.tableName) .. require('allbinary_java').to_string(self.CREATED_SUCCESS)
  else
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.FAILED_TO_CREATE)
    stringBuffer\append(self.tableData)
    stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
    return tostring(stringBuffer)
  return
java_overload(InitInfoEntity, 'createTable', 0)
return InitInfoEntity

