# Endpoint catalog

Each function takes the client, the path arguments in URL order, a
body when applicable, and optional query parameters as a keyword list or map.

Send JSON bodies with the provider's envelope, such as `%{data: %{name: "Rossi"}}`.
Use `nil` to omit an optional JSON body. For uploads, pass Req multipart fields.

| Module | Function and arguments after client | HTTP | Path |
| --- | --- | --- | --- |
| `ExFattureincloud.Archive` | `list_archive_documents(company_id, opts)` | GET | `/c/{company_id}/archive` |
| `ExFattureincloud.Archive` | `create_archive_document(company_id, body, opts)` | POST | `/c/{company_id}/archive` |
| `ExFattureincloud.Archive` | `upload_archive_document_attachment(company_id, body, opts)` | POST | `/c/{company_id}/archive/attachment` |
| `ExFattureincloud.Archive` | `delete_archive_document(company_id, document_id, opts)` | DELETE | `/c/{company_id}/archive/{document_id}` |
| `ExFattureincloud.Archive` | `get_archive_document(company_id, document_id, opts)` | GET | `/c/{company_id}/archive/{document_id}` |
| `ExFattureincloud.Archive` | `modify_archive_document(company_id, document_id, body, opts)` | PUT | `/c/{company_id}/archive/{document_id}` |
| `ExFattureincloud.IssuedDocuments` | `list_bin_issued_documents(company_id, opts)` | GET | `/c/{company_id}/bin/issued_documents` |
| `ExFattureincloud.IssuedDocuments` | `delete_bin_issued_document(company_id, document_id, opts)` | DELETE | `/c/{company_id}/bin/issued_documents/{document_id}` |
| `ExFattureincloud.IssuedDocuments` | `get_bin_issued_document(company_id, document_id, opts)` | GET | `/c/{company_id}/bin/issued_documents/{document_id}` |
| `ExFattureincloud.IssuedDocuments` | `recover_bin_issued_document(company_id, document_id, opts)` | POST | `/c/{company_id}/bin/issued_documents/{document_id}/recover` |
| `ExFattureincloud.ReceivedDocuments` | `list_bin_received_documents(company_id, opts)` | GET | `/c/{company_id}/bin/received_documents` |
| `ExFattureincloud.ReceivedDocuments` | `delete_bin_received_document(company_id, document_id, opts)` | DELETE | `/c/{company_id}/bin/received_documents/{document_id}` |
| `ExFattureincloud.ReceivedDocuments` | `get_bin_received_document(company_id, document_id, opts)` | GET | `/c/{company_id}/bin/received_documents/{document_id}` |
| `ExFattureincloud.ReceivedDocuments` | `recover_bin_received_document(company_id, document_id, opts)` | POST | `/c/{company_id}/bin/received_documents/{document_id}/recover` |
| `ExFattureincloud.Cashbook` | `list_cashbook_entries(company_id, opts)` | GET | `/c/{company_id}/cashbook` |
| `ExFattureincloud.Cashbook` | `create_cashbook_entry(company_id, body, opts)` | POST | `/c/{company_id}/cashbook` |
| `ExFattureincloud.Cashbook` | `delete_cashbook_entry(company_id, document_id, opts)` | DELETE | `/c/{company_id}/cashbook/{document_id}` |
| `ExFattureincloud.Cashbook` | `get_cashbook_entry(company_id, document_id, opts)` | GET | `/c/{company_id}/cashbook/{document_id}` |
| `ExFattureincloud.Cashbook` | `modify_cashbook_entry(company_id, document_id, body, opts)` | PUT | `/c/{company_id}/cashbook/{document_id}` |
| `ExFattureincloud.Companies` | `get_company_info(company_id, opts)` | GET | `/c/{company_id}/company/info` |
| `ExFattureincloud.Companies` | `get_company_plan_usage(company_id, opts)` | GET | `/c/{company_id}/company/plan_usage` |
| `ExFattureincloud.Emails` | `list_emails(company_id, opts)` | GET | `/c/{company_id}/emails` |
| `ExFattureincloud.Clients` | `list_clients(company_id, opts)` | GET | `/c/{company_id}/entities/clients` |
| `ExFattureincloud.Clients` | `create_client(company_id, body, opts)` | POST | `/c/{company_id}/entities/clients` |
| `ExFattureincloud.Clients` | `get_client_info(company_id, opts)` | GET | `/c/{company_id}/entities/clients/info` |
| `ExFattureincloud.Clients` | `delete_client(company_id, client_id, opts)` | DELETE | `/c/{company_id}/entities/clients/{client_id}` |
| `ExFattureincloud.Clients` | `get_client(company_id, client_id, opts)` | GET | `/c/{company_id}/entities/clients/{client_id}` |
| `ExFattureincloud.Clients` | `modify_client(company_id, client_id, body, opts)` | PUT | `/c/{company_id}/entities/clients/{client_id}` |
| `ExFattureincloud.Suppliers` | `list_suppliers(company_id, opts)` | GET | `/c/{company_id}/entities/suppliers` |
| `ExFattureincloud.Suppliers` | `create_supplier(company_id, body, opts)` | POST | `/c/{company_id}/entities/suppliers` |
| `ExFattureincloud.Suppliers` | `delete_supplier(company_id, supplier_id, opts)` | DELETE | `/c/{company_id}/entities/suppliers/{supplier_id}` |
| `ExFattureincloud.Suppliers` | `get_supplier(company_id, supplier_id, opts)` | GET | `/c/{company_id}/entities/suppliers/{supplier_id}` |
| `ExFattureincloud.Suppliers` | `modify_supplier(company_id, supplier_id, body, opts)` | PUT | `/c/{company_id}/entities/suppliers/{supplier_id}` |
| `ExFattureincloud.Companies` | `get_api_usage(company_id, opts)` | GET | `/c/{company_id}/info/api_usage` |
| `ExFattureincloud.Info` | `list_archive_categories(company_id, opts)` | GET | `/c/{company_id}/info/archive_categories` |
| `ExFattureincloud.Info` | `list_cost_centers(company_id, opts)` | GET | `/c/{company_id}/info/cost_centers` |
| `ExFattureincloud.Info` | `list_payment_accounts(company_id, opts)` | GET | `/c/{company_id}/info/payment_accounts` |
| `ExFattureincloud.Info` | `list_payment_methods(company_id, opts)` | GET | `/c/{company_id}/info/payment_methods` |
| `ExFattureincloud.Info` | `list_product_categories(company_id, opts)` | GET | `/c/{company_id}/info/product_categories` |
| `ExFattureincloud.Info` | `list_received_document_categories(company_id, opts)` | GET | `/c/{company_id}/info/received_document_categories` |
| `ExFattureincloud.Info` | `list_revenue_centers(company_id, opts)` | GET | `/c/{company_id}/info/revenue_centers` |
| `ExFattureincloud.Info` | `list_vat_types(company_id, opts)` | GET | `/c/{company_id}/info/vat_types` |
| `ExFattureincloud.IssuedDocuments` | `list_issued_documents(company_id, opts)` | GET | `/c/{company_id}/issued_documents` |
| `ExFattureincloud.IssuedDocuments` | `create_issued_document(company_id, body, opts)` | POST | `/c/{company_id}/issued_documents` |
| `ExFattureincloud.IssuedDocuments` | `upload_issued_document_attachment(company_id, body, opts)` | POST | `/c/{company_id}/issued_documents/attachment` |
| `ExFattureincloud.IssuedDocuments` | `get_issued_document_pre_create_info(company_id, opts)` | GET | `/c/{company_id}/issued_documents/info` |
| `ExFattureincloud.IssuedDocuments` | `join_issued_documents(company_id, opts)` | GET | `/c/{company_id}/issued_documents/join` |
| `ExFattureincloud.IssuedDocuments` | `get_new_issued_document_totals(company_id, body, opts)` | POST | `/c/{company_id}/issued_documents/totals` |
| `ExFattureincloud.IssuedDocuments` | `transform_issued_document(company_id, opts)` | GET | `/c/{company_id}/issued_documents/transform` |
| `ExFattureincloud.IssuedDocuments` | `delete_issued_document(company_id, document_id, opts)` | DELETE | `/c/{company_id}/issued_documents/{document_id}` |
| `ExFattureincloud.IssuedDocuments` | `get_issued_document(company_id, document_id, opts)` | GET | `/c/{company_id}/issued_documents/{document_id}` |
| `ExFattureincloud.IssuedDocuments` | `modify_issued_document(company_id, document_id, body, opts)` | PUT | `/c/{company_id}/issued_documents/{document_id}` |
| `ExFattureincloud.IssuedDocuments` | `delete_issued_document_attachment(company_id, document_id, opts)` | DELETE | `/c/{company_id}/issued_documents/{document_id}/attachment` |
| `ExFattureincloud.IssuedEInvoices` | `get_e_invoice_rejection_reason(company_id, document_id, opts)` | GET | `/c/{company_id}/issued_documents/{document_id}/e_invoice/error_reason` |
| `ExFattureincloud.IssuedEInvoices` | `send_e_invoice(company_id, document_id, body, opts)` | POST | `/c/{company_id}/issued_documents/{document_id}/e_invoice/send` |
| `ExFattureincloud.IssuedEInvoices` | `get_e_invoice_xml(company_id, document_id, opts)` | GET | `/c/{company_id}/issued_documents/{document_id}/e_invoice/xml` |
| `ExFattureincloud.IssuedEInvoices` | `verify_e_invoice_xml(company_id, document_id, opts)` | GET | `/c/{company_id}/issued_documents/{document_id}/e_invoice/xml_verify` |
| `ExFattureincloud.IssuedDocuments` | `get_email_data(company_id, document_id, opts)` | GET | `/c/{company_id}/issued_documents/{document_id}/email` |
| `ExFattureincloud.IssuedDocuments` | `schedule_email(company_id, document_id, body, opts)` | POST | `/c/{company_id}/issued_documents/{document_id}/email` |
| `ExFattureincloud.IssuedDocuments` | `get_existing_issued_document_totals(company_id, document_id, body, opts)` | POST | `/c/{company_id}/issued_documents/{document_id}/totals` |
| `ExFattureincloud.PriceLists` | `get_price_lists(company_id, opts)` | GET | `/c/{company_id}/price_lists` |
| `ExFattureincloud.PriceLists` | `get_price_list_items(company_id, price_list_id, opts)` | GET | `/c/{company_id}/price_lists/{price_list_id}/items` |
| `ExFattureincloud.Products` | `list_products(company_id, opts)` | GET | `/c/{company_id}/products` |
| `ExFattureincloud.Products` | `create_product(company_id, body, opts)` | POST | `/c/{company_id}/products` |
| `ExFattureincloud.Products` | `delete_product(company_id, product_id, opts)` | DELETE | `/c/{company_id}/products/{product_id}` |
| `ExFattureincloud.Products` | `get_product(company_id, product_id, opts)` | GET | `/c/{company_id}/products/{product_id}` |
| `ExFattureincloud.Products` | `modify_product(company_id, product_id, body, opts)` | PUT | `/c/{company_id}/products/{product_id}` |
| `ExFattureincloud.Receipts` | `list_receipts(company_id, opts)` | GET | `/c/{company_id}/receipts` |
| `ExFattureincloud.Receipts` | `create_receipt(company_id, body, opts)` | POST | `/c/{company_id}/receipts` |
| `ExFattureincloud.Receipts` | `get_receipt_pre_create_info(company_id, opts)` | GET | `/c/{company_id}/receipts/info` |
| `ExFattureincloud.Receipts` | `get_receipts_monthly_totals(company_id, opts)` | GET | `/c/{company_id}/receipts/monthly_totals` |
| `ExFattureincloud.Receipts` | `delete_receipt(company_id, document_id, opts)` | DELETE | `/c/{company_id}/receipts/{document_id}` |
| `ExFattureincloud.Receipts` | `get_receipt(company_id, document_id, opts)` | GET | `/c/{company_id}/receipts/{document_id}` |
| `ExFattureincloud.Receipts` | `modify_receipt(company_id, document_id, body, opts)` | PUT | `/c/{company_id}/receipts/{document_id}` |
| `ExFattureincloud.ReceivedDocuments` | `list_received_documents(company_id, opts)` | GET | `/c/{company_id}/received_documents` |
| `ExFattureincloud.ReceivedDocuments` | `create_received_document(company_id, body, opts)` | POST | `/c/{company_id}/received_documents` |
| `ExFattureincloud.ReceivedDocuments` | `upload_received_document_attachment(company_id, body, opts)` | POST | `/c/{company_id}/received_documents/attachment` |
| `ExFattureincloud.ReceivedDocuments` | `get_received_document_pre_create_info(company_id, opts)` | GET | `/c/{company_id}/received_documents/info` |
| `ExFattureincloud.ReceivedDocuments` | `list_pending_received_documents(company_id, opts)` | GET | `/c/{company_id}/received_documents/pending` |
| `ExFattureincloud.ReceivedDocuments` | `get_pending_received_document(company_id, document_id, opts)` | GET | `/c/{company_id}/received_documents/pending/{document_id}` |
| `ExFattureincloud.ReceivedDocuments` | `get_new_received_document_totals(company_id, body, opts)` | POST | `/c/{company_id}/received_documents/totals` |
| `ExFattureincloud.ReceivedDocuments` | `delete_received_document(company_id, document_id, opts)` | DELETE | `/c/{company_id}/received_documents/{document_id}` |
| `ExFattureincloud.ReceivedDocuments` | `get_received_document(company_id, document_id, opts)` | GET | `/c/{company_id}/received_documents/{document_id}` |
| `ExFattureincloud.ReceivedDocuments` | `modify_received_document(company_id, document_id, body, opts)` | PUT | `/c/{company_id}/received_documents/{document_id}` |
| `ExFattureincloud.ReceivedDocuments` | `delete_received_document_attachment(company_id, document_id, opts)` | DELETE | `/c/{company_id}/received_documents/{document_id}/attachment` |
| `ExFattureincloud.ReceivedDocuments` | `get_existing_received_document_totals(company_id, document_id, body, opts)` | POST | `/c/{company_id}/received_documents/{document_id}/totals` |
| `ExFattureincloud.Settings` | `create_payment_account(company_id, body, opts)` | POST | `/c/{company_id}/settings/payment_accounts` |
| `ExFattureincloud.Settings` | `delete_payment_account(company_id, payment_account_id, opts)` | DELETE | `/c/{company_id}/settings/payment_accounts/{payment_account_id}` |
| `ExFattureincloud.Settings` | `get_payment_account(company_id, payment_account_id, opts)` | GET | `/c/{company_id}/settings/payment_accounts/{payment_account_id}` |
| `ExFattureincloud.Settings` | `modify_payment_account(company_id, payment_account_id, body, opts)` | PUT | `/c/{company_id}/settings/payment_accounts/{payment_account_id}` |
| `ExFattureincloud.Settings` | `create_payment_method(company_id, body, opts)` | POST | `/c/{company_id}/settings/payment_methods` |
| `ExFattureincloud.Settings` | `delete_payment_method(company_id, payment_method_id, opts)` | DELETE | `/c/{company_id}/settings/payment_methods/{payment_method_id}` |
| `ExFattureincloud.Settings` | `get_payment_method(company_id, payment_method_id, opts)` | GET | `/c/{company_id}/settings/payment_methods/{payment_method_id}` |
| `ExFattureincloud.Settings` | `modify_payment_method(company_id, payment_method_id, body, opts)` | PUT | `/c/{company_id}/settings/payment_methods/{payment_method_id}` |
| `ExFattureincloud.Settings` | `get_tax_profile(company_id, opts)` | GET | `/c/{company_id}/settings/tax_profile` |
| `ExFattureincloud.Settings` | `list_templates(company_id, opts)` | GET | `/c/{company_id}/settings/templates` |
| `ExFattureincloud.Settings` | `get_template(company_id, template_id, opts)` | GET | `/c/{company_id}/settings/templates/{template_id}` |
| `ExFattureincloud.Settings` | `create_vat_type(company_id, body, opts)` | POST | `/c/{company_id}/settings/vat_types` |
| `ExFattureincloud.Settings` | `delete_vat_type(company_id, vat_type_id, opts)` | DELETE | `/c/{company_id}/settings/vat_types/{vat_type_id}` |
| `ExFattureincloud.Settings` | `get_vat_type(company_id, vat_type_id, opts)` | GET | `/c/{company_id}/settings/vat_types/{vat_type_id}` |
| `ExFattureincloud.Settings` | `modify_vat_type(company_id, vat_type_id, body, opts)` | PUT | `/c/{company_id}/settings/vat_types/{vat_type_id}` |
| `ExFattureincloud.Webhooks` | `list_webhooks_subscriptions(company_id, opts)` | GET | `/c/{company_id}/subscriptions` |
| `ExFattureincloud.Webhooks` | `create_webhooks_subscription(company_id, body, opts)` | POST | `/c/{company_id}/subscriptions` |
| `ExFattureincloud.Webhooks` | `delete_webhooks_subscription(company_id, subscription_id, opts)` | DELETE | `/c/{company_id}/subscriptions/{subscription_id}` |
| `ExFattureincloud.Webhooks` | `get_webhooks_subscription(company_id, subscription_id, opts)` | GET | `/c/{company_id}/subscriptions/{subscription_id}` |
| `ExFattureincloud.Webhooks` | `modify_webhooks_subscription(company_id, subscription_id, body, opts)` | PUT | `/c/{company_id}/subscriptions/{subscription_id}` |
| `ExFattureincloud.Webhooks` | `verify_webhooks_subscription(company_id, subscription_id, body, opts)` | POST | `/c/{company_id}/subscriptions/{subscription_id}/verify` |
| `ExFattureincloud.Taxes` | `list_f24(company_id, opts)` | GET | `/c/{company_id}/taxes` |
| `ExFattureincloud.Taxes` | `create_f24(company_id, body, opts)` | POST | `/c/{company_id}/taxes` |
| `ExFattureincloud.Taxes` | `upload_f24_attachment(company_id, body, opts)` | POST | `/c/{company_id}/taxes/attachment` |
| `ExFattureincloud.Taxes` | `delete_f24(company_id, document_id, opts)` | DELETE | `/c/{company_id}/taxes/{document_id}` |
| `ExFattureincloud.Taxes` | `get_f24(company_id, document_id, opts)` | GET | `/c/{company_id}/taxes/{document_id}` |
| `ExFattureincloud.Taxes` | `modify_f24(company_id, document_id, body, opts)` | PUT | `/c/{company_id}/taxes/{document_id}` |
| `ExFattureincloud.Taxes` | `delete_f24_attachment(company_id, document_id, opts)` | DELETE | `/c/{company_id}/taxes/{document_id}/attachment` |
| `ExFattureincloud.Info` | `list_cities(opts)` | GET | `/info/cities` |
| `ExFattureincloud.Info` | `list_countries(opts)` | GET | `/info/countries` |
| `ExFattureincloud.Info` | `list_currencies(opts)` | GET | `/info/currencies` |
| `ExFattureincloud.Info` | `list_detailed_countries(opts)` | GET | `/info/detailed_countries` |
| `ExFattureincloud.Info` | `list_delivery_notes_default_causals(opts)` | GET | `/info/dn_causals` |
| `ExFattureincloud.Info` | `list_languages(opts)` | GET | `/info/languages` |
| `ExFattureincloud.Info` | `list_units_of_measure(opts)` | GET | `/info/measures` |
| `ExFattureincloud.Info` | `list_default_templates(opts)` | GET | `/info/templates` |
| `ExFattureincloud.User` | `list_user_companies(opts)` | GET | `/user/companies` |
| `ExFattureincloud.User` | `get_user_info(opts)` | GET | `/user/info` |
