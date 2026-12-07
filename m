Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634701;
	b=Vv7ePrEXPWLxL0iHisDiRH6MMgL2jx3fA/FFjQVOxxz9L9wQMhyIBFrx/lNnk9WieZHM
	 68RZ4/ZUjoO+50duqhNFIfED6htDn4S2t1L7VcBOwn7LLsmDxfIPAtRuS/9rSFppjmPII
	 dc2PBrqTLvSzJyrzZh+KSMKSNmxun0dTypksbi8qTmifxUlS32iM9Ah6+/nQPdZ8NTyCB
	 1WT75YmL+uvScuBEnTRvsRBTVVwaB9puc0Qw02dBOhHv1wq4T++QbkGaySq9xOgN5pBT5
	 8J5/sgVqmwVMDRsdvzl+hVc2616S50gE40Q/Z98YmSQ2h+2dgCOTv6OSlsM/RplfhKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634701;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GBV3W/KPyGZ4fZ7U7vWZMKOO5yNwNnz1olMlLfUDu9Q=;
	b=GCjMtSmgEUaaS/1vV9meOdxdi1ninXUupKUX2lH71+B8M5FXWhq/UbYDqHgq+z0kNRPu
	 4Cpjo8uBP7ky1/fpo1LTNfuJCWq+NjeimdrwXS7LON4/kJxnWhQlxrFNNK+cy1x368M/J
	 kb3ncwj+0ODJZz03a2bmGpN7vsTfbGw45SMPTQhpeupljsZI2quxMyGgA009qbp6LB16L
	 MUpVf9g0rpwc1iY0OTt87T320QbfpBxbqbaudpZld3aPIKFv0KvOpeIDLHMUvRwS7tAeg
	 RYfk50JqCR4HBVsV/J2nZlAid7Xpuz1EgxcPlw3t/IVZXY8tFR8a0QXTV4kL7TVVB2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=XedO5o4x;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51563606A321
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 09:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51563606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=XedO5o4x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=GBV3W/KPyGZ4fZ7U7vWZMKOO5yNwNnz1olMlLfUDu9Q=; b=XedO5o
	4xZqWyE1r7JBdMf6Hi36uYoM6GRSGGUv5CbddAQ2RFd/nW/wJHjSWPbAcCEH6Ufa
	exYEl4y2oFuWbIhSmXZ1yA/r9gOHEWeXAToMd6+bxKvY0BWPacs3TNXAcvtbK0HB
	uj4KEy36b+hHvd5TOyLAtUj4S6SCVLqoQ4gIHDXwjJGhRnb6hPo4ODUngZhOo2ek
	pZSPn3cW31h5AZfiDmrhlfO7WMsopS01Xx11+HJzSK6MvD2nThVWEPL+tD/VgWsA
	mnQguDAHikFwbMlapAsdAQPIfWsLPk0utUDCxnjrr00LD6YN886P/BcBQR3nA9ef
	HFm5r95uZs/3lBog==
Received: (qmail 1820614 invoked from network); 7 Dec 2026 10:11:38 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 7 Dec 2026 10:11:38 +0100
X-UD-Smtp-Session: l3s3148p1@nJb4nAdilt8ujns0
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 2/2] watchdog: renesas_wdt: Add R-Car Gen5 support
Date: Mon,  7 Dec 2026 10:11:29 +0100
Message-ID: <20261207091127.6862-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
References: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the compatible string for the R-Car Gen5 family. No further driver
changes are needed.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
Changes since v1:
* added tags (Thanks, Geert!)
* added commit msg

 drivers/watchdog/renesas_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/renesas_wdt.c b/drivers/watchdog/renesas_wdt.c
index d9760f2a3b23..d88ffdeda0c7 100644
--- a/drivers/watchdog/renesas_wdt.c
+++ b/drivers/watchdog/renesas_wdt.c
@@ -327,6 +327,7 @@ static const struct of_device_id rwdt_ids[] = {
 	{ .compatible = "renesas,rcar-gen2-wdt", },
 	{ .compatible = "renesas,rcar-gen3-wdt", },
 	{ .compatible = "renesas,rcar-gen4-wdt", },
+	{ .compatible = "renesas,rcar-gen5-wdt", },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, rwdt_ids);
-- 
2.53.0

