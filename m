Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938109;
	b=UVkqBkLso251+z86g6ZALMqyGGv4YPcdLCr6brrGoV3D4Byt8IXrmoec4i4dVl/OEESO
	 qcIJCVcwP/l/Csxf1fx8DLZelHzcpGi/M5EMjNvWgpSA49Fkub1VtkRv2H/WGNA7A2Puo
	 xLrZ6fAsiDHV/gXSCS2Jpc68vGU/tzQq1XMuzXx1W1jnRc2sGGDYDU3x54kwphSM2FzM7
	 L7Q5Gp5mUbJRDg7WhiFjj1owEYcb1mMbitzTVM5SMRvJrpVhcDKX7L9HxL1LAN4CtR3z1
	 USs19XWbPhnnyU5URb4j7LH9uHQax3xGZsvDn908M4tG1YShcnMq8+vErRm0IwFMluQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938109;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xkQceg6n/lXsuoDcRryyw6Z+f6KnicQILLgdE3RhAXg=;
	b=hFAENiDP7qsnVL8w5fM0Ln47IAmWlwkKvZM5HgYcOyShMc031tG4Sd4HCYTaOZ4vrbFZ
	 EVu5XVtcx11qrBJvNVWrhRfndpIq+sY/27ERRstowrHfBOAb7hu+VcmkW7U+GQIu58dEY
	 Aj3hoQgfEiaGZuhG1TVsCHlFIiv6baUljJK8lP6SYYqofuNRcNh3MCV4xCa2vTYCqiPzF
	 og7X7KJDfVf77pZZx8ByTsakpqIiZZTqtG7BTZ6RDhAWxArrldQOs4WiSyJTueBqlZHgK
	 SvS7X3511RVLiM5jNsck4rfdHvtsd9R7xV8RD+rkR69Gkup5C7Y6GaQJHfDI1RBgUPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mFbFzDzz;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5227B606A33A
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 11:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5227B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mFbFzDzz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797938108; x=1829474108;
  h=date:from:to:cc:subject:message-id;
  bh=xkQceg6n/lXsuoDcRryyw6Z+f6KnicQILLgdE3RhAXg=;
  b=mFbFzDzz/Gg9EfHKFWT7A/bYz9UWbadq7e2Jlh7jtqMevTV0ne/Sy8nG
   ZzwVbgO2Z7Xo/Te9MgFo7Q/s6fpKQyz4nRFvO44gr7XHBbTzz7RcZdg2K
   xGBFUkJ3Y6MhlQTpmbTS7BIKijpFFNIxSBRidUKIs5xuCc//Ko+1VNM6Z
   cjwbVaGT1cRvNE3PyaM30NMXg6At5kCl/kQxx5CqcnDWFlSgi+jKVhvVB
   vrcrCENE9v3MqXnw2lADZWNVNCklMjZ0Fb3lKSYHgaJ02iG3fS6vLAzFU
   PJOnMLfN3eXqweq94myHDDTNJQnDi8rum1a4GNAHRVlfAAntsvD6AQnA+
   Q==;
X-CSE-ConnectionGUID: A6s1DlDKQrW0DDotD4egtA==
X-CSE-MsgGUID: AG0azSINQNmDUPBtpWZIMg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7014488"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7014488"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:15:07 -0800
X-CSE-ConnectionGUID: TaWElKXURT+D7vNru4hXSQ==
X-CSE-MsgGUID: JJXcpLcPRFSayD3AAPrWcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20676613"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 22 Dec 2026 03:15:06 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfxpg-000000003yw-0OFB;
	Tue, 22 Dec 2026 11:15:04 +0000
Date: Tue, 22 Dec 2026 19:14:50 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org
Subject: [geert-renesas-devel:topic:renesas-defconfig] BUILD SUCCESS
 20ce782c781703f34bf0a2f3cfe3e1e5570d3c6c
