Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532782;
	b=l2QAdfzDwjuTSQAs+NLqWHTjvKIahUam4tXXF9lB5r0TYhgbpjZj4/w0t7GVuPvQIRjN
	 Yu1XZHY+RdwSr1hveKmbpuYJEry9saKLwXFu7BzXY4L/D7RECKywZv2G4LkAN/veAjTvH
	 e4nmVtTfDIGN5JJ6YlRWUVmweIyUTwgS+iJ7q1URYlv1ZrJywGHsj0m6wJ6TMyCE1evr/
	 O4mNMVjNpOrgZfCf860mLHPSSeJbs/C/fsn3pzQF+th2kmJeHzVN410JMRIt7xOh6kWPL
	 Y98dkgwqv6YZvoJm1aoYxe2ocmDdek4pbUv9HSV/wifas6mXgzJ6AQx65R8IPH1sfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=c75aAsyT3V47l7XeksrQF0fSspzGKIxStMC/zoeguMw=;
	b=Rh3Ql83wrbbtw2WhFaopgSa5Rzfkjw2oXCPf9HBdsveu8ysEL6w0K36y+iiAI1vDUmMu
	 F3QrdfX1+EugD0s7T5LjdXMBe8c0EKXnfBMNRfRhtmTJEAtn702GoPozFpQgfiYeU8/RE
	 QN+/YW2eGdfcQLrquzqHmyrBPxoS4wggJVERk8IWsiiRdLmeoKlzDeDbH7lyUtDCEUoJk
	 RZbiB2GI0kFanCCBYLQvJ+sdXTAuJt1x1dSonCspzT5SgjT9TmJdqcFPFNGBhXUZ/N1Wd
	 +dQUUyRv035Ck9cALx4IBl8OZRznrAJleNVG42s3Irr0811KPdwK8mcpmK+5GIVMDgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPf43JBY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D30606A33F
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 18:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D30606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPf43JBY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so746290f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 10:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532780; x=1798137580; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c75aAsyT3V47l7XeksrQF0fSspzGKIxStMC/zoeguMw=;
        b=EPf43JBYmgod1Lx+VjVR2+cxtOLXEkNsBno9H2aHACCWiNOJhI2stxcEQFN7MjdHUp
         30JudsGyYKMpKFMH9+tQjzS7dZwRGkArhzldLOLutdRvGwL14+nBTY9VEXfmRh+8qJBv
         B1fM3hhxh+yRh3koEkBzqAkkiwerB4ubOqSXGxYYXaFa0at7yf5BZMPZEln4f+CcAGsC
         NrQT0IUBfVB7NzbYHQamxwVvK38m7BLT/Svi11wqN4ovFLGQrJVeZ99vq77/gIydNTKp
         A8MnO4aLtcuc2X2c1gBFLmtW6RNORFs9zm5V1cy8H8TWqo0SmJb9+v2nk6+35+X6mQHf
         ZXEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532780; x=1798137580;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c75aAsyT3V47l7XeksrQF0fSspzGKIxStMC/zoeguMw=;
        b=tbc3wv3wu1MzY6lAPcPIQvn6mPM359lSypAA+Na8jg9jtXZQCuHQ8qlU5SHjglacG3
         Jdy8FKcPFLdfmODU71NSBFa7secN/Z/ndvXCa01UsrkIr08klUT7FhS8t7MZOau2b7iU
         GqdChIL2y/B/Sja5EHo/sdTLZ1ZMYSbKw+aGs7zxNWS3fvMOXyMKOYLYl/ayMxA9/x8U
         AjVR5ihRKIw/H0z6JE3EA3hos08XrWjXEqKFv1dA+Blgu9wtXpOZTGS7LGRzMol7PdnQ
         FwEepzqs8RROEsgfPf6U6gWZEKZGjycTW6gP0ijh2wk+7DkRvpy2BeksYu9CFzS6rHnu
         wwhw==
X-Forwarded-Encrypted: i=1; AL+hErHCut7agrcoeA7RKQBvYQfMFEUpBK+xRPlmQtMDDBK8Sxk41EALox60UZ+cvdQywh1llZykdCu4zJbomnc+T9Ne9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHs6RcG0A/0AUjI6e4mrin+MlZUbzI2B+vsOb+Rp3tTLy2i2/o9
	vj8wlVRp5T8BUHMmtPVVCTMtNN7DZo3n6zkL19BMpVYZHQls5keFgNaP
X-Gm-Gg: AZFdTZdiVLKfYhSJP97Th6fq18qzSOLA7aJTXpif0i52AFOIluFYLSvrwAs414JpmVa
	CXXrhngnGUHyxezsCzIBMuGbSb0j3GLqXoaI5sEbtciUj7kCGNpW0V//Mh+GVrJcZgqPL5pKFID
	7kkOIWVBj67e78AqgPUXUiDDiCqzteLzRuyEwO7fqRcG7y4tnfvCT9ae7Utyd/zuoPUbsFpXd93
	mvWfMDtDi2D/L6LdCgYTfZwPXea/Q0ULQxmZLKXv8XkejhOwcvKbwp8QFY5z9L76A6rQOV/98NE
	0b6Cet5Xa02V7M+NEvGBzrN7wgy/og9CTY/ZCjq8pooGK1PqdfH1EpS8046zWr1xxUpKf1iYR1R
	+YAtaDXXHR7fYoCc3ZoV3IaiYkDPiG/G2XRHU/11KxNVWzAbebDt4qUq+P6Jj943s2X2j5qqXrw
	SS0+g7DqnxZzF4XoXhxOEDxMCG2za5mEdniOYJ+R2vVM8epDI51Kz54kCuyC/3eQNtUV6YfDBVc
	ATmcaRaqmT+7ijztPLfXF8gSj189yUnjbgz8urA6S7jvGmg2tzm8EV3Ng/8018VacWffBEJWynQ
	6r4SOQXrqWgvQUIwsNfw8NSJuD69xfVzYEuaDXgkT9XfWgxHmxA71kYLUFOqc+bc+hEj0lRZUEy
	hZW8zGLP6UOCo
