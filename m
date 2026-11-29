Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993555;
	b=v03Cn97iDsmTNGJ1t3eL0FuIwkQr8WpSd+iSQekZSDE6volzZl7j/NsyGaFGFoCMBLy5
	 bZuBtKeQLfSNA2pgsTr2Id/OhoBkFhmHw3iDOUIMoMKWsF0Socm5Kc4AhOAjDlcCl8L7g
	 WZqxetEJR7rmNPa4hoAxcy237P0EclljOmGs/X41G7/aiC8TuL8Who2Fsc7RCHEU0cVb9
	 YB3v0jFrpz80wuP9+aN1HJ+6aSBEWlsS5Zeugskdcb6QWzvyAk7C+VMk50PzLVCj6EBmn
	 sU+DHExrCag51O99AATNltQm1uo6mknezxRE0nj5+HNwY//zQjLUqMyY2NuM93HgFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993555;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qUeTZm5jhsUGJsTwDK1fs91Yo9SWKZyOXMDQa/cN3ng=;
	b=ZTEYJHdYWHXxumguNk5oCz/pn08Ad6WnJeS7pcDJJy8yMF6nSyPQnB+JXULh40DLvhP9
	 xzM352a1rhUqzki0eoKm4Cl6c5USe49XIoDnwL7IaMmyon+f4lsCgO2o5voh7EqJGCHQq
	 Erwv4Rcb+DHfbl1dKxi+/PQjZWEI54M7kihSZNEB7KVBTjHuTGDXlM0W1x59OgjLrIH57
	 yn21l07/bgsnxWmrjzb5B3q1o5pHsef62Yovi06qOW2P5m/gtPatKbqy2HNnQUV+af5Pw
	 JN1WH98smu4s1y2+jcrL8KC6MZajGL9/wO2HNdDb6BOAeah5UZGHgXQCj1fCjJ202Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzFCgyDf;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB4C606A31C
	for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 23:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB4C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzFCgyDf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795993554; x=1827529554;
  h=date:from:to:cc:subject:message-id;
  bh=cUTgLNcF6YMAJLYyD0S6kvVUeDRAUURaKI7vuVvPTKg=;
  b=EzFCgyDf3T/q4kQl2hqDiBdKtY0qad+tGQzUCPzT0+RCmaQ1q76Upd9b
   IKcJjlQTUaMZhOiobeM+U6mrB8HpvXjRbp5kEkm8YbOtVOYiVzn+x5JD7
   rFe83dHR0w8pu6KlipRMoO9WMJEitsT2FcCfHTadNOVq38T6nXaOpUYzH
   BcsRGVfOlReFdS05VGyHuVFi14fcpUhlEmmsu6gt0NUgnb4C+Pgm1vOv1
   5VKfXJGnVr+pWy+kB9e7CptIR9qiI3ubyZHNVTnIBz6It4eCDRt5P4fo7
   gYpcyocJb3xJ0vRIwBLpVA/ZP7tHFHiO3UqJOWr1A8ti6nmksPv/HhsGb
   A==;
X-CSE-ConnectionGUID: b51peAoARNuWD440pXeNWQ==
X-CSE-MsgGUID: sKqLjUkGRqKlkp2f+aMvwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4724856"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4724856"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 15:05:53 -0800
X-CSE-ConnectionGUID: vcYRoP+jRE+q9r8V35lRXw==
X-CSE-MsgGUID: r6dy4Cf1QBWLckxeGpxhTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="14806698"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 29 Nov 2026 15:05:51 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXnxt-00000001Zf9-0dsF;
	Sun, 29 Nov 2026 23:05:49 +0000
Date: Mon, 30 Nov 2026 07:05:05 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org
Subject: 
 [geert-renesas-drivers:topic:rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v6]
 BUILD SUCCESS WITH UNVERIFIED WARNING
 2f7885eb0dd437a7c098ce75d9583916beea59e2
