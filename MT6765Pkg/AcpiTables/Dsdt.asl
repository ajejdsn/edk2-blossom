/** @file
  Minimal MT6765 DSDT.
**/

#include "ArmPlatform.h"

DefinitionBlock("DsdtTable.aml", "DSDT", 1, "MTK   ", "MT6765", EFI_ACPI_ARM_OEM_REVISION) {
  Scope(_SB) {
    Method (_OSC, 4, Serialized) {
      CreateDWordField (Arg3, 0x00, STS0)
      CreateDWordField (Arg3, 0x04, CAP0)
      Return (Arg3)
    }

    Device (CPU0) { Name (_HID, "ACPI0007") Name (_UID, 0) }

    // Board-local ID shared with msdc.inf. Polled I/O.
    Device (SDC0) {
      Name (_HID, "MTK9000")
      Name (_UID, Zero)
      Name (_CCA, Zero)
      Name (_CRS, ResourceTemplate () {
        Memory32Fixed (ReadWrite, 0x11230000, 0x10000)
      })
    }
  }
}