X-Received: by 2002:a5d:6f0b:0:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4ec1f58446dmr4851784f8f.19.1797532779940;
        Thu, 17 Dec 2026 10:39:39 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:a2af:d8db:2126:510e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm3315757f8f.12.2026.12.17.10.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:39:39 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 17 Dec 2026 18:39:37 +0000
Subject: [PATCH v7 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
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
Message-Id: <20261217-sdhi_hs400-v7-2-16833f932065@bp.renesas.com>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
In-Reply-To: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532777; l=5428;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=9B2u5tUqaRhOlch1vYnvnnhu6DcFleZDBTKl3mvBVPI=;
 b=tAiR6RKAxqJMXrj8x8QNh3pF/RKkqiCn7HetKBc/WTY6tGIbYqhKrdVfdgWIkoVFk+pAmVRqU
 mFNk2LGl67kBuzncEsfu48eDXXH5Gf4z4LovLyGTz4zjzP5GPKYqp3Y
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
delay and does not require the OSEL bit.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v6->v7:
- No change.
v5->v6:
- Moved the TMPPORT2 HS400EN/HS400OSEL macros to renesas_sdhi.h and
  dropped the OSEL comment from renesas_sdhi_core.c.
v4->v5:
- For easy maintenance, started using tmpport2 rather than using
  OSEL bit
- Restored the macro SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL and
  added a comment.
v3->v4:
- No change.
v2->v3:
- No change.
v1->v2:
- No change.
---
 drivers/mmc/host/renesas_sdhi.h               |  3 +++
 drivers/mmc/host/renesas_sdhi_core.c          | 14 +++++---------
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |  4 ++++
 include/linux/platform_data/tmio.h            |  1 +
 4 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas_sdhi.h
index 4f8ed1d8efee..a1e79cc847a3 100644
--- a/drivers/mmc/host/renesas_sdhi.h
+++ b/drivers/mmc/host/renesas_sdhi.h
@@ -25,6 +25,8 @@ struct renesas_sdhi_scc {
 #define SDHI_CLK_MASK_DEFAULT		0x80000080ULL
 #define SDHI_MAX_DIVIDER_DEFAULT	512
 #define SDHI_SD_CLK_CTL_DIV1		0xff
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-Car Gen3+ */
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
 struct renesas_sdhi_of_data {
 	unsigned long tmio_flags;
@@ -42,6 +44,7 @@ struct renesas_sdhi_of_data {
 	unsigned long sdhi_flags;
 	u64 clk_mask;
 	unsigned int max_divider;
+	u32 tmpport2;
 	u16 clk_div_mask;
 };
 
diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 17ac01ff5e82..0e105512baba 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -333,9 +333,6 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
 
-#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
-#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
-
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
 
@@ -488,9 +485,8 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 			       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_RVSCNTL));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       (SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) |
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       host->pdata->tmpport2 |
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DTCNTL,
 		       SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN |
@@ -625,9 +621,8 @@ static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DT2FF, priv->scc_tappos);
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       ~(SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			 SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) &
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       ~host->pdata->tmpport2 &
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	if (sdhi_has_quirk(priv, hs400_calib_table) || sdhi_has_quirk(priv, hs400_bad_taps))
 		renesas_sdhi_adjust_hs400_mode_disable(host);
@@ -1238,6 +1233,7 @@ int renesas_sdhi_probe(struct platform_device *pdev,
 		mmc_data->clk_mask = of_data->clk_mask;
 		mmc_data->max_divider = of_data->max_divider;
 		mmc_data->clk_div_mask = of_data->clk_div_mask;
+		mmc_data->tmpport2 = of_data->tmpport2;
 		dma_priv->dma_buswidth = of_data->dma_buswidth;
 		host->bus_shift = of_data->bus_shift;
 		/* Fallback for old DTs */
diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
index 247577e6e8ec..41a5368fb385 100644
--- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
+++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
@@ -124,6 +124,8 @@ static const struct renesas_sdhi_of_data of_data_rcar_gen3 = {
 	.max_blk_count	= UINT_MAX / TMIO_MAX_BLK_SIZE,
 	.max_segs	= 1,
 	.sdhi_flags	= SDHI_FLAG_NEED_CLKH_FALLBACK,
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
+			  SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
 };
 
 static const struct renesas_sdhi_of_data of_data_rcar_gen3_no_sdh_fallback = {
@@ -140,6 +142,8 @@ static const struct renesas_sdhi_of_data of_data_rcar_gen3_no_sdh_fallback = {
 	/* DMAC can handle 32bit blk count but only 1 segment */
 	.max_blk_count	= UINT_MAX / TMIO_MAX_BLK_SIZE,
 	.max_segs	= 1,
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
+			  SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
 };
 
 static const struct renesas_sdhi_of_data of_data_rz_g2l = {
diff --git a/include/linux/platform_data/tmio.h b/include/linux/platform_data/tmio.h
index 99b05c8c840a..274288a327aa 100644
--- a/include/linux/platform_data/tmio.h
+++ b/include/linux/platform_data/tmio.h
@@ -72,6 +72,7 @@ struct tmio_mmc_data {
 	unsigned short			max_segs;
 	u64				clk_mask;
 	unsigned int			max_divider;
+	u32				tmpport2;
 	u16				clk_div_mask;
 };
 #endif

-- 
2.43.0

