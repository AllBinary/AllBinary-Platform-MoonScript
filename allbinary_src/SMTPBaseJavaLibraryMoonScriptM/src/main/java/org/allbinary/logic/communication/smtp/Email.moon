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
Email = {}
package.loaded['org.allbinary.logic.communication.smtp.Email'] = Email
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
PrintStream = java_lazy('java.io.PrintStream')
HashMap = java_lazy('java.util.HashMap')
Properties = java_lazy('java.util.Properties')
Address = java_lazy('javax.mail.Address')
Authenticator = java_lazy('javax.mail.Authenticator')
Message = java_lazy('javax.mail.Message')
MessagingException = java_lazy('javax.mail.MessagingException')
Session = java_lazy('javax.mail.Session')
InternetAddress = java_lazy('javax.mail.internet.InternetAddress')
InternetHeaders = java_lazy('javax.mail.internet.InternetHeaders')
MimeBodyPart = java_lazy('javax.mail.internet.MimeBodyPart')
MimeMessage = java_lazy('javax.mail.internet.MimeMessage')
MimeMultipart = java_lazy('javax.mail.internet.MimeMultipart')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
EmailInterface = require('org.allbinary.logic.communication.smtp.EmailInterface')
EmailData = java_lazy('org.allbinary.logic.communication.smtp.EmailData')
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
Email.__index = Email
Email.className = 'Email'
Email.javaClassName = 'org.allbinary.logic.communication.smtp.Email'
Email.java_implements = ' EmailInterface '
Email.java_interfaces = ->
  return {EmailInterface}
Email._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.msg == nil
    self.msg = nil
  if self.properties == nil
    self.properties = nil
  if self.bs == nil
    self.bs = nil
  if self.isDebug == nil
    self.isDebug = false
  return
Email._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 7
    return Email._new7(self, ...)
  elseif count == 8
    return Email._new8(self, ...)
  error('No constructor of Email takes ' .. count .. ' arguments')
  return
Email.new = (...) ->
  self = setmetatable({}, Email)
  Email._jinit(self, ...)
  return self
Email._new7 = (self, from_jm, to, subject, server, textBody, htmlAttachment, contentBase) ->
  Email._init_fields(self)
  self.isDebug = false
  self\init(from_jm, to, subject, server, textBody, htmlAttachment, contentBase)
  return self
Email._new8 = (self, from_jm, to, subject, server, textBody, htmlAttachment, contentBase, isDebug) ->
  Email._init_fields(self)
  self.isDebug = isDebug
  self\init(from_jm, to, subject, server, textBody, htmlAttachment, contentBase)
  return self
Email.init_j7 = (from_jm, to, subject, server, textBody, htmlAttachment, contentBase) =>
  jm_fn_4 = ->
    stringValidationUtil = StringValidationUtil.getInstance()
    jm_fn_5 = ->
      if not (stringValidationUtil\isEmpty(htmlAttachment))
        return 2
      else
        return 1
      return
    mimeBodyParts = java_new_array(nil, (jm_fn_5)())
    mimeBodyParts[1] = MimeBodyPart.new()
    mimeBodyParts[1]\setText(textBody)
    if not (stringValidationUtil\isEmpty(htmlAttachment))
      internetHeaders = InternetHeaders.new()
      internetHeaders\addHeader('Content-Type', 'text/html')
      if not (stringValidationUtil\isEmpty(contentBase))
        internetHeaders\addHeader('Content-Base', contentBase)
      mimeBodyParts[2] = MimeBodyPart.new(internetHeaders, {string.byte(htmlAttachment, 1, -1)})
    self\init(server, nil, {InternetAddress.new(from_jm)}, {InternetAddress.new(to)}, nil, nil, subject, mimeBodyParts)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'emailConstructor', e)
    error(e, 0)
  return
