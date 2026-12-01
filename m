Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166427;
	b=Ji7YpBfkmc1d/66581Hpb6jbuZ/gVvqMwMtbIwaeZ1UBRF3ZRTu/Hulkk8i7Cd2Bs4d8
	 wh18QJ3s0ZT1WNMnMfmgJazwrclDEuZBNAMcTZAbLCkeykSd8HE2IrUKVamwnG8zttVXt
	 Jx0vfYodR++thQoutqq3acMvMlgyO8Kgt+EFP3+hOcUOwulrjU+WFzJKo3mu+G7kCXCwm
	 96GeqOkEL3mXmtYubwbx+/rwTT50nEQ0fZ3wSFspA7sKWtjhnYw/7552/g9+fIbszPWa7
	 bSoYs0huC2CZWV0uiSZe6TxFS3cNTXIjf7GR6kULtqvyiNbPdVzvn1ilL3aYb6XNXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166427;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Fi83QPJMMYIqcsoiC7fcRamJMPItGhnuYdbjsYlsxKg=;
	b=Pxs+KVmafoDKuS3GpDINhrc0tr9LUgjLhUhTwUdhG/6ADKLSsFsd1zxW9DlBeBMrdnnv
	 UyrnHDjAW0l4dL1Q0KHONcS39rp1FiYV8ZgQ5jPQLMMBliljLaz25gC6NbSUfQozL7xOj
	 YLfFQMHYAo1udg08S00JvU33GtPoesusjiaqxM0LUyc1PibmaXGYC0EzS08LmYa1Z7YAX
	 L/5yzVIED8jBxPU9VOVYMrPQvizyjHyNZAJbAkbzm20lgxuxsXn8ArROqJo5KAA+2yzn6
	 NNuY+hx3vB8BhssekMMWSitm1JOf3PrxivdAwMwJFziSkIFime6L97XW8Qz+HiwPD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CX0K4OUW;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46995606A32D
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 23:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46995606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CX0K4OUW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796166426; x=1827702426;
  h=date:from:to:cc:subject:message-id;
  bh=Fi83QPJMMYIqcsoiC7fcRamJMPItGhnuYdbjsYlsxKg=;
  b=CX0K4OUWLqiCi/Zp3GXJ+sczAxhyUHlD142fdI2e95WWm14/W7DjJ61a
   zPxane4Oj8rI6qCTgQ11iIpuZVVaZYE2sq2PLmonhnWPgRL2+c4LepeYD
   DrW/Oezpi0PZUGnxFJuUUm+RiYlNWURzZChl+RgQhpI3cc+UvQ0/6tyt0
   pN8SOeiB90eqVqm9O0cILD0SGJYtFBdLcLhu7gXp17BMFKvKCev+Wjz2v
   DZjc+0DQf0llnjCidKms/Q4/YDR+Qi7sfexgroiFq+jdPBzy1poJ/ge5b
   lOy8CQIloscVIQFgTCzVFtK0mwoiYkQbIfyvrcWjEZj5q4qlMzVR9+oiY
   w==;
X-CSE-ConnectionGUID: Cj0eEdyUSXOybdTTC5/bHQ==
X-CSE-MsgGUID: oNjkcSEbT52swKlDOjlpvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4952157"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4952157"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 15:07:05 -0800
X-CSE-ConnectionGUID: 5Z/3PFlxQnWQLW8uZ4Sj/w==
X-CSE-MsgGUID: rMOoSzKzScKARESSIXx3cA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13146027"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 01 Dec 2026 15:07:03 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYWw8-000000002U2-2jpv;
	Tue, 01 Dec 2026 23:07:00 +0000
Date: Wed, 02 Dec 2026 00:06:37 +0100
From: kernel test robot <lkp@intel.com>
To: Dave Airlie <airlied@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-renesas-soc@vger.kernel.org,
 Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [geert-renesas-drivers:master 28/73]
 drivers/gpu/drm/xe/xe_hwmon.c:1887:18: warning: unused variable 'err'
Message-ID: <20261201235608.3pQCcTqC-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git master
head:   40dda8a5d83c49be6608066bf416001bf38bc0ca
commit: 5e323b67e7244bd7e1c8235f649a47fe16890a93 [28/73] Merge remote-tracking branch 'drm/drm-next' into renesas-drivers
config: um-randconfig-2200-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201235608.3pQCcTqC-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201235608.3pQCcTqC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201235608.3pQCcTqC-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/gpu/drm/xe/xe_hwmon.c: In function 'xe_hwmon_register':
>> drivers/gpu/drm/xe/xe_hwmon.c:1887:18: warning: unused variable 'err' [-Wunused-variable]
    1887 |         int ret, err;
         |                  ^~~
   drivers/gpu/drm/xe/xe_hwmon.c: At top level:
   drivers/gpu/drm/xe/xe_hwmon.c:1955:6: error: redefinition of 'xe_hwmon_unregister'
    1955 | void xe_hwmon_unregister(struct xe_device *xe)
         |      ^~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/xe/xe_hwmon.c:1939:6: note: previous definition of 'xe_hwmon_unregister' with type 'void(struct xe_device *)'
    1939 | void xe_hwmon_unregister(struct xe_device *xe)
         |      ^~~~~~~~~~~~~~~~~~~


vim +/err +1887 drivers/gpu/drm/xe/xe_hwmon.c

