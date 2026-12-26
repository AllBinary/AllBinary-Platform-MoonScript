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
PermissionItemsRequestHelper = {}
package.loaded['admin.taghelpers.PermissionItemsRequestHelper'] = PermissionItemsRequestHelper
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
Calendar = java_lazy('java.util.Calendar')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
PermissionItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData')
PermissionItemsEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ModifyTable = require('admin.taghelpers.ModifyTable')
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
PermissionItemsRequestHelper.__index = PermissionItemsRequestHelper
PermissionItemsRequestHelper.className = 'PermissionItemsRequestHelper'
PermissionItemsRequestHelper.javaClassName = 'admin.taghelpers.PermissionItemsRequestHelper'
setmetatable(PermissionItemsRequestHelper, {__index: ModifyTable})
PermissionItemsRequestHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  if self.request == nil
    self.request = nil
  if self.id == nil
    self.id = nil
  if self.enabled == nil
    self.enabled = nil
  if self.number == nil
    self.number = nil
  if self.who == nil
    self.who = nil
  if self.what == nil
    self.what = nil
  if self.type == nil
    self.type = nil
  if self.remoteAddr == nil
    self.remoteAddr = nil
  if self.startTime == nil
    self.startTime = nil
  if self.endTime == nil
    self.endTime = nil
  if self.price == nil
    self.price = nil
  if self.timeEntered == nil
    self.timeEntered = nil
  if self.lastModified == nil
    self.lastModified = nil
  return
PermissionItemsRequestHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(ModifyTable, self)
  PermissionItemsRequestHelper._init_fields(self)
  self.request = pageContext\getRequest()
  self\getFormData()
  return self
PermissionItemsRequestHelper.new = (...) ->
  self = setmetatable({}, PermissionItemsRequestHelper)
  PermissionItemsRequestHelper._jinit(self, ...)
  return self
PermissionItemsRequestHelper.getFormData = =>
  self.id = self.request\getParameter(self.basicItemData.ID)
  self.number = self.request\getParameter(self.basicItemData.NUMBER)
  self.enabled = self.request\getParameter(EntryData.getInstance().ENABLE)
  self.who = self.request\getParameter(PermissionItemData.WHO)
  self.what = self.request\getParameter(PermissionItemData.WHAT)
  self.type = self.request\getParameter(PermissionItemData.TYPE)
  self.remoteAddr = self.request\getParameter(PermissionItemData.REMOTE_ADDR)
  self.startTime = self.request\getParameter(PermissionItemData.START_TIME)
  self.endTime = self.request\getParameter(PermissionItemData.END_TIME)
  self.price = self.request\getParameter(self.basicItemData.PRICE)
  self.timeEntered = self.request\getParameter(EntryData.getInstance().TIMECREATED)
  self.lastModified = self.request\getParameter(EntryData.getInstance().LASTMODIFIED)
  return
java_overload(PermissionItemsRequestHelper, 'getFormData', 0, nil, '')
PermissionItemsRequestHelper.getHashMap = =>
  values = StdUtil.getInstance()\createHashMap()
  values\put(self.basicItemData.ID, self.id)
  values\put(self.basicItemData.NUMBER, self.number)
  values\put(EntryData.getInstance().ENABLE, self.enabled)
  values\put(PermissionItemData.WHO, self.who)
  values\put(PermissionItemData.WHAT, self.what)
  values\put(PermissionItemData.TYPE, self.type)
  values\put(PermissionItemData.REMOTE_ADDR, self.remoteAddr)
  values\put(PermissionItemData.START_TIME, self.startTime)
  values\put(PermissionItemData.END_TIME, self.endTime)
  values\put(self.basicItemData.PRICE, self.price)
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  values\put(EntryData.getInstance().LASTMODIFIED, time)
  return values
java_overload(PermissionItemsRequestHelper, 'getHashMap', 0, nil, '')
PermissionItemsRequestHelper.insert = =>
  jm_fn_3 = ->
    calendar = Calendar.getInstance()
    time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
    values = BasicArrayListD.new()
    values\add(self.id)
    values\add(self.number)
    values\add(self.enabled)
    values\add(self.who)
    values\add(self.what)
    values\add(self.type)
    values\add(self.remoteAddr)
    values\add(self.startTime)
    values\add(self.endTime)
    values\add(self.price)
    values\add(time)
    values\add(time)
    PermissionItemsEntityFactory.getInstance()\getPermissionItemsEntityInstance()\insert(values)
    success = 'Successfully inserted ' .. require('allbinary_java').to_string(self.id) .. ' into items table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'insert()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to insert ' .. require('allbinary_java').to_string(self.id) .. ' into items table'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'inserts()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PermissionItemsRequestHelper, 'insert', 0, nil, '')
PermissionItemsRequestHelper.delete = =>
  jm_fn_4 = ->
    PermissionItemsEntityFactory.getInstance()\getPermissionItemsEntityInstance()\delete(self.id)
    success = 'Successfully deleted'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'delete()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to delete'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'delete()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PermissionItemsRequestHelper, 'delete', 0, nil, '')
PermissionItemsRequestHelper.update = =>
  jm_fn_5 = ->
    success = 'Update Pricing Successful'
    values = self\getHashMap()
    PermissionItemsEntityFactory.getInstance()\getPermissionItemsEntityInstance()\update(values)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.id)\append(CommonSeps.getInstance().SPACE)\append(success)), self, 'update()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to update: ' .. require('allbinary_java').to_string(self.id)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PermissionItemsRequestHelper, 'update', 0, nil, '')
return PermissionItemsRequestHelper

