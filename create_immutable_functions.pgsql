CREATE FUNCTION sys.concat_immutable_fz(VARIADIC args text[])
/*Used on table Customer.Fullname*/
RETURNS text
AS $$
DECLARE
    result text := '';
    i int;
BEGIN
    FOR i IN array_lower(args, 1)..array_upper(args, 1) LOOP
        IF args[i] IS NOT NULL THEN
            result := result || args[i];
        END IF;
    END LOOP;
    RETURN result;
END;
$$ LANGUAGE plpgsql IMMUTABLE;


CREATE FUNCTION sys.sum_immutable_fz(VARIADIC nums numeric[])
/*Used on table InvoiceBalance.NewBalance*/
RETURNS numeric
AS $$
DECLARE
    result numeric := 0;
    i int;
BEGIN
    FOR i IN array_lower(nums, 1)..array_upper(nums, 1) LOOP
        IF nums[i] IS NOT NULL THEN
            result := result + nums[i];
        END IF;
    END LOOP;
    RETURN result;
END;
$$ LANGUAGE plpgsql IMMUTABLE;


CREATE OR REPLACE FUNCTION sys.total_sales_discount_fz(is_custom_total int, total_sale numeric, discount numeric)
/*Used on table InvoiceHistory.TotalSalesDiscount*/
RETURNS numeric
AS $$
BEGIN
    IF is_custom_total = 1 THEN
        RETURN COALESCE(total_sale, 0) - COALESCE(discount, 0);
    ELSE
        RETURN total_sale;
    END IF;
END;
$$ LANGUAGE plpgsql IMMUTABLE;



CREATE FUNCTION sys.in_prefix_action_fz(product_id int, invoice_id int, action_text text)
/*Used on table InvoiceNotification.action*/
RETURNS text
AS $$
BEGIN
    IF product_id IS NOT NULL THEN
        RETURN 'product ' || action_text;
    ELSIF invoice_id IS NOT NULL THEN
        RETURN 'invoice ' || action_text;
    ELSE
        RETURN 'quote ' || action_text;
    END IF;
END;
$$ LANGUAGE plpgsql IMMUTABLE;


CREATE FUNCTION sys.address_fulladdress_fz(
    street_number text,
    address1 text,
    address2 text,
    city text,
    state text,
    zip text,
    zip2 text
)
/*Used on table Address.FullAddress*/
RETURNS text
AS $$
DECLARE
    result text := '';
BEGIN
    -- Street Number
    IF street_number IS NOT NULL AND street_number <> '' THEN
        result := result || street_number || ' ';
    END IF;

    -- Address1
    IF address1 IS NOT NULL AND address1 <> '' THEN
        result := result || address1 || ', ';
    END IF;

    -- Address2
    IF address2 IS NOT NULL AND address2 <> '' THEN
        result := result || address2 || ' ';
    END IF;

    -- City
    IF city IS NOT NULL AND city <> '' THEN
        result := result || city || ', ';
    END IF;

    -- State
    IF state IS NOT NULL AND state <> '' THEN
        result := result || state || ' ';
    END IF;

    -- Zip
    IF zip IS NOT NULL AND zip <> '' THEN
        result := result || zip;
    END IF;

    -- Zip2
    IF zip2 IS NOT NULL AND zip2 <> '' THEN
        result := result || '-' || zip2;
    END IF;

    RETURN result;
END;
$$ LANGUAGE plpgsql IMMUTABLE;