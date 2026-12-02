Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213418;
	b=VSRpQxc7VpJlnA3R01VpXYKMXTfylRqLaNJLEDJA1+zoJtEgktF9xmOvwu44w5OjxapD
	 m5Jdg5CB+axZRd42GMxlugUAWMVSRl+8vLoT9b9XkIvU+Dc/trehN6Y1TRr7HGhCLTM+P
	 tC2w89I1XvtsA7QEuPjU6P91g9wd8/nna1NhdHzl9XhD2GXLkH0ZYK7wJnwrwpZiT78eA
	 5+hU2RlbdPXlcg1ka76z9ZZton816VUPyh5fNp7falWIhfaovPwTquNC2D11vaZos+Yd6
	 fZIQ772jnCefwwBQFXrNtqaCY/vcg+fLc2vhfFe7XZV8yR00WruXz7+SZvE35FAtk0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213418;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=loOGHmUpMQrdLRGVgYFVuA26dULRjrmnENA6sdx3hn8=;
	b=zUfaXRTH5iOOUQx/qCyHWZL81/LUaBj995KjEwLUEiSA3lfHBvHY4HNJmUJ9YECqEyvb
	 e90mzYrdoDQVa70jO95mL7w1hj9EaoHHdgdvAIl3XTDU6oopoInaNdavSLycBL/geGQjT
	 RxCTXTNrYrodpSefg+TOttF9fEH0jEawLCI1Rl8CKt45JHzsVhEEGrU8lDOBVi58Bpg5a
	 iQkL3A+oCJGEQ0M+YzKPSu+Vg9hSegwMki1zyJfO5XPf4k7f30ql8SerjGkB0HA+/SOcu
	 tl24uu4lpWS34uzIn2ktR3vY+S875bxdh+Gtka+KMZdOwbNEalsjLhh3sldubjxEV0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I+Cqe2Mk;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84A2606A327
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 12:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84A2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I+Cqe2Mk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796213416; x=1827749416;
  h=date:from:to:cc:subject:message-id;
  bh=loOGHmUpMQrdLRGVgYFVuA26dULRjrmnENA6sdx3hn8=;
  b=I+Cqe2MkKxBqBLWz8Jtwvw9Bvjd3RmH3q3HMq13HtW4tQeggO3d2J0nt
   YKlKcOhe47fnqTIYNCJbjJKogSNdPawsh4Hsd/ldT17hcmbNZllZbYXKB
   ALWL+uCHb9vXTBlVkdYt11IhZmNkwpX5T1A5qnc9+pRac+FfZcD3Zyh2v
   BwMD8ivaih7xZZBvnjkYyXZ1NU2kd9gF/hcxIcNTu2B4LfiE2NIj2Wr9N
   qOkBTTX8g2/skIUTDy/kLXwR7Oje8UbrLqxjF4TUJP9oxTRXJyvDmJ5D9
   GtpsTE3Pa8A2U86E/A4Ue7UEe83s5Qus4PSgZXgiYt5JBhVReMEuuwqLe
   g==;
X-CSE-ConnectionGUID: a7q2euk3ST6hDTO2iEc3Sw==
X-CSE-MsgGUID: g9abnIytRJm+xwsBBwvXOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5149243"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5149243"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 04:10:16 -0800
X-CSE-ConnectionGUID: HqYME0P6S96WSkpflYIa/Q==
X-CSE-MsgGUID: +c80hSh4TL+6UUiXTakJZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13337429"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 02 Dec 2026 04:10:13 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYjA3-00000001ejd-2Fb5;
	Wed, 02 Dec 2026 12:10:11 +0000
Date: Wed, 02 Dec 2026 20:10:00 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org
Subject: 
 [geert-renesas-drivers:topic:rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v7]
 BUILD SUCCESS 615b8249f44be592ee8b36b995c9f95d17d6b174
Message-ID: <20261202201000.dE9Dbpgf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v7
branch HEAD: 615b8249f44be592ee8b36b995c9f95d17d6b174  --- Renesas R-Car X5H Ironhide RWDT ------------------------------

elapsed time: 1478m

