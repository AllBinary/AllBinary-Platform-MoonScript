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
-- package admin.tags
TableTag = {}
package.loaded['admin.tags.TableTag'] = TableTag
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
Method = java_lazy('java.lang.reflect.Method')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
TagHelperFactoryInterface = java_lazy('admin.taghelpers.TagHelperFactoryInterface')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SqlStrings = java_lazy('org.allbinary.logic.communication.sql.SqlStrings')
BooleanUtil = java_lazy('org.allbinary.logic.java.bool.BooleanUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
PropertiesTag = require('tags.PropertiesTag')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
TableTag.__index = TableTag
TableTag.className = 'TableTag'
TableTag.javaClassName = 'admin.tags.TableTag'
setmetatable(TableTag, {__index: PropertiesTag})
TableTag._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.enabled == nil
    self.enabled = nil
  if self.tagHelperFactoryInterface == nil
    self.tagHelperFactoryInterface = nil
  if self.tagRequestHelperFactoryInterface == nil
    self.tagRequestHelperFactoryInterface = nil
  if self.requestObject == nil
    self.requestObject = nil
  if self.current == nil
    self.current = nil
  if self.total == nil
    self.total = nil
  return
TableTag._jinit = (self) ->
  java_super_init(PropertiesTag, self)
  TableTag._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  return self
TableTag.new = (...) ->
  self = setmetatable({}, TableTag)
  TableTag._jinit(self, ...)
  return self
TableTag.setIsSelected = (enabled) =>
  self.enabled = enabled
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TableTag, 'setIsSelected', 1, jm_fn_3, 'ClassOrInterfaceType:String')
TableTag.isEnabled = =>
  if not (StringValidationUtil.getInstance()\isEmpty(self.enabled))
    if BooleanUtil.getInstance()\getFromString(self.enabled) or rawequal(((self.enabled < 'on' and (-1)) or (self.enabled > 'on' and 1) or 0), 0)
      return true
  return false
java_overload(TableTag, 'isEnabled', 0, nil, '')
TableTag.setTagHelperFactory = (tagHelperFactoryInterface) =>
  self.tagHelperFactoryInterface = tagHelperFactoryInterface
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TagHelperFactoryInterface'))
  java_overload(TableTag, 'setTagHelperFactory', 1, jm_fn_4, 'ClassOrInterfaceType:TagHelperFactoryInterface')
TableTag.getTagHelperFactoryInterface = =>
  return self.tagHelperFactoryInterface
java_overload(TableTag, 'getTagHelperFactoryInterface', 0, nil, '')
TableTag.setTagRequestHelperFactory = (tagHelperFactoryInterface) =>
  self.tagRequestHelperFactoryInterface = tagHelperFactoryInterface
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TagHelperFactoryInterface'))
  java_overload(TableTag, 'setTagRequestHelperFactory', 1, jm_fn_5, 'ClassOrInterfaceType:TagHelperFactoryInterface')
TableTag.getTagRequestHelperFactoryInterface = =>
  return self.tagRequestHelperFactoryInterface
java_overload(TableTag, 'getTagRequestHelperFactoryInterface', 0, nil, '')
TableTag.setCurrent = (current) =>
  self.current = current
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(TableTag, 'setCurrent', 1, jm_fn_6, 'ClassOrInterfaceType:Integer')
TableTag.getCurrent = =>
  return self.current
java_overload(TableTag, 'getCurrent', 0, nil, '')
TableTag.setTotal = (total) =>
  self.total = total
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(TableTag, 'setTotal', 1, jm_fn_7, 'ClassOrInterfaceType:Integer')
TableTag.getTotal = =>
  return self.total
