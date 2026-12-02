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
-- package servlet.request
RequestHandler = {}
package.loaded['servlet.request.RequestHandler'] = RequestHandler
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
PrintWriter = java_lazy('java.io.PrintWriter')
IOException = java_lazy('java.io.IOException')
net = java_lazy('java.net')
servlet = java_lazy('javax.servlet')
http = java_lazy('javax.servlet.http')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
WorkFlowInterface = java_lazy('org.allbinary.logic.control.workflow.WorkFlowInterface')
RequestWorkFlowFactory = java_lazy('org.allbinary.logic.control.workflow.RequestWorkFlowFactory')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
HttpServlet = require('servlet.request.HttpServlet')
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
RequestHandler.__index = RequestHandler
RequestHandler.className = 'RequestHandler'
RequestHandler.javaClassName = 'servlet.request.RequestHandler'
setmetatable(RequestHandler, {__index: HttpServlet})
RequestHandler._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
RequestHandler._jinit = (self) ->
  java_super_init(HttpServlet, self)
  RequestHandler._init_fields(self)
  return self
RequestHandler.new = ->
  return RequestHandler._jinit(setmetatable({}, RequestHandler))
RequestHandler.init = (config) =>
  java_super(HttpServlet, 'init', 1)(self, config)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ServletConfig'))
  java_overload(RequestHandler, 'init', 1, jm_fn_3)
RequestHandler.destroy = =>
  return
java_overload(RequestHandler, 'destroy', 0)
RequestHandler.processRequest = (request, response) =>
  jm_fn_4 = ->
    response\setContentType('text/html')
    out = response\getWriter()
    workflowInterface = RequestWorkFlowFactory.getInstance(request, response, self\getServletConfig(), self\getServletContext())
    if not rawequal(workflowInterface, nil)
      out\print(workflowInterface\process())
    out\flush()
    out\close()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SERVLETERROR)
      self.logUtil\put('Servlet LicensingException', self, 'processRequest()', e)
    response\sendRedirect(self.abcs.globals.URLGLOBALS.LICENSEERRORPAGE)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(RequestHandler, 'processRequest', 2, jm_fn_5)
RequestHandler.doGet = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(RequestHandler, 'doGet', 2, jm_fn_6)
RequestHandler.doPost = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(RequestHandler, 'doPost', 2, jm_fn_7)
RequestHandler.getServletInfo = =>
  return 'WorkFlow Request Handler'
java_overload(RequestHandler, 'getServletInfo', 0)
return RequestHandler

