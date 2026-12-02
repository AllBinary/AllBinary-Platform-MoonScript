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
BasketTag = {}
package.loaded['admin.tags.BasketTag'] = BasketTag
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
Method = java_lazy('java.lang.reflect.Method')
HashMap = java_lazy('java.util.HashMap')
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
BasketHelperFactory = java_lazy('admin.taghelpers.BasketHelperFactory')
BasketRequestHelperFactory = java_lazy('admin.taghelpers.BasketRequestHelperFactory')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
BasketData = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketData')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
CustomTagSupport = require('tags.CustomTagSupport')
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
BasketTag.__index = BasketTag
BasketTag.className = 'BasketTag'
BasketTag.javaClassName = 'admin.tags.BasketTag'
setmetatable(BasketTag, {__index: CustomTagSupport})
BasketTag._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.command == nil
    self.command = nil
  if self.storeName == nil
    self.storeName = nil
  if self.propertiesHashMap == nil
    self.propertiesHashMap = nil
  return
BasketTag._jinit = (self) ->
  java_super_init(CustomTagSupport, self)
  BasketTag._init_fields(self)
  return self
BasketTag.new = (...) ->
  self = setmetatable({}, BasketTag)
  BasketTag._jinit(self, ...)
  return self
BasketTag.setCommand = (command) =>
  self.command = command
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(BasketTag, 'setCommand', 1, jm_fn_3)
BasketTag.setStoreName = (value) =>
  self.storeName = value
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(BasketTag, 'setStoreName', 1, jm_fn_4)
BasketTag.isBasketEmpty = =>
  jm_fn_5 = ->
    anyType = BasketHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    method = getmetatable(anyType)\getMethod('isBasketEmpty', nil)
    emptyBoolean = method\invoke(anyType, nil)
    do
      return '__jreturn', emptyBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasketTag, 'isBasketEmpty', 0)
BasketTag.addItemToBasket = =>
  jm_fn_6 = ->
    anyType = BasketRequestHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    method = getmetatable(anyType)\getMethod('addItemToBasket', nil)
    emptyBoolean = method\invoke(anyType, nil)
    do
      return '__jreturn', emptyBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasketTag, 'addItemToBasket', 0)
BasketTag.removeItemFromBasket = =>
  jm_fn_7 = ->
    anyType = BasketRequestHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    method = getmetatable(anyType)\getMethod('removeItemFromBasket', nil)
    emptyBoolean = method\invoke(anyType, nil)
    do
      return '__jreturn', emptyBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasketTag, 'removeItemFromBasket', 0)
BasketTag.adjustBasket = =>
  jm_fn_8 = ->
    anyType = BasketRequestHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    method = getmetatable(anyType)\getMethod('adjustBasket', nil)
    emptyBoolean = method\invoke(anyType, nil)
    do
      return '__jreturn', emptyBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasketTag, 'adjustBasket', 0)
BasketTag.doStartTag = =>
  jm_fn_9 = ->
    if not rawequal(self.command, nil)
      self.propertiesHashMap = StdUtil.getInstance()\createHashMap()
      self.propertiesHashMap\put(StoreFrontData.getInstance().NAME, self.storeName)
      if rawequal(((self.command < BasketData.INSERT and (-1)) or (self.command > BasketData.INSERT and 1) or 0), 0)
        if not (self\addItemToBasket())
          self.pageContext\getOut()\println('Item is not currently being sold.<p/>')
      elseif rawequal(((self.command < BasketData.DELETE and (-1)) or (self.command > BasketData.DELETE and 1) or 0), 0)
        self\removeItemFromBasket()
      elseif rawequal(((self.command < BasketData.ADJUST and (-1)) or (self.command > BasketData.ADJUST and 1) or 0), 0)
        self\adjustBasket()
      elseif rawequal(((self.command < BasketData.ISEMPTY and (-1)) or (self.command > BasketData.ISEMPTY and 1) or 0), 0)
        if self\isBasketEmpty()
          do
            return '__jreturn', self.EVAL_BODY_INCLUDE
        else
          do
            return '__jreturn', self.SKIP_BODY
    do
      return '__jreturn', self.SKIP_BODY
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    AbResponseHandler.sendJspTagLicensingRedirect(self.pageContext, e)
    return self.SKIP_BODY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasketTag, 'doStartTag', 0)
return BasketTag

