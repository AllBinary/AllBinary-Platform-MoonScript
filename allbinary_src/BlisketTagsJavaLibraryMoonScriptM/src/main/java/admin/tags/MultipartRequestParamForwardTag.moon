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
MultipartRequestParamForwardTag = {}
package.loaded['admin.tags.MultipartRequestParamForwardTag'] = MultipartRequestParamForwardTag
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
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
Tag = java_lazy('javax.servlet.jsp.tagext.Tag')
MultipartRequestParamForwardHelper = java_lazy('admin.taghelpers.MultipartRequestParamForwardHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
CustomTagSupport = require('tags.CustomTagSupport')
HelperTag = java_lazy('tags.HelperTag')
AbTagData = java_lazy('admin.tags.AbTagData')
ParentInventoryTagHelper = java_lazy('admin.tags.ParentInventoryTagHelper')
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
MultipartRequestParamForwardTag.__index = MultipartRequestParamForwardTag
MultipartRequestParamForwardTag.className = 'MultipartRequestParamForwardTag'
MultipartRequestParamForwardTag.javaClassName = 'admin.tags.MultipartRequestParamForwardTag'
setmetatable(MultipartRequestParamForwardTag, {__index: CustomTagSupport})
MultipartRequestParamForwardTag._init_fields = =>
  if self.page == nil
    self.page = nil
  if self.command == nil
    self.command = nil
  if self.paramVector == nil
    self.paramVector = nil
  return
MultipartRequestParamForwardTag._jinit = (self) ->
  java_super_init(CustomTagSupport, self)
  MultipartRequestParamForwardTag._init_fields(self)
  return self
MultipartRequestParamForwardTag.new = ->
  return MultipartRequestParamForwardTag._jinit(setmetatable({}, MultipartRequestParamForwardTag))
MultipartRequestParamForwardTag.setPage = (page) =>
  self.page = page
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(MultipartRequestParamForwardTag, 'setPage', 1, jm_fn_3)
MultipartRequestParamForwardTag.setCommand = (command) =>
  self.command = command
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(MultipartRequestParamForwardTag, 'setCommand', 1, jm_fn_4)
MultipartRequestParamForwardTag.setParamVector = (paramVector) =>
  self.paramVector = paramVector
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(MultipartRequestParamForwardTag, 'setParamVector', 1, jm_fn_5)
MultipartRequestParamForwardTag.doStartTag = =>
  jm_fn_6 = ->
    parentTag = self\getParent()
    ParentInventoryTagHelper.getInstance()\isValid(self, parentTag)
    hashMap = StdUtil.getInstance()\createHashMap()
    hashMap\put(AbTagData.PARENT, parentTag)
    multipartRequestParamForwardHelper = MultipartRequestParamForwardHelper.new(parentTag, self.page, self.command, self.paramVector, self.pageContext)
    multipartRequestParamForwardHelper\forward()
    do
      return '__jreturn', Tag.SKIP_BODY
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    AbResponseHandler.sendJspTagLicensingRedirect(self.pageContext, e)
    return Tag.SKIP_BODY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(MultipartRequestParamForwardTag, 'doStartTag', 0)
return MultipartRequestParamForwardTag

