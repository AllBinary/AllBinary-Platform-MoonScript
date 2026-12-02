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
-- package org.allbinary.logic.communication.http.request
MultipartRequestParams = {}
package.loaded['org.allbinary.logic.communication.http.request.MultipartRequestParams'] = MultipartRequestParams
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
List = java_lazy('java.util.List')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbFileUploadFactory = java_lazy('org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
InvalidContentTypeException = java_lazy('org.apache.commons.fileupload.FileUploadBase.InvalidContentTypeException')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
RequestParams = require('org.allbinary.logic.communication.http.request.RequestParams')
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
MultipartRequestParams.__index = MultipartRequestParams
MultipartRequestParams.className = 'MultipartRequestParams'
MultipartRequestParams.javaClassName = 'org.allbinary.logic.communication.http.request.MultipartRequestParams'
setmetatable(MultipartRequestParams, {__index: RequestParams})
MultipartRequestParams._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.special = false
  return
MultipartRequestParams._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return MultipartRequestParams._new1(self, ...)
  error('No constructor of MultipartRequestParams takes ' .. count .. ' arguments')
  return
MultipartRequestParams.new = (...) ->
  self = setmetatable({}, MultipartRequestParams)
  MultipartRequestParams._jinit(self, ...)
  return self
MultipartRequestParams._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest'))
    return MultipartRequestParams._new1_1(self, ...)
  return MultipartRequestParams._new1_2(self, ...)
MultipartRequestParams._new1_1 = (self, request) ->
  java_super_init(RequestParams, self)
  MultipartRequestParams._init_fields(self)
  self\processMultipartRequest(request)
  return self
MultipartRequestParams._new1_2 = (self, pageContext) ->
  java_super_init(RequestParams, self)
  MultipartRequestParams._init_fields(self)
  self\processMultipartRequest(pageContext\getRequest())
  return self
MultipartRequestParams.setSpecial = =>
  self.special = true
  return
java_overload(MultipartRequestParams, 'setSpecial', 0)
MultipartRequestParams.processMultipartRequest = (request) =>
  jm_fn_3 = ->
    specialRequest = StdUtil.getInstance()\createHashMap()
    multipartRequestList = AbFileUploadFactory.getInstance()\getFileItemStreamList(request)
    if not rawequal(multipartRequestList, nil)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF(require('allbinary_java').to_string('FileItem List Size: ') .. require('allbinary_java').to_string(multipartRequestList\size()), self, 'processMultipartRequest()')
      fileItemArray = multipartRequestList\toArray()
      size = (fileItemArray.n or (#fileItemArray))
      for index = 0, size - 1
        fileItem = fileItemArray[index + 1]
        name = fileItem\getName()
        if StringValidationUtil.getInstance()\isEmpty(name)
          specialRequest\put(fileItem\getFieldName(), fileItem\getString())
        else
          specialRequest\put(fileItem\getFieldName(), fileItem)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF(require('allbinary_java').to_string('Special Request Data: ') .. require('allbinary_java').to_string(tostring(specialRequest)), self, 'processMultipartRequest()')
      self\setSpecial()
      self\setMap(specialRequest)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
      self.logUtil\putF('Using Normal RequestParams', self, 'processMultipartRequest()')
    java_super(RequestParams, 'setMap', 1)(self, request\getParameterMap())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest'))
  java_overload(MultipartRequestParams, 'processMultipartRequest', 1, jm_fn_4)
MultipartRequestParams.toHashMap = =>
  if self.special
    return self\getMap()
  else
    return java_super(RequestParams, 'toHashMap', 0)(self)
  return
java_overload(MultipartRequestParams, 'toHashMap', 0)
return MultipartRequestParams

