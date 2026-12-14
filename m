Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272472;
	b=iI53foccRETOgaz7zQk1V3dwhnxGiiOXNyADpjaIBgjtJI/axqFwBneFqIXwjH2OpHiY
	 koHarz6k0IF/FAiAESG8R/K+jN4//crtjk5RDU8AgtUvd4TXBAh7k2sFYJ/pwHh3OmIfG
	 YLeZk6CRLEomK5VoQpTwXuATieYYIqAnEP4iGm89B58cLjgC6zAZY65KaKP29YUwz0ard
	 LWXaxbtVgTmZvmsflGYdHLRW0pDtX7wtejJvJ5yt2CcO56ErM2DdDObIt1JMy4lxYmx5f
	 yDszCyeYeI4lP644ABHeW1ZWp+6sqR/5iAtjTUvRSo6UWPXHngK4Be+3U/HQ1MLjShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YwwzHaq/4/IaXgondmM83EPJFxKEukjvIYY+qLwJSWE=;
	b=yCrqp8tgcFYRx9KOJnzurTg+a/VM56jmQh0QS2O5lk7ptmNFa8isDZnqBZUG8RQLW0MK
	 I2nYjQder9AnqFN2jmGHnqeGNccfcssTmtXn07HBaKk2I/3M0TD4yt9AKM3DCvcOFSFqa
	 pgtqtip598Cc9dSXA6xsdWROeqLNnbieGhYhNSvJeQ6lh6pyRcp1+EAbtGjGy5LwOeCRB
	 t1rrDDA2e+HqOuBUjeUb/h9as6d0R38cofSkebLVTQ6xYGRirANan/51vWHgUGAnK1V7G
	 Rr42Z1r61zOdiqfdgBGJ2b/5r2RkRDIqz5okipFN5s+yPqRDXjyqKgGUj1MGQKd597A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlD173bs;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8628B606A33B
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 18:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8628B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlD173bs
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so17027945e9.1
        for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 10:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272471; x=1797877271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YwwzHaq/4/IaXgondmM83EPJFxKEukjvIYY+qLwJSWE=;
        b=hlD173bsPoesMA0lYcdupm9YMvoXoObJHw/EThFqng9NzwTtTV4AQRZOr12ZLB/Cde
         r78nAplcCf78p84VyXnf6VIw/9iOPwC5OFK9aT5WLq4PzIUc8x8aivbZMKLZ7Uj/sIQR
         ncQQDehhxTQ8a4QxpxmvqCwwUgC5wRkTB25JrtuW+iBPpz8ZR26oC6WbiMVvkKHpcF+d
         Bx5QNV/Uk/mQnAXcCWfwFpI90mQLRRkjJxNP2Yiba6bUZYms/AObzPTwOeixIzQqtSK2
         nAA7cIjI0RgQS15hUDhgyPC1QXTO/uCvyzNAF2ZEyUPoo1qwn0k4zB9hHp2Ig5EGLdqB
         aA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272471; x=1797877271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwwzHaq/4/IaXgondmM83EPJFxKEukjvIYY+qLwJSWE=;
        b=Ug88J6dX2x3/UUSUCyzKamrYu7h0AQv4sfr62tphzOgPWYmVnAfh9XchshlKeRf3Zx
         ANJOWBOMQ62YjNUYnykru7EbiXfbPtzcJNSQr9xMy05LnSLo2Dwwe9YhCDNR6F4/Ndrg
         RI3tZXDdqXZxzIud2HTL23jUDndXujZf+494a6WqytpwGBBC3XZUw0aSUO462ncXY59M
         +gu2xnHcsQy+7gOp24LBotfz69FXO7WzsYPbsUtVKGYmeB5VI/5RS1sQWjYAswHeVAVg
         LZlRaP+kPXjQta4LuVxBX3ZNcjvzVd4L9qq/5hbKTIZlU20r80EN6vXZUIn5+6eUdWpA
         OTKQ==
X-Forwarded-Encrypted: i=1; AL+hErHlvhdhBJgwH7ws7ECKK7m6CrpBlIwx86NidrdyThueLRqaOZ6LQtwBIVIUxEp7eJVW2dCfZ9CHiuVMCaSgyGl88A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZZnv6qwGcOGCzdM++l/dJYbmg2fkv+tsPW/BS8iwapEifwUiY
	mz5I6XtcAOjOCMxDBQtjW3OToGHzFNkTQnvr2dCrkXsjGxycpGqyzimk
X-Gm-Gg: AZFdTZfo+/nmIut1icLP2yhakmSoglydy/5AxgNgIxPpuFbOjtxSJbOBmOSKlDbEsni
	hPYOWf3FL1PQUWIJyRRO4isqHrhDlYokyIlmQytEwgPusldUL9WR8BeqyjLFfDJ6Wie+qieqswW
	ibzpE+Lx6CTyOj/4TPiq5tAABlp1FMXOmQ/QvrJsmQTD0T7LkcIGIzSGo0cWd1zBFxT3j6uXWlz
	qZjfMxO9SsFChl2w7kglk4K2VqhnW3w21d2SFd0rIexlOMjRPMfEQNA+xZUSpK3umf4P+62KKBm
	Bj1eIO/y4TuIMKD7sQGzuNjacIIVNSy42y/AEpMDlkoUTar2BLZMTMi+C/a2c7b6HhZaftKKfkG
	dsMKHvVTWYyRjFZ823MKUtjh78YTuVxXe5UWr/2jdKklRzhOYX5PaYpbf48jSM80zqPffvvy8Ni
	lw6AT2xS3x0ImAaOyDJNdhMkcvNrb2C+fEDPGbGibMnkRpKuESOtaBSV7Aip/YglesBuMi/rmoc
	WLZh8QiasRZSk4VWPlXM5y6KEUkUDp7Iobnvv4n0vfpxF+Be5fNJm5HDrb/vyS1bgbDbKTFuOlS
	eLmYF95PSU8cLckatm5axnzlZoaiFb9otm01bn2bBIp/Tu8VUu9Xq5xAST97zsJbwg==
X-Received: by 2002:a05:600c:4e09:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bd8a8020a6mr5721455e9.13.1797272470919;
        Mon, 14 Dec 2026 10:21:10 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ee9e:26e7:a321:f165])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm334614085e9.1.2026.12.14.10.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:10 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 14 Dec 2026 18:21:09 +0000
Subject: [PATCH v6 2/3] mmc: renesas_sdhi: Make tmpport2 register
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
Message-Id: <20261214-sdhi_hs400-v6-2-03c8ec67199b@bp.renesas.com>
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
In-Reply-To: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272469; l=5405;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=QsBiW4oOauq78FdFfXI/XrFS/9ylhzuw3rKcAUAVQtI=;
 b=SHKBtCRFhvjJUmDXMIMWMwHz5Tz+oyX2tDO6ehy6eyVzv1tS/F7Hep5wWMEVGtLHdFWECRr2l
 JXSohfPClJzCXctyd4vHLQkl3FqwT5RHuBUljL/+RzlH/aVVdlhMbau
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
delay and does not require the OSEL bit.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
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
index eaf21f93f5d3..8d50b652de9d 100644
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

