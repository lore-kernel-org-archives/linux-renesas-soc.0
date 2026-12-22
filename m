Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938110;
	b=qz9Y2enodRXJm8J1jVsig7+xwjHdsuWy/9gzM5XxYX4K7aF0Np4/HM32c0iKGyOKidwA
	 Odb2lLWu3LssRSJ9LiS5uET2oQwwOM43O4BBZhyaU9Gd/lPBI4PmTGH+tYLeSqMZuRekM
	 1MmUNMwZdHHuARYpEmKVe1BX9K14l4ud47uWN1jVXytwZ+59B5gE0IA1fKehxQWlg8eGr
	 vOZv0ZZRelepLon9j+eccO0KLrtDgioLGtTxE7Ja79GgjCOqMKbfzQ1ErOwRIByN4e4Ab
	 qzJeX1UR7XMHTXNhiOgh1yVLIbNoUNToTv03NIhM3/mXwLFo2TLTJmqQ66jY6mP7Zcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938110;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Y0MfSnD3CThKimmYd4n5DWkIJt+T1GzWqdVOnkMtvXA=;
	b=K6crH5CmIcYLUnHOISIM1v8Rx0sd2WoyUb/fpxf2+ohaEVPXHTqLODZ3Mjbl8KGC8Utj
	 46a/e/6w6uWR6+PpYNYXthGrTWLclOWyavpmA4PvAn2YELIn3pI3gM0K7jwGTr/izhvVn
	 J99e8qv9L/lf7cgg4aAaLZkC2yQlInMn9/D2XXfw3bxh8JKOwmGpWFKy+WAD2kreJilNb
	 /SptvGORwbYG2kzyVvv6Eh1khgvyq/M0XcVDsfGim7AbnrGyAPgOD7n6+MipNtTPp+hnB
	 BOl6FyVZqh3dVsKZqiaf/SKpkf88Fx05SU0uW4aZKyZS3wpTIxy/GxeADeJNUiO1cag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GGep1Yjo;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAFF606A338
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 11:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABAFF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GGep1Yjo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797938109; x=1829474109;
  h=date:from:to:cc:subject:message-id;
  bh=Y0MfSnD3CThKimmYd4n5DWkIJt+T1GzWqdVOnkMtvXA=;
  b=GGep1Yjo3tE116Jj+NEgwus82xryBFW4TshxXAVmWScdxfdoUq9hBeJ6
   iSheqHR6U+LFP3wwZtPlw5N92pviKT4a6DLRSN5scJw4AbzYMAopPQO2g
   1WCcnZdrbJrlWIRHy2ShhTW1gNvMbJbK//9k7SThMbh2R65LFF4WWaJqc
   6yk/HkHn37/R8Xm/xsPtXVEHSF8cQc5zgor+don7lUYIZqKUTmjPzuoxC
   C0Zi4XB4lUZZqKyMMI7NTYPurgcygDDFTg4pIFy7k4Eh/DwcNgiMdaZ7L
   BwUgSOJlrspcTXZ8kjEMn6EfxxhQ0HR2UP3apwyNVc4JjaC5yjPBbIgjm
   Q==;
X-CSE-ConnectionGUID: pYhp6DxYRAKKR9kjh0pbaw==
X-CSE-MsgGUID: Xgnqc7JnTX2WZmgj/9+wmA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7014490"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7014490"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:15:08 -0800
X-CSE-ConnectionGUID: FyVRwEdsQG+9l+JT3pR7Lw==
X-CSE-MsgGUID: aY+6wDq1TaqecudXjrzA8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20676615"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 22 Dec 2026 03:15:06 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfxpg-000000003yq-0BXJ;
	Tue, 22 Dec 2026 11:15:04 +0000
Date: Tue, 22 Dec 2026 19:14:29 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org
Subject: [geert-renesas-devel:master] BUILD SUCCESS
 e2b26a310ad4aec978dc682188e5c33e71da96dd
Message-ID: <20261222191429.ZjAQ4Z5O-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git master
branch HEAD: e2b26a310ad4aec978dc682188e5c33e71da96dd  Merge branch 'renesas-dts-for-v7.6' into renesas-devel

elapsed time: 1535m

