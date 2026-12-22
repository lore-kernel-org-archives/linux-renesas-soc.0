Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938111;
	b=fOzyeMWasSKuWTj/21TOYtkpfbsb0NTN4kOyQEm4Wq8KxNZENpnnktAFoNYHnXUF8tMC
	 MGNStf8ih9/EMyB8jdg46LzzKE+09CDIWlzK1M9eVvi414e/nPRIAagHqZJvpGWXRylI8
	 6Zo2schBRmf05uX0A2C5ag8h68mEfS+cJ/Vo89QD8wnKN8q5X/iW/iGvmU5PKPIHnOxbK
	 6MH+nR5AD1OCtyEjFCC2Zb/WI70lTVUcmMrTWh8/MergH1HuuyaPLr+lz4XNE+mvC8R/p
	 Mgc8oFn6HSPtBpWNyJnhOWG39z7LlnRsr+idayL2puRhQEcR6nMUEp+KyMRmz8dcUwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938111;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mhonaNsG1PCIerVsVQ27PerU51PK5lJPDZgeyGaqt94=;
	b=OgWU1EzGZdMv5ulgKmKPsUt9n5aMPifnx5gVZt0guu52n+67sLTfOExoZbY6oxbK5WYd
	 SOgTncuLQkNH0Fa0N9pUjFwlqTXYuBUFAlZYAilRDOxzgHn+woYnuNYjnc53bsGbXdPSF
	 bvBinBFcHaDNmO4s4h5MG3BPdPEmxl78BQnYlu16LpX8xSbvkXROden8ukKeWoqrOK55o
	 HXagvJVv+lD7EVgEPw4GVOSqBOUhbM8hJH/IdIsNPl0Ll/GozCJfVwk34avylflo537Zt
	 DSBMvQfmI86woynTvn8mSD4IUs0J7HEyNrZwN9xVfvfSS2GOio94Bim5ics/s30JJhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oHj3z4aE;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D1D606A33A
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 11:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D1D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oHj3z4aE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797938110; x=1829474110;
  h=date:from:to:cc:subject:message-id;
  bh=mhonaNsG1PCIerVsVQ27PerU51PK5lJPDZgeyGaqt94=;
  b=oHj3z4aEy3Wqe9yyLWktGbo1G+3Nv0AW0p+dU41ewC8AgPvbtz4282lO
   Vucey+62RVX72wLiR2j4/dE56JSVn4nmctgTX3cMG8OGL3mFbRbbvB+70
   f9crrng89Vm3zIsU9AFRtimZpyxk55KR4v6QMM1lsMJW7mPAsl+QYUhtw
   ay5HX1hAA9BKCo6YsIZekjyv0qjY+N026BHyXjvvkXOEaTT/nfeceGeHF
   yvtAXdNNcKpAYcEywdZJ+A16jIzTy+NmkBQoKtHzLiiCfPbceDAYDBrsh
   5VcBdrQgMmIVAIOQeNUrTf4uxKjIjC0HUIDFYbKJ+4tJwjK8pX5HW0l4/
   A==;
X-CSE-ConnectionGUID: kufHhvEJTUmC2+E0QCzbvg==
X-CSE-MsgGUID: 2ZBMC3rSRjGEFk1Si4+L+w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7014492"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7014492"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:15:08 -0800
X-CSE-ConnectionGUID: Rqk3tULiTwm7MuVXLdkauQ==
X-CSE-MsgGUID: tc1p3LwPQvqIdf4h0ZizWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20676617"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 22 Dec 2026 03:15:06 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfxpg-000000003ys-0Ifw;
	Tue, 22 Dec 2026 11:15:04 +0000
Date: Tue, 22 Dec 2026 19:14:45 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org
Subject: [geert-renesas-devel:renesas-dts-for-v7.6] BUILD SUCCESS
 WITH UNVERIFIED WARNING aaa42fd0ac57d49dc468bebc41b5db30fad3b20c