java_overload(TableTag, 'getTotal', 0, nil, '')
TableTag.drop = =>
  jm_fn_8 = ->
    anyType = self\getTagHelperFactoryInterface()\getInstance(self\getPropertiesHashMap(), self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('drop', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to drop table'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(TableTag, 'drop', 0, nil, '')
TableTag.create = =>
  jm_fn_9 = ->
    anyType = self\getTagHelperFactoryInterface()\getInstance(self\getPropertiesHashMap(), self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('create', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to create table'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'create()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(TableTag, 'create', 0, nil, '')
TableTag.restore = =>
  jm_fn_10 = ->
    anyType = self\getTagHelperFactoryInterface()\getInstance(self\getPropertiesHashMap(), self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('restore', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to restore backup'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'restore()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(TableTag, 'restore', 0, nil, '')
TableTag.backup = =>
  jm_fn_11 = ->
    anyType = self\getTagHelperFactoryInterface()\getInstance(self\getPropertiesHashMap(), self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('backup', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to make backup'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'backup()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(TableTag, 'backup', 0, nil, '')
TableTag.insert = =>
  jm_fn_12 = ->
    helperClass = require('allbinary_java').get_class(self.requestObject)
    method = helperClass\getMethod('insert', nil)
    result = method\invoke(self.requestObject, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to insert'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'insert()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(TableTag, 'insert', 0, nil, '')
TableTag.delete = =>
  jm_fn_13 = ->
    helperClass = require('allbinary_java').get_class(self.requestObject)
    method = helperClass\getMethod(self.commonStrings.delete, nil)
    result = method\invoke(self.requestObject, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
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
java_overload(TableTag, 'delete', 0, nil, '')
TableTag.update = =>
  jm_fn_14 = ->
    helperClass = require('allbinary_java').get_class(self.requestObject)
    method = helperClass\getMethod('update', nil)
    result = method\invoke(self.requestObject, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to update'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(TableTag, 'update', 0, nil, '')
TableTag.doStartTag = =>
  jm_fn_15 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
      request = self.pageContext\getRequest()
      stringBuffer = StringMaker.new()
      stringBuffer\append('TableTag Helper: ')
      stringBuffer\append((require('allbinary_java').get_class(self\getTagHelperFactoryInterface()).javaClassName or require('allbinary_java').get_class(self\getTagHelperFactoryInterface()).className))
      stringBuffer\append(' Request URI: ')
      stringBuffer\append(request\getRequestURI())
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.tagStrings.DO_START_TAG)
    if not rawequal(self\getTagRequestHelperFactoryInterface(), nil)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
        self.logUtil\putF('TableTag RequestHelper: ' .. require('allbinary_java').to_string((require('allbinary_java').get_class(self\getTagRequestHelperFactoryInterface()).javaClassName or require('allbinary_java').get_class(self\getTagRequestHelperFactoryInterface()).className)), self, self.tagStrings.DO_START_TAG)
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
        self.logUtil\putF('TableTag RequestHelper: null', self, self.tagStrings.DO_START_TAG)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
      self.logUtil\putF('TableTag this.getCommand(): ' .. require('allbinary_java').to_string(self\getCommand()), self, self.tagStrings.DO_START_TAG)
    if self\isEnabled()
      if not rawequal(self\getCommand(), nil)
        if rawequal(((self\getCommand() < self.commonStrings.INSERT and (-1)) or (self\getCommand() > self.commonStrings.INSERT and 1) or 0), 0) or rawequal(((self\getCommand() < SqlStrings.getInstance().INSERT_INTO and (-1)) or (self\getCommand() > SqlStrings.getInstance().INSERT_INTO and 1) or 0), 0) or rawequal(((self\getCommand() < self.commonStrings.DELETE and (-1)) or (self\getCommand() > self.commonStrings.DELETE and 1) or 0), 0) or rawequal(((self\getCommand() < self.commonStrings.UPDATE and (-1)) or (self\getCommand() > self.commonStrings.UPDATE and 1) or 0), 0) or rawequal(((self\getCommand() < SqlStrings.getInstance().UPDATE and (-1)) or (self\getCommand() > SqlStrings.getInstance().UPDATE and 1) or 0), 0)
          self.requestObject = self\getTagRequestHelperFactoryInterface()\getInstance(self\getPropertiesHashMap(), self.pageContext)
        if rawequal(((self\getCommand() < self.commonStrings.INSERT and (-1)) or (self\getCommand() > self.commonStrings.INSERT and 1) or 0), 0) or rawequal(((self\getCommand() < SqlStrings.getInstance().INSERT_INTO and (-1)) or (self\getCommand() > SqlStrings.getInstance().INSERT_INTO and 1) or 0), 0)
          self\insert()
        elseif rawequal(((self\getCommand() < self.commonStrings.DELETE and (-1)) or (self\getCommand() > self.commonStrings.DELETE and 1) or 0), 0)
          self\delete()
        elseif rawequal(((self\getCommand() < self.commonStrings.UPDATE and (-1)) or (self\getCommand() > self.commonStrings.UPDATE and 1) or 0), 0) or rawequal(((self\getCommand() < SqlStrings.getInstance().UPDATE and (-1)) or (self\getCommand() > SqlStrings.getInstance().UPDATE and 1) or 0), 0)
          self\update()
        if rawequal(((self\getCommand() < GLOBALS2.BACKUP and (-1)) or (self\getCommand() > GLOBALS2.BACKUP and 1) or 0), 0)
          output = self\backup()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
            self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. '<br />')
          do
            return '__jreturn', self.SKIP_BODY
        elseif rawequal(((self\getCommand() < GLOBALS2.RESTORE and (-1)) or (self\getCommand() > GLOBALS2.RESTORE and 1) or 0), 0)
          self\getPropertiesHashMap()\put('current', self\getCurrent())
          self\getPropertiesHashMap()\put('total', self\getTotal())
          output = self\restore()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
            self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. '<br />')
          do
            return '__jreturn', self.SKIP_BODY
        elseif rawequal(((self\getCommand() < self.commonStrings.DROP and (-1)) or (self\getCommand() > self.commonStrings.DROP and 1) or 0), 0)
          output = self\drop()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
            self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. '<br />')
          do
            return '__jreturn', self.SKIP_BODY
        elseif rawequal(((self\getCommand() < self.commonStrings.CREATE and (-1)) or (self\getCommand() > self.commonStrings.CREATE and 1) or 0), 0)
          output = self\create()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
            self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. '<br />')
          do
            return '__jreturn', self.SKIP_BODY
        elseif rawequal(((self\getCommand() < self.commonStrings.INSERT and (-1)) or (self\getCommand() > self.commonStrings.INSERT and 1) or 0), 0)
          output = self\insert()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
            self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. '<br />')
        elseif rawequal(((self\getCommand() < self.commonStrings.DELETE and (-1)) or (self\getCommand() > self.commonStrings.DELETE and 1) or 0), 0)
          output = self\delete()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
            self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. '<br />')
        elseif rawequal(((self\getCommand() < self.commonStrings.UPDATE and (-1)) or (self\getCommand() > self.commonStrings.UPDATE and 1) or 0), 0)
          output = self\update()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
            self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. '<br />')
    do
      return '__jreturn', self.EVAL_BODY_INCLUDE
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      AbResponseHandler.sendJspTagLicensingRedirect(self.pageContext, e)
      return self.SKIP_BODY
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      AbResponseHandler.sendJspTagRedirect(self.pageContext, e)
      return self.SKIP_BODY
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(TableTag, 'doStartTag', 0, nil, '')
return TableTag

