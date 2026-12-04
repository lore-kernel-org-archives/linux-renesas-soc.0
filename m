Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384649;
	b=XHcVvrVZz7v22SBKcc7poc62Zj54bgLGkw+0H6uwLcnSBopVWLL5UAOWGMbfYGmkUTq0
	 R2jn4UU+UMeAP3eVWLDa52sNdUCdEDxCcFbznoBeltllFr/2cmjOhp24dUT5ggX8SBAwr
	 DXtscn6PkR5AwkM8B5Hx/9kLdr5Vrlh7H4RIaJ1b1uEVfnhXp+iKgsBWsVRZwClSuPQOi
	 /eZ/NYWibt0DtMGOiejqVFSF93GI1nRLnPgsrfWMceUZtYlxZo8jwQJUm6PfUZjGlNaDJ
	 F35K0pzugI69cDWGjrh4Ch39202TqEOI21oM3xVdt8nHc5dHzOoio7QvGIvsxQgZ7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384649;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3DAOiVGZxpu3ZFtok0EgPU+ne/kQ1Jh3PEGSHnYjGNs=;
	b=PxkTbh2xcKUx31GRthtp2CPoEG0KpbKiSiMc8asPsNkFgMf3udxud/79LbMdsKG81vRy
	 6nbMLl6ZiCxIFqb+EL8IHrP+RCBJAyzZYMoMcy/jReNZ+LBw/KPoDDfieVSrzVMU3QSay
	 4sx1C4pWbSjTz8J0f6gOIcQVBJjjN1yBD8P2pd+wmkXnwXxRmK5xXnB/ndMV5+B5q/unw
	 8a+ntLflexovdQ7dllA6L1VXMt81lETNPPINBBj+ojNFigRzS1joSLJKI6D9vwQ69PLLY
	 HWeq5DMtGMGyz7PN8biYGbF1Adq7DI+3qxITWo3X9ivZYZ2NbnrpsVrIX/8B3wF0L0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GKMN9CLk;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BEF606A335
	for <linux-renesas-soc@vger.kernel.org>; Fri,  4 Dec 2026 11:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BEF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GKMN9CLk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796384648; x=1827920648;
  h=date:from:to:cc:subject:message-id;
  bh=3DAOiVGZxpu3ZFtok0EgPU+ne/kQ1Jh3PEGSHnYjGNs=;
  b=GKMN9CLk/oSp4FOQW8skljXkieeKUFUmkcUIm3NVEq9zGzo6xeSdVR0l
   S7hj/RXzQ4F1RigfmMAAfevIaAqCg4ej5JEfPMSHXT0MvWqcjWW7os92B
   mFV10yYo3ZM2Ku92KM/lNFluIy5eyutP3NyYESEG70Ge5SGbIRhRzBnY6
   3TmsQGp5LSkrX4su5/u4+lTerh9lsjXAJtA0W66koEtCQDhL2R1e+677X
   UWB4Ht/aZ3eqbKsiFvN7ddfdFwwcYQMnyra8NuFZqY1acBqPO4O5kHrmR
   AsI++m8J7/UzG+wbAb9JDkqGJo6wYwFs+zrfx3NVRB+SIY8vKDncuASHb
   Q==;
X-CSE-ConnectionGUID: hb/x035hRW2JYAQvu84cAA==
X-CSE-MsgGUID: V5KJ4eE3T1C5IRDuVmDmbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5286860"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5286860"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:44:07 -0800
X-CSE-ConnectionGUID: s3QOR5C8SLS95Eu1QRJvpA==
X-CSE-MsgGUID: xOatHNjwQiWgkEF5jymcCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14184937"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 04 Dec 2026 03:44:04 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZRhq-00000001k63-1ZWK;
	Fri, 04 Dec 2026 11:44:02 +0000
Date: Fri, 04 Dec 2026 19:43:21 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org
Subject: [geert-renesas-devel:renesas-drivers-for-v7.5] BUILD SUCCESS
 b047a1f76087a7ad7279351d3b31707eb0f94ae1
Message-ID: <20261204194321.7oPVFx4o-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git renesas-drivers-for-v7.5
branch HEAD: b047a1f76087a7ad7279351d3b31707eb0f94ae1  soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY for RZ/V2H and RZ/V2N

elapsed time: 1118m

