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
-- package org.allbinary.business.user.role
BasicUserRoleFactory = {}
package.loaded['org.allbinary.business.user.role.BasicUserRoleFactory'] = BasicUserRoleFactory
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
BasicUserRole = java_lazy('org.allbinary.business.user.role.BasicUserRole')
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
BasicUserRoleFactory.__index = BasicUserRoleFactory
BasicUserRoleFactory.className = 'BasicUserRoleFactory'
BasicUserRoleFactory.javaClassName = 'org.allbinary.business.user.role.BasicUserRoleFactory'
BasicUserRoleFactory._init_fields = =>
  self.INACTIVITYTIMEOUT = 360000000
  self.CUSTOMERTIMEOUT = 360000000
  self.CUSTOMERMAXSESSIONTIME = 360000000
  self.MAXSESSIONTIME = 360000000
  self.INSTALLER = BasicUserRole.new('Installer', 16, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.ADMINISTRATOR = BasicUserRole.new('Administrator', 0, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.CUSTOMER = BasicUserRole.new('CustomerUser', 'Customer User', 1, self.CUSTOMERTIMEOUT, self.CUSTOMERMAXSESSIONTIME)
  self.SUBSCRIBERCUSTOMER = BasicUserRole.new('SubscriberUser', 'Subscriber User', 2, self.CUSTOMERTIMEOUT, self.CUSTOMERMAXSESSIONTIME)
  self.WHOLESALECUSTOMER = BasicUserRole.new('WholesaleUser', 'Wholesale User', 3, self.CUSTOMERTIMEOUT, self.CUSTOMERMAXSESSIONTIME)
  self.STOREMANAGER = BasicUserRole.new('StoreManager', 'Store Manager', 4, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.PRODUCTMANAGER = BasicUserRole.new('ProductManager', 'Product Manager', 5, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.CUSTOMERMANAGER = BasicUserRole.new('UserManager', 'User Manager', 6, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.PAYMENTMANAGER = BasicUserRole.new('PaymentManager', 'Payment Manager', 7, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.ORDERMANAGER = BasicUserRole.new('OrderManager', 'Order Manager', 8, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.WEBMANAGER = BasicUserRole.new('WebManager', 'Web Manager', 9, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.REVIEWER = BasicUserRole.new('Reviewer', 10, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.SHIPPING = BasicUserRole.new('Shipping', 11, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.ADJUSTER = BasicUserRole.new('Adjuster', 12, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.WORKFLOWEDITOR = BasicUserRole.new('WorkFlowEditor', 'WorkFlow Editor', 13, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.WIZARD = BasicUserRole.new('WizardUser', 'Wizard User', 14, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  self.VIEWEDITOR = BasicUserRole.new('ViewEditor', 'View Editor', 15, self.MAXSESSIONTIME, self.INACTIVITYTIMEOUT)
  return
BasicUserRoleFactory._jinit = (self) ->
  BasicUserRoleFactory._init_fields(self)
  return self
BasicUserRoleFactory.new = ->
  return BasicUserRoleFactory._jinit(setmetatable({}, BasicUserRoleFactory))
BasicUserRoleFactory.getInstance = ->
  return BasicUserRoleFactory.instance_f
BasicUserRoleFactory.instance_f = BasicUserRoleFactory.new()
return BasicUserRoleFactory

