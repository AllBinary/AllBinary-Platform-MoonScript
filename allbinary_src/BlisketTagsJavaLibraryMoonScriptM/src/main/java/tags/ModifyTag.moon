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
ModifyTag = {}
package.loaded['tags.ModifyTag'] = ModifyTag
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
TagHelperFactoryInterface = java_lazy('admin.taghelpers.TagHelperFactoryInterface')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
HelperTag = require('tags.HelperTag')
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
ModifyTag.__index = ModifyTag
ModifyTag.className = 'ModifyTag'
ModifyTag.javaClassName = 'tags.ModifyTag'
setmetatable(ModifyTag, {__index: HelperTag})
ModifyTag._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
ModifyTag._jinit = (self, tagHelperFactoryInterface) ->
  java_super_init(HelperTag, self, tagHelperFactoryInterface)
  ModifyTag._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  return self
ModifyTag.new = (...) ->
  self = setmetatable({}, ModifyTag)
  ModifyTag._jinit(self, ...)
  return self
ModifyTag.insert = =>
  jm_fn_3 = ->
    helperClass = getmetatable(self\getHelper())
    method = helperClass\getMethod('insert', nil)
    result = method\invoke(self\getHelper(), nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to insert'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'insert()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(ModifyTag, 'insert', 0)
ModifyTag.delete = =>
  jm_fn_4 = ->
    helperClass = getmetatable(self\getHelper())
    method = helperClass\getMethod(self.commonStrings.delete, nil)
    result = method\invoke(self\getHelper(), nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to delete'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'delete()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(ModifyTag, 'delete', 0)
ModifyTag.update = =>
  jm_fn_5 = ->
    helperClass = getmetatable(self\getHelper())
    method = helperClass\getMethod('update', nil)
    result = method\invoke(self\getHelper(), nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to update'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(ModifyTag, 'update', 0)
ModifyTag.doStartTag = =>
  jm_fn_6 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
      request = self.pageContext\getRequest()
      stringBuffer = StringMaker.new()
      stringBuffer\append('Command: ')
      stringBuffer\append(self\getCommand())
      stringBuffer\append(' Request URI: ')
      stringBuffer\append(request\getRequestURI())
      self.logUtil\putF(tostring(stringBuffer), self, self.tagStrings.DO_START_TAG)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
      nil
    if not rawequal(self\getCommand(), nil)
      self\setHelper()
      commonStrings = CommonStrings.getInstance()
      if rawequal(self\getCommand()\compareTo(commonStrings.INSERT), 0)
        output = self\insert()
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
          self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. require('allbinary_java').to_string('<br />'))
      elseif rawequal(self\getCommand()\compareTo(commonStrings.DELETE), 0)
        output = self\delete()
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
          self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. require('allbinary_java').to_string('<br />'))
      elseif rawequal(self\getCommand()\compareTo(commonStrings.UPDATE), 0)
        output = self\update()
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)
          self.pageContext\getOut()\print(require('allbinary_java').to_string(output) .. require('allbinary_java').to_string('<br />'))
    do
      return '__jreturn', self.EVAL_BODY_INCLUDE
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    AbResponseHandler.sendJspTagLicensingRedirect(self.pageContext, e)
    return self.SKIP_BODY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(ModifyTag, 'doStartTag', 0)
return ModifyTag

