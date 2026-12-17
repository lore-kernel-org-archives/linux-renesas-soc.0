Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532781;
	b=5LN+UoQ1q4mSwyYFCwCVc0olVcq8n3usAdPovYmAaRBhODOiSDVAU5c1UnYS/2KJGnKB
	 YY5crZmR6Af1zBj7dsu2UMp9ZYgwKEMT+nFeRQrxj3rZHYr7cu0xnLHU24ZHHpe1JXpF6
	 ehtF90WwgY/sDJRXG6jFmT835JT4w5uTWJr8soiI8XBjc/gMfcvXztPDkp1KZ5vOZ0fiB
	 6T+3YHeSDTPgE2Wr2zwSFIxshWAC+d8FgDoc1VmPuZCvhz6wzcAvpWoP+aekgaTNzWaFw
	 j/wslAss8Xzu4Yz/WocxwIqjI0vfr6f2DiGeS4Z/7uLdRjO+mck0SwfVgXRFju1YT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=FKp7dFVkSnzrbtEGSUs7gek/2hTwATMFcRi2o8nFzYo=;
	b=gadr/Tgo6d75dWmReURFFQ0NFwzyIGHWH1tq4avOgDIjywpe7q26WMfHYqYAnDwIwVBx
	 stc2+4TAxtjGrXW5I3YeMm/M/4W6jTrX9xvTNO9/8657cSXd/GFcTNZRSlsj7HgwT8zpM
	 Ns2b4eIGykEA8RFsUL12WWVoxz3gm1v7fRe+FIZ8IvR/5jCtdt76ardsDzh+RsPWUVSON
	 jcJ2xM8GTU6YcFX/V2OZUiMwCscJEjtrYkUIGfKT7Megex/WwiQbB0P2Qm/TaPziYtRt6
	 vWiHRffWwyE+KwNQ0QfK32iUItJ6FQm5xr7F0OtTsQXRxGR3TiYKnaGbcRab5o0AAYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebdFn5X8;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D87606A336
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 18:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D87606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebdFn5X8
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so630441f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 10:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532779; x=1798137579; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKp7dFVkSnzrbtEGSUs7gek/2hTwATMFcRi2o8nFzYo=;
        b=ebdFn5X8CFF4rDUD6DF0VFFPQUv+A9HDDe19Gah4QQiHDDXGiiWjsNslCqugcaIG8T
         ldfx9a1QHCL7s9CmjbX4Tsv/WZTH33yhlglDD4tLTmsZTPNiWgiy2sqhAcAXPuyI21zk
         TooxwQ1vErxjEc8iJ56U/AHNtd0xbNYYeJElKWoEXE9i0oUFzbTgNCmTcMbtK21hk6zy
         XxBacvBmbFNQyFPt3nJoStAzKQ+7JkjshWRS4q/xRIL0et3RO1ZfQ5a09+rKk3Hj3bWz
         AXdxOytqp4TUkECe8tW8yiH55KX0oyDm3EDZltEBoUeCbR5WZ1wUhQz346rMDhTYazms
         X5uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532779; x=1798137579;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FKp7dFVkSnzrbtEGSUs7gek/2hTwATMFcRi2o8nFzYo=;
        b=sDpduGd7IUVns8V0LxQFrTtdcuiUMQ8LxbaMfjaRqlhobbc+TUNTdjyw12QZtIE8jt
         +bZvAyNyZ4kTt5sIVn/0+amT5qSNk/yGw8Iz17iZe7iBM/UyaM5gQzDm1esvJcEKPWCs
         CwM4ObsKrafcUKYQ2gWcnH6Rkko2GoBiA3AGxU86PU86shK2oY+65grEHz2SHTLUM43l
         a2uDdEM1LSiOsbegTz3kqddOUko0kDYN5S5V7kIJm7PV9tKmDPncjzveALY9OQYg4z7P
         k7uGRKYPVtb3650xiT4GGBKyyjvGOvXZlAxgN2oqh6sYVAFwgLYvU2NmS+dk90nbhwBl
         /1uw==
