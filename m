Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434287;
	b=OtO9ZL0Yqd+5G5U8baWH0MtgrI5GP7zjx4uWGTIz3mKblNdI4lTr2MJ9gFymQWVlQq0x
	 cS5QR+9/aqIvL6mVCrHnY21Vd8Iw9y1SgRbUhT0Ur2azHOaBA/ZRTt5QtooUAIiKGS1hp
	 BT7iwk9oe+Vmid9Rhr3oTGvDQzuEc/Hw+2nHVBdWXz4yoKMNRN/p4XljEUoaKXJ0JWFCF
	 yx1rOMVKFvPw/LgW6NH2s7bb6Qs7ky9qlUsD593s7/kxIqdn5kmMX1oK3uV4sPqJ1fR31
	 xvNTrefVuE3JctthPiQiFDoIAZ29NKn0aXdajVyjkfobyGvDSp6RWHeBAUDrwljXJnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EP7SBrVuBBgf8MJZ+0KHL/49F6ZykrCgTKaRypP8hU0=;
	b=kYfDD8AFCaZruTzcqA2UPYQ/EcvfNqcknULcQUPI5ATYSTBCvE8IK+7ZQm+LYqyQLOBV
	 OxXyZlPdb1rJdpVVeaibbp7HBCgiBjzCptgvlNSinfL8OyX4Lw3NLEUnWV12XE8TaqAQJ
	 KftlrwZ7VYJfAM8gXIJye9Oasm6Gk/iVE7puBtCBttpAGg+GdYu9TDkBtnm2uz9IN/O3O
	 YX4EpTY54XQieYIOX6QsjgOsWPQBtQvmO/+2TRlIkvrp4TxvcOuAA13/GP+fjKADVVpj+
	 u0LVhRKcKh+f7bMcZht3CcrGIj9wrNFK/rtGkvAW+AyXORU+reCPQvok9o9aUY6rwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ox2IVSLX;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C31A606A322
	for <linux-renesas-soc@vger.kernel.org>; Sat,  5 Dec 2026 01:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C31A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ox2IVSLX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796434287; x=1827970287;
  h=date:from:to:cc:subject:message-id;
  bh=EP7SBrVuBBgf8MJZ+0KHL/49F6ZykrCgTKaRypP8hU0=;
  b=Ox2IVSLX+9YeUhGAoQUurqEu/z0Hz77d0xw9iCQti7lYWIC+Gd/p4sPV
   DfDlSl0eAcDx6/E9BK/XKgoX8LZ5TFm0p8Zp8RvaW2UdbRInb9FAHY+/K
   MO9xKBuAgiSGJu9VShmjOyhX2jhoOPA7wviqM5KF87KWOkmpkYaB6ie03
   mNyD+8rCWRTjUvxM1nFwBugkCeoKOsJKEHIfEOiClICeQUzkFIypQb9hV
   IXJQBgSmXwuZSncQ/9MA6B8zyARRrG9tuXrNDBQ0kLyOM6TfSWBL95m/L
   56wDVRkLJEbkhdW7YJeiDwPQE+w1QSU7YLItIA2OPKCU9rpB2seKbISOv
   A==;
X-CSE-ConnectionGUID: g6rYorHpT52amDhUwpe4/w==
X-CSE-MsgGUID: tAeVoqKZTdu+9wWevVQ1+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5427487"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5427487"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:31:26 -0800
X-CSE-ConnectionGUID: DnP/Jk4QTEy8+tAkVxdvXA==
X-CSE-MsgGUID: +GZa0MXnQMiCSXxap8eU7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14371096"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 04 Dec 2026 17:31:26 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZecU-00000001lQv-31IK;
	Sat, 05 Dec 2026 01:31:22 +0000
Date: Sat, 05 Dec 2026 09:31:19 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org
Subject: [geert-renesas-drivers:master] BUILD SUCCESS WITH WARNING
 40dda8a5d83c49be6608066bf416001bf38bc0ca
