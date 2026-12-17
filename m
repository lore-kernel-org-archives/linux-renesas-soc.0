Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478585;
	b=H65WkdiqVttih2bvWKTj9flDFN0z1OSHO3bmR7TnnBIobSJpq7GEMtuwm+aGe68cNMyF
	 Rj9yJPnwu12dmnKW+feLQUrmZRsCgKgJONHiNLYXP6HKpm53scYwugjmcft7NyrSci+qx
	 7EWuK+h4xDpJglfJS/49mPUTXzazerU9iqgOLTFJ9EeUgT3ycmnv3N+gw3VCqOQCL6zy4
	 me7M+sNeahy/VmKqr5d3SQutMCF0erlznrFzt6/PPVtiCYuacQD80KYSwnUC89ssoEo9q
	 D0KW7LE3MYjefvy9pyO94r1FEjiIS2DQTa88I6yL6uv5Q/oWXWTYodzjrZYR6fWOevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478585;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=paAlFMSE+fwXVGlOe+rhyL8+H7q/INmz5RU0p3fWogQ=;
	b=ntg4InImcYfnhnC5Sb5KDjHj9rRuHd2lk1lHpurN6rliSBOMfRbaXh6Qgp5bTpHXLQA7
	 KKeyJu1UUSJ5UADdM1xQoYPLq+CDR1FxqJKEb2etLV6pGozzRHChz/zG3KfnGTHQkCSCY
	 /O/ymCm4tN88lDLy60aD3377s4SIxEr3n152l4ACzMkJPru5FGbsRLwXe7qwxmw8BfGOX
	 vuS9BaKLlgz52hPRXAvFRfZSIOPP7rDqK0M8A31qCSiY06jIM1sxGuVwgbPzb/j0Z23Jc
	 zrLc2XMHa8mhRYYiUxtEdzrZ0tDgrlB6k4srNhUOqk6VpxGqlouIFHgts0t4MarXhqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AXDsVZXY;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97493606A31D
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 03:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97493606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AXDsVZXY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797478584; x=1829014584;
  h=date:from:to:cc:subject:message-id;
  bh=paAlFMSE+fwXVGlOe+rhyL8+H7q/INmz5RU0p3fWogQ=;
  b=AXDsVZXYB0Dq0gjmkB26gAQEJu382Hxgi5p/1wDNInHQPYWDcTdJX5sd
   4cOM7AhUNm5b3Sy0pokZx8ehYKDenxHtHgHmEXwFvKaA32TLCpusVYvca
   Y7t7F0CPblrQ1Eg8PTD/5vSc3KOdsiXc99wdUcckhBrJxI7dlcpg0lh5F
   10j0zuhlgD75do33xesv/7F36ffMwC6SQ+qUJxvUSJfKSeWcwqNHVb9JK
   /NOE04MvxzKwYB7jluba73pP69j+AKUgvj2MpitXFHMb4AOTKSBx04+nH
   fSjS+0QQfNMGDeijcnqd6uCwEcQF+0e9lcxPkFB1HF+7k9UYm8DkwQ5Kp
   g==;
X-CSE-ConnectionGUID: xfqooqEHQ3CW/aglItojfw==
X-CSE-MsgGUID: bkcE6K5uRRGhrVug6TUmHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6724205"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6724205"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:36:24 -0800
X-CSE-ConnectionGUID: evZnbgQ/Tuan8e5WtJfFvw==
X-CSE-MsgGUID: lIV6+uIbSIWv2y0O2fBd+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17417400"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 16 Dec 2026 19:36:23 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2I0-00000000MKN-1oFe;
	Thu, 17 Dec 2026 03:36:20 +0000
Date: Thu, 17 Dec 2026 11:35:45 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org
Subject: 
 [geert-renesas-drivers:topic:rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-wip]
 BUILD SUCCESS WITH UNVERIFIED WARNING
 6fbec4a57e53d8e0496078f78c2d3b260ae0b81c
