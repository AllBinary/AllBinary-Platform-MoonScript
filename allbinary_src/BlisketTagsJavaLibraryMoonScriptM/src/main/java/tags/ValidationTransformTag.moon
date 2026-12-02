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
-- package tags
ValidationTransformTag = {}
package.loaded['tags.ValidationTransformTag'] = ValidationTransformTag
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
ValidatedViewHelperFactory = java_lazy('taghelpers.ValidatedViewHelperFactory')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformTag = require('tags.TransformTag')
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
ValidationTransformTag.__index = ValidationTransformTag
ValidationTransformTag.className = 'ValidationTransformTag'
ValidationTransformTag.javaClassName = 'tags.ValidationTransformTag'
setmetatable(ValidationTransformTag, {__index: TransformTag})
ValidationTransformTag._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.xslFile == nil
    self.xslFile = nil
  if self.logic == nil
    self.logic = false
  return
ValidationTransformTag._jinit = (self) ->
  java_super_init(TransformTag, self, ValidatedViewHelperFactory.new())
  ValidationTransformTag._init_fields(self)
  self.logic = true
  return self
ValidationTransformTag.new = (...) ->
  self = setmetatable({}, ValidationTransformTag)
  ValidationTransformTag._jinit(self, ...)
  return self
ValidationTransformTag.setXsl = (value) =>
  self.xslFile = value
  self\setTemplateFile(self.xslFile)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(ValidationTransformTag, 'setXsl', 1, jm_fn_3)
ValidationTransformTag.setLogic = (logic) =>
  self.logic = logic
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ValidationTransformTag, 'setLogic', 1, jm_fn_4)
ValidationTransformTag.isValid = =>
  jm_fn_5 = ->
    helperClass = getmetatable(self\getHelper())
    method = helperClass\getMethod(self.commonStrings.IS_VALID, nil)
    result = method\invoke(self\getHelper(), nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.IS_VALID, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(ValidationTransformTag, 'isValid', 0)
ValidationTransformTag.validationInfo = =>
  jm_fn_6 = ->
    addressHelperClass = getmetatable(self\getHelper())
    method = addressHelperClass\getMethod('validationInfo', nil)
    result = method\invoke(self\getHelper(), nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'validationInfo()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(ValidationTransformTag, 'validationInfo', 0)
ValidationTransformTag.doStartTag = =>
  jm_fn_7 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
      stringBuffer = StringMaker.new()
      request = self.pageContext\getRequest()
      stringBuffer\append('ValidationViewTag Start For: ')
      stringBuffer\append(self\getName())
      stringBuffer\append('\nView FIle: ')
      stringBuffer\append(self\getObjectFile())
      stringBuffer\append('\nRequest URI: ')
      stringBuffer\append(request\getRequestURI())
      self.logUtil\putF(tostring(stringBuffer), self, self.tagStrings.DO_START_TAG)
    self\setHelper()
    if self\isValid()
      java_super(TransformTag, 'doStartTag', 0)(self)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
        stringBuffer = StringMaker.new()
        stringBuffer\append('View File: ')
        stringBuffer\append(self\getObjectFile())
        stringBuffer\append('\nLogic includes body if true=')
        stringBuffer\appendboolean(self.logic)
        self.logUtil\putF(tostring(stringBuffer), self, self.tagStrings.DO_START_TAG)
      if self.logic
        do
          return '__jreturn', self.EVAL_BODY_INCLUDE
      else
        do
          return '__jreturn', self.SKIP_BODY
    else
      self.pageContext\getOut()\print(self\validationInfo())
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
        stringBuffer = StringMaker.new()
        stringBuffer\append('View File: ')
        stringBuffer\append(self\getObjectFile())
        stringBuffer\append('\nisValid()=false')
        stringBuffer\append('\nLogic skips body if true=')
        stringBuffer\appendboolean(self.logic)
        self.logUtil\putF(tostring(stringBuffer), self, self.tagStrings.DO_START_TAG)
      if self.logic
        do
          return '__jreturn', self.SKIP_BODY
      else
        do
          return '__jreturn', self.EVAL_BODY_INCLUDE
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    AbResponseHandler.sendJspTagLicensingRedirect(self.pageContext, e)
    return self.SKIP_BODY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(ValidationTransformTag, 'doStartTag', 0)
ValidationTransformTag.doEndTag = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
    self.logUtil\putF('Tag Ended', self, 'doEndTag')
  self.logic = true
  return java_super(TransformTag, 'doEndTag', 0)(self)
java_overload(ValidationTransformTag, 'doEndTag', 0)
return ValidationTransformTag

