update [User] set Email='', PhoneNumber=''
update Customer set Email='', CellPhone='', HomePhone='', CCEmail=''
update CustomerContact set Email='', Phone=''
update Vendor set PhoneNumber='', FaxNumber='', EmailAddress=''
update QBSettings set DefaultSync=0
delete from CompanyIntegration
update QBSettings set DefaultSync=0, Enable=0, Environment='sandbox', RedirectUrl='http://localhost/api/QBSetting/QuickBookLogin'
delete from GoogleCalendarSetting
update Company set Email='', PhoneNumber='', FaxNumber=''
Delete From ZentactConfiguration
Delete From ZentactMerchantStore
Delete From MerchantTerminal
delete from TightSettings
delete from TightEntityMapping
update customer set TightClientId = null, TightVendorID = null
update Invoice set TightInvoiceId =null
update Vendor set TightVendorID = null
update [User] set TightVendorID = null
update PurchaseOrder set TightBillID = null
update OrderMaterial set TightBillID = null
update ServiceType set TightBillID = null
update InvoiceSalesman set TightBillID = null
update ReferralPayment  set TightBillID = null,TightExpenseID = null
UPDATE Location SET TightBusinessID = NULL
UPDATE CustomerPayments  SET TightCustomerPaymentID = NULL
update PurchaseOrderPartiallyPayment set TightExpenseID = null
update ContractorPayment set TightExpenseID = null
update ContractorPaymentHistory set TightExpenseID = null
update SalesmanPayment set TightExpenseID = null
update SalesmanPaymentHistory set TightExpenseID = null
update OrderMaterialPayment  set TightExpenseID = null
update OrderMaterialPaymentHistory set TightExpenseID = null

