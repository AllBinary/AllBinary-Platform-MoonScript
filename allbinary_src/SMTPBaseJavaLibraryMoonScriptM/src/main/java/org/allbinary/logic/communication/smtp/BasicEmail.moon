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
BasicEmail = {}
package.loaded['org.allbinary.logic.communication.smtp.BasicEmail'] = BasicEmail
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
BasicEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.BasicEmailInfo')
EmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.EmailInfo')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
EmailInterface = require('org.allbinary.logic.communication.smtp.EmailInterface')
AbEmail = java_lazy('org.allbinary.logic.communication.smtp.AbEmail')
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
BasicEmail.__index = BasicEmail
BasicEmail.className = 'BasicEmail'
BasicEmail.javaClassName = 'org.allbinary.logic.communication.smtp.BasicEmail'
BasicEmail.java_implements = ' EmailInterface '
BasicEmail.java_interfaces = ->
  return {EmailInterface}
BasicEmail._init_fields = =>
  if self.email == nil
    self.email = nil
  return
BasicEmail._jinit = (self, emailInfo, to) ->
  BasicEmail._init_fields(self)
  basicEmailInfo = emailInfo\getBasicEmailInfo()
  self.email = AbEmail.new(basicEmailInfo\getEmailServerConfigurationInterface()\getSmtpServer(), basicEmailInfo\getEmailServerConfigurationInterface()\getAccountName(), to, basicEmailInfo\getSubject(), basicEmailInfo\getTextBody(), emailInfo\getHtmlAttachment(), emailInfo\getContentBase())
  return self
BasicEmail.new = (...) ->
  self = setmetatable({}, BasicEmail)
  BasicEmail._jinit(self, ...)
  return self
BasicEmail.getEmail = =>
  return self.email\getEmail()
BasicEmail.getMimeMessage = =>
  return self.email\getMimeMessage()
BasicEmail.getDebugInfo = =>
  return self.email\getDebugInfo()
BasicEmail.log = =>
  return self.email\log()
BasicEmail.toHashMap = =>
  return self.email\toHashMap()
BasicEmail.toXmlNode = (document) =>
  return self.email\toXmlNode(document)
BasicEmail.toXmlDoc = =>
  return self.email\toXmlDoc()
return BasicEmail