Email.init_j8 = (server, authenticator, addresses_from, addresses_to, addresses_cc, addresses_bcc, subject, mimeBodyParts) =>
  self.properties = Properties.new()
  self.properties\put(Email.SMTP_HOST, server)
  jm_fn_6 = ->
    hostName = StringUtil.getInstance().EMPTY_STRING
    if StringValidationUtil.getInstance()\isEmpty(hostName)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
        self.logUtil\putF('Unable to get HostName so using fake', self, 'init()')
      self.properties\put(Email.SMTP_LOCAL_HOST, 'FakeHostName')
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
      self.logUtil\put('Continuing on Exception: Unable to get HostName', self, 'init()', e)
    self.properties\put(Email.SMTP_LOCAL_HOST, 'FakeHostName')
  if self.isDebug
    self.properties\put(Email.DEBUG, 'true')
  session = Session.getInstance(self.properties, authenticator)
  if self.isDebug
    session\setDebug(true)
    self.bs = require('java.io.ByteArrayOutputStream').new()
    printStream = PrintStream.new(self.bs)
    session\setDebugOut(printStream)
  self.msg = MimeMessage.new(session)
  self.msg\addFrom(addresses_from)
  self.msg\setRecipients(Message.RecipientType.TO, addresses_to)
  self.msg\setRecipients(Message.RecipientType.CC, addresses_cc)
  self.msg\setRecipients(Message.RecipientType.BCC, addresses_bcc)
  self.msg\setSubject(subject)
  mimeMultipart = MimeMultipart.new()
  for i = 0, (mimeBodyParts.n or (#mimeBodyParts)) - 1
    mimeMultipart\addBodyPart(mimeBodyParts[i + 1])
  self.msg\setContent(mimeMultipart)
  return
Email.init = (...) =>
  count = select('#', ...)
  if count == 7
    return self\init_j7(...)
  if count == 8
    return self\init_j8(...)
  error('No method init takes ' .. count .. ' arguments')
  return
Email.init__jdispatcher = Email.init
Email.getMimeMessage = =>
  return self.msg
Email.getDebugInfo = =>
  if self.isDebug
    return require('allbinary_java').to_string('More Logging Before This To Standard Out: ') .. require('allbinary_java').to_string(tostring(tostring(self.bs)))
  else
    return 'Debugging Is Off'
  return
Email.log = =>
  return require('allbinary_java').to_string('\nHashMap: ') .. require('allbinary_java').to_string(tostring(self\toHashMap()))
Email.toHashMap = =>
  jm_fn_7 = ->
    hashMap = StdUtil.getInstance()\createHashMap()
    hashMap\put(EmailData.SERVER, self.properties\get(Email.SMTP_HOST))
    addresses = self.msg\getFrom()
    if not rawequal(addresses, nil)
      for index = 0, (addresses.n or (#addresses)) - 1
        hashMap\put(EmailData.FROM, tostring(addresses[index + 1]))
    addresses = self.msg\getRecipients(Message.RecipientType.TO)
    if not rawequal(addresses, nil)
      for index = 0, (addresses.n or (#addresses)) - 1
        hashMap\put(EmailData.TO, tostring(addresses[index + 1]))
    addresses = self.msg\getRecipients(Message.RecipientType.CC)
    if not rawequal(addresses, nil)
      for index = 0, (addresses.n or (#addresses)) - 1
        hashMap\put(EmailData.CC, tostring(addresses[index + 1]))
    addresses = self.msg\getRecipients(Message.RecipientType.BCC)
    if not rawequal(addresses, nil)
      for index = 0, (addresses.n or (#addresses)) - 1
        hashMap\put(EmailData.BCC, tostring(addresses[index + 1]))
    hashMap\put(EmailData.SUBJECT, self.msg\getSubject())
    mimeMultipart = self.msg\getContent()
    if not rawequal(mimeMultipart, nil)
      for index = 0, mimeMultipart\getCount() - 1
        content = mimeMultipart\getBodyPart(index)\getContent()
        hashMap\put(EmailData.CONTENT, content)
    do
      return '__jreturn', hashMap
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'toHashMap()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
Email.toXmlNode = (document) =>
  node = ModDomHelper.createNameValueNodes(document, EmailData.NAME, self\toHashMap())
  return node
Email.toXmlDoc = =>
  error(require('java.lang.Exception').new(CommonStrings.getInstance().NOT_IMPLEMENTED), 0)
  return
Email.DEBUG = 'mail.debug'
Email.SMTP_HOST = 'mail.smtp.host'
Email.SMTP_PORT = 'mail.smtp.port'
Email.SMTP_USER = 'mail.smtp.user'
Email.SMTP_RETURN_ADDRESS = 'mail.from'
Email.SMTP_LOCAL_HOST = 'mail.smtp.localhost'
return Email