Message-ID: <20261217113545.vMPXH7tg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-wip
branch HEAD: 6fbec4a57e53d8e0496078f78c2d3b260ae0b81c  [RFC] pmdomain: renesas: r8a78000: Convert to of_dev_clk_get_from_provider()

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261216154441.Zpo6C9VI-lkp@intel.com

    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0788000 (renesas,r8a78000-i3c): clock-names: ['pclk', 'tclk'] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0788000 (renesas,r8a78000-i3c): clocks: [[74, 26], [74, 31]] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0788000 (renesas,r8a78000-i3c): interrupt-names: ['main'] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0788000 (renesas,r8a78000-i3c): interrupts: [[2, 4, 4]] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0789000 (renesas,r8a78000-i3c): clock-names: ['pclk', 'tclk'] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0789000 (renesas,r8a78000-i3c): clocks: [[74, 26], [74, 31]] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0789000 (renesas,r8a78000-i3c): interrupt-names: ['main'] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0789000 (renesas,r8a78000-i3c): interrupts: [[2, 5, 8]] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c078a000 (renesas,r8a78000-i3c): clock-names: ['pclk', 'tclk'] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c078a000 (renesas,r8a78000-i3c): clocks: [[74, 26], [74, 31]] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c078a000 (renesas,r8a78000-i3c): interrupt-names: ['main'] is too short
    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c078a000 (renesas,r8a78000-i3c): interrupts: [[2, 6, 8]] is too short

Warning ids grouped by kconfigs:

recent_errors
|-- arm64-allnoconfig
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c0788000-(renesas-r8a78000-i3c):clock-names:pclk-tclk-is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c0788000-(renesas-r8a78000-i3c):clocks:is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c0788000-(renesas-r8a78000-i3c):interrupt-names:main-is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c0788000-(renesas-r8a78000-i3c):interrupts:is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c0789000-(renesas-r8a78000-i3c):clock-names:pclk-tclk-is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c0789000-(renesas-r8a78000-i3c):clocks:is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c0789000-(renesas-r8a78000-i3c):interrupt-names:main-is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c0789000-(renesas-r8a78000-i3c):interrupts:is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c078a000-(renesas-r8a78000-i3c):clock-names:pclk-tclk-is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c078a000-(renesas-r8a78000-i3c):clocks:is-too-short
|   |-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c078a000-(renesas-r8a78000-i3c):interrupt-names:main-is-too-short
|   `-- arch-arm64-boot-dts-renesas-r8a78000-ironhide.dtb:i3c-c078a000-(renesas-r8a78000-i3c):interrupts:is-too-short
|-- arm64-randconfig-2200-20261215
|   `-- drivers-watchdog-renesas_wwdt.c-wwdt_probe()-warn:inconsistent-indenting
`-- microblaze-randconfig-2200-20261215
    `-- drivers-watchdog-renesas_wwdt.c-wwdt_probe()-warn:inconsistent-indenting

elapsed time: 1716m

