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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
BasicUserRole = java_lazy('org.allbinary.business.user.role.BasicUserRole')
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
BasicUserRoleFactory.__index = BasicUserRoleFactory
BasicUserRoleFactory.className = 'BasicUserRoleFactory'
BasicUserRoleFactory.javaClassName = 'org.allbinary.business.user.role.BasicUserRoleFactory'
BasicUserRoleFactory._init_fields = =>
  self.INACTIVITYTIMEOUT_pBasicUserRoleFactory = 360000000
  self.CUSTOMERTIMEOUT_pBasicUserRoleFactory = 360000000
  self.CUSTOMERMAXSESSIONTIME_pBasicUserRoleFactory = 360000000
  self.MAXSESSIONTIME_pBasicUserRoleFactory = 360000000
  self.INSTALLER = BasicUserRole.new('Installer', 16, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.ADMINISTRATOR = BasicUserRole.new('Administrator', 0, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.CUSTOMER = BasicUserRole.new('CustomerUser', 'Customer User', 1, self.CUSTOMERTIMEOUT_pBasicUserRoleFactory, self.CUSTOMERMAXSESSIONTIME_pBasicUserRoleFactory)
  self.SUBSCRIBERCUSTOMER = BasicUserRole.new('SubscriberUser', 'Subscriber User', 2, self.CUSTOMERTIMEOUT_pBasicUserRoleFactory, self.CUSTOMERMAXSESSIONTIME_pBasicUserRoleFactory)
  self.WHOLESALECUSTOMER = BasicUserRole.new('WholesaleUser', 'Wholesale User', 3, self.CUSTOMERTIMEOUT_pBasicUserRoleFactory, self.CUSTOMERMAXSESSIONTIME_pBasicUserRoleFactory)
  self.STOREMANAGER = BasicUserRole.new('StoreManager', 'Store Manager', 4, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.PRODUCTMANAGER = BasicUserRole.new('ProductManager', 'Product Manager', 5, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.CUSTOMERMANAGER = BasicUserRole.new('UserManager', 'User Manager', 6, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.PAYMENTMANAGER = BasicUserRole.new('PaymentManager', 'Payment Manager', 7, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.ORDERMANAGER = BasicUserRole.new('OrderManager', 'Order Manager', 8, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.WEBMANAGER = BasicUserRole.new('WebManager', 'Web Manager', 9, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.REVIEWER = BasicUserRole.new('Reviewer', 10, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.SHIPPING = BasicUserRole.new('Shipping', 11, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.ADJUSTER = BasicUserRole.new('Adjuster', 12, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.WORKFLOWEDITOR = BasicUserRole.new('WorkFlowEditor', 'WorkFlow Editor', 13, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.WIZARD = BasicUserRole.new('WizardUser', 'Wizard User', 14, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
  self.VIEWEDITOR = BasicUserRole.new('ViewEditor', 'View Editor', 15, self.MAXSESSIONTIME_pBasicUserRoleFactory, self.INACTIVITYTIMEOUT_pBasicUserRoleFactory)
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

