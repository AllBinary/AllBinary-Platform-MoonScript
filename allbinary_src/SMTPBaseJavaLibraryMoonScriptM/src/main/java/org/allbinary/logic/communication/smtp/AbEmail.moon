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
-- package org.allbinary.logic.communication.smtp
AbEmail = {}
package.loaded['org.allbinary.logic.communication.smtp.AbEmail'] = AbEmail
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
MimeMessage = java_lazy('javax.mail.internet.MimeMessage')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
EmailInterface = require('org.allbinary.logic.communication.smtp.EmailInterface')
Email = java_lazy('org.allbinary.logic.communication.smtp.Email')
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
AbEmail.__index = AbEmail
AbEmail.className = 'AbEmail'
AbEmail.javaClassName = 'org.allbinary.logic.communication.smtp.AbEmail'
AbEmail.java_implements = ' EmailInterface '
AbEmail.java_interfaces = ->
  return {EmailInterface}
AbEmail._init_fields = =>
  if self.email == nil
    self.email = nil
  return
AbEmail._jinit = (self, server, from_jm, to, subject, textBody, htmlAttachment, contentBase) ->
  AbEmail._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
    self.email = Email.new(from_jm, to, subject, server, textBody, htmlAttachment, contentBase, true)
  else
    self.email = Email.new(from_jm, to, subject, server, textBody, htmlAttachment, contentBase)
  return self
AbEmail.new = (...) ->
  self = setmetatable({}, AbEmail)
  AbEmail._jinit(self, ...)
  return self
AbEmail.getMimeMessage = =>
  return self.email\getMimeMessage()
AbEmail.getDebugInfo = =>
  return self.email\getDebugInfo()
AbEmail.log = =>
  return self.email\log()
AbEmail.toHashMap = =>
  return self.email\toHashMap()
AbEmail.toXmlNode = (document) =>
  return self.email\toXmlNode(document)
AbEmail.getEmail = =>
  return self.email
AbEmail.toXmlDoc = =>
  return self.email\toXmlDoc()
return AbEmail