Message-ID: <20261130070505.XIemkhDA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v6
branch HEAD: 2f7885eb0dd437a7c098ce75d9583916beea59e2  --- Renesas R-Car X5H Ironhide RWDT ------------------------------

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261128174828.dh7ct1Ce-lkp@intel.com

    arch/arm64/boot/dts/renesas/r9a09g047e57-smarc-cru-csi-ov5645.dtb: i3c@12400000 (renesas,r9a09g047-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g047e57-smarc-cru-csi-ov5645.dtb: i3c@12400000 (renesas,r9a09g047-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g047e57-smarc.dtb: i3c@12400000 (renesas,r9a09g047-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g047e57-smarc.dtb: i3c@12400000 (renesas,r9a09g047-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:

Warning ids grouped by kconfigs:

recent_errors
`-- arm64-allnoconfig
    |-- arch-arm64-boot-dts-renesas-r9a09g047e57-smarc-cru-csi-ov5645.dtb:i3c-(renesas-r9a09g047-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g047e57-smarc-cru-csi-ov5645.dtb:i3c-(renesas-r9a09g047-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g047e57-smarc.dtb:i3c-(renesas-r9a09g047-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g047e57-smarc.dtb:i3c-(renesas-r9a09g047-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g056n48-rzv2n-evk-cn15-emmc.dtb:i3c-(renesas-r9a09g056-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g056n48-rzv2n-evk-cn15-emmc.dtb:i3c-(renesas-r9a09g056-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g056n48-rzv2n-evk-cn15-sd.dtb:i3c-(renesas-r9a09g056-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g056n48-rzv2n-evk-cn15-sd.dtb:i3c-(renesas-r9a09g056-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g056n48-rzv2n-evk.dtb:i3c-(renesas-r9a09g056-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g056n48-rzv2n-evk.dtb:i3c-(renesas-r9a09g056-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-emmc.dtb:i3c-(renesas-r9a09g057-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-emmc.dtb:i3c-(renesas-r9a09g057-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-sd.dtb:i3c-(renesas-r9a09g057-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk-cn15-sd.dtb:i3c-(renesas-r9a09g057-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk.dtb:i3c-(renesas-r9a09g057-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g057h44-rzv2h-evk.dtb:i3c-(renesas-r9a09g057-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip.dtb:i3c-(renesas-r9a09g057-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip.dtb:i3c-(renesas-r9a09g057-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:
    |-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip-pixpaper.dtb:i3c-(renesas-r9a09g057-i3c):interrupt-names:oneOf-conditional-failed-one-must-be-fixed:
    `-- arch-arm64-boot-dts-renesas-r9a09g057h48-kakip-pixpaper.dtb:i3c-(renesas-r9a09g057-i3c):interrupts:oneOf-conditional-failed-one-must-be-fixed:

elapsed time: 1008m

configs tested: 575
configs skipped: 5

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261127    gcc-16.2.0
alpha                 randconfig-2000-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261127    gcc-16.2.0
alpha                 randconfig-2001-20261128    gcc-13.5.0
alpha                 randconfig-2200-20261127    gcc-12.5.0 smatch
alpha                 randconfig-2200-20261128    gcc-11.5.0 smatch
alpha                randconfig-r2105-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2303-20261128    gcc-10.5.0 sparse
alpha                randconfig-r2305-20261128    clang-24   sparse
alpha                randconfig-r2307-20261128    gcc-8.5.0  sparse
alpha                randconfig-r2309-20261127    gcc-14     sparse
alpha                randconfig-r2311-20261127    gcc-9.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261127    gcc-16.2.0
arc                   randconfig-2000-20261128    gcc-15.3.0
arc                   randconfig-2001-20261127    gcc-16.2.0
arc                   randconfig-2001-20261128    gcc-15.3.0
arc                   randconfig-2002-20261127    gcc-16.2.0
arc                   randconfig-2002-20261128    gcc-15.3.0
arc                   randconfig-2003-20261127    gcc-16.2.0
arc                   randconfig-2003-20261128    gcc-15.3.0
arc                   randconfig-2004-20261127    gcc-16.2.0
arc                   randconfig-2004-20261128    gcc-15.3.0
arc                   randconfig-2005-20261127    gcc-16.2.0
arc                   randconfig-2005-20261128    gcc-15.3.0
arc                   randconfig-2200-20261127    gcc-16.2.0 smatch
arc                   randconfig-2200-20261128    gcc-15.3.0 smatch
arc                  randconfig-r2101-20261127    clang-18   cocci
arc                  randconfig-r2102-20261127    gcc-15.3.0 cocci
arc                  randconfig-r2103-20261127    clang-18   cocci
arc                  randconfig-r2110-20261127    clang-24   cocci
arc                  randconfig-r2110-20261127    gcc-11.5.0 cocci
arc                  randconfig-r2301-20261128    gcc-10.5.0 sparse
arc                  randconfig-r2303-20261127    clang-17   sparse
arc                  randconfig-r2305-20261127    gcc-8.5.0  sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261127    gcc-10.5.0
arm                   randconfig-2000-20261128    clang-24
arm                   randconfig-2001-20261127    gcc-10.5.0
arm                   randconfig-2001-20261128    clang-24
arm                   randconfig-2002-20261127    gcc-10.5.0
arm                   randconfig-2002-20261128    clang-24
arm                   randconfig-2200-20261127    gcc-10.5.0 smatch
arm                   randconfig-2200-20261128    clang-24   smatch
arm                  randconfig-r2110-20261127    gcc-14.4.0 cocci
arm                  randconfig-r2302-20261128    gcc-10.5.0 sparse
arm                  randconfig-r2305-20261128    gcc-10.5.0 sparse
arm                  randconfig-r2306-20261127    gcc-14     sparse
arm                  randconfig-r2311-20261128    gcc-13.5.0 sparse
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261127    gcc-10.5.0
arm64                 randconfig-2000-20261128    clang-24
arm64                 randconfig-2001-20261127    gcc-10.5.0
arm64                 randconfig-2001-20261128    clang-24
arm64                 randconfig-2002-20261127    gcc-10.5.0
arm64                 randconfig-2002-20261128    clang-24
arm64                 randconfig-2200-20261127    clang-24   smatch
arm64                 randconfig-2200-20261128    clang-24   smatch
arm64                randconfig-r2103-20261127    gcc-15.3.0 cocci
arm64                randconfig-r2108-20261128    clang-24   cocci
arm64                randconfig-r2110-20261127    clang-24   cocci
arm64                randconfig-r2300-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2311-20261127    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261127    gcc-12.5.0
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2001-20261127    gcc-12.5.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2200-20261127    gcc-16.2.0 smatch
csky                  randconfig-2200-20261128    gcc-11.5.0 smatch
csky                 randconfig-r2106-20261128    clang-24   cocci
csky                 randconfig-r2301-20261128    clang-24   sparse
csky                 randconfig-r2303-20261127    gcc-9.5.0  sparse
csky                 randconfig-r2304-20261127    gcc-9.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1000-20261130    clang-17
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261130    clang-17
hexagon               randconfig-2000-20261127    gcc-12.5.0
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261127    gcc-12.5.0
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2200-20261127    clang-24   smatch
hexagon               randconfig-2200-20261128    clang-24   smatch
hexagon              randconfig-r2102-20261127    clang-19   cocci
hexagon              randconfig-r2104-20261128    gcc-8.5.0  cocci
hexagon              randconfig-r2105-20261127    clang-18   cocci
hexagon              randconfig-r2106-20261127    clang-24   cocci
hexagon              randconfig-r2107-20261127    clang-24   cocci
hexagon              randconfig-r2309-20261128    gcc-8.5.0  sparse
hexagon              randconfig-r2310-20261127    gcc-14     sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261129    clang-22
i386        buildonly-randconfig-1000-20261130    gcc-14
i386        buildonly-randconfig-1001-20261129    clang-22
i386        buildonly-randconfig-1001-20261130    gcc-14
i386        buildonly-randconfig-1002-20261129    clang-22
i386        buildonly-randconfig-1002-20261130    gcc-14
i386        buildonly-randconfig-1003-20261129    clang-22
i386        buildonly-randconfig-1003-20261130    gcc-14
i386        buildonly-randconfig-1004-20261129    clang-22
i386        buildonly-randconfig-1004-20261130    gcc-14
i386        buildonly-randconfig-1005-20261129    clang-22
i386        buildonly-randconfig-1005-20261130    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-2000-20261127    gcc-14
i386                  randconfig-2000-20261128    clang-22
i386                  randconfig-2001-20261127    clang-22
i386                  randconfig-2001-20261127    gcc-14
i386                  randconfig-2001-20261128    clang-22
i386                  randconfig-2002-20261127    gcc-14
i386                  randconfig-2002-20261128    clang-22
i386                  randconfig-2003-20261127    clang-22
i386                  randconfig-2003-20261127    gcc-14
i386                  randconfig-2003-20261128    clang-22
i386                  randconfig-2004-20261127    clang-22
i386                  randconfig-2004-20261127    gcc-14
i386                  randconfig-2004-20261128    clang-22
i386                  randconfig-2005-20261127    gcc-14
i386                  randconfig-2005-20261128    clang-22
i386                  randconfig-2100-20261127    clang-22   cocci
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261127    clang-22   cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261127    clang-22   cocci
i386                  randconfig-2102-20261128    gcc-14     cocci
i386                  randconfig-2103-20261127    clang-22   cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261127    clang-22   cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261127    clang-22   cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261127    gcc-14     smatch
i386                  randconfig-2200-20261128    gcc-14     smatch
i386                  randconfig-2300-20261127    gcc-13     sparse
i386                  randconfig-2300-20261128    gcc-14     sparse
i386                  randconfig-2301-20261127    gcc-13     sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261127    gcc-13     sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
i386                 randconfig-r2105-20261127    clang-19   cocci
i386                 randconfig-r2305-20261127    gcc-9.5.0  sparse
i386                 randconfig-r2310-20261127    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1000-20261130    clang-17
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261130    clang-17
loongarch             randconfig-2000-20261127    clang-24
loongarch             randconfig-2000-20261128    clang-18
loongarch             randconfig-2001-20261127    clang-24
loongarch             randconfig-2001-20261128    clang-18
loongarch             randconfig-2200-20261127    clang-18   smatch
loongarch             randconfig-2200-20261128    clang-22   smatch
loongarch            randconfig-r2105-20261128    gcc-8.5.0  cocci
loongarch            randconfig-r2111-20261127    clang-24   cocci
loongarch            randconfig-r2300-20261128    clang-24   sparse
loongarch            randconfig-r2302-20261128    clang-24   sparse
loongarch            randconfig-r2303-20261127    gcc-16.2.0 sparse
loongarch            randconfig-r2303-20261128    clang-24   sparse
loongarch            randconfig-r2306-20261128    gcc-13.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261127    gcc-16.2.0
m68k                  randconfig-2000-20261128    gcc-13.5.0
m68k                  randconfig-2001-20261127    gcc-16.2.0
m68k                  randconfig-2001-20261128    gcc-13.5.0
m68k                  randconfig-2200-20261127    gcc-9.5.0  smatch
m68k                  randconfig-2200-20261128    gcc-8.5.0  smatch
m68k                 randconfig-r2104-20261127    clang-19   cocci
m68k                 randconfig-r2300-20261127    gcc-8.5.0  sparse
m68k                 randconfig-r2307-20261127    gcc-9.5.0  sparse
m68k                 randconfig-r2308-20261128    gcc-13.5.0 sparse
m68k                 randconfig-r2309-20261128    gcc-13.5.0 sparse
m68k                 randconfig-r2310-20261128    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261127    gcc-16.2.0
microblaze            randconfig-2000-20261128    gcc-13.5.0
microblaze            randconfig-2001-20261127    gcc-16.2.0
microblaze            randconfig-2001-20261128    gcc-13.5.0
microblaze            randconfig-2200-20261127    gcc-16.2.0 smatch
microblaze            randconfig-2200-20261128    gcc-11.5.0 smatch
microblaze           randconfig-r2102-20261127    gcc-15.3.0 cocci
microblaze           randconfig-r2103-20261128    gcc-8.5.0  cocci
microblaze           randconfig-r2105-20261127    gcc-15.3.0 cocci
microblaze           randconfig-r2109-20261127    gcc-14.4.0 cocci
microblaze           randconfig-r2301-20261127    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261127    gcc-14.4.0
mips                  randconfig-2000-20261128    gcc-16.2.0
mips                  randconfig-2001-20261127    gcc-14.4.0
mips                  randconfig-2001-20261128    gcc-16.2.0
mips                  randconfig-2002-20261127    gcc-14.4.0
mips                  randconfig-2002-20261128    gcc-16.2.0
mips                  randconfig-2200-20261127    clang-24   smatch
mips                  randconfig-2200-20261128    clang-17   smatch
mips                 randconfig-r2100-20261127    clang-19   cocci
mips                 randconfig-r2101-20261128    gcc-8.5.0  cocci
mips                 randconfig-r2103-20261127    clang-19   cocci
mips                 randconfig-r2104-20261127    gcc-15.3.0 cocci
mips                 randconfig-r2106-20261127    clang-24   cocci
mips                 randconfig-r2109-20261127    clang-24   cocci
mips                 randconfig-r2109-20261128    clang-24   cocci
mips                 randconfig-r2304-20261127    gcc-16.2.0 sparse
mips                 randconfig-r2306-20261127    gcc-14     sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1000-20261130    clang-17
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261130    clang-17
nios2                 randconfig-2000-20261127    clang-24
nios2                 randconfig-2000-20261128    clang-18
nios2                 randconfig-2001-20261127    clang-24
nios2                 randconfig-2001-20261128    clang-18
nios2                 randconfig-2200-20261127    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261128    gcc-8.5.0  smatch
nios2                randconfig-r2102-20261128    gcc-8.5.0  cocci
nios2                randconfig-r2106-20261127    gcc-14.4.0 cocci
nios2                randconfig-r2108-20261127    clang-24   cocci
nios2                randconfig-r2111-20261128    gcc-12.5.0 cocci
nios2                randconfig-r2311-20261127    gcc-14     sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261127    gcc-14.4.0
openrisc              randconfig-2000-20261128    gcc-16.2.0
openrisc              randconfig-2001-20261127    gcc-14.4.0
openrisc              randconfig-2001-20261128    gcc-16.2.0
openrisc              randconfig-2002-20261127    gcc-14.4.0
openrisc              randconfig-2002-20261128    gcc-16.2.0
openrisc              randconfig-2200-20261127    gcc-12.5.0 smatch
openrisc              randconfig-2200-20261128    gcc-11.5.0 smatch
openrisc             randconfig-r2100-20261127    clang-18   cocci
openrisc             randconfig-r2100-20261128    gcc-8.5.0  cocci
openrisc             randconfig-r2101-20261127    clang-19   cocci
openrisc             randconfig-r2108-20261127    gcc-11.5.0 cocci
openrisc             randconfig-r2109-20261128    gcc-12.5.0 cocci
openrisc             randconfig-r2301-20261127    gcc-16.2.0 sparse
openrisc             randconfig-r2306-20261128    gcc-8.5.0  sparse
openrisc             randconfig-r2310-20261128    gcc-8.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2000-20261127    clang-24
parisc                randconfig-2000-20261128    clang-18
parisc                randconfig-2001-20261127    clang-24
parisc                randconfig-2001-20261128    clang-18
parisc                randconfig-2200-20261127    gcc-10.5.0 smatch
parisc                randconfig-2200-20261128    gcc-9.5.0  smatch
parisc               randconfig-r2100-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2103-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2104-20261127    gcc-15.3.0 cocci
parisc               randconfig-r2104-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2107-20261127    clang-24   cocci
parisc               randconfig-r2107-20261128    gcc-12.5.0 cocci
parisc               randconfig-r2109-20261127    gcc-11.5.0 cocci
parisc               randconfig-r2110-20261128    clang-24   cocci
parisc               randconfig-r2305-20261127    gcc-16.2.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1000-20261130    gcc-11.5.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261127    gcc-15.3.0
powerpc               randconfig-2000-20261128    clang-24
powerpc               randconfig-2001-20261127    gcc-15.3.0
powerpc               randconfig-2001-20261128    clang-24
powerpc               randconfig-2002-20261127    gcc-15.3.0
powerpc               randconfig-2002-20261128    clang-24
powerpc               randconfig-2200-20261127    clang-24   smatch
powerpc               randconfig-2200-20261128    clang-24   smatch
powerpc              randconfig-r2100-20261127    gcc-15.3.0 cocci
powerpc              randconfig-r2106-20261128    gcc-12.5.0 cocci
powerpc              randconfig-r2304-20261127    clang-17   sparse
powerpc              randconfig-r2304-20261128    clang-24   sparse
powerpc              randconfig-r2304-20261128    gcc-10.5.0 sparse
powerpc              randconfig-r2307-20261127    clang-24   sparse
powerpc              randconfig-r2308-20261128    gcc-8.5.0  sparse
powerpc              randconfig-r2309-20261127    gcc-9.5.0  sparse
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261127    gcc-15.3.0
powerpc64             randconfig-2000-20261128    clang-24
powerpc64             randconfig-2001-20261127    gcc-15.3.0
powerpc64             randconfig-2001-20261128    clang-24
powerpc64             randconfig-2002-20261127    gcc-15.3.0
powerpc64             randconfig-2002-20261128    clang-24
powerpc64             randconfig-2200-20261127    gcc-15.3.0 smatch
powerpc64             randconfig-2200-20261128    clang-22   smatch
powerpc64            randconfig-r2100-20261127    gcc-15.3.0 cocci
powerpc64            randconfig-r2101-20261128    gcc-8.5.0  cocci
powerpc64            randconfig-r2102-20261127    clang-18   cocci
powerpc64            randconfig-r2110-20261128    gcc-12.5.0 cocci
powerpc64            randconfig-r2300-20261127    gcc-16.2.0 sparse
powerpc64            randconfig-r2302-20261127    clang-17   sparse
powerpc64            randconfig-r2306-20261127    clang-24   sparse
powerpc64            randconfig-r2309-20261127    clang-24   sparse
powerpc64            randconfig-r2309-20261127    gcc-14     sparse
powerpc64            randconfig-r2310-20261127    clang-24   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261130    gcc-10.5.0
riscv                 randconfig-1001-20261130    gcc-10.5.0
riscv                 randconfig-2000-20261127    clang-17
riscv                 randconfig-2000-20261128    clang-24
riscv                 randconfig-2001-20261127    clang-17
riscv                 randconfig-2001-20261128    clang-24
riscv                 randconfig-2002-20261127    clang-17
riscv                 randconfig-2002-20261128    clang-24
riscv                 randconfig-2003-20261127    clang-17
riscv                 randconfig-2003-20261128    clang-24
riscv                 randconfig-2004-20261127    clang-17
riscv                 randconfig-2004-20261128    clang-24
riscv                 randconfig-2005-20261127    clang-17
riscv                 randconfig-2005-20261128    clang-24
riscv                 randconfig-2200-20261127    gcc-13.5.0 smatch
riscv                 randconfig-2200-20261128    clang-24   smatch
riscv                randconfig-r2103-20261127    gcc-15.3.0 cocci
riscv                randconfig-r2104-20261127    clang-18   cocci
riscv                randconfig-r2108-20261127    clang-24   cocci
riscv                randconfig-r2108-20261127    gcc-14.4.0 cocci
riscv                randconfig-r2303-20261127    gcc-8.5.0  sparse
riscv                randconfig-r2305-20261127    clang-17   sparse
riscv                randconfig-r2307-20261127    gcc-14     sparse
riscv                randconfig-r2308-20261127    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261130    gcc-10.5.0
s390                  randconfig-1001-20261130    gcc-10.5.0
s390                  randconfig-2000-20261127    clang-24
s390                  randconfig-2000-20261128    clang-17
s390                  randconfig-2001-20261127    clang-24
s390                  randconfig-2001-20261128    clang-17
s390                  randconfig-2002-20261127    clang-24
s390                  randconfig-2002-20261128    clang-17
s390                  randconfig-2003-20261127    clang-24
s390                  randconfig-2003-20261128    clang-17
s390                  randconfig-2004-20261127    clang-24
s390                  randconfig-2004-20261128    clang-17
s390                  randconfig-2005-20261127    clang-24
s390                  randconfig-2005-20261128    clang-17
s390                  randconfig-2200-20261127    clang-18   smatch
s390                  randconfig-2200-20261128    clang-24   smatch
s390                 randconfig-r2307-20261127    gcc-14     sparse
s390                 randconfig-r2310-20261127    gcc-9.5.0  sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261130    gcc-10.5.0
sh                    randconfig-1001-20261130    gcc-10.5.0
sh                    randconfig-2000-20261127    gcc-12.5.0
sh                    randconfig-2000-20261128    gcc-15.3.0
sh                    randconfig-2001-20261127    gcc-12.5.0
sh                    randconfig-2001-20261128    gcc-15.3.0
sh                    randconfig-2002-20261127    gcc-12.5.0
sh                    randconfig-2002-20261128    gcc-15.3.0
sh                    randconfig-2003-20261127    gcc-12.5.0
sh                    randconfig-2003-20261128    gcc-15.3.0
sh                    randconfig-2004-20261127    gcc-12.5.0
sh                    randconfig-2004-20261128    gcc-15.3.0
sh                    randconfig-2005-20261127    gcc-12.5.0
sh                    randconfig-2005-20261128    gcc-15.3.0
sh                    randconfig-2200-20261127    gcc-16.2.0 smatch
sh                    randconfig-2200-20261128    gcc-11.5.0 smatch
sh                   randconfig-r2107-20261127    gcc-14.4.0 cocci
sh                   randconfig-r2306-20261127    gcc-9.5.0  sparse
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sparc                             alldefconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-2000-20261127    gcc-13.5.0
sparc                 randconfig-2000-20261128    gcc-10.5.0
sparc                 randconfig-2001-20261127    gcc-13.5.0
sparc                 randconfig-2001-20261128    gcc-10.5.0
sparc                 randconfig-2200-20261127    gcc-12.5.0 smatch
sparc                 randconfig-2200-20261128    gcc-8.5.0  smatch
sparc                randconfig-r2109-20261127    clang-24   cocci
sparc                randconfig-r2302-20261127    gcc-8.5.0  sparse
sparc                randconfig-r2307-20261128    gcc-13.5.0 sparse
sparc                randconfig-r2311-20261127    gcc-14     sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-2000-20261127    gcc-13.5.0
sparc64               randconfig-2000-20261128    gcc-10.5.0
sparc64               randconfig-2001-20261127    gcc-13.5.0
sparc64               randconfig-2001-20261128    gcc-10.5.0
sparc64               randconfig-2200-20261127    clang-20   smatch
sparc64               randconfig-2200-20261128    clang-24   smatch
sparc64              randconfig-r2101-20261127    gcc-15.3.0 cocci
sparc64              randconfig-r2105-20261127    gcc-15.3.0 cocci
sparc64              randconfig-r2111-20261127    gcc-14.4.0 cocci
sparc64              randconfig-r2301-20261127    clang-17   sparse
sparc64              randconfig-r2301-20261127    gcc-8.5.0  sparse
sparc64              randconfig-r2304-20261127    gcc-8.5.0  sparse
sparc64              randconfig-r2311-20261128    gcc-8.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-2000-20261127    gcc-13.5.0
um                    randconfig-2000-20261128    gcc-10.5.0
um                    randconfig-2001-20261127    gcc-13.5.0
um                    randconfig-2001-20261128    gcc-10.5.0
um                    randconfig-2200-20261127    clang-24   smatch
um                    randconfig-2200-20261128    gcc-12     smatch
um                   randconfig-r2106-20261127    gcc-11.5.0 cocci
um                   randconfig-r2107-20261128    clang-24   cocci
um                   randconfig-r2108-20261128    gcc-12.5.0 cocci
um                   randconfig-r2111-20261127    clang-24   cocci
um                   randconfig-r2300-20261127    clang-17   sparse
um                   randconfig-r2300-20261127    gcc-9.5.0  sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1000-20261130    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261130    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261130    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261130    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261130    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261130    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261129    clang-22
x86_64                randconfig-1000-20261130    clang-22
x86_64                randconfig-1001-20261129    clang-22
x86_64                randconfig-1001-20261130    clang-22
x86_64                randconfig-1002-20261129    clang-22
x86_64                randconfig-1002-20261130    clang-22
x86_64                randconfig-1003-20261129    clang-22
x86_64                randconfig-1003-20261130    clang-22
x86_64                randconfig-1004-20261129    clang-22
x86_64                randconfig-1004-20261130    clang-22
x86_64                randconfig-1005-20261129    clang-22
x86_64                randconfig-1005-20261130    clang-22
x86_64                randconfig-2000-20261127    gcc-14
x86_64                randconfig-2000-20261128    gcc-14
x86_64                randconfig-2001-20261127    gcc-14
x86_64                randconfig-2001-20261128    gcc-14
x86_64                randconfig-2002-20261127    gcc-14
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261127    gcc-14
x86_64                randconfig-2003-20261128    gcc-14
x86_64                randconfig-2004-20261127    gcc-14
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261127    gcc-14
x86_64                randconfig-2005-20261128    gcc-14
x86_64                randconfig-2100-20261127    clang-22   cocci
x86_64                randconfig-2100-20261128    clang-22   cocci
x86_64                randconfig-2101-20261127    clang-22   cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2102-20261127    clang-22   cocci
x86_64                randconfig-2102-20261128    clang-22   cocci
x86_64                randconfig-2103-20261127    clang-22   cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261127    clang-22   cocci
x86_64                randconfig-2104-20261128    clang-22   cocci
x86_64                randconfig-2105-20261127    clang-22   cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261127    gcc-14     smatch
x86_64                randconfig-2200-20261128    clang-22   smatch
x86_64                randconfig-2300-20261127    gcc-13     sparse
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261127    gcc-13     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261127    gcc-13     sparse
x86_64                randconfig-2302-20261128    gcc-14     sparse
x86_64               randconfig-r2102-20261128    gcc-8.5.0  cocci
x86_64               randconfig-r2111-20261127    gcc-11.5.0 cocci
x86_64               randconfig-r2308-20261127    gcc-14     sparse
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
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-2000-20261127    gcc-12.5.0
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2001-20261127    gcc-12.5.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2200-20261127    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261128    gcc-8.5.0  smatch
xtensa               randconfig-r2107-20261127    gcc-11.5.0 cocci
xtensa               randconfig-r2111-20261128    clang-24   cocci
xtensa               randconfig-r2302-20261127    gcc-16.2.0 sparse
xtensa               randconfig-r2302-20261127    gcc-9.5.0  sparse
xtensa               randconfig-r2308-20261127    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
