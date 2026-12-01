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
-- package admin.taghelpers
UserHelper = {}
package.loaded['admin.taghelpers.UserHelper'] = UserHelper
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
Portion = java_lazy('org.allbinary.business.installer.Portion')
NewUserFactory = java_lazy('org.allbinary.business.user.NewUserFactory')
UserData = java_lazy('org.allbinary.business.user.UserData')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
UserName = java_lazy('org.allbinary.business.user.username.UserName')
UserEntityFactory = java_lazy('org.allbinary.data.tables.user.UserEntityFactory')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
RequestParams = java_lazy('org.allbinary.logic.communication.http.request.RequestParams')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlTableUtil = java_lazy('org.allbinary.logic.communication.sql.AbSqlTableUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
Table = require('admin.taghelpers.Table')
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
UserHelper.__index = UserHelper
UserHelper.className = 'UserHelper'
UserHelper.javaClassName = 'admin.taghelpers.UserHelper'
setmetatable(UserHelper, {__index: Table})
UserHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.hashMap == nil
    self.hashMap = nil
  if self.pageContext == nil
    self.pageContext = nil
  if self.request == nil
    self.request = nil
  if self.path == nil
    self.path = nil
  if self.portion == nil
    self.portion = nil
  return
UserHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(Table, self)
  UserHelper._init_fields(self)
  self.hashMap = hashMap
  self.pageContext = pageContext
  self.request = pageContext\getRequest()
  self.path = URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH
  self.portion = Portion.new(hashMap)
  return self
UserHelper.new = (...) ->
  self = setmetatable({}, UserHelper)
  UserHelper._jinit(self, ...)
  return self
UserHelper.delete = =>
  jm_fn_3 = ->
    requestHashMap = RequestParams.new(self.request)\toHashMap()
    userName = UserName.new(requestHashMap)
    UserEntityFactory.getInstance()\deleteWhere(UserData.USERNAME, userName\get())
    stringBuffer = StringMaker.new()
    stringBuffer\append('Successfully Removed the user with ')
    stringBuffer\append(UserData.USERNAME)
    stringBuffer\append('=')
    stringBuffer\append(userName\get())
    stringBuffer\append(' from to the user table')
    success = tostring(stringBuffer)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'delete()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = require('allbinary_java').to_string(require('allbinary_java').to_string('Failed to remove user with ') .. require('allbinary_java').to_string(UserData.USERNAME)) .. require('allbinary_java').to_string(' from User table')
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'delete()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(UserHelper, 'delete', 0)
UserHelper.insert = =>
  jm_fn_4 = ->
    userInterface = NewUserFactory.getInstance(self.request, self.hashMap)
    enable = self.hashMap\get(EntryData.getInstance().ENABLE)
    if not (StringValidationUtil.getInstance()\isEmpty(enable))
      userInterface\setEnable(enable)
    values = userInterface\toVector()
    UserEntityFactory.getInstance()\insert(values)
    success = 'New User Successfully added to the Users Table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'add()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to add User'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'add()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(UserHelper, 'insert', 0)
UserHelper.update = =>
  jm_fn_5 = ->
    user = NewUserFactory.getInstance(self.request, self.hashMap)
    values = user\toHashMap()
    UserEntityFactory.getInstance()\update(user\getUserName(), values)
    success = 'New User Successfully added to the Users Table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'update()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to add User'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(UserHelper, 'update', 0)
UserHelper.drop = =>
  jm_fn_6 = ->
    success = UserEntityFactory.getInstance()\dropTable()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
      self.logUtil\putF(success, self, self.commonStrings.DROP)
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to drop user table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(UserHelper, 'drop', 0)
UserHelper.create = =>
  jm_fn_7 = ->
    success = UserEntityFactory.getInstance()\createTable()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
      self.logUtil\putF(success, self, 'create()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to create user table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'create()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(UserHelper, 'create', 0)
UserHelper.restore = =>
  jm_fn_8 = ->
    success = 'Restore Successful'
    result = AbSqlTableUtil.getInstance()\restoreTable(UserEntityFactory.getInstance(), self.portion)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'restore()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to restore backup'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'restore()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(UserHelper, 'restore', 0)
UserHelper.backup = =>
  jm_fn_9 = ->
    success = 'Restore Successful'
    result = AbSqlTableUtil.getInstance()\backupTable(UserEntityFactory.getInstance())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
      self.logUtil\putF(success, self, 'backup()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to make backup'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'backup()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(UserHelper, 'backup', 0)
return UserHelper

