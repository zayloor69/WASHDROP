# Implementation Plan - Input Formatting

This plan focuses on enhancing the user experience by adding automatic formatting for Indonesian phone numbers during registration and Indonesian currency for wallet top-ups.

## User Review Required

> [!NOTE]
> The phone number formatter will automatically convert a leading '0' to '+62 ' and apply a standard Indonesian format (e.g., `+62 812-3456-7890`).
> The currency formatter will apply thousands separators (using `id_ID` locale) as the user types in the Top-up dialog.

## Proposed Changes

### 1. New Utility Widget
#### [NEW] [custom_formatters.dart](file:///C:/Users/Fawwaz/Documents/1/lib/widgets/custom_formatters.dart)
- `IndonesianPhoneFormatter`: Handles '+62' conversion and dash-separation for phone numbers.
- `IndonesianCurrencyFormatter`: Handles thousands separators (e.g., `10.000`) for currency input.

### 2. Registration Enhancements
#### [MODIFY] [register_screen.dart](file:///C:/Users/Fawwaz/Documents/1/lib/screens/auth/register_screen.dart)
- Import the custom formatters.
- Apply `IndonesianPhoneFormatter` to the `inputFormatters` property of the phone number `TextField`.

### 3. Wallet Enhancements
#### [MODIFY] [wallet_screen.dart](file:///C:/Users/Fawwaz/Documents/1/lib/screens/main/wallet_screen.dart)
- Import the custom formatters.
- Apply `IndonesianCurrencyFormatter` to the `inputFormatters` property of the top-up amount `TextField`.
- Ensure the parsing logic in the "Lanjut Pembayaran" button correctly handles the formatted string (removes separators before converting to `double`).

## Verification Plan

### Manual Verification
1. **Phone Number**:
    - Go to Register.
    - Type '0'. Verify it immediately changes to '+62 '.
    - Continue typing numbers. Verify it formats as `+62 XXX-XXXX-XXXX`.
2. **Top-up Currency**:
    - Go to Wallet -> Top up.
    - Type '10000'. Verify it displays as `10.000`.
    - Type '1000000'. Verify it displays as `1.000.000`.
    - Click "Lanjut Pembayaran" and verify the QRIS popup shows the correct amount.
