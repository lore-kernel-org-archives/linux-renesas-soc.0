Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387209;
	b=JM66DZAmbAlzNu7R77RZWa+q5R2gRPN5LJ+21imVmHh2znLhAnoRsgT146ycN/6nVE7d
	 5Cp/U4BWd4t8lOsHZS9BlyNhPQMh9LU8p4WhX0FATFucV8CHffDnIGk9XoeJcENhbUCb0
	 6NzdmXwzIIErcfGTJoa1pt3KIXd5lZxhxiJhRCTCcnfXp4Y+pav+VMXo9Hfd+N2XSInpk
	 GZKSHO1PsYMij7mhaYr6YH91izPzH34zXiSxMFB94+ERS8iOinq5dqroVkzF5X64wt71I
	 oDc5T+Ea8E+JxaK813Twnty/pEG36yP7SXZsdB0NEUXjiLyEVBkYu0GiKpGffyggkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387209;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=J40bi7XVI/L3IuyYY/1AfQjoxootksIVXrqKmQGuT/U=;
	b=2MNfPqhY0I8PemsP5pcn0VjXIlGGBTbG1tuAS4QjPP15/z5SThEUK+HdqPEymPB7qrnF
	 mBmpRfO6fNTGxDz9L2PllcdYr3QtakI4FmfLNK/NapMuFX2ZZw88gpFNvXHeGuzko9xcQ
	 qbfWVzcwjBXOelFaOgSLL37itKGRF4wilvjfR7Xlif4EazEi4oA30xWZQPV4yHqWymTar
	 ZFZLrVnckX944A6tOOwc3BGAH4aSaWsuVXnhydQxkiqu2Fy0K6SojSb8zDOG18SkWdGYv
	 evun7pu65QoG6g29qeNVjAOiJxa8gyzCjLa26V6EULyGYATmzFBNloK2CGd9dtcQz6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k3K1laLB;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB4D606A31D
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 02:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k3K1laLB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797387209; x=1828923209;
  h=date:from:to:cc:subject:message-id;
  bh=J40bi7XVI/L3IuyYY/1AfQjoxootksIVXrqKmQGuT/U=;
  b=k3K1laLBTCFkqBvi3V7cXF4VOJrePbD3BwNqmANtmUtcWQ8zZOaGL6l5
   0iF5mVdzY2ER8iWbSw1jpqvQ8h1o7MTzBbn2Enix7FjFBa6uDasID+WhC
   COsxk8Z2M5JSi+nWjrJSFrFX1AkItY5FQu8HsMzzji3YpbH0okflFkpwH
   ZhcykACxQ6zARgwfmqBJPqH5Jk9/M0/ZN1Rc40Y0TVHmSwd70uqAh4FNd
   VysUcbe+dx2YY7zaDhlgtB8hNuqheBKVeR2Ztr9DI6kbL+9lcQCspzxCN
   H+LKKETwsb4ljs6xbPApyL68S9/82gtaah8EMXGE6s+YeklFc8pdPORFj
   g==;
X-CSE-ConnectionGUID: 9N//Fgt6TIui8fE/RctutQ==
X-CSE-MsgGUID: j046ualZQOun2Leq56acQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6414464"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6414464"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:13:29 -0800
X-CSE-ConnectionGUID: jWa1qNwDSJGjWQbod0XsGg==
X-CSE-MsgGUID: taU8QzC1Qi6d/dh55aE4Uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17029858"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 15 Dec 2026 18:13:28 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdeWC-000000003Uj-2gDN;
	Wed, 16 Dec 2026 02:13:24 +0000
Date: Wed, 16 Dec 2026 03:12:35 +0100
From: kernel test robot <lkp@intel.com>
To: Wolfram Sang <wsa-dev@sang-engineering.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-renesas-soc@vger.kernel.org,
 Geert Uytterhoeven <geert+renesas@glider.be>
Subject: 
 [geert-renesas-drivers:topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-wip
 167/177] drivers/watchdog/renesas_wwdt.c:106 wwdt_probe() warn: inconsistent
 indenting
Message-ID: <20261216030549.aXpT31gO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-wip
head:   6fbec4a57e53d8e0496078f78c2d3b260ae0b81c
commit: 8a16c96c1bcd8f4e0decdfaefd7322b43876614d [167/177] arm64: dts: renesas: ironhide: Enable WWDTs
config: microblaze-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216030549.aXpT31gO-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216030549.aXpT31gO-lkp@intel.com/

smatch warnings:
drivers/watchdog/renesas_wwdt.c:106 wwdt_probe() warn: inconsistent indenting

vim +106 drivers/watchdog/renesas_wwdt.c

    72	
    73	static int wwdt_probe(struct platform_device *pdev)
    74	{
    75		struct device *dev = &pdev->dev;
    76		struct wwdt_priv *priv;
    77		struct watchdog_device *wdev;
    78		struct clk *clk;
    79		unsigned long rate;
    80		unsigned int interval, window_size;
    81		int num_irqs, ret;
    82		u8 val;
    83	
    84		priv = devm_kzalloc_obj(dev, *priv);
    85		if (!priv)
    86			return -ENOMEM;
    87	
    88		priv->base = devm_platform_ioremap_resource(pdev, 0);
    89		if (IS_ERR(priv->base))
    90			return PTR_ERR(priv->base);
    91	
    92		clk = devm_clk_get(dev, "cnt");
    93		if (IS_ERR(clk))
    94			return PTR_ERR(clk);
    95	
    96		rate = clk_get_rate(clk);
    97		if (!rate)
    98			return -EINVAL;
    99	
   100		wdev = &priv->wdev;
   101	
   102		val = readb(priv->base + WDTA0WDTE);
   103		if (val & WDTA0RUN)
   104			set_bit(WDOG_HW_RUNNING, &wdev->status);
   105	
 > 106	writeb(0x7b, priv->base + WDTA0MD);
   107		val = readb(priv->base + WDTA0MD);
   108		interval = 1 << (9 + WDTA0OVF(val));
   109		/* size of the closed(!) window per mille */
   110		window_size = 250 * (3 - WDTA0WS(val));
   111	
   112		wdev->info = &wwdt_ident;
   113		wdev->ops = &wwdt_ops;
   114		wdev->parent = dev;
   115		wdev->min_hw_heartbeat_ms = window_size * interval / rate;
   116		wdev->max_hw_heartbeat_ms = 1000 * interval / rate;
   117		wdev->timeout = DIV_ROUND_UP(wdev->max_hw_heartbeat_ms, 1000);
   118		watchdog_set_nowayout(wdev, true);
   119	
   120		if (val & WDTA0WIE) {
   121			ret = platform_get_irq_byname(pdev, "pretimeout");
   122			if (ret < 0)
   123				return ret;
   124	
   125			ret = devm_request_threaded_irq(dev, ret, NULL, wwdt_pretimeout_irq,
   126							IRQF_ONESHOT, NULL, wdev);
   127			if (ret < 0)
   128				return ret;
   129		}
   130	
   131		num_irqs = of_irq_count(dev->of_node);
   132	
   133		if (num_irqs > 1 && !(val & WDTA0ERM)) {
   134			ret = platform_get_irq_byname(pdev, "error");
   135			if (ret < 0)
   136				return ret;
   137	
   138			ret = devm_request_threaded_irq(dev, ret, NULL, wwdt_error_irq,
   139							IRQF_ONESHOT, NULL, dev);
   140			if (ret < 0)
   141				return ret;
   142		}
   143	
   144		devm_watchdog_register_device(dev, wdev);
   145	
   146		return 0;
   147	}
   148	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