Message-ID: <20261222191450.ANzXStKh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git topic/renesas-defconfig
branch HEAD: 20ce782c781703f34bf0a2f3cfe3e1e5570d3c6c  Merge tag 'v7.4' into topic/renesas-defconfig

elapsed time: 1535m

configs tested: 402
configs skipped: 245

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261222    gcc-16.2.0
alpha        randconfig-2001-20261222    gcc-16.2.0
alpha        randconfig-2200-20261222    gcc-12.5.0 smatch
alpha       randconfig-r2101-20261222    gcc-16.2.0 cocci
alpha       randconfig-r2103-20261222    gcc-16.2.0 cocci
alpha       randconfig-r2306-20261221    clang-21   sparse
alpha       randconfig-r2311-20261221    clang-21   sparse
arc                      alldefconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc          randconfig-2000-20261222    gcc-8.5.0
arc          randconfig-2001-20261222    gcc-8.5.0
arc          randconfig-2002-20261222    gcc-8.5.0
arc          randconfig-2003-20261222    gcc-8.5.0
arc          randconfig-2004-20261222    gcc-8.5.0
arc          randconfig-2005-20261222    gcc-8.5.0
arc          randconfig-2006-20261222    clang-24
arc          randconfig-2007-20261222    clang-24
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
arm          randconfig-2000-20261222    gcc-13.5.0
arm          randconfig-2001-20261222    gcc-13.5.0
arm          randconfig-2002-20261222    gcc-13.5.0
arm          randconfig-2003-20261222    clang-24
arm          randconfig-2004-20261222    clang-24
arm          randconfig-2005-20261222    clang-24
arm          randconfig-2006-20261222    clang-24
arm          randconfig-2200-20261222    gcc-10.5.0 smatch
arm         randconfig-r2105-20261222    gcc-16.2.0 cocci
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
arm64        randconfig-2003-20261221    clang-24
arm64        randconfig-2003-20261222    gcc-12.5.0
arm64        randconfig-2004-20261221    gcc-8.5.0
arm64        randconfig-2004-20261222    gcc-12.5.0
arm64        randconfig-2005-20261221    gcc-16.2.0
arm64        randconfig-2005-20261222    gcc-12.5.0
arm64        randconfig-2006-20261221    clang-24
arm64        randconfig-2006-20261222    gcc-12.5.0
arm64        randconfig-2200-20261221    gcc-12.5.0 smatch
arm64        randconfig-2200-20261222    gcc-8.5.0  smatch
arm64       randconfig-r2102-20261221    clang-24   cocci
arm64       randconfig-r2302-20261222    gcc-16.2.0 sparse
arm64       randconfig-r2307-20261222    clang-24   sparse
arm64       randconfig-r2309-20261221    clang-21   sparse
arm64       randconfig-r2309-20261221    gcc-8.5.0  sparse
csky                     alldefconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261222    gcc-8.5.0
csky         randconfig-2001-20261222    gcc-8.5.0
csky         randconfig-2002-20261222    gcc-12.5.0
csky         randconfig-2003-20261222    gcc-12.5.0
csky         randconfig-2200-20261222    gcc-12.5.0 smatch
csky        randconfig-r2102-20261221    gcc-8.5.0  cocci
csky        randconfig-r2107-20261221    clang-24   cocci
csky        randconfig-r2107-20261221    gcc-11.5.0 cocci
csky        randconfig-r2109-20261221    clang-24   cocci
csky        randconfig-r2109-20261221    gcc-8.5.0  cocci
csky        randconfig-r2111-20261222    gcc-13.5.0 cocci
csky        randconfig-r2306-20261221    gcc-8.5.0  sparse
csky        randconfig-r2307-20261221    gcc-8.5.0  sparse
csky        randconfig-r2308-20261221    gcc-8.5.0  sparse
hexagon                  alldefconfig    gcc-16.2.0
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261222    gcc-8.5.0
hexagon      randconfig-2001-20261222    gcc-8.5.0
hexagon      randconfig-2002-20261222    gcc-8.5.0
hexagon      randconfig-2003-20261222    gcc-8.5.0
hexagon      randconfig-2200-20261222    clang-17   smatch
hexagon     randconfig-r2104-20261221    clang-23   cocci
hexagon     randconfig-r2105-20261222    gcc-8.5.0  cocci
hexagon     randconfig-r2106-20261221    gcc-11.5.0 cocci
hexagon     randconfig-r2310-20261221    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261221    gcc-12.5.0 sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-22
i386         randconfig-2000-20261222    gcc-14
i386         randconfig-2001-20261222    gcc-14
i386         randconfig-2002-20261222    gcc-14
i386         randconfig-2003-20261222    gcc-14
i386         randconfig-2004-20261222    gcc-14
i386         randconfig-2005-20261222    gcc-14
i386         randconfig-2006-20261222    clang-23
i386         randconfig-2007-20261222    clang-23
i386         randconfig-2008-20261222    clang-23
i386         randconfig-2009-20261222    clang-23
i386         randconfig-2010-20261222    clang-23
i386         randconfig-2011-20261222    clang-23
i386         randconfig-2012-20261222    clang-23
i386         randconfig-2100-20261222    clang-23   cocci
i386         randconfig-2101-20261222    clang-23   cocci
i386         randconfig-2102-20261222    clang-23   cocci
i386         randconfig-2103-20261222    clang-23   cocci
i386         randconfig-2104-20261222    clang-23   cocci
i386         randconfig-2105-20261222    clang-23   cocci
i386         randconfig-2200-20261222    clang-23   smatch
i386         randconfig-2300-20261222    clang-23   sparse
i386         randconfig-2301-20261222    clang-23   sparse
i386         randconfig-2302-20261222    clang-23   sparse
i386        randconfig-r2103-20261221    clang-24   cocci
i386        randconfig-r2103-20261221    gcc-8.5.0  cocci
i386        randconfig-r2104-20261222    gcc-8.5.0  cocci
i386        randconfig-r2106-20261221    clang-24   cocci
i386        randconfig-r2301-20261222    gcc-9.5.0  sparse
i386        randconfig-r2310-20261221    gcc-12.5.0 sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch    randconfig-2000-20261222    gcc-8.5.0
loongarch    randconfig-2001-20261222    gcc-8.5.0
loongarch    randconfig-2002-20261222    gcc-8.5.0
loongarch    randconfig-2003-20261222    gcc-8.5.0
loongarch    randconfig-2200-20261222    gcc-16.2.0 smatch
loongarch   randconfig-r2100-20261221    gcc-8.5.0  cocci
loongarch   randconfig-r2104-20261222    gcc-8.5.0  cocci
loongarch   randconfig-r2108-20261221    gcc-11.5.0 cocci
loongarch   randconfig-r2108-20261221    gcc-8.5.0  cocci
loongarch   randconfig-r2110-20261222    gcc-13.5.0 cocci
loongarch   randconfig-r2111-20261221    gcc-11.5.0 cocci
loongarch   randconfig-r2306-20261222    clang-24   sparse
loongarch   randconfig-r2309-20261221    gcc-8.5.0  sparse
loongarch   randconfig-r2310-20261222    clang-24   sparse
m68k                     alldefconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                 apollo_defconfig    gcc-16.2.0
m68k                  hp300_defconfig    gcc-16.2.0
m68k               m5235evb_defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    gcc-16.2.0
m68k                m5407c3_defconfig    gcc-16.2.0
m68k               m5475evb_defconfig    gcc-16.2.0
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261222    gcc-16.2.0
m68k         randconfig-2001-20261222    gcc-16.2.0
m68k         randconfig-2200-20261222    gcc-13.5.0 smatch
m68k        randconfig-r2100-20261222    gcc-8.5.0  cocci
m68k        randconfig-r2104-20261221    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261221    gcc-8.5.0  cocci
m68k        randconfig-r2301-20261221    gcc-8.5.0  sparse
m68k        randconfig-r2311-20261221    gcc-8.5.0  sparse
m68k                stmark2_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze   randconfig-2000-20261222    gcc-16.2.0
microblaze   randconfig-2001-20261222    gcc-16.2.0
microblaze   randconfig-2200-20261222    gcc-16.2.0 smatch
microblaze  randconfig-r2102-20261222    gcc-8.5.0  cocci
microblaze  randconfig-r2303-20261222    gcc-9.5.0  sparse
microblaze  randconfig-r2305-20261222    gcc-9.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips                  eyeq6_defconfig    gcc-16.2.0
mips              loongson1_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261222    gcc-10.5.0
mips         randconfig-2001-20261222    gcc-10.5.0
mips         randconfig-2002-20261222    gcc-10.5.0
mips         randconfig-2200-20261222    clang-17   smatch
mips        randconfig-r2102-20261222    gcc-16.2.0 cocci
mips        randconfig-r2102-20261222    gcc-8.5.0  cocci
mips        randconfig-r2300-20261221    gcc-8.5.0  sparse
mips        randconfig-r2307-20261221    gcc-12.5.0 sparse
mips        randconfig-r2307-20261221    gcc-8.5.0  sparse
nios2                     allnoconfig    gcc-16.2.0
nios2        randconfig-2000-20261222    gcc-8.5.0
nios2        randconfig-2001-20261222    gcc-8.5.0
nios2        randconfig-2002-20261222    gcc-8.5.0
nios2        randconfig-2003-20261222    gcc-8.5.0
nios2        randconfig-2200-20261222    gcc-11.5.0 smatch
nios2       randconfig-r2100-20261222    gcc-16.2.0 cocci
nios2       randconfig-r2104-20261222    gcc-16.2.0 cocci
nios2       randconfig-r2105-20261221    gcc-8.5.0  cocci
nios2       randconfig-r2307-20261221    clang-21   sparse
nios2       randconfig-r2311-20261222    clang-24   sparse
openrisc                  allnoconfig    gcc-16.2.0
openrisc     randconfig-2000-20261222    gcc-10.5.0
openrisc     randconfig-2001-20261222    gcc-10.5.0
openrisc     randconfig-2002-20261222    gcc-10.5.0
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
parisc        generic-32bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261222    gcc-8.5.0
parisc       randconfig-2001-20261222    gcc-8.5.0
parisc       randconfig-2002-20261222    gcc-10.5.0
parisc       randconfig-2003-20261222    gcc-10.5.0
parisc       randconfig-2200-20261222    gcc-10.5.0 smatch
parisc      randconfig-r2100-20261222    gcc-8.5.0  cocci
parisc      randconfig-r2101-20261222    gcc-8.5.0  cocci
parisc      randconfig-r2105-20261222    gcc-16.2.0 cocci
parisc      randconfig-r2106-20261222    gcc-9.5.0  cocci
parisc      randconfig-r2110-20261221    gcc-8.5.0  cocci
powerpc                   allnoconfig    gcc-16.2.0
powerpc                cell_defconfig    clang-24
powerpc                cell_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-16.2.0
powerpc             ep8248e_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc             kmeter1_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    gcc-16.2.0
powerpc                 ps3_defconfig    clang-24
powerpc      randconfig-2000-20261222    gcc-10.5.0
powerpc      randconfig-2001-20261222    gcc-10.5.0
powerpc      randconfig-2002-20261222    gcc-10.5.0
powerpc      randconfig-2003-20261222    gcc-10.5.0
powerpc      randconfig-2004-20261222    gcc-10.5.0
powerpc      randconfig-2200-20261222    clang-17   smatch
powerpc     randconfig-r2103-20261222    gcc-8.5.0  cocci
powerpc     randconfig-r2106-20261222    gcc-13.5.0 cocci
powerpc     randconfig-r2111-20261222    gcc-9.5.0  cocci
powerpc     randconfig-r2306-20261222    gcc-14     sparse
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc         xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64                alldefconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261222    gcc-10.5.0
powerpc64    randconfig-2001-20261222    gcc-10.5.0
powerpc64    randconfig-2002-20261222    gcc-10.5.0
powerpc64    randconfig-2003-20261222    gcc-10.5.0
powerpc64    randconfig-2004-20261222    gcc-10.5.0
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
riscv        randconfig-2006-20261221    clang-17
riscv        randconfig-2006-20261222    gcc-12.5.0
riscv        randconfig-2007-20261221    gcc-10.5.0
riscv        randconfig-2007-20261222    gcc-12.5.0
riscv        randconfig-2200-20261221    gcc-8.5.0  smatch
riscv        randconfig-2200-20261222    gcc-13.5.0 smatch
riscv       randconfig-r2101-20261221    clang-23   cocci
riscv       randconfig-r2103-20261221    clang-23   cocci
riscv       randconfig-r2111-20261221    clang-24   cocci
riscv       randconfig-r2309-20261221    gcc-12.5.0 sparse
s390                      allnoconfig    gcc-16.2.0
s390                        defconfig    clang-24
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261222    gcc-13.5.0
s390         randconfig-2001-20261222    gcc-13.5.0
s390         randconfig-2002-20261222    gcc-13.5.0
s390         randconfig-2003-20261222    gcc-13.5.0
s390         randconfig-2004-20261222    gcc-13.5.0
s390         randconfig-2005-20261222    gcc-13.5.0
s390         randconfig-2006-20261222    gcc-12.5.0
s390         randconfig-2007-20261222    gcc-12.5.0
s390         randconfig-2200-20261222    clang-24   smatch
s390        randconfig-r2106-20261221    gcc-8.5.0  cocci
s390        randconfig-r2109-20261222    gcc-9.5.0  cocci
s390        randconfig-r2302-20261222    gcc-9.5.0  sparse
s390        randconfig-r2308-20261221    clang-21   sparse
sh                        allnoconfig    gcc-16.2.0
sh                apsh4ad0a_defconfig    gcc-16.2.0
sh                     espt_defconfig    gcc-16.2.0
sh           randconfig-2000-20261222    gcc-16.2.0
sh           randconfig-2001-20261222    gcc-16.2.0
sh           randconfig-2002-20261222    gcc-16.2.0
sh           randconfig-2003-20261222    gcc-16.2.0
sh           randconfig-2004-20261222    gcc-16.2.0
sh           randconfig-2005-20261222    gcc-16.2.0
sh           randconfig-2006-20261222    gcc-12.5.0
sh           randconfig-2007-20261222    gcc-12.5.0
sh           randconfig-2200-20261222    gcc-16.2.0 smatch
sh          randconfig-r2103-20261222    gcc-16.2.0 cocci
sh          randconfig-r2109-20261221    gcc-11.5.0 cocci
sh          randconfig-r2110-20261222    gcc-9.5.0  cocci
sh          randconfig-r2300-20261222    gcc-16.2.0 sparse
sh          randconfig-r2301-20261222    gcc-16.2.0 sparse
sh          randconfig-r2308-20261221    gcc-8.5.0  sparse
sh          randconfig-r2310-20261222    gcc-14     sparse
sh                   se7780_defconfig    gcc-16.2.0
sh           sh7770_generic_defconfig    gcc-16.2.0
sh                sh7785lcr_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc        randconfig-2000-20261222    gcc-14
sparc        randconfig-2001-20261222    gcc-14
sparc        randconfig-2002-20261222    gcc-14.4.0
sparc        randconfig-2003-20261222    gcc-14.4.0
sparc        randconfig-2200-20261222    gcc-12.5.0 smatch
sparc       randconfig-r2100-20261222    gcc-16.2.0 cocci
sparc       randconfig-r2101-20261222    gcc-16.2.0 cocci
sparc       randconfig-r2103-20261222    gcc-8.5.0  cocci
sparc       randconfig-r2105-20261221    clang-24   cocci
sparc       randconfig-r2105-20261222    gcc-8.5.0  cocci
sparc       randconfig-r2305-20261221    gcc-8.5.0  sparse
sparc               sparc64_defconfig    gcc-16.2.0
sparc64      randconfig-2000-20261222    gcc-14
sparc64      randconfig-2001-20261222    gcc-14
sparc64      randconfig-2002-20261222    gcc-14.4.0
sparc64      randconfig-2003-20261222    gcc-14.4.0
sparc64      randconfig-2200-20261222    clang-20   smatch
sparc64     randconfig-r2108-20261221    clang-24   cocci
sparc64     randconfig-r2109-20261222    gcc-13.5.0 cocci
sparc64     randconfig-r2110-20261221    clang-24   cocci
sparc64     randconfig-r2304-20261222    gcc-9.5.0  sparse
sparc64     randconfig-r2308-20261222    gcc-14     sparse
um                        allnoconfig    gcc-16.2.0
um           randconfig-2000-20261222    gcc-14
um           randconfig-2001-20261222    gcc-14
um           randconfig-2002-20261222    gcc-14.4.0
um           randconfig-2003-20261222    gcc-14.4.0
um           randconfig-2200-20261222    gcc-14     smatch
um          randconfig-r2100-20261221    clang-24   cocci
um          randconfig-r2102-20261221    clang-23   cocci
um          randconfig-r2306-20261221    gcc-8.5.0  sparse
um          randconfig-r2311-20261222    gcc-14     sparse
x86_64                   alldefconfig    gcc-16.2.0
x86_64                    allnoconfig    gcc-16.2.0
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261222    gcc-14
x86_64       randconfig-2001-20261222    gcc-14
x86_64       randconfig-2002-20261222    gcc-14
x86_64       randconfig-2003-20261222    gcc-14
x86_64       randconfig-2004-20261222    gcc-14
x86_64       randconfig-2005-20261222    gcc-14
x86_64       randconfig-2006-20261222    gcc-14
x86_64       randconfig-2007-20261222    gcc-14
x86_64       randconfig-2008-20261222    gcc-14
x86_64       randconfig-2009-20261222    gcc-14
x86_64       randconfig-2010-20261222    gcc-14
x86_64       randconfig-2011-20261222    gcc-14
x86_64       randconfig-2100-20261222    clang-23   cocci
x86_64       randconfig-2101-20261222    clang-23   cocci
x86_64       randconfig-2102-20261222    clang-23   cocci
x86_64       randconfig-2103-20261222    clang-23   cocci
x86_64       randconfig-2104-20261222    clang-23   cocci
x86_64       randconfig-2105-20261222    clang-23   cocci
x86_64       randconfig-2200-20261222    gcc-12     smatch
x86_64       randconfig-2300-20261222    clang-23   sparse
x86_64       randconfig-2301-20261222    clang-23   sparse
x86_64       randconfig-2302-20261222    clang-23   sparse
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
xtensa       randconfig-2000-20261222    gcc-8.5.0
xtensa       randconfig-2001-20261222    gcc-8.5.0
xtensa       randconfig-2002-20261222    gcc-14.4.0
xtensa       randconfig-2003-20261222    gcc-14.4.0
xtensa       randconfig-2200-20261222    gcc-14.4.0 smatch
xtensa      randconfig-r2107-20261221    gcc-8.5.0  cocci
xtensa      randconfig-r2308-20261221    gcc-12.5.0 sparse
xtensa      randconfig-r2311-20261221    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