Message-ID: <20261222191445.t5Ao6sXU-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git renesas-dts-for-v7.6
branch HEAD: aaa42fd0ac57d49dc468bebc41b5db30fad3b20c  arm64: dts: renesas: r9a08g046: Add I3C support

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261221160337.75RpcTcc-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261221222129.cV4V7ayV-lkp@intel.com

    Documentation/devicetree/bindings/soc/renesas/renesas.yaml:586:111: [warning] line too long (114 > 110 characters) (line-length)
    arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): compatible: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupt-names: ['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
    arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupts: [[0, 354, 4], [0, 355, 4], [0, 358, 4], [0, 359, 1], [0, 360, 1], [0, 361, 1], [0, 362, 1], [0, 363, 1], [0, 364, 1], [0, 369, 4], [0, 370, 4], [0, 372, 4], [0, 373, 4], [0, 374, 4], [0, 375, 4], [0, 376, 4]] is too short
    arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-lvds-ite6263.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): compatible: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-lvds-ite6263.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupt-names: ['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
    arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-lvds-ite6263.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupts: [[0, 354, 4], [0, 355, 4], [0, 358, 4], [0, 359, 1], [0, 360, 1], [0, 361, 1], [0, 362, 1], [0, 363, 1], [0, 364, 1], [0, 369, 4], [0, 370, 4], [0, 372, 4], [0, 373, 4], [0, 374, 4], [0, 375, 4], [0, 376, 4]] is too short
    arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): compatible: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupt-names: ['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
    arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupts: [[0, 354, 4], [0, 355, 4], [0, 358, 4], [0, 359, 1], [0, 360, 1], [0, 361, 1], [0, 362, 1], [0, 363, 1], [0, 364, 1], [0, 369, 4], [0, 370, 4], [0, 372, 4], [0, 373, 4], [0, 374, 4], [0, 375, 4], [0, 376, 4]] is too short

Warning ids grouped by kconfigs:

recent_errors
|-- arc-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- arm64-allnoconfig
|   |-- arch-arm64-boot-dts-renesas-r9a08g046l48-smarc-dsi-adv7535.dtb:i3c-100e0000-(renesas-r9a08g046-i3c):compatible:oneOf-conditional-failed-one-must-be-fixed:
|   |-- arch-arm64-boot-dts-renesas-r9a08g046l48-smarc-dsi-adv7535.dtb:i3c-100e0000-(renesas-r9a08g046-i3c):interrupt-names:ierr-terr-abort-resp-cmd-ibi-rx-tx-rcv-st-sp-tend-nack-al-tmo-wu-is-too-short
|   |-- arch-arm64-boot-dts-renesas-r9a08g046l48-smarc-dsi-adv7535.dtb:i3c-100e0000-(renesas-r9a08g046-i3c):interrupts:is-too-short
|   |-- arch-arm64-boot-dts-renesas-r9a08g046l48-smarc.dtb:i3c-100e0000-(renesas-r9a08g046-i3c):compatible:oneOf-conditional-failed-one-must-be-fixed:
|   |-- arch-arm64-boot-dts-renesas-r9a08g046l48-smarc.dtb:i3c-100e0000-(renesas-r9a08g046-i3c):interrupt-names:ierr-terr-abort-resp-cmd-ibi-rx-tx-rcv-st-sp-tend-nack-al-tmo-wu-is-too-short
|   |-- arch-arm64-boot-dts-renesas-r9a08g046l48-smarc.dtb:i3c-100e0000-(renesas-r9a08g046-i3c):interrupts:is-too-short
|   |-- arch-arm64-boot-dts-renesas-r9a08g046l48-smarc-lvds-ite6263.dtb:i3c-100e0000-(renesas-r9a08g046-i3c):compatible:oneOf-conditional-failed-one-must-be-fixed:
|   |-- arch-arm64-boot-dts-renesas-r9a08g046l48-smarc-lvds-ite6263.dtb:i3c-100e0000-(renesas-r9a08g046-i3c):interrupt-names:ierr-terr-abort-resp-cmd-ibi-rx-tx-rcv-st-sp-tend-nack-al-tmo-wu-is-too-short
|   |-- arch-arm64-boot-dts-renesas-r9a08g046l48-smarc-lvds-ite6263.dtb:i3c-100e0000-(renesas-r9a08g046-i3c):interrupts:is-too-short
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- arm-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- csky-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- loongarch-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- microblaze-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- mips-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- nios2-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- openrisc-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- powerpc-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- riscv-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
|-- sh-allnoconfig
|   `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)
`-- xtensa-allnoconfig
    `-- Documentation-devicetree-bindings-soc-renesas-renesas.yaml:warning-line-too-long-(-characters)-(line-length)

elapsed time: 1535m

configs tested: 609
configs skipped: 12

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261221    gcc-13.5.0
alpha        randconfig-2000-20261222    gcc-16.2.0
alpha        randconfig-2001-20261221    gcc-8.5.0
alpha        randconfig-2001-20261222    gcc-16.2.0
alpha        randconfig-2200-20261221    gcc-11.5.0 smatch
alpha        randconfig-2200-20261222    gcc-12.5.0 smatch
alpha       randconfig-r2101-20261222    gcc-16.2.0 cocci
alpha       randconfig-r2103-20261222    gcc-16.2.0 cocci
alpha       randconfig-r2306-20261221    clang-21   sparse
alpha       randconfig-r2311-20261221    clang-21   sparse
arc                      alldefconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc                nsimosci_defconfig    gcc-16.2.0
arc          randconfig-2000-20261221    gcc-13.5.0
arc          randconfig-2000-20261222    gcc-8.5.0
arc          randconfig-2001-20261221    gcc-8.5.0
arc          randconfig-2001-20261222    gcc-8.5.0
arc          randconfig-2002-20261221    gcc-9.5.0
arc          randconfig-2002-20261222    gcc-8.5.0
arc          randconfig-2003-20261221    gcc-11.5.0
arc          randconfig-2003-20261222    gcc-8.5.0
arc          randconfig-2004-20261221    gcc-13.5.0
arc          randconfig-2004-20261222    gcc-8.5.0
arc          randconfig-2005-20261221    gcc-8.5.0
arc          randconfig-2005-20261222    gcc-8.5.0
arc          randconfig-2006-20261221    gcc-13.5.0
arc          randconfig-2006-20261222    clang-24
arc          randconfig-2007-20261221    gcc-8.5.0
arc          randconfig-2007-20261222    clang-24
arc          randconfig-2200-20261221    gcc-11.5.0 smatch
arc          randconfig-2200-20261222    gcc-16.2.0 smatch
arc         randconfig-r2101-20261222    gcc-8.5.0  cocci
arc         randconfig-r2107-20261222    gcc-9.5.0  cocci
arc         randconfig-r2110-20261221    gcc-11.5.0 cocci
arc         randconfig-r2300-20261222    gcc-9.5.0  sparse
arc         randconfig-r2303-20261222    gcc-16.2.0 sparse
arc         randconfig-r2305-20261222    gcc-16.2.0 sparse
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm               aspeed_g5_defconfig    gcc-16.2.0
arm                         defconfig    clang-22
arm                  ep93xx_defconfig    gcc-16.2.0
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                keystone_defconfig    gcc-16.2.0
arm                 lpc32xx_defconfig    gcc-16.2.0
arm                multi_v7_defconfig    clang-24
arm          randconfig-2000-20261221    gcc-8.5.0
arm          randconfig-2000-20261222    gcc-13.5.0
arm          randconfig-2001-20261221    gcc-8.5.0
arm          randconfig-2001-20261222    gcc-13.5.0
arm          randconfig-2002-20261221    clang-24
arm          randconfig-2002-20261222    gcc-13.5.0
arm          randconfig-2003-20261221    gcc-10.5.0
arm          randconfig-2003-20261222    clang-24
arm          randconfig-2004-20261221    clang-22
arm          randconfig-2004-20261222    clang-24
arm          randconfig-2005-20261221    gcc-8.5.0
arm          randconfig-2005-20261222    clang-24
arm          randconfig-2006-20261221    gcc-8.5.0
arm          randconfig-2006-20261222    clang-24
arm          randconfig-2200-20261221    clang-24   smatch
arm          randconfig-2200-20261222    gcc-10.5.0 smatch
arm         randconfig-r2105-20261222    gcc-16.2.0 cocci
arm         randconfig-r2300-20261221    gcc-8.5.0  sparse
arm         randconfig-r2302-20261221    gcc-8.5.0  sparse
arm         randconfig-r2310-20261221    clang-21   sparse
arm         randconfig-r2310-20261221    gcc-8.5.0  sparse
arm                   sama5_defconfig    gcc-16.2.0
arm                spear3xx_defconfig    gcc-16.2.0
arm                   sunxi_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261221    gcc-14.4.0
arm64        randconfig-2000-20261222    gcc-13.5.0
arm64        randconfig-2001-20261221    clang-24
arm64        randconfig-2001-20261222    gcc-13.5.0
arm64        randconfig-2002-20261221    clang-24
arm64        randconfig-2002-20261222    gcc-13.5.0
arm64        randconfig-2003-20261221    gcc-15.3.0
arm64        randconfig-2003-20261222    gcc-12.5.0
arm64        randconfig-2004-20261221    gcc-15.3.0
arm64        randconfig-2004-20261222    gcc-12.5.0
arm64        randconfig-2005-20261221    gcc-15.3.0
arm64        randconfig-2005-20261222    gcc-12.5.0
arm64        randconfig-2006-20261221    gcc-15.3.0
arm64        randconfig-2006-20261222    gcc-12.5.0
arm64        randconfig-2200-20261221    gcc-12.5.0 smatch
arm64        randconfig-2200-20261222    gcc-8.5.0  smatch
arm64       randconfig-r2102-20261221    clang-24   cocci
arm64       randconfig-r2111-20261221    gcc-15.3.0 cocci
arm64       randconfig-r2302-20261222    gcc-16.2.0 sparse
arm64       randconfig-r2307-20261222    clang-24   sparse
arm64       randconfig-r2309-20261221    clang-21   sparse
arm64       randconfig-r2309-20261221    gcc-8.5.0  sparse
csky                     alldefconfig    gcc-16.2.0
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261221    gcc-8.5.0
csky         randconfig-2000-20261222    gcc-8.5.0
csky         randconfig-2001-20261221    gcc-8.5.0
csky         randconfig-2001-20261222    gcc-8.5.0
csky         randconfig-2002-20261221    gcc-15.3.0
csky         randconfig-2002-20261222    gcc-12.5.0
csky         randconfig-2003-20261221    gcc-15.3.0
csky         randconfig-2003-20261222    gcc-12.5.0
csky         randconfig-2200-20261221    gcc-11.5.0 smatch
csky         randconfig-2200-20261222    gcc-12.5.0 smatch
csky        randconfig-r2102-20261221    gcc-8.5.0  cocci
csky        randconfig-r2107-20261221    clang-24   cocci
csky        randconfig-r2107-20261221    gcc-11.5.0 cocci
csky        randconfig-r2109-20261221    clang-24   cocci
csky        randconfig-r2109-20261221    gcc-8.5.0  cocci
csky        randconfig-r2111-20261222    gcc-13.5.0 cocci
csky        randconfig-r2306-20261221    gcc-8.5.0  sparse
csky        randconfig-r2307-20261221    gcc-8.5.0  sparse
csky        randconfig-r2308-20261221    gcc-16.2.0 sparse
csky        randconfig-r2308-20261221    gcc-8.5.0  sparse
csky        randconfig-r2311-20261221    gcc-16.2.0 sparse
hexagon                  alldefconfig    gcc-16.2.0
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261221    gcc-8.5.0
hexagon      randconfig-2000-20261222    gcc-8.5.0
hexagon      randconfig-2001-20261221    gcc-8.5.0
hexagon      randconfig-2001-20261222    gcc-8.5.0
hexagon      randconfig-2002-20261221    clang-23
hexagon      randconfig-2002-20261222    gcc-8.5.0
hexagon      randconfig-2003-20261221    clang-17
hexagon      randconfig-2003-20261222    gcc-8.5.0
hexagon      randconfig-2200-20261221    clang-24   smatch
hexagon      randconfig-2200-20261222    clang-17   smatch
hexagon     randconfig-r2104-20261221    clang-23   cocci
hexagon     randconfig-r2105-20261222    gcc-8.5.0  cocci
hexagon     randconfig-r2106-20261221    gcc-11.5.0 cocci
hexagon     randconfig-r2109-20261221    clang-24   cocci
hexagon     randconfig-r2310-20261221    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261221    gcc-12.5.0 sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-22
i386         randconfig-2000-20261221    gcc-14
i386         randconfig-2000-20261222    gcc-14
i386         randconfig-2001-20261221    gcc-14
i386         randconfig-2001-20261222    gcc-14
i386         randconfig-2002-20261221    gcc-14
i386         randconfig-2002-20261222    gcc-14
i386         randconfig-2003-20261221    gcc-14
i386         randconfig-2003-20261222    gcc-14
i386         randconfig-2004-20261221    gcc-14
i386         randconfig-2004-20261222    gcc-14
i386         randconfig-2005-20261221    gcc-14
i386         randconfig-2005-20261222    gcc-14
i386         randconfig-2006-20261221    gcc-14
i386         randconfig-2006-20261222    clang-23
i386         randconfig-2007-20261221    gcc-14
i386         randconfig-2007-20261222    clang-23
i386         randconfig-2008-20261221    gcc-14
i386         randconfig-2008-20261222    clang-23
i386         randconfig-2009-20261221    gcc-14
i386         randconfig-2009-20261222    clang-23
i386         randconfig-2010-20261221    gcc-14
i386         randconfig-2010-20261222    clang-23
i386         randconfig-2011-20261221    gcc-14
i386         randconfig-2011-20261222    clang-23
i386         randconfig-2012-20261221    gcc-14
i386         randconfig-2012-20261222    clang-23
i386         randconfig-2100-20261221    gcc-14     cocci
i386         randconfig-2100-20261222    clang-23   cocci
i386         randconfig-2101-20261221    clang-23   cocci
i386         randconfig-2101-20261221    gcc-14     cocci
i386         randconfig-2101-20261222    clang-23   cocci
i386         randconfig-2102-20261221    gcc-14     cocci
i386         randconfig-2102-20261222    clang-23   cocci
i386         randconfig-2103-20261221    clang-23   cocci
i386         randconfig-2103-20261221    gcc-14     cocci
i386         randconfig-2103-20261222    clang-23   cocci
i386         randconfig-2104-20261221    gcc-14     cocci
i386         randconfig-2104-20261222    clang-23   cocci
i386         randconfig-2105-20261221    gcc-14     cocci
i386         randconfig-2105-20261222    clang-23   cocci
i386         randconfig-2200-20261221    clang-23   smatch
i386         randconfig-2200-20261222    clang-23   smatch
i386         randconfig-2300-20261221    clang-23   sparse
i386         randconfig-2300-20261222    clang-23   sparse
i386         randconfig-2301-20261221    clang-23   sparse
i386         randconfig-2301-20261222    clang-23   sparse
i386         randconfig-2302-20261221    clang-23   sparse
i386         randconfig-2302-20261222    clang-23   sparse
i386        randconfig-r2103-20261221    clang-24   cocci
i386        randconfig-r2103-20261221    gcc-8.5.0  cocci
i386        randconfig-r2104-20261222    gcc-8.5.0  cocci
i386        randconfig-r2106-20261221    clang-24   cocci
i386        randconfig-r2301-20261222    gcc-9.5.0  sparse
i386        randconfig-r2310-20261221    gcc-12.5.0 sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch        loongson64_defconfig    clang-24
loongarch    randconfig-2000-20261221    clang-18
loongarch    randconfig-2000-20261222    gcc-8.5.0
loongarch    randconfig-2001-20261221    clang-23
loongarch    randconfig-2001-20261222    gcc-8.5.0
loongarch    randconfig-2002-20261221    gcc-16.2.0
loongarch    randconfig-2002-20261222    gcc-8.5.0
loongarch    randconfig-2003-20261221    clang-24
loongarch    randconfig-2003-20261222    gcc-8.5.0
loongarch    randconfig-2200-20261221    clang-24   smatch
loongarch    randconfig-2200-20261222    gcc-16.2.0 smatch
loongarch   randconfig-r2100-20261221    gcc-8.5.0  cocci
loongarch   randconfig-r2104-20261222    gcc-8.5.0  cocci
loongarch   randconfig-r2108-20261221    gcc-11.5.0 cocci
loongarch   randconfig-r2108-20261221    gcc-8.5.0  cocci
loongarch   randconfig-r2110-20261222    gcc-13.5.0 cocci
loongarch   randconfig-r2111-20261221    gcc-11.5.0 cocci
loongarch   randconfig-r2303-20261221    clang-23   sparse
loongarch   randconfig-r2306-20261222    clang-24   sparse
loongarch   randconfig-r2309-20261221    gcc-8.5.0  sparse
loongarch   randconfig-r2310-20261222    clang-24   sparse
m68k                     alldefconfig    gcc-16.2.0
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                 apollo_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k                  hp300_defconfig    gcc-16.2.0
m68k               m5235evb_defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    gcc-16.2.0
m68k                m5407c3_defconfig    gcc-16.2.0
m68k               m5475evb_defconfig    gcc-16.2.0
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261221    gcc-8.5.0
m68k         randconfig-2000-20261222    gcc-16.2.0
m68k         randconfig-2001-20261221    gcc-14.4.0
m68k         randconfig-2001-20261222    gcc-16.2.0
m68k         randconfig-2200-20261221    gcc-10.5.0 smatch
m68k         randconfig-2200-20261222    gcc-13.5.0 smatch
m68k        randconfig-r2100-20261222    gcc-8.5.0  cocci
m68k        randconfig-r2104-20261221    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261221    gcc-8.5.0  cocci
m68k        randconfig-r2301-20261221    gcc-8.5.0  sparse
m68k        randconfig-r2302-20261221    gcc-8.5.0  sparse
m68k        randconfig-r2311-20261221    gcc-8.5.0  sparse
m68k                stmark2_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261221    gcc-13.5.0
microblaze   randconfig-2000-20261222    gcc-16.2.0
microblaze   randconfig-2001-20261221    gcc-11.5.0
microblaze   randconfig-2001-20261222    gcc-16.2.0
microblaze   randconfig-2200-20261221    gcc-15.3.0 smatch
microblaze   randconfig-2200-20261222    gcc-16.2.0 smatch
microblaze  randconfig-r2102-20261222    gcc-8.5.0  cocci
microblaze  randconfig-r2303-20261222    gcc-9.5.0  sparse
microblaze  randconfig-r2305-20261222    gcc-9.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                 bigsur_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips                  eyeq6_defconfig    gcc-16.2.0
mips              loongson1_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261221    clang-17
mips         randconfig-2000-20261222    gcc-10.5.0
mips         randconfig-2001-20261221    clang-24
mips         randconfig-2001-20261222    gcc-10.5.0
mips         randconfig-2002-20261221    clang-24
mips         randconfig-2002-20261222    gcc-10.5.0
mips         randconfig-2200-20261221    gcc-9.5.0  smatch
mips         randconfig-2200-20261222    clang-17   smatch
mips        randconfig-r2102-20261222    gcc-16.2.0 cocci
mips        randconfig-r2102-20261222    gcc-8.5.0  cocci
mips        randconfig-r2106-20261221    clang-17   cocci
mips        randconfig-r2110-20261221    gcc-8.5.0  cocci
mips        randconfig-r2300-20261221    gcc-8.5.0  sparse
mips        randconfig-r2304-20261221    clang-17   sparse
mips        randconfig-r2307-20261221    gcc-12.5.0 sparse
mips        randconfig-r2307-20261221    gcc-8.5.0  sparse
mips        randconfig-r2309-20261221    gcc-10.5.0 sparse
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261221    gcc-9.5.0
nios2        randconfig-2000-20261222    gcc-8.5.0
nios2        randconfig-2001-20261221    gcc-8.5.0
nios2        randconfig-2001-20261222    gcc-8.5.0
nios2        randconfig-2002-20261221    gcc-11.5.0
nios2        randconfig-2002-20261222    gcc-8.5.0
nios2        randconfig-2003-20261221    gcc-11.5.0
nios2        randconfig-2003-20261222    gcc-8.5.0
nios2        randconfig-2200-20261221    gcc-8.5.0  smatch
nios2        randconfig-2200-20261222    gcc-11.5.0 smatch
nios2       randconfig-r2100-20261222    gcc-16.2.0 cocci
nios2       randconfig-r2104-20261222    gcc-16.2.0 cocci
nios2       randconfig-r2105-20261221    gcc-8.5.0  cocci
nios2       randconfig-r2307-20261221    clang-21   sparse
nios2       randconfig-r2311-20261222    clang-24   sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261221    gcc-16.2.0
openrisc     randconfig-2000-20261222    gcc-10.5.0
openrisc     randconfig-2001-20261221    gcc-11.5.0
openrisc     randconfig-2001-20261222    gcc-10.5.0
openrisc     randconfig-2002-20261221    gcc-13.5.0
openrisc     randconfig-2002-20261222    gcc-10.5.0
openrisc     randconfig-2200-20261221    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261222    gcc-12.5.0 smatch
openrisc    randconfig-r2101-20261221    clang-24   cocci
openrisc    randconfig-r2104-20261221    clang-24   cocci
openrisc    randconfig-r2105-20261221    clang-23   cocci
openrisc    randconfig-r2107-20261222    gcc-13.5.0 cocci
openrisc    randconfig-r2108-20261222    gcc-13.5.0 cocci
openrisc    randconfig-r2108-20261222    gcc-9.5.0  cocci
openrisc    randconfig-r2303-20261221    gcc-8.5.0  sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc        generic-32bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261221    gcc-8.5.0
parisc       randconfig-2000-20261222    gcc-8.5.0
parisc       randconfig-2001-20261221    gcc-8.5.0
parisc       randconfig-2001-20261222    gcc-8.5.0
parisc       randconfig-2002-20261221    gcc-11.5.0
parisc       randconfig-2002-20261222    gcc-10.5.0
parisc       randconfig-2003-20261221    gcc-13.5.0
parisc       randconfig-2003-20261222    gcc-10.5.0
parisc       randconfig-2200-20261221    gcc-9.5.0  smatch
parisc       randconfig-2200-20261222    gcc-10.5.0 smatch
parisc      randconfig-r2100-20261222    gcc-8.5.0  cocci
parisc      randconfig-r2101-20261222    gcc-8.5.0  cocci
parisc      randconfig-r2105-20261222    gcc-16.2.0 cocci
parisc      randconfig-r2106-20261222    gcc-9.5.0  cocci
parisc      randconfig-r2110-20261221    gcc-8.5.0  cocci
parisc      randconfig-r2305-20261221    gcc-8.5.0  sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc                cell_defconfig    clang-24
powerpc                cell_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-16.2.0
powerpc             ep8248e_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc             kmeter1_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    gcc-16.2.0
powerpc             mpc83xx_defconfig    clang-24
powerpc                 ps3_defconfig    clang-24
powerpc             rainier_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261221    gcc-12.5.0
powerpc      randconfig-2000-20261222    gcc-10.5.0
powerpc      randconfig-2001-20261221    gcc-10.5.0
powerpc      randconfig-2001-20261222    gcc-10.5.0
powerpc      randconfig-2002-20261221    clang-23
powerpc      randconfig-2002-20261222    gcc-10.5.0
powerpc      randconfig-2003-20261221    gcc-10.5.0
powerpc      randconfig-2003-20261222    gcc-10.5.0
powerpc      randconfig-2004-20261221    gcc-12.5.0
powerpc      randconfig-2004-20261222    gcc-10.5.0
powerpc      randconfig-2200-20261221    clang-17   smatch
powerpc      randconfig-2200-20261222    clang-17   smatch
powerpc     randconfig-r2103-20261222    gcc-8.5.0  cocci
powerpc     randconfig-r2106-20261222    gcc-13.5.0 cocci
powerpc     randconfig-r2111-20261222    gcc-9.5.0  cocci
powerpc     randconfig-r2306-20261222    gcc-14     sparse
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc             tqm8555_defconfig    gcc-16.2.0
powerpc         xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64                alldefconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261221    gcc-10.5.0
powerpc64    randconfig-2000-20261222    gcc-10.5.0
powerpc64    randconfig-2001-20261221    gcc-12.5.0
powerpc64    randconfig-2001-20261222    gcc-10.5.0
powerpc64    randconfig-2002-20261221    gcc-8.5.0
powerpc64    randconfig-2002-20261222    gcc-10.5.0
powerpc64    randconfig-2003-20261221    clang-24
powerpc64    randconfig-2003-20261222    gcc-10.5.0
powerpc64    randconfig-2004-20261221    clang-24
powerpc64    randconfig-2004-20261222    gcc-10.5.0
powerpc64    randconfig-2200-20261221    gcc-16.2.0 smatch
powerpc64    randconfig-2200-20261222    clang-24   smatch
powerpc64   randconfig-r2100-20261221    clang-23   cocci
powerpc64   randconfig-r2101-20261221    gcc-8.5.0  cocci
powerpc64   randconfig-r2102-20261222    gcc-16.2.0 cocci
powerpc64   randconfig-r2104-20261222    gcc-16.2.0 cocci
powerpc64   randconfig-r2304-20261221    gcc-8.5.0  sparse
powerpc64   randconfig-r2306-20261221    gcc-12.5.0 sparse
powerpc64   randconfig-r2307-20261222    gcc-14     sparse
powerpc64   randconfig-r2308-20261222    clang-24   sparse
powerpc64   randconfig-r2309-20261222    gcc-14     sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                       defconfig    clang-19
riscv            nommu_k210_defconfig    gcc-16.2.0
riscv        randconfig-2000-20261221    clang-17
riscv        randconfig-2000-20261222    clang-24
riscv        randconfig-2001-20261221    clang-17
riscv        randconfig-2001-20261222    clang-24
riscv        randconfig-2002-20261221    clang-17
riscv        randconfig-2002-20261222    clang-24
riscv        randconfig-2003-20261221    clang-17
riscv        randconfig-2003-20261222    clang-24
riscv        randconfig-2004-20261221    clang-17
riscv        randconfig-2004-20261222    clang-24
riscv        randconfig-2005-20261221    clang-17
riscv        randconfig-2005-20261222    clang-24
riscv        randconfig-2006-20261221    gcc-16.2.0
riscv        randconfig-2006-20261222    gcc-12.5.0
riscv        randconfig-2007-20261221    gcc-16.2.0
riscv        randconfig-2007-20261222    gcc-12.5.0
riscv        randconfig-2200-20261221    gcc-8.5.0  smatch
riscv        randconfig-2200-20261222    gcc-13.5.0 smatch
riscv       randconfig-r2101-20261221    clang-23   cocci
riscv       randconfig-r2103-20261221    clang-23   cocci
riscv       randconfig-r2111-20261221    clang-24   cocci
riscv       randconfig-r2309-20261221    gcc-12.5.0 sparse
s390                      allnoconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390                        defconfig    clang-24
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261221    clang-19
s390         randconfig-2000-20261222    gcc-13.5.0
s390         randconfig-2001-20261221    gcc-10.5.0
s390         randconfig-2001-20261222    gcc-13.5.0
s390         randconfig-2002-20261221    gcc-16.2.0
s390         randconfig-2002-20261222    gcc-13.5.0
s390         randconfig-2003-20261221    gcc-14.4.0
s390         randconfig-2003-20261222    gcc-13.5.0
s390         randconfig-2004-20261221    gcc-12.5.0
s390         randconfig-2004-20261222    gcc-13.5.0
s390         randconfig-2005-20261221    clang-17
s390         randconfig-2005-20261222    gcc-13.5.0
s390         randconfig-2006-20261221    gcc-16.2.0
s390         randconfig-2006-20261222    gcc-12.5.0
s390         randconfig-2007-20261221    gcc-16.2.0
s390         randconfig-2007-20261222    gcc-12.5.0
s390         randconfig-2200-20261221    clang-17   smatch
s390         randconfig-2200-20261222    clang-24   smatch
s390        randconfig-r2106-20261221    gcc-8.5.0  cocci
s390        randconfig-r2109-20261222    gcc-9.5.0  cocci
s390        randconfig-r2301-20261221    clang-24   sparse
s390        randconfig-r2302-20261222    gcc-9.5.0  sparse
s390        randconfig-r2308-20261221    clang-21   sparse
sh                        allnoconfig    gcc-16.2.0
sh                apsh4ad0a_defconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                     espt_defconfig    gcc-16.2.0
sh           randconfig-2000-20261221    gcc-16.2.0
sh           randconfig-2000-20261222    gcc-16.2.0
sh           randconfig-2001-20261221    gcc-16.2.0
sh           randconfig-2001-20261222    gcc-16.2.0
sh           randconfig-2002-20261221    gcc-13.5.0
sh           randconfig-2002-20261222    gcc-16.2.0
sh           randconfig-2003-20261221    gcc-15.3.0
sh           randconfig-2003-20261222    gcc-16.2.0
sh           randconfig-2004-20261221    gcc-13.5.0
sh           randconfig-2004-20261222    gcc-16.2.0
sh           randconfig-2005-20261221    gcc-16.2.0
sh           randconfig-2005-20261222    gcc-16.2.0
sh           randconfig-2006-20261221    gcc-16.2.0
sh           randconfig-2006-20261222    gcc-12.5.0
sh           randconfig-2007-20261221    gcc-16.2.0
sh           randconfig-2007-20261222    gcc-12.5.0
sh           randconfig-2200-20261221    gcc-16.2.0 smatch
sh           randconfig-2200-20261222    gcc-16.2.0 smatch
sh          randconfig-r2103-20261222    gcc-16.2.0 cocci
sh          randconfig-r2108-20261221    gcc-9.5.0  cocci
sh          randconfig-r2109-20261221    gcc-11.5.0 cocci
sh          randconfig-r2110-20261222    gcc-9.5.0  cocci
sh          randconfig-r2300-20261222    gcc-16.2.0 sparse
sh          randconfig-r2301-20261222    gcc-16.2.0 sparse
sh          randconfig-r2307-20261221    gcc-9.5.0  sparse
sh          randconfig-r2308-20261221    gcc-8.5.0  sparse
sh          randconfig-r2310-20261222    gcc-14     sparse
sh                  sdk7780_defconfig    gcc-16.2.0
sh                   se7780_defconfig    gcc-16.2.0
sh           sh7770_generic_defconfig    gcc-16.2.0
sh                sh7785lcr_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261221    gcc-8.5.0
sparc        randconfig-2000-20261222    gcc-14
sparc        randconfig-2001-20261221    gcc-15.3.0
sparc        randconfig-2001-20261222    gcc-14
sparc        randconfig-2002-20261221    gcc-8.5.0
sparc        randconfig-2002-20261222    gcc-14.4.0
sparc        randconfig-2003-20261221    gcc-8.5.0
sparc        randconfig-2003-20261222    gcc-14.4.0
sparc        randconfig-2200-20261221    gcc-11.5.0 smatch
sparc        randconfig-2200-20261222    gcc-12.5.0 smatch
sparc       randconfig-r2100-20261222    gcc-16.2.0 cocci
sparc       randconfig-r2101-20261222    gcc-16.2.0 cocci
sparc       randconfig-r2103-20261222    gcc-8.5.0  cocci
sparc       randconfig-r2105-20261221    clang-24   cocci
sparc       randconfig-r2105-20261222    gcc-8.5.0  cocci
sparc       randconfig-r2305-20261221    gcc-8.5.0  sparse
sparc       randconfig-r2310-20261221    gcc-12.5.0 sparse
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261221    clang-24
sparc64      randconfig-2000-20261222    gcc-14
sparc64      randconfig-2001-20261221    clang-24
sparc64      randconfig-2001-20261222    gcc-14
sparc64      randconfig-2002-20261221    gcc-8.5.0
sparc64      randconfig-2002-20261222    gcc-14.4.0
sparc64      randconfig-2003-20261221    gcc-8.5.0
sparc64      randconfig-2003-20261222    gcc-14.4.0
sparc64      randconfig-2200-20261221    clang-21   smatch
sparc64      randconfig-2200-20261222    clang-20   smatch
sparc64     randconfig-r2108-20261221    clang-24   cocci
sparc64     randconfig-r2109-20261222    gcc-13.5.0 cocci
sparc64     randconfig-r2110-20261221    clang-24   cocci
sparc64     randconfig-r2304-20261222    gcc-9.5.0  sparse
sparc64     randconfig-r2306-20261221    clang-20   sparse
sparc64     randconfig-r2308-20261222    gcc-14     sparse
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261221    clang-22
um           randconfig-2000-20261222    gcc-14
um           randconfig-2001-20261221    gcc-14
um           randconfig-2001-20261222    gcc-14
um           randconfig-2002-20261221    gcc-8.5.0
um           randconfig-2002-20261222    gcc-14.4.0
um           randconfig-2003-20261221    gcc-8.5.0
um           randconfig-2003-20261222    gcc-14.4.0
um           randconfig-2200-20261221    clang-24   smatch
um           randconfig-2200-20261222    gcc-14     smatch
um          randconfig-r2100-20261221    clang-24   cocci
um          randconfig-r2102-20261221    clang-23   cocci
um          randconfig-r2306-20261221    gcc-8.5.0  sparse
um          randconfig-r2311-20261222    gcc-14     sparse
um                   x86_64_defconfig    clang-24
x86_64                   alldefconfig    gcc-16.2.0
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261221    clang-23
x86_64       randconfig-2000-20261222    gcc-14
x86_64       randconfig-2001-20261221    clang-23
x86_64       randconfig-2001-20261222    gcc-14
x86_64       randconfig-2002-20261221    clang-23
x86_64       randconfig-2002-20261222    gcc-14
x86_64       randconfig-2003-20261221    clang-23
x86_64       randconfig-2003-20261222    gcc-14
x86_64       randconfig-2004-20261221    clang-23
x86_64       randconfig-2004-20261222    gcc-14
x86_64       randconfig-2005-20261221    clang-23
x86_64       randconfig-2005-20261222    gcc-14
x86_64       randconfig-2006-20261221    clang-23
x86_64       randconfig-2006-20261222    gcc-14
x86_64       randconfig-2007-20261221    clang-23
x86_64       randconfig-2007-20261221    gcc-14
x86_64       randconfig-2007-20261222    gcc-14
x86_64       randconfig-2008-20261221    clang-23
x86_64       randconfig-2008-20261222    gcc-14
x86_64       randconfig-2009-20261221    clang-23
x86_64       randconfig-2009-20261221    gcc-14
x86_64       randconfig-2009-20261222    gcc-14
x86_64       randconfig-2010-20261221    clang-23
x86_64       randconfig-2010-20261221    gcc-14
x86_64       randconfig-2010-20261222    gcc-14
x86_64       randconfig-2011-20261221    clang-23
x86_64       randconfig-2011-20261222    gcc-14
x86_64       randconfig-2100-20261221    gcc-12     cocci
x86_64       randconfig-2100-20261222    clang-23   cocci
x86_64       randconfig-2101-20261221    gcc-12     cocci
x86_64       randconfig-2101-20261222    clang-23   cocci
x86_64       randconfig-2102-20261221    gcc-12     cocci
x86_64       randconfig-2102-20261222    clang-23   cocci
x86_64       randconfig-2103-20261221    gcc-12     cocci
x86_64       randconfig-2103-20261222    clang-23   cocci
x86_64       randconfig-2104-20261221    gcc-12     cocci
x86_64       randconfig-2104-20261222    clang-23   cocci
x86_64       randconfig-2105-20261221    gcc-12     cocci
x86_64       randconfig-2105-20261222    clang-23   cocci
x86_64       randconfig-2200-20261221    clang-23   smatch
x86_64       randconfig-2200-20261222    gcc-12     smatch
x86_64       randconfig-2300-20261221    clang-23   sparse
x86_64       randconfig-2300-20261222    clang-23   sparse
x86_64       randconfig-2301-20261221    clang-23   sparse
x86_64       randconfig-2301-20261222    clang-23   sparse
x86_64       randconfig-2302-20261221    clang-23   sparse
x86_64       randconfig-2302-20261222    clang-23   sparse
x86_64      randconfig-r2107-20261221    gcc-14     cocci
x86_64      randconfig-r2304-20261222    gcc-16.2.0 sparse
x86_64      randconfig-r2309-20261222    clang-24   sparse
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2000-20261221    gcc-8.5.0
xtensa       randconfig-2000-20261222    gcc-8.5.0
xtensa       randconfig-2001-20261221    gcc-8.5.0
xtensa       randconfig-2001-20261222    gcc-8.5.0
xtensa       randconfig-2002-20261221    gcc-8.5.0
xtensa       randconfig-2002-20261222    gcc-14.4.0
xtensa       randconfig-2003-20261221    gcc-8.5.0
xtensa       randconfig-2003-20261222    gcc-14.4.0
xtensa       randconfig-2200-20261221    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261222    gcc-14.4.0 smatch
xtensa      randconfig-r2107-20261221    gcc-8.5.0  cocci
xtensa      randconfig-r2308-20261221    gcc-12.5.0 sparse
xtensa      randconfig-r2311-20261221    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