configs tested: 358
configs skipped: 7

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261215    gcc-13.5.0
alpha        randconfig-2000-20261216    gcc-10.5.0
alpha        randconfig-2001-20261215    gcc-13.5.0
alpha        randconfig-2001-20261216    gcc-10.5.0
alpha        randconfig-2200-20261216    gcc-14.4.0 smatch
alpha       randconfig-r2302-20261216    clang-24   sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261215    gcc-13.5.0
arc          randconfig-2001-20261215    gcc-13.5.0
arc          randconfig-2002-20261215    gcc-13.5.0
arc          randconfig-2003-20261215    gcc-13.5.0
arc          randconfig-2004-20261215    gcc-13.5.0
arc          randconfig-2005-20261215    gcc-13.5.0
arc          randconfig-2006-20261216    clang-17
arc          randconfig-2007-20261216    clang-17
arc          randconfig-2200-20261216    gcc-10.5.0 smatch
arc         randconfig-r2110-20261215    clang-21   cocci
arc         randconfig-r2111-20261215    clang-21   cocci
arc         randconfig-r2311-20261216    gcc-15.3.0 sparse
arm               aspeed_g5_defconfig    clang-24
arm                         defconfig    gcc-16.2.0
arm          randconfig-2000-20261215    clang-24
arm          randconfig-2000-20261216    gcc-8.5.0
arm          randconfig-2001-20261215    clang-24
arm          randconfig-2001-20261216    gcc-8.5.0
arm          randconfig-2002-20261215    clang-24
arm          randconfig-2002-20261216    gcc-8.5.0
arm          randconfig-2003-20261216    clang-17
arm          randconfig-2004-20261216    clang-17
arm          randconfig-2005-20261216    clang-17
arm          randconfig-2006-20261216    clang-17
arm          randconfig-2200-20261216    gcc-16.2.0 smatch
arm         randconfig-r2103-20261216    gcc-16.2.0 cocci
arm         randconfig-r2104-20261216    gcc-16.2.0 cocci
arm         randconfig-r2109-20261216    gcc-10.5.0 cocci
arm         randconfig-r2303-20261216    clang-24   sparse
arm         randconfig-r2307-20261216    gcc-15.3.0 sparse
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261215    clang-24
arm64        randconfig-2000-20261216    gcc-8.5.0
arm64        randconfig-2001-20261215    clang-24
arm64        randconfig-2001-20261216    gcc-8.5.0
arm64        randconfig-2002-20261215    clang-24
arm64        randconfig-2002-20261216    gcc-8.5.0
arm64        randconfig-2003-20261215    gcc-16.2.0
arm64        randconfig-2003-20261216    gcc-14.4.0
arm64        randconfig-2004-20261215    gcc-16.2.0
arm64        randconfig-2004-20261216    gcc-14.4.0
arm64        randconfig-2005-20261215    gcc-16.2.0
arm64        randconfig-2005-20261216    gcc-14.4.0
arm64        randconfig-2006-20261215    gcc-16.2.0
arm64        randconfig-2006-20261216    gcc-14.4.0
arm64        randconfig-2200-20261215    clang-21   smatch
arm64       randconfig-r2110-20261216    gcc-10.5.0 cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261215    gcc-15.3.0
csky         randconfig-2000-20261216    gcc-12.5.0
csky         randconfig-2001-20261215    gcc-15.3.0
csky         randconfig-2001-20261216    gcc-12.5.0
csky         randconfig-2002-20261215    gcc-16.2.0
csky         randconfig-2002-20261216    gcc-14.4.0
csky         randconfig-2003-20261215    gcc-16.2.0
csky         randconfig-2003-20261216    gcc-14.4.0
csky         randconfig-2200-20261216    gcc-16.2.0 smatch
csky        randconfig-r2100-20261216    gcc-10.5.0 cocci
csky        randconfig-r2100-20261216    gcc-16.2.0 cocci
csky        randconfig-r2300-20261215    gcc-16.2.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261215    gcc-15.3.0
hexagon      randconfig-2000-20261216    gcc-12.5.0
hexagon      randconfig-2001-20261215    gcc-15.3.0
hexagon      randconfig-2001-20261216    gcc-12.5.0
hexagon      randconfig-2002-20261216    clang-24
hexagon      randconfig-2003-20261216    clang-24
hexagon      randconfig-2200-20261215    clang-24   smatch
hexagon      randconfig-2200-20261216    clang-24   smatch
hexagon     randconfig-r2300-20261216    clang-24   sparse
hexagon     randconfig-r2303-20261215    gcc-16.2.0 sparse
hexagon     randconfig-r2310-20261216    gcc-15.3.0 sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261215    clang-23
i386         randconfig-2000-20261216    gcc-14
i386         randconfig-2001-20261215    clang-23
i386         randconfig-2001-20261216    gcc-14
i386         randconfig-2002-20261215    clang-23
i386         randconfig-2002-20261216    gcc-14
i386         randconfig-2003-20261215    clang-23
i386         randconfig-2003-20261216    gcc-14
i386         randconfig-2004-20261215    clang-23
i386         randconfig-2004-20261216    gcc-14
i386         randconfig-2005-20261215    clang-23
i386         randconfig-2005-20261216    gcc-14
i386         randconfig-2006-20261216    clang-23
i386         randconfig-2007-20261216    clang-23
i386         randconfig-2008-20261216    clang-23
i386         randconfig-2009-20261216    clang-23
i386         randconfig-2010-20261216    clang-23
i386         randconfig-2011-20261216    clang-23
i386         randconfig-2012-20261216    clang-23
i386         randconfig-2100-20261216    clang-23   cocci
i386         randconfig-2101-20261216    clang-23   cocci
i386         randconfig-2102-20261216    clang-23   cocci
i386         randconfig-2103-20261216    clang-23   cocci
i386         randconfig-2104-20261216    clang-23   cocci
i386         randconfig-2105-20261216    clang-23   cocci
i386         randconfig-2200-20261215    gcc-14     smatch
i386         randconfig-2200-20261216    gcc-14     smatch
i386         randconfig-2300-20261215    clang-23   sparse
i386         randconfig-2301-20261215    clang-23   sparse
i386         randconfig-2302-20261215    clang-23   sparse
i386        randconfig-r2104-20261216    gcc-10.5.0 cocci
i386        randconfig-r2108-20261215    clang-21   cocci
i386        randconfig-r2301-20261216    clang-24   sparse
i386        randconfig-r2307-20261216    gcc-15.3.0 sparse
loongarch                alldefconfig    clang-24
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261215    gcc-9.5.0
loongarch    randconfig-2000-20261216    gcc-10.5.0
loongarch    randconfig-2001-20261215    gcc-9.5.0
loongarch    randconfig-2001-20261216    gcc-10.5.0
loongarch    randconfig-2002-20261216    clang-24
loongarch    randconfig-2003-20261216    clang-24
loongarch    randconfig-2200-20261215    clang-18   smatch
loongarch    randconfig-2200-20261216    gcc-13.5.0 smatch
m68k                        defconfig    clang-22
m68k         randconfig-2000-20261215    gcc-13.5.0
m68k         randconfig-2000-20261216    gcc-10.5.0
m68k         randconfig-2001-20261215    gcc-13.5.0
m68k         randconfig-2001-20261216    gcc-10.5.0
m68k         randconfig-2200-20261216    gcc-11.5.0 smatch
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261215    gcc-13.5.0
microblaze   randconfig-2000-20261216    gcc-10.5.0
microblaze   randconfig-2001-20261215    gcc-13.5.0
microblaze   randconfig-2001-20261216    gcc-10.5.0
microblaze   randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze  randconfig-r2103-20261216    gcc-10.5.0 cocci
microblaze  randconfig-r2311-20261216    gcc-15.3.0 sparse
mips             cu1000-neo_defconfig    clang-24
mips                   ip32_defconfig    clang-24
mips         randconfig-2000-20261215    gcc-8.5.0
mips         randconfig-2000-20261216    clang-24
mips         randconfig-2001-20261215    gcc-8.5.0
mips         randconfig-2001-20261216    clang-24
mips         randconfig-2002-20261215    gcc-8.5.0
mips         randconfig-2002-20261216    clang-24
mips         randconfig-2200-20261216    clang-23   smatch
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261215    gcc-9.5.0
nios2        randconfig-2000-20261216    gcc-10.5.0
nios2        randconfig-2001-20261215    gcc-9.5.0
nios2        randconfig-2001-20261216    gcc-10.5.0
nios2        randconfig-2002-20261216    clang-24
nios2        randconfig-2003-20261216    clang-24
nios2        randconfig-2200-20261215    gcc-9.5.0  smatch
nios2        randconfig-2200-20261216    gcc-8.5.0  smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261215    gcc-8.5.0
openrisc     randconfig-2000-20261216    clang-24
openrisc     randconfig-2001-20261215    gcc-8.5.0
openrisc     randconfig-2001-20261216    clang-24
openrisc     randconfig-2002-20261215    gcc-8.5.0
openrisc     randconfig-2002-20261216    clang-24
openrisc     randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc     randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc    randconfig-r2105-20261216    gcc-16.2.0 cocci
openrisc    randconfig-r2302-20261215    gcc-16.2.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261215    gcc-9.5.0
parisc       randconfig-2000-20261216    gcc-10.5.0
parisc       randconfig-2001-20261215    gcc-9.5.0
parisc       randconfig-2001-20261216    gcc-10.5.0
parisc       randconfig-2002-20261215    gcc-10.5.0
parisc       randconfig-2002-20261216    gcc-13.5.0
parisc       randconfig-2003-20261215    gcc-10.5.0
parisc       randconfig-2003-20261216    gcc-13.5.0
parisc       randconfig-2200-20261215    gcc-11.5.0 smatch
parisc       randconfig-2200-20261216    gcc-8.5.0  smatch
parisc      randconfig-r2108-20261216    gcc-10.5.0 cocci
parisc      randconfig-r2308-20261216    gcc-15.3.0 sparse
parisc64                    defconfig    clang-22
powerpc         mpc836x_rdk_defconfig    clang-24
powerpc          mpc885_ads_defconfig    clang-24
powerpc      randconfig-2000-20261215    clang-23
powerpc      randconfig-2000-20261216    gcc-11.5.0
powerpc      randconfig-2001-20261215    clang-23
powerpc      randconfig-2001-20261216    gcc-11.5.0
powerpc      randconfig-2002-20261215    clang-23
powerpc      randconfig-2002-20261216    gcc-11.5.0
powerpc      randconfig-2003-20261215    gcc-10.5.0
powerpc      randconfig-2003-20261216    gcc-13.5.0
powerpc      randconfig-2004-20261215    gcc-10.5.0
powerpc      randconfig-2004-20261216    gcc-13.5.0
powerpc      randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc      randconfig-2200-20261216    clang-24   smatch
powerpc     randconfig-r2101-20261216    gcc-16.2.0 cocci
powerpc     randconfig-r2106-20261216    gcc-10.5.0 cocci
powerpc          storcenter_defconfig    clang-24
powerpc         xes_mpc85xx_defconfig    clang-24
powerpc64    randconfig-2000-20261215    clang-23
powerpc64    randconfig-2000-20261216    gcc-11.5.0
powerpc64    randconfig-2001-20261215    clang-23
powerpc64    randconfig-2001-20261216    gcc-11.5.0
powerpc64    randconfig-2002-20261215    clang-23
powerpc64    randconfig-2002-20261216    gcc-11.5.0
powerpc64    randconfig-2003-20261215    gcc-10.5.0
powerpc64    randconfig-2003-20261216    gcc-13.5.0
powerpc64    randconfig-2004-20261215    gcc-10.5.0
powerpc64    randconfig-2004-20261216    gcc-13.5.0
powerpc64    randconfig-2200-20261215    clang-17   smatch
powerpc64    randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64   randconfig-r2102-20261216    gcc-10.5.0 cocci
powerpc64   randconfig-r2107-20261215    clang-21   cocci
powerpc64   randconfig-r2306-20261216    gcc-15.3.0 sparse
powerpc64   randconfig-r2309-20261216    gcc-15.3.0 sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261215    clang-24
riscv        randconfig-2000-20261216    gcc-15.3.0
riscv        randconfig-2001-20261215    clang-24
riscv        randconfig-2001-20261216    gcc-15.3.0
riscv        randconfig-2002-20261215    clang-24
riscv        randconfig-2002-20261216    gcc-15.3.0
riscv        randconfig-2003-20261215    clang-24
riscv        randconfig-2003-20261216    gcc-15.3.0
riscv        randconfig-2004-20261215    clang-24
riscv        randconfig-2004-20261216    gcc-15.3.0
riscv        randconfig-2005-20261215    clang-24
riscv        randconfig-2005-20261216    gcc-15.3.0
riscv        randconfig-2006-20261216    gcc-8.5.0
riscv        randconfig-2007-20261216    gcc-8.5.0
riscv        randconfig-2200-20261215    gcc-12.5.0 smatch
riscv        randconfig-2200-20261216    gcc-8.5.0  smatch
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261216    clang-20
s390         randconfig-2001-20261216    clang-20
s390         randconfig-2002-20261216    clang-20
s390         randconfig-2003-20261216    clang-20
s390         randconfig-2004-20261216    clang-20
s390         randconfig-2005-20261216    clang-20
s390         randconfig-2006-20261216    gcc-8.5.0
s390         randconfig-2007-20261216    gcc-8.5.0
s390         randconfig-2200-20261216    gcc-11.5.0 smatch
sh                          defconfig    gcc-14
sh                  landisk_defconfig    clang-24
sh           randconfig-2000-20261215    gcc-15.3.0
sh           randconfig-2001-20261215    gcc-15.3.0
sh           randconfig-2002-20261215    gcc-15.3.0
sh           randconfig-2003-20261215    gcc-15.3.0
sh           randconfig-2004-20261215    gcc-15.3.0
sh           randconfig-2005-20261215    gcc-15.3.0
sh           randconfig-2006-20261216    gcc-8.5.0
sh           randconfig-2007-20261216    gcc-8.5.0
sh           randconfig-2200-20261216    gcc-10.5.0 smatch
sh          randconfig-r2301-20261215    gcc-16.2.0 sparse
sh          randconfig-r2305-20261215    gcc-16.2.0 sparse
sh                    titan_defconfig    clang-24
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261215    clang-21
sparc        randconfig-2000-20261216    clang-24
sparc        randconfig-2001-20261215    clang-21
sparc        randconfig-2001-20261216    clang-24
sparc        randconfig-2002-20261216    clang-24
sparc        randconfig-2003-20261216    clang-24
sparc        randconfig-2200-20261215    gcc-8.5.0  smatch
sparc        randconfig-2200-20261216    gcc-16.2.0 smatch
sparc       randconfig-r2109-20261215    clang-21   cocci
sparc       randconfig-r2306-20261216    gcc-15.3.0 sparse
sparc       randconfig-r2309-20261216    gcc-15.3.0 sparse
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261215    clang-21
sparc64      randconfig-2000-20261216    clang-24
sparc64      randconfig-2001-20261215    clang-21
sparc64      randconfig-2001-20261216    clang-24
sparc64      randconfig-2002-20261216    clang-24
sparc64      randconfig-2003-20261216    clang-24
sparc64      randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64      randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64     randconfig-r2106-20261215    clang-21   cocci
sparc64     randconfig-r2111-20261216    gcc-10.5.0 cocci
sparc64     randconfig-r2304-20261216    clang-24   sparse
sparc64     randconfig-r2305-20261216    clang-24   sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261215    clang-21
um           randconfig-2000-20261216    clang-24
um           randconfig-2001-20261215    clang-21
um           randconfig-2001-20261216    clang-24
um           randconfig-2002-20261216    clang-24
um           randconfig-2003-20261216    clang-24
um           randconfig-2200-20261215    gcc-14     smatch
um           randconfig-2200-20261216    clang-24   smatch
um          randconfig-r2107-20261216    gcc-10.5.0 cocci
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261215    gcc-14
x86_64       randconfig-2000-20261216    gcc-14
x86_64       randconfig-2001-20261215    gcc-14
x86_64       randconfig-2001-20261216    gcc-14
x86_64       randconfig-2002-20261215    gcc-14
x86_64       randconfig-2002-20261216    gcc-14
x86_64       randconfig-2003-20261215    gcc-14
x86_64       randconfig-2003-20261216    gcc-14
x86_64       randconfig-2004-20261215    gcc-14
x86_64       randconfig-2004-20261216    gcc-14
x86_64       randconfig-2005-20261215    gcc-14
x86_64       randconfig-2005-20261216    gcc-14
x86_64       randconfig-2006-20261215    gcc-14
x86_64       randconfig-2006-20261216    clang-23
x86_64       randconfig-2007-20261215    gcc-14
x86_64       randconfig-2007-20261216    clang-23
x86_64       randconfig-2008-20261215    gcc-14
x86_64       randconfig-2008-20261216    clang-23
x86_64       randconfig-2009-20261215    gcc-14
x86_64       randconfig-2009-20261216    clang-23
x86_64       randconfig-2010-20261215    gcc-14
x86_64       randconfig-2010-20261216    clang-23
x86_64       randconfig-2011-20261215    gcc-14
x86_64       randconfig-2011-20261216    clang-23
x86_64       randconfig-2100-20261215    gcc-14     cocci
x86_64       randconfig-2100-20261216    gcc-13     cocci
x86_64       randconfig-2101-20261215    gcc-14     cocci
x86_64       randconfig-2101-20261216    gcc-13     cocci
x86_64       randconfig-2102-20261215    gcc-14     cocci
x86_64       randconfig-2102-20261216    gcc-13     cocci
x86_64       randconfig-2103-20261215    gcc-14     cocci
x86_64       randconfig-2103-20261216    gcc-13     cocci
x86_64       randconfig-2104-20261215    gcc-14     cocci
x86_64       randconfig-2104-20261216    gcc-13     cocci
x86_64       randconfig-2105-20261215    gcc-14     cocci
x86_64       randconfig-2105-20261216    gcc-13     cocci
x86_64       randconfig-2200-20261215    clang-23   smatch
x86_64       randconfig-2200-20261216    clang-23   smatch
x86_64       randconfig-2300-20261215    clang-23   sparse
x86_64       randconfig-2301-20261215    clang-23   sparse
x86_64       randconfig-2302-20261215    clang-23   sparse
x86_64      randconfig-r2102-20261216    gcc-16.2.0 cocci
x86_64      randconfig-r2304-20261215    gcc-16.2.0 sparse
x86_64      randconfig-r2310-20261216    gcc-15.3.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa          cadence_csp_defconfig    clang-24
xtensa       randconfig-2000-20261215    gcc-15.3.0
xtensa       randconfig-2000-20261216    gcc-12.5.0
xtensa       randconfig-2001-20261215    gcc-15.3.0
xtensa       randconfig-2001-20261216    gcc-12.5.0
xtensa       randconfig-2002-20261216    clang-24
xtensa       randconfig-2003-20261216    clang-24
xtensa       randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa       randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa      randconfig-r2101-20261216    gcc-10.5.0 cocci
xtensa      randconfig-r2105-20261216    gcc-10.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