Message-ID: <20261205093119.JAOgcMUV-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git master
branch HEAD: 40dda8a5d83c49be6608066bf416001bf38bc0ca  [LOCAL] riscv: rzfive: defconfig: Update for renesas-drivers

Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261201235608.3pQCcTqC-lkp@intel.com

    drivers/gpu/drm/xe/xe_hwmon.c:1887:11: warning: unused variable 'err' [-Wunused-variable]
    drivers/gpu/drm/xe/xe_hwmon.c:1887:18: warning: unused variable 'err' [-Wunused-variable]

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261202045610.TdVfQcTr-lkp@intel.com

    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long

Warning ids grouped by kconfigs:

recent_errors
|-- arm64-allnoconfig
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-emmc.dtb:isp-(arm-mali-c55):interrupt-names-power-domains-do-not-match-any-of-the-regexes:pinctrl
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-emmc.dtb:isp-(arm-mali-c55):interrupts:is-too-long
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-emmc.dtb:isp-input-(renesas-r9a09g057-ivc):interrupt-names-does-not-match-any-of-the-regexes:pinctrl
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-emmc.dtb:isp-input-(renesas-r9a09g057-ivc):interrupts:is-too-long
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-sd.dtb:isp-(arm-mali-c55):interrupt-names-power-domains-do-not-match-any-of-the-regexes:pinctrl
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-sd.dtb:isp-(arm-mali-c55):interrupts:is-too-long
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-sd.dtb:isp-input-(renesas-r9a09g057-ivc):interrupt-names-does-not-match-any-of-the-regexes:pinctrl
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-sd.dtb:isp-input-(renesas-r9a09g057-ivc):interrupts:is-too-long
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk.dtb:isp-(arm-mali-c55):interrupt-names-power-domains-do-not-match-any-of-the-regexes:pinctrl
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk.dtb:isp-(arm-mali-c55):interrupts:is-too-long
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk.dtb:isp-input-(renesas-r9a09g057-ivc):interrupt-names-does-not-match-any-of-the-regexes:pinctrl
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk.dtb:isp-input-(renesas-r9a09g057-ivc):interrupts:is-too-long
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip.dtb:isp-(arm-mali-c55):interrupt-names-power-domains-do-not-match-any-of-the-regexes:pinctrl
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip.dtb:isp-(arm-mali-c55):interrupts:is-too-long
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip.dtb:isp-input-(renesas-r9a09g057-ivc):interrupt-names-does-not-match-any-of-the-regexes:pinctrl
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip.dtb:isp-input-(renesas-r9a09g057-ivc):interrupts:is-too-long
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip-pixpaper.dtb:isp-(arm-mali-c55):interrupt-names-power-domains-do-not-match-any-of-the-regexes:pinctrl
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip-pixpaper.dtb:isp-(arm-mali-c55):interrupts:is-too-long
|   |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip-pixpaper.dtb:isp-input-(renesas-r9a09g057-ivc):interrupt-names-does-not-match-any-of-the-regexes:pinctrl
|   `-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip-pixpaper.dtb:isp-input-(renesas-r9a09g057-ivc):interrupts:is-too-long
|-- i386-randconfig-2302-20261201
|   `-- drivers-gpu-drm-xe-xe_hwmon.c:warning:unused-variable-err
|-- mips-allyesconfig
|   `-- drivers-gpu-drm-xe-xe_hwmon.c:warning:unused-variable-err
|-- um-randconfig-2200-20261201
|   `-- drivers-gpu-drm-xe-xe_hwmon.c:warning:unused-variable-err
|-- x86_64-randconfig-2102-20261201
|   `-- drivers-gpu-drm-xe-xe_hwmon.c:warning:unused-variable-err
|-- x86_64-randconfig-2104-20261201
|   `-- drivers-gpu-drm-xe-xe_hwmon.c:warning:unused-variable-err
`-- xtensa-allyesconfig
    `-- drivers-gpu-drm-xe-xe_hwmon.c:warning:unused-variable-err

elapsed time: 2929m

configs tested: 137
configs skipped: 0