configs tested: 556
configs skipped: 9

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-8.5.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
alpha                randconfig-r2103-20261201    gcc-16.2.0 cocci
alpha                randconfig-r2301-20261130    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261201    gcc-16.2.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                       axs103_smp_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261202    gcc-12.5.0
arc                   randconfig-1001-20261202    gcc-12.5.0
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                  randconfig-r2101-20261130    gcc-14     cocci
arc                  randconfig-r2101-20261201    gcc-16.2.0 cocci
arc                  randconfig-r2106-20261130    clang-22   cocci
arc                  randconfig-r2110-20261130    clang-22   cocci
arc                  randconfig-r2300-20261130    gcc-16.2.0 sparse
arc                  randconfig-r2302-20261130    clang-22   sparse
arc                  randconfig-r2306-20261130    gcc-13.5.0 sparse
arc                  randconfig-r2310-20261130    gcc-11.5.0 sparse
arc                  randconfig-r2311-20261201    clang-24   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261202    gcc-12.5.0
arm                   randconfig-1001-20261202    gcc-12.5.0
arm                   randconfig-1002-20261202    gcc-12.5.0
arm                   randconfig-1003-20261202    gcc-12.5.0
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                   randconfig-2200-20261201    clang-24   smatch
arm                  randconfig-r2104-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2111-20261201    clang-24   cocci
arm                  randconfig-r2301-20261130    clang-22   sparse
arm                  randconfig-r2302-20261130    gcc-16.2.0 sparse
arm                  randconfig-r2305-20261130    clang-24   sparse
arm                  randconfig-r2309-20261201    clang-24   sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261202    clang-20
arm64                 randconfig-1001-20261202    clang-20
arm64                 randconfig-1002-20261202    clang-20
arm64                 randconfig-1003-20261202    clang-20
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2307-20261130    gcc-13.5.0 sparse
arm64                randconfig-r2310-20261130    clang-24   sparse
arm64                randconfig-r2310-20261130    gcc-13.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261202    clang-20
csky                  randconfig-1001-20261202    clang-20
csky                  randconfig-2000-20261130    gcc-8.5.0
csky                  randconfig-2001-20261130    gcc-8.5.0
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2102-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2105-20261130    gcc-14     cocci
csky                 randconfig-r2307-20261201    gcc-10.5.0 sparse
csky                 randconfig-r2308-20261130    gcc-16.2.0 sparse
csky                 randconfig-r2310-20261201    gcc-10.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1000-20261202    gcc-8.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261202    gcc-8.5.0
hexagon               randconfig-2000-20261130    gcc-8.5.0
hexagon               randconfig-2001-20261130    gcc-8.5.0
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon               randconfig-2200-20261201    clang-24   smatch
hexagon              randconfig-r2104-20261130    clang-24   cocci
hexagon              randconfig-r2108-20261201    clang-24   cocci
hexagon              randconfig-r2109-20261130    clang-22   cocci
hexagon              randconfig-r2304-20261130    clang-22   sparse
hexagon              randconfig-r2306-20261130    gcc-11.5.0 sparse
hexagon              randconfig-r2310-20261201    clang-24   sparse
hexagon              randconfig-r2311-20261130    gcc-11.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261202    gcc-14
i386        buildonly-randconfig-1001-20261202    gcc-14
i386        buildonly-randconfig-1002-20261202    gcc-14
i386        buildonly-randconfig-1003-20261202    gcc-14
i386        buildonly-randconfig-1004-20261202    gcc-14
i386        buildonly-randconfig-1005-20261202    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2002-20261130    gcc-14
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2003-20261130    gcc-14
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2101-20261130    gcc-14     cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2102-20261130    gcc-14     cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2105-20261130    gcc-14     cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2200-20261130    gcc-14     smatch
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2301-20261130    gcc-14     sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                 randconfig-r2101-20261130    gcc-14     cocci
i386                 randconfig-r2102-20261201    gcc-16.2.0 cocci
i386                 randconfig-r2109-20261201    clang-24   cocci
i386                 randconfig-r2111-20261130    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261130    clang-22   sparse
i386                 randconfig-r2300-20261130    gcc-14     sparse
i386                 randconfig-r2300-20261201    gcc-16.2.0 sparse
i386                 randconfig-r2304-20261130    clang-22   sparse
i386                 randconfig-r2311-20261201    gcc-14.4.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1000-20261202    gcc-8.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261202    gcc-8.5.0
loongarch             randconfig-2000-20261130    gcc-10.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch            randconfig-r2102-20261130    gcc-8.5.0  cocci
loongarch            randconfig-r2104-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261130    gcc-16.2.0 cocci
loongarch            randconfig-r2300-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2302-20261201    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           atari_defconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261130    gcc-8.5.0
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261130    gcc-8.5.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                 randconfig-r2100-20261130    gcc-14     cocci
m68k                 randconfig-r2102-20261201    gcc-8.5.0  cocci
m68k                 randconfig-r2103-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2105-20261130    clang-24   cocci
m68k                 randconfig-r2111-20261130    clang-22   cocci
m68k                 randconfig-r2301-20261201    gcc-16.2.0 sparse
m68k                 randconfig-r2307-20261130    gcc-16.2.0 sparse
m68k                 randconfig-r2307-20261201    gcc-14.4.0 sparse
m68k                 randconfig-r2311-20261130    gcc-16.2.0 sparse
m68k                           sun3x_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261130    gcc-8.5.0
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2101-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2103-20261130    clang-24   cocci
microblaze           randconfig-r2106-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2107-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2301-20261130    gcc-14     sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                      cu1000-neo_defconfig    gcc-16.2.0
mips                            jazz_defconfig    gcc-16.2.0
mips                      loongson2k_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261130    gcc-16.2.0
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2001-20261130    gcc-16.2.0
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-16.2.0
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2200-20261130    clang-20   smatch
mips                  randconfig-2200-20261201    clang-24   smatch
mips                 randconfig-r2101-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2103-20261201    gcc-8.5.0  cocci
mips                 randconfig-r2110-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2303-20261130    gcc-14     sparse
mips                 randconfig-r2306-20261130    gcc-16.2.0 sparse
mips                 randconfig-r2309-20261130    gcc-13.5.0 sparse
mips                            rs90_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1000-20261202    gcc-8.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261202    gcc-8.5.0
nios2                 randconfig-2000-20261130    gcc-10.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261130    gcc-10.5.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2200-20261130    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261130    clang-24   cocci
nios2                randconfig-r2103-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2109-20261130    gcc-16.2.0 cocci
nios2                randconfig-r2111-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2308-20261130    gcc-11.5.0 sparse
nios2                randconfig-r2311-20261201    gcc-10.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-16.2.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc             randconfig-r2104-20261130    gcc-14     cocci
openrisc             randconfig-r2110-20261201    clang-24   cocci
openrisc             randconfig-r2310-20261201    gcc-14.4.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261202    gcc-11.5.0
parisc                randconfig-1001-20261202    gcc-11.5.0
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2001-20261130    gcc-10.5.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc               randconfig-r2100-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2100-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2102-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2105-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2105-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2305-20261130    gcc-16.2.0 sparse
parisc               randconfig-r2306-20261201    clang-24   sparse
parisc               randconfig-r2306-20261201    gcc-10.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       ppc44x_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261202    gcc-11.5.0
powerpc               randconfig-1001-20261202    gcc-11.5.0
powerpc               randconfig-2000-20261130    clang-24
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261201    clang-24
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261201    clang-24
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261130    gcc-9.5.0
powerpc               randconfig-2002-20261201    clang-24
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc              randconfig-r2100-20261130    gcc-14     cocci
powerpc              randconfig-r2107-20261201    clang-24   cocci
powerpc              randconfig-r2108-20261130    clang-17   cocci
powerpc              randconfig-r2108-20261130    gcc-16.2.0 cocci
powerpc              randconfig-r2308-20261201    gcc-14.4.0 sparse
powerpc              randconfig-r2309-20261130    gcc-11.5.0 sparse
powerpc              randconfig-r2311-20261130    clang-24   sparse
powerpc              randconfig-r2311-20261130    gcc-13.5.0 sparse
powerpc64             randconfig-1000-20261202    gcc-11.5.0
powerpc64             randconfig-1001-20261202    gcc-11.5.0
powerpc64             randconfig-2000-20261130    clang-24
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261201    clang-24
powerpc64             randconfig-2001-20261130    clang-21
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261201    clang-24
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261201    clang-24
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64            randconfig-r2101-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2102-20261130    clang-24   cocci
powerpc64            randconfig-r2106-20261201    clang-24   cocci
powerpc64            randconfig-r2107-20261130    clang-17   cocci
powerpc64            randconfig-r2108-20261130    gcc-8.5.0  cocci
powerpc64            randconfig-r2305-20261130    gcc-14     sparse
powerpc64            randconfig-r2306-20261130    clang-24   sparse
powerpc64            randconfig-r2307-20261130    gcc-11.5.0 sparse
powerpc64            randconfig-r2308-20261130    clang-24   sparse
powerpc64            randconfig-r2309-20261130    clang-24   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261202    gcc-12.5.0
riscv                 randconfig-1001-20261202    gcc-12.5.0
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261130    gcc-8.5.0  cocci
riscv                randconfig-r2105-20261130    gcc-14     cocci
riscv                randconfig-r2304-20261130    gcc-16.2.0 sparse
riscv                randconfig-r2305-20261201    gcc-16.2.0 sparse
riscv                randconfig-r2309-20261130    gcc-16.2.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261202    gcc-12.5.0
s390                  randconfig-1001-20261202    gcc-12.5.0
s390                  randconfig-2000-20261130    clang-17
s390                  randconfig-2000-20261130    gcc-8.5.0
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2002-20261130    clang-24
s390                  randconfig-2002-20261130    gcc-8.5.0
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2003-20261130    clang-24
s390                  randconfig-2003-20261130    gcc-8.5.0
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2004-20261130    gcc-13.5.0
s390                  randconfig-2004-20261130    gcc-8.5.0
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                  randconfig-2200-20261201    clang-19   smatch
s390                 randconfig-r2109-20261130    gcc-8.5.0  cocci
s390                 randconfig-r2110-20261130    gcc-16.2.0 cocci
s390                 randconfig-r2303-20261201    gcc-16.2.0 sparse
s390                 randconfig-r2308-20261201    clang-24   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                  kfr2r09-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261202    gcc-12.5.0
sh                    randconfig-1001-20261202    gcc-12.5.0
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261130    gcc-8.5.0  cocci
sh                   randconfig-r2103-20261130    gcc-14     cocci
sh                   randconfig-r2104-20261130    gcc-8.5.0  cocci
sh                   randconfig-r2105-20261201    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261130    clang-17   cocci
sh                   randconfig-r2107-20261130    gcc-16.2.0 cocci
sh                   randconfig-r2301-20261130    gcc-12.5.0 sparse
sh                   randconfig-r2303-20261130    gcc-16.2.0 sparse
sh                           sdk7786_defconfig    gcc-16.2.0
sh                    sh7724_generic_defconfig    gcc-16.2.0
sh                    sh7770_generic_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                randconfig-r2302-20261130    gcc-14     sparse
sparc                randconfig-r2303-20261130    gcc-8.5.0  sparse
sparc                randconfig-r2305-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2306-20261201    gcc-14.4.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2100-20261130    clang-24   cocci
sparc64              randconfig-r2103-20261201    gcc-16.2.0 cocci
sparc64              randconfig-r2104-20261130    gcc-14     cocci
sparc64              randconfig-r2110-20261130    clang-17   cocci
sparc64              randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261201    clang-24   sparse
sparc64              randconfig-r2308-20261201    gcc-10.5.0 sparse
sparc64              randconfig-r2309-20261201    gcc-14.4.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2200-20261130    clang-17   smatch
um                    randconfig-2200-20261201    gcc-14     smatch
um                   randconfig-r2100-20261201    gcc-16.2.0 cocci
um                   randconfig-r2111-20261130    clang-17   cocci
um                   randconfig-r2302-20261130    gcc-14     sparse
um                   randconfig-r2304-20261130    gcc-14     sparse
um                   randconfig-r2310-20261130    gcc-16.2.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64               randconfig-r2102-20261130    gcc-14     cocci
x86_64               randconfig-r2105-20261130    gcc-8.5.0  cocci
x86_64               randconfig-r2107-20261130    clang-22   cocci
x86_64               randconfig-r2108-20261130    clang-22   cocci
x86_64               randconfig-r2109-20261130    clang-17   cocci
x86_64               randconfig-r2300-20261130    gcc-14     sparse
x86_64               randconfig-r2302-20261201    gcc-16.2.0 sparse
x86_64               randconfig-r2303-20261130    clang-22   sparse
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
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261130    gcc-8.5.0
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa               randconfig-r2102-20261130    gcc-14     cocci
xtensa               randconfig-r2104-20261201    gcc-16.2.0 cocci
xtensa               randconfig-r2301-20261201    gcc-16.2.0 sparse
xtensa               randconfig-r2307-20261130    clang-24   sparse
xtensa               randconfig-r2308-20261130    gcc-13.5.0 sparse
xtensa               randconfig-r2309-20261201    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