configs tested: 562
configs skipped: 9

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261221    gcc-13.5.0
alpha        randconfig-2000-20261222    gcc-16.2.0
alpha        randconfig-2001-20261221    gcc-8.5.0
alpha        randconfig-2001-20261222    gcc-16.2.0
alpha        randconfig-2200-20261221    gcc-11.5.0 smatch
alpha        randconfig-2200-20261222    gcc-12.5.0 smatch
alpha       randconfig-r2306-20261221    clang-21   sparse
alpha       randconfig-r2311-20261221    clang-21   sparse
arc                      alldefconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    clang-22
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
arc         randconfig-r2107-20261222    gcc-9.5.0  cocci
arc         randconfig-r2110-20261221    gcc-11.5.0 cocci
arc         randconfig-r2303-20261222    gcc-16.2.0 sparse
arc         randconfig-r2305-20261222    gcc-16.2.0 sparse
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm               aspeed_g5_defconfig    gcc-16.2.0
arm                         defconfig    clang-22
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                keystone_defconfig    gcc-16.2.0
arm                 lpc32xx_defconfig    gcc-16.2.0
arm                multi_v7_defconfig    clang-24
arm          randconfig-2000-20261221    clang-24
arm          randconfig-2000-20261221    gcc-8.5.0
arm          randconfig-2000-20261222    gcc-13.5.0
arm          randconfig-2001-20261221    clang-24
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
arm         randconfig-r2302-20261221    gcc-8.5.0  sparse
arm         randconfig-r2310-20261221    clang-21   sparse
arm         randconfig-r2310-20261221    gcc-8.5.0  sparse
arm                   sama5_defconfig    gcc-16.2.0
arm                spear3xx_defconfig    gcc-16.2.0
arm                   sunxi_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261221    clang-24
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
csky        randconfig-r2308-20261221    gcc-8.5.0  sparse
hexagon                  alldefconfig    gcc-16.2.0
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261221    gcc-8.5.0
hexagon      randconfig-2000-20261222    gcc-8.5.0
hexagon      randconfig-2001-20261221    gcc-8.5.0
hexagon      randconfig-2001-20261222    gcc-8.5.0
hexagon      randconfig-2002-20261221    gcc-11.5.0
hexagon      randconfig-2002-20261222    gcc-8.5.0
hexagon      randconfig-2003-20261221    gcc-11.5.0
hexagon      randconfig-2003-20261222    gcc-8.5.0
hexagon      randconfig-2200-20261221    clang-24   smatch
hexagon      randconfig-2200-20261222    clang-17   smatch
hexagon     randconfig-r2104-20261221    clang-23   cocci
hexagon     randconfig-r2105-20261222    gcc-8.5.0  cocci
hexagon     randconfig-r2106-20261221    gcc-11.5.0 cocci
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
i386         randconfig-2101-20261222    clang-23   cocci
i386         randconfig-2102-20261221    gcc-14     cocci
i386         randconfig-2102-20261222    clang-23   cocci
i386         randconfig-2103-20261221    clang-23   cocci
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
i386        randconfig-r2106-20261221    clang-24   cocci
i386        randconfig-r2310-20261221    gcc-12.5.0 sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261221    clang-18
loongarch    randconfig-2000-20261222    gcc-8.5.0
loongarch    randconfig-2001-20261221    clang-23
loongarch    randconfig-2001-20261222    gcc-8.5.0
loongarch    randconfig-2002-20261221    gcc-11.5.0
loongarch    randconfig-2002-20261222    gcc-8.5.0
loongarch    randconfig-2003-20261221    gcc-11.5.0
loongarch    randconfig-2003-20261222    gcc-8.5.0
loongarch    randconfig-2200-20261221    clang-24   smatch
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
m68k        randconfig-r2104-20261221    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261221    gcc-8.5.0  cocci
m68k        randconfig-r2301-20261221    gcc-8.5.0  sparse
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
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                   ci20_defconfig    clang-23
mips          decstation_64_defconfig    gcc-16.2.0
mips             decstation_defconfig    gcc-16.2.0
mips                  eyeq6_defconfig    gcc-16.2.0
mips              loongson1_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261221    clang-17
mips         randconfig-2000-20261222    gcc-10.5.0
mips         randconfig-2001-20261221    clang-24
mips         randconfig-2001-20261222    gcc-10.5.0
mips         randconfig-2002-20261221    clang-24
mips         randconfig-2002-20261222    gcc-10.5.0
mips         randconfig-2200-20261221    gcc-9.5.0  smatch
mips         randconfig-2200-20261222    clang-17   smatch
mips        randconfig-r2102-20261222    gcc-8.5.0  cocci
mips        randconfig-r2300-20261221    gcc-8.5.0  sparse
mips        randconfig-r2307-20261221    gcc-12.5.0 sparse
mips        randconfig-r2307-20261221    gcc-8.5.0  sparse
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
parisc      randconfig-r2106-20261222    gcc-9.5.0  cocci
parisc      randconfig-r2110-20261221    gcc-8.5.0  cocci
parisc64                    defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc                cell_defconfig    clang-24
powerpc                cell_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-16.2.0
powerpc             ep8248e_defconfig    gcc-16.2.0
powerpc            ge_imp3a_defconfig    gcc-16.2.0
powerpc             kmeter1_defconfig    gcc-16.2.0
powerpc             ksi8560_defconfig    gcc-16.2.0
powerpc         mpc8313_rdb_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    gcc-16.2.0
powerpc                 ps3_defconfig    clang-24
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
powerpc     randconfig-r2106-20261222    gcc-13.5.0 cocci
powerpc     randconfig-r2111-20261222    gcc-9.5.0  cocci
powerpc     randconfig-r2306-20261222    gcc-14     sparse
powerpc             tqm8541_defconfig    gcc-16.2.0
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
s390        randconfig-r2308-20261221    clang-21   sparse
sh                        allnoconfig    gcc-16.2.0
sh                 apsh4a3a_defconfig    gcc-16.2.0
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
sh          randconfig-r2109-20261221    gcc-11.5.0 cocci
sh          randconfig-r2110-20261222    gcc-9.5.0  cocci
sh          randconfig-r2300-20261222    gcc-16.2.0 sparse
sh          randconfig-r2301-20261222    gcc-16.2.0 sparse
sh          randconfig-r2308-20261221    gcc-8.5.0  sparse
sh          randconfig-r2310-20261222    gcc-14     sparse
sh                   se7343_defconfig    gcc-16.2.0
sh                   se7780_defconfig    gcc-16.2.0
sh                sh7757lcr_defconfig    gcc-16.2.0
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
sparc       randconfig-r2103-20261222    gcc-8.5.0  cocci
sparc       randconfig-r2105-20261221    clang-24   cocci
sparc       randconfig-r2305-20261221    gcc-8.5.0  sparse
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
x86_64       randconfig-2007-20261221    gcc-14
x86_64       randconfig-2007-20261222    gcc-14
x86_64       randconfig-2008-20261221    clang-23
x86_64       randconfig-2008-20261222    gcc-14
x86_64       randconfig-2009-20261221    gcc-14
x86_64       randconfig-2009-20261222    gcc-14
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
