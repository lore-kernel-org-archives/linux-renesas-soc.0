Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002600;
	b=YccVHi7Vniuh6wQW5QlRdCe1oJIVABPmDO2zju+BjCCn67EMGBmGIChFirOHqlwCXm4F
	 a9gVZGkiXp7aPRvDvBUlL8RTr6fqX4juuBrx3QvuTUXHF/ODWTbSsDaJV2nEXZ/Kd4uIS
	 tybXpSv4AJWwFTN5kjU7u00tsEO2lPHw5eRubkiFfJGq1OFMhSrsGN4HDIBowMM+tZANP
	 oPgJ75jtjekUodCKWDh0aBbN/zdqp9XW8XLOOIJPyOW2wYIhDn26JW2Sn85AM9WmBOAZH
	 4ASJO/8NLkkNjK34EFADEODJnwpaAlrYdxrzc9aUHTJYyLKSt7DLhtZ0xOrdv4H1k8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Nmf9oq4o1lOB57wzd65iZ2eSXuCRVES+WgMMv9fcfks=;
	b=rq9dZwxQUqQHv8sHqKK6jXEpCkcFvRBcRatBLvtpaKXCq1cs3q3iGjWAsy9euq6m/6oB
	 5UOkZHlwzsnGdJw+LXa9D0BGZEmuzw823ASAU6X3I8QfDMxNCZrjXzILarYBA96z3Ldzk
	 zFrBR50W1msl94eejOXivP51MXR/yYwAPFAKfqzGp8OMy7wFml6tPn3PBUuL+PjZEpr+n
	 Owk+d1xM5was8JfJ9NoHC7SKqUCZgLbyDYKkyV/MRpLoEbl5QkM74dzNa2GBwrr1GPKJM
	 LaskkBmfSDBANMWacAr2PWX8aY7FjZ0yhJbr1I99Or986QcTWQCh/5joPUllHxV0zeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmZKq35R;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACF5606A33F
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 15:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACF5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmZKq35R
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso781762f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 07:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002598; x=1797607398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nmf9oq4o1lOB57wzd65iZ2eSXuCRVES+WgMMv9fcfks=;
        b=MmZKq35RDgrKp4dibrPKoXW0Sn9iLqLqes6Mb/Cq2p6Xfm61l6eDXktgKRaetXbCuD
         AXFvFO52fgM6mdx95uhVvBkLn3r7lpPK2bQInaL8qTJ12B+SRARohIojjjkGkIq+qdqU
         UYr2LQwRudSorR/X91Ku3z1bvr2U7jxGbAQYGhXoaCdg8NMcP9HJzMNE0CXfg5eMTUyM
         t5C3VQ6KkRARN0eMm3J29vVauvua3xRdN62L09OzvTNQAN/legBzoe6S26eZ+/X9cRHK
         Uj7+ZiNX8IvP8VhHEB/M1DxhT1MFqplmFlJqZrjdHGLHbvDqpX25RQlSNBsmwvFOu7yk
         +j8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002598; x=1797607398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nmf9oq4o1lOB57wzd65iZ2eSXuCRVES+WgMMv9fcfks=;
        b=gW5vEXM0goDW3NVx9SwWJlscDNFo4MbTdFpFNX2rc/kXm6R0CVnHwszj8cag7UiEkQ
         3Ra5ehGisz5lEbTDBNxIZRZZ0ZfclV67CaA6/yHUe29von906H4n2/Uwzkh27sSYZy1R
         NbmQaD7POZ8bo/HhKP2UQwh9Y0QExbsYfqZgsIuk+FlUnzS2wRutsmuh03qgY2jOOoas
         Zz35UOL+4JqUSYSJiTWshI4B/CtCeskZMQ4yl2QpcRCAXBerhL304EaQfI7+c2sc/4Vd
         36Lx8nS6PfeRylfYwDk47HWSLctAQXUgfooFnGlQ7MHKjQK16nVCdjas96L+2cNKQ1PM
         1NJg==
