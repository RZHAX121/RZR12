[Defines]
  VENDOR_NAME                    = Samsung
  PLATFORM_NAME                  = a71
  PLATFORM_GUID                  = 28f1a3bf-193a-47e3-a7b9-5a435eaab2ee
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010019
  OUTPUT_DIRECTORY               = Build/$(PLATFORM_NAME)
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = DEBUG|RELEASE
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = Platform/Qualcomm/sm7150/sm7150.fdf
  DEVICE_DXE_FV_COMPONENTS       = Platform/Samsung/sm7150/a71.fdf.inc

!include Platform/Qualcomm/sm7150/sm7150.dsc

[BuildOptions.common]
  # تفعيل خيارات الإقلاع ودعم الذاكرة الداخلية (Mass Storage)
  GCC:*_*_AARCH64_CC_FLAGS = -DENABLE_SIMPLE_INIT -DENABLE_LINUX_SIMPLE_MASS_STORAGE

[PcdsFixedAtBuild.common]
  # أبعاد الشاشة الحقيقية لجهاز A71
  gQcomTokenSpaceGuid.PcdMipiFrameBufferWidth|1080
  gQcomTokenSpaceGuid.PcdMipiFrameBufferHeight|2400
  
  # العنوان الصحيح الذي وجدته أنت في ملف الـ DTS
  gQcomTokenSpaceGuid.PcdMipiFrameBufferAddress|0x9c000000

  # الحل الجذري لمشكلة الـ CNTFRQ لضمان استقرار الويندوز
  gArmTokenSpaceGuid.PcdArmArchTimerFreqInHz|19200000

  # ضبط كثافة النقاط (DPI) لتناسب دقة شاشة السامسونج
  gSimpleInitTokenSpaceGuid.PcdGuiDefaultDPI|440

  # معلومات التعريف داخل بيئة الـ UEFI
  gRenegadePkgTokenSpaceGuid.PcdDeviceVendor|"Samsung"
  gRenegadePkgTokenSpaceGuid.PcdDeviceProduct|"Galaxy A71"
  gRenegadePkgTokenSpaceGuid.PcdDeviceCodeName|"a71"
