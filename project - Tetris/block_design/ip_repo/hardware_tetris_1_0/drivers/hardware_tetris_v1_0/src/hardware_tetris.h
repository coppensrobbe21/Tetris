
#ifndef HARDWARE_TETRIS_H
#define HARDWARE_TETRIS_H


/****************** Include Files ********************/
#include "xil_types.h"
#include "xstatus.h"

#define HARDWARE_TETRIS_S00_AXI_SLV_REG0_OFFSET 0
#define HARDWARE_TETRIS_S00_AXI_SLV_REG1_OFFSET 4
#define HARDWARE_TETRIS_S00_AXI_SLV_REG2_OFFSET 8
#define HARDWARE_TETRIS_S00_AXI_SLV_REG3_OFFSET 12


/**************************** Type Definitions *****************************/
/**
 *
 * Write a value to a HARDWARE_TETRIS register. A 32 bit write is performed.
 * If the component is implemented in a smaller width, only the least
 * significant data is written.
 *
 * @param   BaseAddress is the base address of the HARDWARE_TETRISdevice.
 * @param   RegOffset is the register offset from the base to write to.
 * @param   Data is the data written to the register.
 *
 * @return  None.
 *
 * @note
 * C-style signature:
 * 	void HARDWARE_TETRIS_mWriteReg(u32 BaseAddress, unsigned RegOffset, u32 Data)
 *
 */
#define HARDWARE_TETRIS_mWriteReg(BaseAddress, RegOffset, Data) \
  	Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))

/**
 *
 * Read a value from a HARDWARE_TETRIS register. A 32 bit read is performed.
 * If the component is implemented in a smaller width, only the least
 * significant data is read from the register. The most significant data
 * will be read as 0.
 *
 * @param   BaseAddress is the base address of the HARDWARE_TETRIS device.
 * @param   RegOffset is the register offset from the base to write to.
 *
 * @return  Data is the data from the register.
 *
 * @note
 * C-style signature:
 * 	u32 HARDWARE_TETRIS_mReadReg(u32 BaseAddress, unsigned RegOffset)
 *
 */
#define HARDWARE_TETRIS_mReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))

/************************** Function Prototypes ****************************/
/**
 *
 * Run a self-test on the driver/device. Note this may be a destructive test if
 * resets of the device are performed.
 *
 * If the hardware system is not built correctly, this function may never
 * return to the caller.
 *
 * @param   baseaddr_p is the base address of the HARDWARE_TETRIS instance to be worked on.
 *
 * @return
 *
 *    - XST_SUCCESS   if all self-test code passed
 *    - XST_FAILURE   if any self-test code failed
 *
 * @note    Caching must be turned off for this function to work.
 * @note    Self test may fail if data memory and device are not on the same bus.
 *
 */
XStatus HARDWARE_TETRIS_Reg_SelfTest(void * baseaddr_p);

#endif // HARDWARE_TETRIS_H