X-Forwarded-Encrypted: i=1; AL+hErGNr2e3V0gg/BrQ39jivi2mYwbc6lcYLq3RDvfEmM8kwP7f1dhtnkz+GAFk3PyxWfRXBMy8KiYpVlLWbSsvQ+NCuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8TzNeKyWg1NiiqtLD41gbULSm06DVZimNtjvOkywEUxMvlYw/E
	D8tKhU5HlGHnzGL2HsL+uUaJCUKaOgRzVwnUqq1YF1VJimuBRMuJMChp
X-Gm-Gg: AZFdTZeBXl9RRNnoSkEAlru0g6u4I2YNA+wVzG+9QNsnXmsUNSrM6jZJTxRgglPpLO4
	YwzNyn5uiqsBifv+I3J6NvoL1CMcY+0v1Ok9nSIzZ35E7jQJ+51Q8eYscmZvnEAXyti9ZXRdjFg
	xoNEUNwnUw9/68Scik2anh8msglFc3Eh2W34fjJA1v0iu6Ttx+1TtvhOyP1JcpoRWYsl7MQUeOT
	Oev3kvmI4LO9JkJ4K7MqX+PekQliCmCC2zz1kbVuxFAYxLCiaMBs4OYJxDZOWC9F+h64M6t2vFi
	97SxQiU+xCtujXUDG4bPozYOWatRE9KCG/cpi5F4DaS6Cju/QtkZwEDZnNve0+ZMsP0Ag0OimVm
	+Amv//YJtN5lfAB8kGubqf2cjN2gPx61CzQR/VarWiDCPhfQMWNT42voikWuFa0Dy0qkCYram3a
	nQu7eFGHtecJEFg0fEoLSn2sKpfA/GmWzf98aSjNPaEihiZvxUGxMuZw9op/B4reWRuadbkMMqU
	BKZ82+wjM6WX8cfGgSqmo7dGp18vsVws0VBiK+3D3/XkiGMAz0uaKiVUShQgeuLNF3Y4WKo2DT7
	YHH2/P6iOTd5JITWBSKR+7MFtHgp5QcODe3MIBhJbgE8nn84pbR2UkReV2ZnSjAUazZM5oDBymS
	j73RSb7dwMFw=
X-Received: by 2002:a05:600d:11a:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bc279a12b7mr43040195e9.4.1797002598294;
        Fri, 11 Dec 2026 07:23:18 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:6b2c:c0ec:6fdd:b788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm41615075e9.1.2026.12.11.07.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:18 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 11 Dec 2026 15:23:14 +0000
Subject: [PATCH v5 2/3] mmc: renesas_sdhi: Make tmpport2 register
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
Message-Id: <20261211-sdhi_hs400-v5-2-d885ad14bdf6@bp.renesas.com>
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
In-Reply-To: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002596; l=5299;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=LR0NLrcBZVAttnQSucJjICGrnnb/ZOS8RLwxDA0E3Uc=;
 b=uj890igKs3JzrfEFeFKftSZTR89jxeT+VrO0IDiHuJdAD9k0BKIeaqOTqVk9fTUeQltet1Wnr
 78ozlA8x6thACibJ6LgYfdFV4iCLvBdWGQtykzyimtSLvjVTCnW+9c8
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
delay and does not require the OSEL bit.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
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
 drivers/mmc/host/renesas_sdhi_core.c          | 13 ++++++-------
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |  4 ++++
 include/linux/platform_data/tmio.h            |  1 +
 4 files changed, 14 insertions(+), 7 deletions(-)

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
index 17ac01ff5e82..05ea1bb0dc6d 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -333,7 +333,7 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
 
-#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-Car Gen3+ */
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
@@ -488,9 +488,8 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 			       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_RVSCNTL));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       (SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) |
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       host->pdata->tmpport2 |
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DTCNTL,
 		       SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN |
@@ -625,9 +624,8 @@ static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DT2FF, priv->scc_tappos);
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       ~(SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			 SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) &
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       ~host->pdata->tmpport2 &
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	if (sdhi_has_quirk(priv, hs400_calib_table) || sdhi_has_quirk(priv, hs400_bad_taps))
 		renesas_sdhi_adjust_hs400_mode_disable(host);
@@ -1238,6 +1236,7 @@ int renesas_sdhi_probe(struct platform_device *pdev,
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

