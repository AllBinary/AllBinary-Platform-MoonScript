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
-- package org.allbinary.servlet
MagicalImageServlet = {}
package.loaded['org.allbinary.servlet.MagicalImageServlet'] = MagicalImageServlet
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
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
IOException = java_lazy('java.io.IOException')
InputStream = java_lazy('java.io.InputStream')
ServletException = java_lazy('javax.servlet.ServletException')
HttpServlet = java_lazy('javax.servlet.http.HttpServlet')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
HttpServletResponse = java_lazy('javax.servlet.http.HttpServletResponse')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CloudStreamUtil = java_lazy('org.allbinary.logic.io.CloudStreamUtil')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
BlisketServletUtil = java_lazy('org.allbinary.servlet.BlisketServletUtil')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
MagicalImageServlet.__index = MagicalImageServlet
MagicalImageServlet.className = 'MagicalImageServlet'
MagicalImageServlet.javaClassName = 'org.allbinary.servlet.MagicalImageServlet'
setmetatable(MagicalImageServlet, {__index: HttpServlet})
MagicalImageServlet._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
MagicalImageServlet._jinit = (self) ->
  java_super_init(HttpServlet, self)
  MagicalImageServlet._init_fields(self)
  return self
MagicalImageServlet.new = ->
  return MagicalImageServlet._jinit(setmetatable({}, MagicalImageServlet))
MagicalImageServlet.processRequest = (request, response) =>
  inputStream = nil
  jm_fn_3 = ->
    BlisketServletUtil.getInstance()\init(request)
    requestURI = request\getRequestURI()
    file = AbFile.createAbFile(require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. require('allbinary_java').to_string(requestURI))
    inputStream = CloudStreamUtil.getInstance()\getFileAnyWhere(file)
    outputStream = require('java.io.ByteArrayOutputStream').new(8000)
    byteArray = StreamUtil.getInstance()\getByteArray(inputStream, outputStream, java_typed_array('B', java_new_array(0, 16384)))
    response\setContentType('image/jpeg;charset=utf-8')
    response\getOutputStream()\write(byteArray)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'processRequest()', e)
  do
    StreamUtil.getInstance()\close(response\getOutputStream())
    if not (StreamUtil.getInstance()\close(inputStream))
      response\sendError(HttpServletResponse.SC_NOT_FOUND)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(MagicalImageServlet, 'processRequest', 2, jm_fn_4)
MagicalImageServlet.doGet = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(MagicalImageServlet, 'doGet', 2, jm_fn_5)
MagicalImageServlet.doPost = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(MagicalImageServlet, 'doPost', 2, jm_fn_6)
MagicalImageServlet.getServletInfo = =>
  return 'Serves Up Image From Local or Cloud'
java_overload(MagicalImageServlet, 'getServletInfo', 0)
return MagicalImageServlet

