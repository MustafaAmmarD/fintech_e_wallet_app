# Phase 4: Send Money (Transfers)

This document tracks the implementation of Phase 4 of the E-Wallet App. In this phase, we implement the money transfer flows: selecting a transfer type, specifying a recipient, entering an amount, and visualizing the transfer limits.

## 1. Objectives

- **Bottom Sheet:** Create the initial transfer type selection (Client, Local Network, Non-Client, Exchange).
- **Transfer Form:** Build the UI for selecting a recipient, amount, and currency.
- **Preview & Confirm:** Provide fee breakdown and confirm logic before submitting.
- **Execution:** Call the execution backend endpoint (via Dio) with error handling.

## 2. Screens to Implement (`lib/features/transfer/ui/`)

1. `TransferBottomSheet`: The bottom drawer containing the four routing options for moving funds.
2. `TransferScreen`: The primary input screen for executing a transfer.
3. `TransferPreviewScreen` (or dialog): Showing cost breakdown and fees before finalization.

## 3. Logical Components (`lib/features/transfer/logic/`)

- `TransferCubit`: Manages the state from entering numbers to sending the HTTP request and parsing the result.
- `TransferState`: Contains `initial`, `loading`, `preview`, `success`, `error`.
- `TransferRepository`: Direct interfacing with the backend via Dio endpoints (`/transfers/preview` and `/transfers/execute`).

## 4. Current Status

- [ ] Starting the `TransferBottomSheet` visually matching the `transfer-sheet` HTML section.
