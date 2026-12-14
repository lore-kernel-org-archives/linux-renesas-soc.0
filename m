Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272472;
	b=SgioxoYsSgrnz7ulomUvVOla3u5U3bmcbTV6W9fyKKMlpMU9h5hd29wSJxpXBuiICYo0
	 R4Th1vAfYOf1xzu0zvdX0qBRVFDUebgXp2F4oq0zlh5Hyef3ZXv2CeV53aLzVtIP778j6
	 JJZkBPOm23oSw9Mzaos/rkjtf/ICtD8LHRHNS4a3Fl1OJNkm3InLfEAYtRRvWFOjNhnBd
	 3FLvW4pGMccKyCyAyQwInYECjQWRla2ICXt2gvfkxht+WJzhtjNlZnJ+6WDTyv11ivfUO
	 vW9+eGHxwUB2B8zL1pCPDiOwXrAumyR0n/8Hznfy5ALm+c1db4qsEFcZPetJBO0ciWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZgKwZ2asAPzkxHRiInrtd0a7JN1bjeBEi2NeVskWmSE=;
	b=GW7Iv1Ktz48K591a70jkUd7xNv9B5c8haq2sU+Sopij2humm7cNHg9Hf9W1tUWlLYd9r
	 srMd6GYRo4iA/I9b025bBdizZ0dzJvdCou9MBMEw4tj+NzjOgYKECjMjHswQ0Ho8bg46+
	 EHUXrwWLgXmR+514bXnDVGSqeb2aaDhncAegPrdHov0DJODb5IT6JjIuOwy9p2eOYoe21
	 LdckThxsOsZp6kfh5IHM2ZkXElBCBliUiP6sCclPbOLYZlTrGq/IiTsjOOIl0tKLkcukm
	 Rc9WNeNM5z84nZ5BTPkBHs3JNK2gGe30ZXb9szgDwoV9dLQc9M/5CN37Ya2wTCkt3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rBf/48Rr";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A80606A329
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 18:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A80606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBf/48Rr
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so37721315e9.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 10:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272470; x=1797877270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZgKwZ2asAPzkxHRiInrtd0a7JN1bjeBEi2NeVskWmSE=;
        b=rBf/48RrLdhiizlkfYpJKwTDVdHjdEmVtcDFonVxJ+VGYSetu/YcSDSmd5aQ24kexx
         tCNS90yF6ywclJlOnjYBt/JQ+Xf6c3yu5DS9IyhptQ8opwmq05Bt9s4cWt7I/MyGGTfj
         W5ZqctUaXbaHVPZTAwtIqFaTgWiJCO1dQFhRi3eZrIWN1vcOVfTT+PcPWZOyX09IFI24
         qOiyzbHR1utRP4Cz3vWcPgm/8ap2qyR0foMc868ejSizcCy6EGA6VjHR3Uwv2zt5lP/d
         QcRq8+w6nB6mW8Wt+rAvu/sYRg+lWfTjAa2lGs8xQVtd5iv/gZevZkH1YQYSGQUeJJd1
         mAbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272470; x=1797877270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgKwZ2asAPzkxHRiInrtd0a7JN1bjeBEi2NeVskWmSE=;
        b=OH65laD8Ncw8GV4xu9DBAEtktQ5C0iYp+HPH5Dp0HyvJ73fAqWGwT/7bQ5ag0y9Ls6
         eOIALvA1PVpC7j77qIXsR8CmrOsjRKaBq/ddGLWhdW1gAQzZyDn4JE12p8bgVaOqpdLw
         P+hJ4VYaspqqJ6fHaRAZn28YR6ztuyqLDo6wAeVshwiDt0ipZXqs937ZeQHRrjEnSbx7
         xBNnxxJ60sQljEXQlkSvNQpE5jqsVDTYHtTIh1rlENtKBSPI5zeL+FV3nyeU+2GmUGNY
         lS9y8YLg4/2DhYqNli8yZH2ePJTvlO3DI8Hvn5SpYF+2qD+5Az9vjivWJz5XPG+Xq7f5
         VyXg==
X-Forwarded-Encrypted: i=1; AL+hErHS/oZb+/wt22l0jczPSFv7XVc0o7o9ze9Wdv8ZKeRTZhPH7k/sHct/GntDy6KZEFyEyG8y5xseyfYMX615Ber/8g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/zSdaAnp6MQCK5ynpU0zsHz5Stm5RQfQl7ASfeoP54hWdrWwMd
	tajBsBABMr+ja3J+CFTM1d5lGu7BgBREa12ulFZC7FyGRl8onHWxzFKn
X-Gm-Gg: AZFdTZehyupJdidMqNef151ModU7/1zZRYi/tZrSzneWKXObFRnpGNPeZnYtE7qF1KG
	ok2tocdVc8e+r8yim7/HKCv4JzjcEVC0rZe7ZQXS/e4yBQh5dTpFDPjKMvzGhFcHHQ9yO1ko5Kd
	Qfqu2LFOYAhYug2N9wJU4NvjdfEyqJWgSbuD7lIiaeXk/A6FIyD00Q0IQBTqDOep/dHp/CALSqY
	cnY9MOVvM/4+8uVGi2CviypkMSc/IINkXEXqJRlFimUlhU2CoNGOO26fc3p4fmGav7APcSWdlX/
	xm5nXJpKC8CV0h4CrbCzAHpZDsRFGNuse+8trnuyghI28u6STlm0Zc9aVG1cqyo/iLtxwpiBJ75
	HJjl32MnFEvcTjD71cWSBa4xTVYjEBUPELoqhNiCHc8vpzP8xtw7kha1YGPO9S9Pw928GqgaawZ
	foynpczK/QYTo1z1occ4YJDXvDXRRr4F6hhGMOL7BgrTBFAS3nPVo+wFsLgeZv9CBe1//D33XGM
	sMrgffEfN0mSWEN3yyM/bE8usO43qRvweQ5pLeq4YFOoE2Xtc+zvWuWRE4U/vM/8mHR3dfhtENh
	V9j68cYhedVRA3n0jzVKjwig4AQNrD0bUFE21/WqHkz+IeqzrWf5zswjA9duP7QbBg==
X-Received: by 2002:a05:600c:b8d:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc36816e5emr131105135e9.4.1797272470214;
        Mon, 14 Dec 2026 10:21:10 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ee9e:26e7:a321:f165])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm334614085e9.1.2026.12.14.10.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:09 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 14 Dec 2026 18:21:08 +0000
Subject: [PATCH v6 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L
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
Message-Id: <20261214-sdhi_hs400-v6-1-03c8ec67199b@bp.renesas.com>
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
In-Reply-To: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272469; l=2000;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=k6XKtZMcL3pYOfd1FUcuLH4SH0XAA4ICj0qURM/wJ4Q=;
 b=5gMvMiyVdY07Yby0jK06T3pLNsG26mj/6Z8vsjypQ3klYrBM6vPkQCrSRyCgtQY4mNOuCZS0S
 HtbT28l24R9AoSN44fltw8rPPUiYDEABzpYfHytbvcPm5SKQhEVBMq4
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

