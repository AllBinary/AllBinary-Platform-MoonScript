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
-- package tags.generic.inventory
InventoryTag = {}
package.loaded['tags.generic.inventory.InventoryTag'] = InventoryTag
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
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
InventoryHelperFactory = java_lazy('taghelpers.InventoryHelperFactory')
StoreValidationTransformTag = require('tags.StoreValidationTransformTag')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
InventoryTag.__index = InventoryTag
InventoryTag.className = 'InventoryTag'
InventoryTag.javaClassName = 'tags.generic.inventory.InventoryTag'
setmetatable(InventoryTag, {__index: StoreValidationTransformTag})
InventoryTag._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
InventoryTag._jinit = (self) ->
  java_super_init(StoreValidationTransformTag, self)
  InventoryTag._init_fields(self)
  return self
InventoryTag.new = (...) ->
  self = setmetatable({}, InventoryTag)
  InventoryTag._jinit(self, ...)
  return self
InventoryTag.search = =>
  jm_fn_4 = ->
    anyType = InventoryHelperFactory.new()\getInstance(self\getPropertiesHashMap(), self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('search', nil)
    result = method\invoke(anyType, nil)
    self.pageContext\getOut()\print(result)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to search Inventory by keyword'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'search()', e)
      jm_fn_5 = ->
        self.pageContext\getOut()\print(require('allbinary_java').to_string(error) .. '<br>')
        self.pageContext\getOut()\print('Exception: ' .. require('allbinary_java').to_string(e) .. '<br>')
        return
      try_ok_jm6, try_error_jm7, try_value_jm8 = pcall(jm_fn_5)
      if not try_ok_jm6
        try_error_jm7 = require('allbinary_java').throwable(try_error_jm7)
        if require('allbinary_java').catches(try_error_jm7, 'Exception')
          try_ok_jm6 = true
          e2 = try_error_jm7
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
            self.logUtil\put('Exception in Exception Handling', self, 'search()', e)
      if not try_ok_jm6
        error(try_error_jm7, 0)
  if not try_ok
    error(try_error, 0)
  return
java_overload(InventoryTag, 'search', 0, nil, '')
InventoryTag.viewSummary = =>
  jm_fn_9 = ->
    anyType = InventoryHelperFactory.new()\getInstance(self\getPropertiesHashMap(), self.pageContext)
    helperClass = require('allbinary_java').get_class(anyType)
    method = helperClass\getMethod('viewSummary', nil)
    result = method\invoke(anyType, nil)
    self.pageContext\getOut()\print(result)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to View Summary'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'viewSummary()', e)
      jm_fn_10 = ->
        self.pageContext\getOut()\print(require('allbinary_java').to_string(error) .. '<br>')
        self.pageContext\getOut()\print('Exception: ' .. require('allbinary_java').to_string(e) .. '<br>')
        return
      try_ok_jm11, try_error_jm12, try_value_jm13 = pcall(jm_fn_10)
      if not try_ok_jm11
        try_error_jm12 = require('allbinary_java').throwable(try_error_jm12)
        if require('allbinary_java').catches(try_error_jm12, 'Exception')
          try_ok_jm11 = true
          e2 = try_error_jm12
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
            self.logUtil\put('Exception in Exception Handling', self, 'viewSummary())', e)
      if not try_ok_jm11
        error(try_error_jm12, 0)
  if not try_ok
    error(try_error, 0)
  return
java_overload(InventoryTag, 'viewSummary', 0, nil, '')
InventoryTag.doStartTag = =>
  jm_fn_14 = ->
    if not rawequal(self\getCommand(), nil)
      if rawequal(((self\getCommand() < GLOBALS2.SEARCH and (-1)) or (self\getCommand() > GLOBALS2.SEARCH and 1) or 0), 0)
        self\setName('Basic Search Inventory View')
        self\setObjectFile('views.generic.inventory.AutoSearchValidationInventoryView')
        self\search()
        do
          return '__jreturn', self.EVAL_BODY_INCLUDE
      elseif rawequal(((self\getCommand() < GLOBALS2.VIEWSUMMARY and (-1)) or (self\getCommand() > GLOBALS2.VIEWSUMMARY and 1) or 0), 0)
        self\setName('Basic Inventory View')
        self\setObjectFile('views.generic.inventory.AutoValidationInventoryView')
        self\viewSummary()
        do
          return '__jreturn', self.EVAL_BODY_INCLUDE
      elseif rawequal(((self\getCommand() < GLOBALS2.VIEW and (-1)) or (self\getCommand() > GLOBALS2.VIEW and 1) or 0), 0)
        self\setName('Basic Inventory View')
        self\setObjectFile('views.generic.inventory.AutoValidationInventoryView')
        do
          return '__jreturn', java_super(StoreValidationTransformTag, 'doStartTag', 0)(self)
      else
        error(require('java.lang.Exception').new('No Such View Command: ' .. require('allbinary_java').to_string(self\getCommand())), 0)
    error(require('java.lang.Exception').new('Command Null'), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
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
java_overload(InventoryTag, 'doStartTag', 0, nil, '')
return InventoryTag