configs tested: 609
configs skipped: 13

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2102-20261204    gcc-10.5.0 cocci
alpha                randconfig-r2102-20261204    gcc-16.2.0 cocci
alpha                randconfig-r2106-20261204    gcc-10.5.0 cocci
alpha                randconfig-r2300-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261204    clang-24   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    clang-17
arc                   randconfig-1000-20261204    gcc-14.4.0
arc                   randconfig-1001-20261204    gcc-14.4.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2103-20261203    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261204    clang-24   cocci
arc                  randconfig-r2106-20261204    gcc-8.5.0  cocci
arc                  randconfig-r2301-20261203    gcc-11.5.0 sparse
arc                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arc                  randconfig-r2304-20261203    clang-22   sparse
arc                  randconfig-r2305-20261204    clang-24   sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    clang-19
arm                                  defconfig    gcc-16.2.0
arm                           exynos_defconfig    clang-24
arm                          lpc32xx_defconfig    clang-17
arm                        multi_v4t_defconfig    clang-19
arm                         multi_v5_defconfig    clang-19
arm                            omap1_defconfig    clang-24
arm                           pxa168_defconfig    clang-24
arm                   randconfig-1000-20261204    gcc-14.4.0
arm                   randconfig-1001-20261204    gcc-14.4.0
arm                   randconfig-1002-20261204    gcc-14.4.0
arm                   randconfig-1003-20261204    gcc-14.4.0
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2200-20261203    clang-24   smatch
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261203    clang-17   cocci
arm                  randconfig-r2102-20261203    gcc-15.3.0 cocci
arm                  randconfig-r2103-20261204    gcc-16.2.0 cocci
arm                  randconfig-r2104-20261203    clang-17   cocci
arm                  randconfig-r2302-20261204    clang-24   sparse
arm                  randconfig-r2302-20261204    gcc-16.2.0 sparse
arm                  randconfig-r2309-20261203    clang-24   sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261204    clang-20
arm64                 randconfig-1001-20261204    clang-20
arm64                 randconfig-1002-20261204    clang-20
arm64                 randconfig-1003-20261204    clang-20
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2103-20261204    gcc-14.4.0 cocci
arm64                randconfig-r2107-20261204    clang-19   cocci
arm64                randconfig-r2111-20261204    clang-19   cocci
arm64                randconfig-r2111-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2300-20261203    gcc-12.5.0 sparse
arm64                randconfig-r2306-20261203    clang-22   sparse
arm64                randconfig-r2310-20261203    clang-24   sparse
arm64                randconfig-r2311-20261203    clang-22   sparse
csky                              alldefconfig    gcc-16.2.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-24
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261204    clang-20
csky                  randconfig-1001-20261204    clang-20
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261204    gcc-16.2.0 cocci
csky                 randconfig-r2107-20261204    gcc-10.5.0 cocci
csky                 randconfig-r2109-20261203    gcc-11.5.0 cocci
csky                 randconfig-r2302-20261203    gcc-12.5.0 sparse
csky                 randconfig-r2305-20261203    gcc-11.5.0 sparse
csky                 randconfig-r2308-20261203    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261203    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261204    gcc-11.5.0
hexagon               randconfig-1001-20261204    gcc-11.5.0
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2105-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2108-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2109-20261204    clang-19   cocci
hexagon              randconfig-r2110-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2302-20261203    clang-22   sparse
hexagon              randconfig-r2305-20261203    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261204    gcc-14
i386        buildonly-randconfig-1001-20261204    gcc-14
i386        buildonly-randconfig-1002-20261204    gcc-14
i386        buildonly-randconfig-1003-20261204    gcc-14
i386        buildonly-randconfig-1004-20261204    gcc-14
i386        buildonly-randconfig-1005-20261204    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261204    gcc-14
i386                  randconfig-1001-20261204    gcc-14
i386                  randconfig-1002-20261204    gcc-14
i386                  randconfig-1003-20261204    gcc-14
i386                  randconfig-1004-20261204    gcc-14
i386                  randconfig-1005-20261204    gcc-14
i386                  randconfig-1006-20261204    gcc-14
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                 randconfig-r2100-20261203    gcc-8.5.0  cocci
i386                 randconfig-r2100-20261204    clang-24   cocci
i386                 randconfig-r2104-20261204    clang-24   cocci
i386                 randconfig-r2107-20261203    gcc-16.2.0 cocci
i386                 randconfig-r2307-20261203    clang-22   sparse
i386                 randconfig-r2308-20261203    clang-22   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261204    gcc-11.5.0
loongarch             randconfig-1001-20261204    gcc-11.5.0
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch            randconfig-r2101-20261203    clang-17   cocci
loongarch            randconfig-r2103-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2105-20261203    clang-24   cocci
loongarch            randconfig-r2111-20261203    clang-22   cocci
loongarch            randconfig-r2308-20261203    gcc-14     sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    clang-17
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2100-20261204    gcc-14.4.0 cocci
m68k                 randconfig-r2106-20261203    gcc-16.2.0 cocci
m68k                 randconfig-r2107-20261204    gcc-10.5.0 cocci
m68k                 randconfig-r2107-20261204    gcc-16.2.0 cocci
m68k                 randconfig-r2108-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2304-20261203    gcc-8.5.0  sparse
m68k                 randconfig-r2305-20261204    gcc-16.2.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2101-20261204    gcc-16.2.0 cocci
microblaze           randconfig-r2103-20261204    gcc-16.2.0 cocci
microblaze           randconfig-r2109-20261203    clang-22   cocci
microblaze           randconfig-r2304-20261203    gcc-12.5.0 sparse
microblaze           randconfig-r2307-20261203    gcc-14     sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                            gcw0_defconfig    clang-24
mips                           malta_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-19
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2200-20261203    clang-17   smatch
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2100-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2102-20261203    clang-24   cocci
mips                 randconfig-r2102-20261204    clang-24   cocci
mips                 randconfig-r2104-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2105-20261203    clang-17   cocci
mips                 randconfig-r2109-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2300-20261203    clang-22   sparse
mips                 randconfig-r2300-20261203    clang-24   sparse
mips                 randconfig-r2301-20261203    clang-24   sparse
mips                 randconfig-r2303-20261203    gcc-12.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261204    gcc-11.5.0
nios2                 randconfig-1001-20261204    gcc-11.5.0
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261203    clang-24   cocci
nios2                randconfig-r2101-20261204    gcc-16.2.0 cocci
nios2                randconfig-r2102-20261203    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261204    gcc-10.5.0 cocci
nios2                randconfig-r2105-20261204    gcc-16.2.0 cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2303-20261203    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
openrisc             randconfig-r2103-20261203    clang-24   cocci
openrisc             randconfig-r2108-20261203    gcc-8.5.0  cocci
openrisc             randconfig-r2109-20261204    gcc-10.5.0 cocci
openrisc             randconfig-r2110-20261203    clang-22   cocci
openrisc             randconfig-r2300-20261204    clang-24   sparse
openrisc             randconfig-r2308-20261203    clang-24   sparse
openrisc             randconfig-r2311-20261203    gcc-16.2.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261204    gcc-9.5.0
parisc                randconfig-1001-20261204    gcc-9.5.0
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2104-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2106-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261204    clang-19   cocci
parisc               randconfig-r2111-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2301-20261203    gcc-8.5.0  sparse
parisc               randconfig-r2302-20261203    gcc-11.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       arches_defconfig    gcc-16.2.0
powerpc                      kmeter1_defconfig    clang-17
powerpc                      kmeter1_defconfig    clang-19
powerpc                      kmeter1_defconfig    clang-24
powerpc                     mvme5100_defconfig    clang-24
powerpc               randconfig-1000-20261204    gcc-9.5.0
powerpc               randconfig-1001-20261204    gcc-9.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc              randconfig-r2101-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2102-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2105-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261204    clang-19   cocci
powerpc              randconfig-r2106-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2109-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2111-20261204    gcc-10.5.0 cocci
powerpc              randconfig-r2305-20261203    clang-22   sparse
powerpc              randconfig-r2305-20261203    gcc-8.5.0  sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      sequoia_defconfig    gcc-16.2.0
powerpc                      skiroot_defconfig    clang-24
powerpc                   storcenter_defconfig    clang-19
powerpc                      tqm8540_defconfig    clang-24
powerpc                  xes_mpc85xx_defconfig    clang-19
powerpc64             randconfig-1000-20261204    gcc-9.5.0
powerpc64             randconfig-1001-20261204    gcc-9.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2102-20261204    gcc-14.4.0 cocci
powerpc64            randconfig-r2104-20261203    clang-24   cocci
powerpc64            randconfig-r2108-20261204    clang-19   cocci
powerpc64            randconfig-r2303-20261204    clang-24   sparse
powerpc64            randconfig-r2303-20261204    gcc-16.2.0 sparse
powerpc64            randconfig-r2304-20261203    clang-24   sparse
powerpc64            randconfig-r2310-20261203    clang-22   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261204    gcc-16.2.0
riscv                 randconfig-1001-20261204    gcc-16.2.0
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2100-20261203    clang-17   cocci
riscv                randconfig-r2101-20261203    gcc-15.3.0 cocci
riscv                randconfig-r2101-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2103-20261203    clang-17   cocci
riscv                randconfig-r2103-20261204    clang-24   cocci
riscv                randconfig-r2106-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2108-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2301-20261204    clang-24   sparse
s390                              alldefconfig    clang-24
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-24
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261204    gcc-16.2.0
s390                  randconfig-1001-20261204    gcc-16.2.0
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                 randconfig-r2100-20261203    clang-24   cocci
s390                 randconfig-r2101-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2101-20261204    clang-24   cocci
s390                 randconfig-r2103-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2105-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2107-20261203    clang-22   cocci
s390                 randconfig-r2107-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2302-20261203    clang-24   sparse
s390                 randconfig-r2309-20261203    gcc-14     sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                              espt_defconfig    clang-19
sh                                j2_defconfig    clang-17
sh                  kfr2r09-romimage_defconfig    clang-17
sh                           kfr2r09_defconfig    clang-17
sh                    randconfig-1000-20261204    gcc-16.2.0
sh                    randconfig-1001-20261204    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2101-20261204    gcc-14.4.0 cocci
sh                   randconfig-r2106-20261203    gcc-11.5.0 cocci
sh                   randconfig-r2110-20261204    gcc-10.5.0 cocci
sh                   randconfig-r2110-20261204    gcc-8.5.0  cocci
sh                   randconfig-r2304-20261204    gcc-16.2.0 sparse
sh                           rsk7201_defconfig    clang-24
sh                       rts7751r2d1_defconfig    clang-17
sh                            sh2007_defconfig    clang-24
sh                             titan_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261204    clang-24
sparc                 randconfig-1001-20261204    clang-24
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                randconfig-r2104-20261204    gcc-10.5.0 cocci
sparc                randconfig-r2301-20261203    gcc-12.5.0 sparse
sparc                randconfig-r2303-20261203    gcc-11.5.0 sparse
sparc                randconfig-r2305-20261203    gcc-12.5.0 sparse
sparc                randconfig-r2311-20261203    clang-24   sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261204    clang-24
sparc64               randconfig-1001-20261204    clang-24
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64              randconfig-r2100-20261204    gcc-10.5.0 cocci
sparc64              randconfig-r2104-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2105-20261203    gcc-15.3.0 cocci
sparc64              randconfig-r2108-20261203    clang-22   cocci
sparc64              randconfig-r2108-20261203    gcc-16.2.0 cocci
sparc64              randconfig-r2108-20261204    gcc-8.5.0  cocci
sparc64              randconfig-r2110-20261203    gcc-8.5.0  cocci
sparc64              randconfig-r2111-20261203    gcc-11.5.0 cocci
sparc64              randconfig-r2111-20261203    gcc-8.5.0  cocci
sparc64              randconfig-r2111-20261204    gcc-8.5.0  cocci
sparc64              randconfig-r2309-20261203    gcc-16.2.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261204    clang-24
um                    randconfig-1001-20261204    clang-24
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261203    clang-18   smatch
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2105-20261204    gcc-14.4.0 cocci
um                   randconfig-r2107-20261204    gcc-8.5.0  cocci
um                   randconfig-r2108-20261204    gcc-10.5.0 cocci
um                   randconfig-r2110-20261203    gcc-11.5.0 cocci
um                   randconfig-r2110-20261203    gcc-16.2.0 cocci
um                   randconfig-r2111-20261204    gcc-10.5.0 cocci
um                   randconfig-r2303-20261203    clang-22   sparse
um                   randconfig-r2306-20261203    gcc-16.2.0 sparse
um                   randconfig-r2310-20261203    gcc-16.2.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261204    clang-22
x86_64      buildonly-randconfig-1001-20261204    clang-22
x86_64      buildonly-randconfig-1002-20261204    clang-22
x86_64      buildonly-randconfig-1003-20261204    clang-22
x86_64      buildonly-randconfig-1004-20261204    clang-22
x86_64      buildonly-randconfig-1005-20261204    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261204    clang-22
x86_64                randconfig-1001-20261204    clang-22
x86_64                randconfig-1002-20261204    clang-22
x86_64                randconfig-1003-20261204    clang-22
x86_64                randconfig-1004-20261204    clang-22
x86_64                randconfig-1005-20261204    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261203    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2102-20261204    gcc-16.2.0 cocci
x86_64               randconfig-r2104-20261203    gcc-15.3.0 cocci
x86_64               randconfig-r2106-20261203    clang-22   cocci
x86_64               randconfig-r2107-20261204    gcc-8.5.0  cocci
x86_64               randconfig-r2300-20261203    gcc-8.5.0  sparse
x86_64               randconfig-r2301-20261203    clang-22   sparse
x86_64               randconfig-r2306-20261203    gcc-14     sparse
x86_64               randconfig-r2310-20261203    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   nommu_kc705_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261204    clang-24
xtensa                randconfig-1001-20261204    clang-24
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2103-20261203    gcc-15.3.0 cocci
xtensa               randconfig-r2104-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2107-20261203    gcc-11.5.0 cocci
xtensa               randconfig-r2110-20261204    gcc-10.5.0 cocci
xtensa               randconfig-r2302-20261203    gcc-8.5.0  sparse
xtensa               randconfig-r2304-20261203    gcc-11.5.0 sparse
xtensa                          virt_defconfig    clang-24

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
