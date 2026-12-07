Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658159;
	b=zJeasd3427i+INC6t6UWJ8OM8D1d3IHLrbyK4gw2eY5UbI1Rv3KlK4GqzCBZ/1aUg6V5
	 Mh/zxnpip0jjrcqRHmAS2nCoogO44fTrYc5sgu1jwJPfSAOtCaULuwSfF6hp0Fujyqyi9
	 R12K6V8cTUWBp1pkX0DkebGQbGM2YYRZiHkxTnDBsT2jNQ/x3nSHpUuGj1EkbyD/r7weq
	 RX8r+Kb8ihVFlqG1vfPcHGvLt9mg98I5zBJeIaLUxGletxOw4NQVFfUkIUNc+nkuD6f2y
	 iAt5xb6uQmzWn3+Fys1Wb+dNOoUAdrMebYHQxr3WwX6FzBX9HC9Ll6tps9FhukjVlzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=pQHAPgvqi94dbOyG6GAA6C/XjKORnXbJrtb4SK2+XfM=;
	b=p2G9KaSpXxb8V82p8+6S3oXWM/HCY8UTgO2YgwVmp7HIyghEUU+5Qkp4kiKBQcrAaX4R
	 G2qLMFvD19l6lC4tXa2JvpE1Gv9QYYSrf736gnh5d7KfYp1zgrZQLMGGF4sElrm7RoiNH
	 3QQnBaGDkHDjE9xjuAvXPd5xIRjkf78LM9QU7Tb2nahDolM3+pgQbveLlPm1Vv98fiTda
	 +wHHfO4ItjPQk8yanZ6/uN3//c2xQR1xHoMThlU8dPvfr9v1chZQ/0niuxwAQNnhKxxEY
	 AsB6kS/ZQSLwNBa3M9oE9P+zfBLQL/PJO4Wp6L0HpHKLv2UqPSMjyTAUr04GnmqYF/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJqbX7E;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F19606A321
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 15:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F19606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJqbX7E
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cddc597d062so1978440a12.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 07:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658158; x=1797262958; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQHAPgvqi94dbOyG6GAA6C/XjKORnXbJrtb4SK2+XfM=;
        b=FYJqbX7EFKrprdDwy9kqPmNKuH6M60n1wP0kW8mHcFwuM4lTtLSrEUDeNERNKVtx89
         Joo63O8s16E/WMjV21b/QMFatYQm42+agD2mH6gsysVpEeJk6BBCKB2SgVbKmqCfBSlg
         WsM1/CyMKdg788IwUq/PUfarC/RrPcw/z/9NYq1P4NDFIKdthbs4r2VnnEWpwE8M8kUH
         dUrtbSYW29jiBJQab9RTgYrhMGos6olfbFiBSSyjtHLMhZoTTPHFW02dK3DTEl9VkNj8
         hnQoBGC7UH9v9xdzhATR3T3WUR9DeUwaGFzJ25+zn/8qdnJJi8wko2fzsp30QFAUmv6p
         N+Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658158; x=1797262958;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQHAPgvqi94dbOyG6GAA6C/XjKORnXbJrtb4SK2+XfM=;
        b=NSWWL8DfDLRGFTW9E469lNaUJKFrCy4tn8N6yHkHjBMyW/EDkhUMeHVInbXZvXRMOK
         W4rXlvsEfoTmDPscH0LoeYvY+RBDux6VflrHY+cRQAZAIBR0gH16fJk3BhqBlibULDz0
         2hcUBhI1HpqgbhxKIdpPeeuan3BAf2Dvvluuo7dwauc6jxn7rQ+Q6pbg7ijAeLKoMFGl
         mJh5t2Ke+XDHBde9iYMOFKEQulYzy3Hs09YZli8TGyifXueUMg3RDy8Bc32/aB2hjUuF
         IJ9vY/5OZS2I1gtTRj37lIxy0gU0KGLpSYoJY3ZI6YrOYhmKrqSf8cflYRAcnitpYd/f
         haIw==
X-Gm-Message-State: AB4q+uFfdBMiHr3eE8KFaSs3pF52HG1A81T0JVaPKI25ajhyWotRi1TP
	Vs/ZBg9aW4m1u5rT8OrzU5K8g6/2aWWOGdxJK5qj73dRQ2Khav3oGssiHL9Opd+y
