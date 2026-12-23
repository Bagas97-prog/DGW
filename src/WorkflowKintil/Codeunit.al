codeunit 50205 Workflow
{

    [ServiceEnabled]
    procedure CreateCustomer(
        CustomerName: Text[100];
        ParentCustomerCode: Code[20];
        CreditLimitLCY: Decimal;
        Incoterm: Code[10];
        Pkp: Boolean;
        PajakName: Text[100];
        PajakAddress: Text[250];
        PajakAddressCode: Code[10];
        NoKTP: Code[20];
        Jalan: Text[100];
        Blok: Text[50];
        NoBlok: Text[50];
        Rt: Text[10];
        Rw: Text[10];
        Kecamatan: Text[50];
        Kelurahan: Text[50];
        Kabupaten: Text[50];
        Provinsi: Text[50];
        Address: Text[100];
        Address2: Text[50];
        City: Text[30];
        PostCode: Code[20];
        PhoneNo: Text[30];
        Country: Code[10];
        ContactName: Text[100];
        BillToCustomer: Code[50];
        VatRegistrationNo: Text[20];
        GtsIDTKU: Text[6];
        GtsDocumentType: text[100];
        GenBusPostingGroup: Code[20];
        VatBusPostingGroup: Code[20];
        CustomerPostingGroup: Code[20];
        CurrencyCode: Code[10];
        PaymentTermsCode: Code[10];
        DimensionCustomerGroup: code[20];
        DimensionRegion: code[20]
    ): Text
    var
        Customer: Record Customer;
        DefDim: Record "Default Dimension";
    begin
        Customer.Init();
        Customer.Validate(Name, CustomerName);
        Customer.Validate("Parent Customer Code", ParentCustomerCode);
        Customer.Validate("Parent Cust", ParentCustomerCode);
        Customer.Validate("Credit Limit (LCY)", CreditLimitLCY);
        Customer.Validate("Incoterm Method Code", Incoterm);
        Customer.Validate(PKP, Pkp);
        Customer.Validate("Pajak Name", PajakName);
        Customer.Validate("Pajak Address", PajakAddress);
        Customer.Validate("Pajak Address Code", PajakAddressCode);
        Customer.Validate("No. KTP", NoKTP);
        Customer.Validate(Jalan, Jalan);
        Customer.Validate(Blok, Blok);
        Customer.Validate("No. Blok", NoBlok);
        Customer.Validate(RT, Rt);
        Customer.Validate(RW, Rw);
        Customer.Validate(Kecamatan, Kecamatan);
        Customer.Validate(Kelurahan, Kelurahan);
        Customer.Validate(Kabupaten, Kabupaten);
        Customer.Validate(Provinsi, Provinsi);
        Customer.Validate(Address, Address);
        Customer.Validate("Address 2", Address2);
        Customer.Validate(City, City);
        Customer.Validate("Post Code", PostCode);
        Customer.Validate("Phone No.", PhoneNo);
        Customer.Validate("Country/Region Code", Country);
        Customer.Validate(Contact, ContactName);
        Customer.Validate("Bill-to Customer No.", CopyStr(BillToCustomer, 1, 20));
        Customer.Validate("VAT Registration No.", vatRegistrationNo);
        Customer.Validate("GTS ID TKU", GtsIDTKU);
        // Customer.Validate("GTS Document Type", GtsDocumentType);
        Customer.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
        Customer.Validate("VAT Bus. Posting Group", VATBusPostingGroup);
        Customer.Validate("Customer Posting Group", CustomerPostingGroup);
        Customer.Validate("Currency Code", CurrencyCode);
        Customer.Validate("Payment Terms Code", PaymentTermsCode);
        Customer.Insert(true);
        if DimensionCustomerGroup <> '' then begin
            DefDim.Init();
            DefDim.Validate("Table ID", 18);
            DefDim.Validate("No.", Customer."No.");
            DefDim.Validate("Dimension Code", 'CUSTGROUP');
            DefDim.Validate("Dimension Value Code", DimensionCustomerGroup);
            DefDim.Insert(true);
        end;
        if DimensionRegion <> '' then begin
            DefDim.Init();
            DefDim.Validate("Table ID", 18);
            DefDim.Validate("No.", Customer."No.");
            DefDim.Validate("Dimension Code", 'REGION');
            DefDim.Validate("Dimension Value Code", DimensionRegion);
            DefDim.Insert(true);
        end;
        exit(StrSubstNo('Customer successfully created. Customer No.: %1', Customer."No."));
    end;

    [ServiceEnabled]
    procedure GetAllCustomer(): Record Customer
    var
        Customer: Record Customer;
    begin
        Customer.Reset();
        Customer.SetRange(Blocked, Customer.Blocked::" ");
        Customer.FindSet();
        exit(Customer);
    end;

    [ServiceEnabled]
    procedure CreateItem(
        ItemCode: Code[20];
        Description: Text[100];
        Description2: Text[100]; // Not Mandatory
        BaseUom: Code[10];
        GenProdPostingGroup: Code[20];
        VatProdPostingGroup: Code[20];
        InventoryPostingGroup: Code[20];
        PriceIncludingVAT: Boolean;
        ReplenishmentSystem: text[100]; // Opsinya cuma Assembly, Purchase, Prod. Order. Tidak ada blank. Jadi harus diisi salah satu.
                                        // ReplenishmentSystem: text[100]; // Opsinya cuma Assembly, Purchase, Prod. Order. Tidak ada blank. Jadi harus diisi salah satu.
        ItemTrackingCode: Code[10];
        DimensionItemGroup: code[20]; // Not Mandatory
        DimensionProduct: code[20]; // Not Mandatory
        DimensionProductClass: code[20]; // Not Mandatory
        DimensionBahanAktif: code[20] // Not Mandatory
    ): Text
    var
        Item: Record Item;
        DefDim: Record "Default Dimension";
        ItemUom: Record "Item Unit of Measure";
    begin
        if Item.Get(ItemCode) then
            Error('Item %1 already exists.', ItemCode);
        Item.Init();
        Item.Validate("No.", ItemCode);
        Item.Validate("Description", Description);
        Item.Validate("Description 2", Description2);
        Item.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
        Item.Validate("VAT Prod. Posting Group", VatProdPostingGroup);
        Item.Validate("Inventory Posting Group", InventoryPostingGroup);
        Item.Validate("Price Includes VAT", PriceIncludingVAT);
        if ReplenishmentSystem = 'Assembly' then
            Item.Validate("Replenishment System", Item."Replenishment System"::Assembly)
        else if ReplenishmentSystem = 'Purchase' then
            Item.Validate("Replenishment System", Item."Replenishment System"::Purchase)
        else if ReplenishmentSystem = 'Prod. Order' then
            Item.Validate("Replenishment System", Item."Replenishment System"::"Prod. Order")
        else
            Error('Invalid Replenishment System. Must be Assembly, Purchase, or Prod. Order.');
        Item.Validate("Item Tracking Code", ItemTrackingCode);
        Item.Insert(true);
        ItemUom.init();
        ItemUom.Validate("Item No.", Item."No.");
        ItemUom.Validate(Code, BaseUom);
        ItemUom.Validate("Qty. per Unit of Measure", 1);
        ItemUom.Insert(true);
        Item.Get(ItemCode);
        Item.Validate("Base Unit of Measure", BaseUom);
        Item.Validate("Sales Unit of Measure", BaseUom);
        Item.Validate("Purch. Unit of Measure", BaseUom);
        Item.Modify(true);
        if DimensionItemGroup <> '' then begin
            DefDim.Init();
            DefDim.Validate("Table ID", 27);
            DefDim.Validate("No.", Item."No.");
            DefDim.Validate("Dimension Code", 'ITEMGROUP');
            DefDim.Validate("Dimension Value Code", DimensionItemGroup);
            DefDim.Insert(true);
        end;
        if DimensionProduct <> '' then begin
            DefDim.Init();
            DefDim.Validate("Table ID", 27);
            DefDim.Validate("No.", Item."No.");
            DefDim.Validate("Dimension Code", 'PRODUCT');
            DefDim.Validate("Dimension Value Code", DimensionProduct);
            DefDim.Insert(true);
        end;
        if DimensionProductClass <> '' then begin
            DefDim.Init();
            DefDim.Validate("Table ID", 27);
            DefDim.Validate("No.", Item."No.");
            DefDim.Validate("Dimension Code", 'PRODUCTCLASS');
            DefDim.Validate("Dimension Value Code", DimensionProductClass);
            DefDim.Insert(true);
        end;
        if DimensionBahanAktif <> '' then begin
            DefDim.Init();
            DefDim.Validate("Table ID", 27);
            DefDim.Validate("No.", Item."No.");
            DefDim.Validate("Dimension Code", 'BAHANAKTIF');
            DefDim.Validate("Dimension Value Code", DimensionBahanAktif);
            DefDim.Insert(true);
        end;
        exit(StrSubstNo('Item successfully created. Item No.: %1', Item."No."));
    end;

    [ServiceEnabled]
    procedure CreateItemUom(ItemCode: Code[20]; UomCode: Code[10]; QtyPerUom: Decimal): Text
    var
        Item: Record Item;
        DefDim: Record "Default Dimension";
        ItemUom: Record "Item Unit of Measure";
    begin
        ItemUom.init();
        ItemUom.Validate("Item No.", ItemCode);
        ItemUom.Validate(Code, UomCode);
        ItemUom.Validate("Qty. per Unit of Measure", QtyPerUom);
        ItemUom.Insert(true);
        exit(StrSubstNo('Item UOM successfully created. Item No.: %1, UOM Code: %2', ItemCode, UomCode));
    end;
}