tested configs:
alpha        randconfig-2000-20261201    gcc-8.5.0
alpha        randconfig-2001-20261201    gcc-8.5.0
alpha        randconfig-2200-20261201    gcc-16.2.0 smatch
arc          randconfig-2000-20261201    gcc-8.5.0
arc          randconfig-2001-20261201    gcc-8.5.0
arc          randconfig-2002-20261201    gcc-8.5.0
arc          randconfig-2003-20261201    gcc-8.5.0
arc          randconfig-2004-20261201    gcc-8.5.0
arc          randconfig-2005-20261201    gcc-8.5.0
arc         randconfig-r2301-20261201    gcc-9.5.0  sparse
arc         randconfig-r2306-20261201    gcc-14     sparse
arc         randconfig-r2310-20261201    gcc-14     sparse
arm          randconfig-2000-20261201    gcc-10.5.0
arm          randconfig-2001-20261201    gcc-10.5.0
arm          randconfig-2002-20261201    gcc-10.5.0
arm          randconfig-2200-20261201    clang-24   smatch
arm         randconfig-r2104-20261201    clang-24   cocci
arm         randconfig-r2105-20261201    clang-24   cocci
arm64        randconfig-2000-20261201    gcc-10.5.0
arm64        randconfig-2001-20261201    gcc-10.5.0
arm64        randconfig-2002-20261201    gcc-10.5.0
arm64        randconfig-2200-20261201    gcc-8.5.0  smatch
arm64       randconfig-r2309-20261201    gcc-14     sparse
csky         randconfig-2000-20261201    clang-22
csky         randconfig-2001-20261201    clang-22
csky         randconfig-2200-20261201    gcc-16.2.0 smatch
csky        randconfig-r2311-20261201    gcc-14     sparse
hexagon      randconfig-2000-20261201    clang-22
hexagon      randconfig-2001-20261201    clang-22
hexagon     randconfig-r2303-20261201    gcc-9.5.0  sparse
i386         randconfig-2000-20261201    gcc-14
i386         randconfig-2001-20261201    gcc-14
i386         randconfig-2002-20261201    gcc-14
i386         randconfig-2003-20261201    gcc-14
i386         randconfig-2004-20261201    gcc-14
i386         randconfig-2005-20261201    gcc-14
i386         randconfig-2200-20261201    gcc-14     smatch
i386         randconfig-2300-20261201    clang-22   sparse
i386         randconfig-2301-20261201    clang-22   sparse
i386         randconfig-2302-20261201    clang-22   sparse
loongarch    randconfig-2200-20261201    clang-19   smatch
m68k         randconfig-2000-20261201    gcc-8.5.0
m68k         randconfig-2001-20261201    gcc-8.5.0
m68k         randconfig-2200-20261201    gcc-9.5.0  smatch
m68k        randconfig-r2110-20261201    gcc-15.3.0 cocci
microblaze   randconfig-2000-20261201    gcc-8.5.0
microblaze   randconfig-2001-20261201    gcc-8.5.0
microblaze   randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze  randconfig-r2307-20261201    gcc-14     sparse
mips         randconfig-2000-20261201    gcc-16.2.0
mips         randconfig-2001-20261201    gcc-16.2.0
mips         randconfig-2002-20261201    gcc-16.2.0
mips         randconfig-2200-20261201    clang-24   smatch
nios2        randconfig-2200-20261201    gcc-8.5.0  smatch
nios2       randconfig-r2109-20261201    gcc-15.3.0 cocci
nios2       randconfig-r2305-20261201    gcc-9.5.0  sparse
openrisc     randconfig-2000-20261201    gcc-16.2.0
openrisc     randconfig-2001-20261201    gcc-16.2.0
openrisc     randconfig-2002-20261201    gcc-16.2.0
openrisc     randconfig-2200-20261201    gcc-16.2.0 smatch
parisc       randconfig-2200-20261201    gcc-10.5.0 smatch
powerpc      randconfig-2000-20261201    clang-24
powerpc      randconfig-2001-20261201    clang-24
powerpc      randconfig-2002-20261201    clang-24
powerpc      randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc     randconfig-r2304-20261201    gcc-9.5.0  sparse
powerpc64    randconfig-2000-20261201    clang-24
powerpc64    randconfig-2001-20261201    clang-24
powerpc64    randconfig-2002-20261201    clang-24
powerpc64    randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64   randconfig-r2103-20261201    clang-24   cocci
powerpc64   randconfig-r2302-20261201    gcc-9.5.0  sparse
riscv        randconfig-2000-20261201    gcc-8.5.0
riscv        randconfig-2001-20261201    gcc-8.5.0
riscv        randconfig-2002-20261201    gcc-8.5.0
riscv        randconfig-2003-20261201    gcc-8.5.0
riscv        randconfig-2004-20261201    gcc-8.5.0
riscv        randconfig-2005-20261201    gcc-8.5.0
riscv        randconfig-2200-20261201    gcc-8.5.0  smatch
riscv       randconfig-r2101-20261201    clang-24   cocci
riscv       randconfig-r2107-20261201    gcc-15.3.0 cocci
s390         randconfig-2000-20261201    clang-24
s390         randconfig-2001-20261201    clang-24
s390         randconfig-2002-20261201    clang-24
s390         randconfig-2003-20261201    clang-24
s390         randconfig-2004-20261201    clang-24
s390         randconfig-2005-20261201    clang-24
s390         randconfig-2200-20261201    clang-19   smatch
sh           randconfig-2000-20261201    gcc-14.4.0
sh           randconfig-2001-20261201    gcc-14.4.0
sh           randconfig-2002-20261201    gcc-14.4.0
sh           randconfig-2003-20261201    gcc-14.4.0
sh           randconfig-2004-20261201    gcc-14.4.0
sh           randconfig-2005-20261201    gcc-14.4.0
sh           randconfig-2200-20261201    gcc-16.2.0 smatch
sh          randconfig-r2102-20261201    clang-24   cocci
sh          randconfig-r2300-20261201    gcc-9.5.0  sparse
sparc        randconfig-2000-20261201    gcc-13
sparc        randconfig-2001-20261201    gcc-13
sparc        randconfig-2200-20261201    gcc-8.5.0  smatch
sparc       randconfig-r2111-20261201    gcc-15.3.0 cocci
sparc64      randconfig-2000-20261201    gcc-13
sparc64      randconfig-2001-20261201    gcc-13
um           randconfig-2000-20261201    gcc-13
um           randconfig-2001-20261201    gcc-13
um           randconfig-2200-20261201    gcc-14     smatch
um          randconfig-r2100-20261201    clang-24   cocci
um          randconfig-r2106-20261201    gcc-15.3.0 cocci
um          randconfig-r2108-20261201    gcc-15.3.0 cocci
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261201    gcc-14
x86_64       randconfig-2001-20261201    gcc-14
x86_64       randconfig-2002-20261201    gcc-14
x86_64       randconfig-2003-20261201    gcc-14
x86_64       randconfig-2004-20261201    gcc-14
x86_64       randconfig-2005-20261201    gcc-14
x86_64       randconfig-2100-20261201    clang-22   cocci
x86_64       randconfig-2101-20261201    clang-22   cocci
x86_64       randconfig-2102-20261201    clang-22   cocci
x86_64       randconfig-2103-20261201    clang-22   cocci
x86_64       randconfig-2104-20261201    clang-22   cocci
x86_64       randconfig-2105-20261201    clang-22   cocci
x86_64       randconfig-2200-20261201    gcc-14     smatch
x86_64       randconfig-2300-20261201    clang-22   sparse
x86_64       randconfig-2301-20261201    clang-22   sparse
x86_64       randconfig-2302-20261201    clang-22   sparse
x86_64      randconfig-r2308-20261201    gcc-14     sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261201    clang-22
xtensa       randconfig-2001-20261201    clang-22
xtensa       randconfig-2200-20261201    gcc-10.5.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
