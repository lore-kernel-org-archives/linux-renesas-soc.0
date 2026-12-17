Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478525;
	b=MBDH4KoGBwdU3RL/ZVwjzZiPnj6fgfUSAOuAMYR9N2eleZQVFgtBKwXbVd7e+GTj/r5o
	 N2uYGhygT7k2QFBRxjDmxFkXXtAqoWwmdUW44JQq41teOgdSIP6BBOQ1on7c+RIbmPdmc
	 FvAaVr5IhhzxvLswi336xDiMUIL7MTorK4LfbzDhrMnnT+ne2/GJRqEjsghImqeoXT9Tx
	 Kp2s77EFjAHkCHbGcHBw4rXmwBa1HG63k9ojRK6RpT0cUfJiXLho66bWPFdv7fGUFwQnO
	 jdWanNvvckpwbRQEPSBXdJHrDET6nrv0LrXld/yO6PPC49USzApX51E1+uWcp+oUY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478525;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RiGcFHnNlWLzICYegB02xgKpmYSAfJsxO4Eqb3JqGi4=;
	b=grJJZoXO5vf1Ea3lmGP0/rd2xnnew33R+rcs9Ts67xL8dbHmF/pkF9flQVIfyfzmMdmr
	 QSWVVpAQOl4jL5rVXmdkGioffyXyflYsySaoWQtg0ql6KQDy8MSGA8WQb/6pg3L/Rd1G8
	 mVxJj2m+y6D52WWBIwB2HsWa5pa5s9DJvrJIvpyIKyEQw9HWjszAOa/2nXa0+8rHRAuRF
	 wwdrv8xdcr6s+dg1rYpxoOvrxmw+EcdiJkAHRCcZjjRnHiCLpKEIFRgRh07JpIEpYc8vx
	 STH4wtafc4k5zDkz1XB7xWDT7WqyNLgIq5F6pvD0b/Au97GGv9y1044jJ2ceK8SW2OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j6SLODyp;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD07606A31D
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 03:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j6SLODyp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797478524; x=1829014524;
  h=date:from:to:cc:subject:message-id;
  bh=RiGcFHnNlWLzICYegB02xgKpmYSAfJsxO4Eqb3JqGi4=;
  b=j6SLODypg79+GRYtXvktZFpHaiNTpwOB89Dnl4gf24JkdjIkg0h9qg9X
   y6YytBaZqxDZEifoKVdxhCxTpAj6gxctzoSNxRz5obtaP74gju3WS1WFd
   MHHXslb3J5A/4p8t7ie7BKFwZF0zy/Mwrm+alMpCw67fwVhlNNNbDS5FW
   lCc+hRlowRcT7h/Ju5TkYrHYa7UnVlupYAfTAc+mi3hpn+oaPfgd3sVBF
   dcakebA4/6aCrmNCxKNg/zR9ZW9sM0dFxgcgu9x86VmWh4EeAG1CRviaa
   MFkC1hXxQhwvkE4zwOL9q0LPw2Mp7c6wQwd2yx1ZtqFKdIrbxLXUMO9ac
   w==;
X-CSE-ConnectionGUID: /vpPa6+SSbOwJsl+jO6MtQ==
X-CSE-MsgGUID: QekDTmrLSfi9mxQ6tWOn4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6724152"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6724152"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:35:24 -0800
X-CSE-ConnectionGUID: 71iQMDyFT9S8RnGr67domQ==
X-CSE-MsgGUID: id/BRvnXTQa4UrY44oWW7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17417279"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 16 Dec 2026 19:35:23 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2H2-00000000MJd-0P75;
	Thu, 17 Dec 2026 03:35:20 +0000
Date: Thu, 17 Dec 2026 11:35:03 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org
Subject: [geert-renesas-drivers:master] BUILD SUCCESS
 7d6094c784369f31a0a10becfbe6cd52ea4ee44e
Message-ID: <20261217113503.HLBCVSbp-lkp@intel.com>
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
branch HEAD: 7d6094c784369f31a0a10becfbe6cd52ea4ee44e  [LOCAL] riscv: rzfive: defconfig: Update for renesas-drivers

elapsed time: 1716m

configs tested: 355
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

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