X-Gm-Gg: AZFdTZehmNozCJZkNoQADRq5d1mYKDPnXZQ9l7pKiOjpF/wqy26JhqKjPQdDYqTjuks
	5JLjDUQJXOSF9E41qt/wf+x8ACrKAme7Jb6zDBjUI3Fnh+FysNds6o2cImY1yF1DoBbkoZf7TSq
	f18q3YEvW+m/zgrazScWM8ZM7lQ/7Pbm9DcMllHPJsNk+pr4ElG1xUXQY17PVb8pZqi0+JPPHOF
	jkt6GWBUb68fLraDPDdoUhiZzQYS1Ghm07gGGi/qg3kQNUF6H6aPnMEZf4kcLSmHHutgVfwkdNR
	uSAMxb/RPC6Kn7OfP0dKaTD1kYq+mLju3q39B8Ff+ZX6M/9jruY5rsu1UEkxosGdb7u5h/1ntuW
	aeJkvZB38Zi3jCThHk9GNNOd2LMNrCPfdv6BQcuSG7vJatYanu6xeTf8KUwabkOMlNo9rr5Q5l6
	hybTKIT+l3Fp2bvJxlSIM0aSNzePSVgdBqI5mPqZjoutg3QBOS/S6mqZaJG5ydC5uWbo1Dq3hUY
	oAdr5wHhwR4gdJsgfhmew9fT21mgj1l6G217i0ZHPk8zi295Y8dKkhsni+XGa06///7ov2vpOxa
	gQBwpL3cjeLUCKLNIHZrVOZLZh9zsa58KaSm0U3O
X-Received: by 2002:a17:90b:1d45:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b5e0652b31mr9811474a91.26.1796658157591;
        Mon, 07 Dec 2026 07:42:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm23058918a91.17.2026.12.07.07.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:42:37 -0800 (PST)
Subject: [PATCH] pinctrl: renesas: checker: Fix OF node reference leak
From: Alex Guo <alexguo1023@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:42:32 +0000
Message-ID: <179665815240.1185095.1617059190294491019@gmail.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list

sh_pfc_check_driver() uses of_find_matching_node() only to test
whether the system has a Renesas PFC node. of_find_matching_node()
returns the node with its reference count incremented, but the result
is discarded without of_node_put().

The checker is built when DEBUG is defined, e.g. with
CONFIG_DEBUG_PINCTRL=y, and runs once at postcore init, so on every
Renesas DT platform with that option one reference on the PFC node
is leaked at boot.

Drop the reference after the test, as done in commit f2642d97f210
("ARM: versatile: fix OF node leak in CPUs prepare").

Fixes: 6dd169fc201d ("pinctrl: renesas: checker: Restrict checks to Renesas platforms")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
Similar fixes:
  f2642d97f210 ARM: versatile: fix OF node leak in CPUs prepare
    - of_find_matching_node() reference not dropped; fixed with a plain
      of_node_put().
  27b98d331f1d ARM: vexpress: fix device_node refcount leak in vexpress_smp_dt_prepare_cpus()
    - same API, node only used briefly at init and never put.
  7c6daeaf0a72 pinctrl: nomadik: fix possible object reference leak
    - same subsystem, reference from an OF lookup not released.
  core.c does not use the cleanup helpers, so an explicit of_node_put()
  is used rather than __free(device_node).

 drivers/pinctrl/renesas/core.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/renesas/core.c b/drivers/pinctrl/renesas/core.c
index bc735422971e..44f8b435d4c8 100644
--- a/drivers/pinctrl/renesas/core.c
+++ b/drivers/pinctrl/renesas/core.c
@@ -1261,11 +1261,15 @@ static void __init sh_pfc_check_info(const struct sh_pfc_soc_info *info)
 
 static void __init sh_pfc_check_driver(const struct platform_driver *pdrv)
 {
+	struct device_node *np;
 	unsigned int i;
 
-	if (!IS_ENABLED(CONFIG_SUPERH) &&
-	    !of_find_matching_node(NULL, pdrv->driver.of_match_table))
-		return;
+	if (!IS_ENABLED(CONFIG_SUPERH)) {
+		np = of_find_matching_node(NULL, pdrv->driver.of_match_table);
+		if (!np)
+			return;
+		of_node_put(np);
+	}
 
 	sh_pfc_regs = kzalloc_objs(*sh_pfc_regs, SH_PFC_MAX_REGS);
 	if (!sh_pfc_regs)
-- 
2.43.0