X-Forwarded-Encrypted: i=1; AL+hErENqTQn0IuGF4B6mKsgBMiFlXigXwcmVHqIG+56pLqyH5/9n736OVE/JEpF73cbdupDKT/jnPF1x/zSZxdUZYuWfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4W8wclO7lkbRg/PU1Zxx8a4jpbYijK0glhT7wdT8a8Bxw1P9p
	dl3vtgXpq4+xROSGFhOns+X02ZsK0c5GloYF99Z9gUYe/CVFJoKSDv6+
X-Gm-Gg: AZFdTZdc6+c5NmHTL2CU6UCc8duT01yFXMXVYKFeRVF/AW52q1HHE1QCljPPjAzhPVh
	7KSv8dXVgGBxONiqULa3S+pA3h8Au0rbQxtXNSyDRKmKD3nUemHyXIFSWeMJu36S70yob9pWZ3s
	rZmbU90HmjD/BknGKCk+cjrqyyXrQiLtj3B040HIszopzmxX0oWtkdpwx6F/ncHl2heEB3S00LD
	+m4UvKCJVtumMXppksmrV8ymS61Al07KuPsldhJ7d4W1BgNUptPhDOJuZL2lOx8rBlT29mJjfCN
	p62var+k3N1IhS4oLHpan0ZJLQ3eXNqtolSwG0ykx/7SEkr+L/I2hmutu97/gdrImsCh5kslamM
	aSac4mTNJ8J1diUKRCRVcV75sHHrBBmRWR13BNlAyKBqTootk3BGF9Z+4SLjIMscKdPTZaAyXNs
	aEpczMrNkBonMrRH5GuiKhXTU8YFF2nCmcySL+dik9x+NydhFRVKvtQXUp96oqu2dpoxTDaeZxq
	ZtX3u9xAVVaL12vtfN1Ygc0YU4giFhoUYFMHAZUQlR8YlYteWgNfby3scW6lmAWMGkO0CyFqCeg
	JivsG3zen37n112k7FOecsuGOEisGig5aXaaxDggJC+nJ5XJ9uzOiU9z12YtIOJm8o3Q7ZLNIsl
	KxQ9D7G8OLIqH
X-Received: by 2002:a05:6000:430b:b0:48e:7470:9e98 with SMTP id ffacd0b85a97d-4ec1d5ae802mr4459766f8f.39.1797532779179;
        Thu, 17 Dec 2026 10:39:39 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:a2af:d8db:2126:510e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm3315757f8f.12.2026.12.17.10.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:39:38 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 17 Dec 2026 18:39:36 +0000
Subject: [PATCH v7 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L
 SCC_HS400MODE1 TMPOUT values
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sdhi_hs400-v7-1-16833f932065@bp.renesas.com>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
In-Reply-To: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532777; l=2023;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=cBBG08P/N2lvqV2fIHSv8Shje2S0LnSjYc2nDnkZW94=;
 b=XCZpLXmkyvB+lfKvcJ8vW4nLl1ASCqwsX8rBQAShMkSGeGgNSwaRFRbEzd3tGjaOaWTV4/fJs
 3BGxS93wBURB6RHJoIgvg5TgSQeybYjZxjeZ7UogH7SN7z9tPrqnnDb
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Replace the magic values 0x0 and 0x1 written to
SH_MOBILE_SDHI_SCC_TMPPORT2 in renesas_sdhi_set_hw_adjustment_delay()
with named macros RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V and
RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V, making it clear that the value
selects the TMPOUT setting according to the signal voltage.

No functional change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v6->v7:
- No change.
v5->v6:
- Updated the commit header to mention SCC_HS400MODE1.
v5:
 New patch
---
 drivers/mmc/host/renesas_sdhi_core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 5e649ef20990..17ac01ff5e82 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -336,6 +336,9 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
+
 #define RZG3L_SDHI_SCC_HWADJ2_1_8V	0xff
 #define RZG3L_SDHI_SCC_HWADJ2_3_3V	0x3fff
 
@@ -375,12 +378,14 @@ static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 		return;
 
 	if (host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_330 || force_clear) {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x0);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
 	} else {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x1);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_1_8V);

-- 
2.43.0