fb1b70607f73af5 Badal Nilawar       2023-09-25  1882  
62fbc75b28a7a2e Lucas De Marchi     2025-02-13  1883  int xe_hwmon_register(struct xe_device *xe)
fb1b70607f73af5 Badal Nilawar       2023-09-25  1884  {
fb1b70607f73af5 Badal Nilawar       2023-09-25  1885  	struct device *dev = xe->drm.dev;
fb1b70607f73af5 Badal Nilawar       2023-09-25  1886  	struct xe_hwmon *hwmon;
808951ee16738f7 Dnyaneshwar Bhadane 2026-10-12 @1887  	int ret, err;
fb1b70607f73af5 Badal Nilawar       2023-09-25  1888  
fb1b70607f73af5 Badal Nilawar       2023-09-25  1889  	/* hwmon is available only for dGfx */
fb1b70607f73af5 Badal Nilawar       2023-09-25  1890  	if (!IS_DGFX(xe))
62fbc75b28a7a2e Lucas De Marchi     2025-02-13  1891  		return 0;
fb1b70607f73af5 Badal Nilawar       2023-09-25  1892  
602f9ebf321a944 Michal Wajdeczko    2024-02-13  1893  	/* hwmon is not available on VFs */
602f9ebf321a944 Michal Wajdeczko    2024-02-13  1894  	if (IS_SRIOV_VF(xe))
62fbc75b28a7a2e Lucas De Marchi     2025-02-13  1895  		return 0;
602f9ebf321a944 Michal Wajdeczko    2024-02-13  1896  
4dd10fbbeb9c337 Kees Cook           2026-10-28  1897  	hwmon = devm_kzalloc_obj(dev, *hwmon);
fb1b70607f73af5 Badal Nilawar       2023-09-25  1898  	if (!hwmon)
62fbc75b28a7a2e Lucas De Marchi     2025-02-13  1899  		return -ENOMEM;
fb1b70607f73af5 Badal Nilawar       2023-09-25  1900  
7b77941724628e6 Christophe JAILLET  2025-09-07  1901  	ret = devm_mutex_init(dev, &hwmon->hwmon_lock);
62fbc75b28a7a2e Lucas De Marchi     2025-02-13  1902  	if (ret)
62fbc75b28a7a2e Lucas De Marchi     2025-02-13  1903  		return ret;
fb1b70607f73af5 Badal Nilawar       2023-09-25  1904  
20f61c1ead989e5 Matt Roper          2024-08-29  1905  	/* There's only one instance of hwmon per device */
20f61c1ead989e5 Matt Roper          2024-08-29  1906  	hwmon->xe = xe;
62fbc75b28a7a2e Lucas De Marchi     2025-02-13  1907  	xe->hwmon = hwmon;
fb1b70607f73af5 Badal Nilawar       2023-09-25  1908  
993338420540a35 Karthik Poosa       2026-10-15  1909  	ret = xe_hwmon_get_preregistration_info(hwmon);
993338420540a35 Karthik Poosa       2026-10-15  1910  	if (ret)
993338420540a35 Karthik Poosa       2026-10-15  1911  		goto err_null_hwmon;
fb1b70607f73af5 Badal Nilawar       2023-09-25  1912  
fb1b70607f73af5 Badal Nilawar       2023-09-25  1913  	drm_dbg(&xe->drm, "Register xe hwmon interface\n");
fb1b70607f73af5 Badal Nilawar       2023-09-25  1914  
fb1b70607f73af5 Badal Nilawar       2023-09-25  1915  	/*  hwmon_dev points to device hwmon<i> */
72296e02b46a34e Rodrigo Vivi        2026-11-20  1916  	hwmon->hwmon_dev = hwmon_device_register_with_info(dev, "xe", hwmon,
fb1b70607f73af5 Badal Nilawar       2023-09-25  1917  							   &hwmon_chip_info,
4446fcf220ceab4 Badal Nilawar       2023-10-30  1918  							   hwmon_groups);
fb1b70607f73af5 Badal Nilawar       2023-09-25  1919  	if (IS_ERR(hwmon->hwmon_dev)) {
993338420540a35 Karthik Poosa       2026-10-15  1920  		ret = PTR_ERR(hwmon->hwmon_dev);
993338420540a35 Karthik Poosa       2026-10-15  1921  		xe_log_err(xe, HWMON, ret, "Failed to register xe hwmon\n");
993338420540a35 Karthik Poosa       2026-10-15  1922  		goto err_null_hwmon;
fb1b70607f73af5 Badal Nilawar       2023-09-25  1923  	}
62fbc75b28a7a2e Lucas De Marchi     2025-02-13  1924  
62fbc75b28a7a2e Lucas De Marchi     2025-02-13  1925  	return 0;
993338420540a35 Karthik Poosa       2026-10-15  1926  
993338420540a35 Karthik Poosa       2026-10-15  1927  err_null_hwmon:
993338420540a35 Karthik Poosa       2026-10-15  1928  	xe->hwmon = NULL;
993338420540a35 Karthik Poosa       2026-10-15  1929  	return ret;
fb1b70607f73af5 Badal Nilawar       2023-09-25  1930  }
6bae3d8f569445d Rodrigo Vivi        2026-11-20  1931  

:::::: The code at line 1887 was first introduced by commit
:::::: 808951ee16738f7629804e58dd34f1be6a036882 drm/xe/hwmon: Report errors using structured xe_log API

:::::: TO: Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>
:::::: CC: Matthew Brost <matthew.brost@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
