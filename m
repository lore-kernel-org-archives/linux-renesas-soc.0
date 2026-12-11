Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002599;
	b=0LAZPZhkQP5nmnKC26t0Mz8uA8+CHTBojiT2NMlfjhHQVBC6dKMXiyEq74imiTs08wig
	 kYJV+n7MBz9nUL4d16Nuc0w7Pi8APPfCx49IXxGpxZYH8zr3nvFV/fFlER3PdZJTO/XmX
	 tOt3gaAYuMC+Gh4z+54+poaxnO8ePXmF1CnQgi5AXxqL6o6cxhiQy5bTnr10DOJULUJzR
	 8zTHzw+AhvgSe823VACwArOU+nNyg3BWka3rByimRABvhNUvnnLjWQDCZ5oecg6/hFxa0
	 rjr+qQ0yBJEUFqeXCqYzZXAr8RNu3y62n/zMIkFyqyybOsEMteBDlC1Cq+C/SbgMMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CN+JPGNojvnE422DJ+1Phc5RBTpj1GkEe4vWoASPm4A=;
	b=NGO8a9TixyrkLV8LOn1MeRfiAw1OR17eVvKID6veM+QiTJE0o8T2cWI3MN6GjOssloK5
	 4mGF7ajznAWJwwXJuZrX/9MBIHB8/siWmcF7VZxdRkfGGdyIBlQRwirxHFP56Gp1r9U/C
	 IR4hnOotyAvY4EgNhnN9Y340EgkIwmf3eiUyXpvrZtO/HhFk97M/6/wR4ghG5fR+2fSWt
	 LrXP/4NuhD3HOJ/AeV+Af14EzTJvtLN+GwkzN7Kqmo8zbsZ4ELAAiylQRoQuM8s5jjqf6
	 k+Bodhqgcl3HIt01sltXUcYHCjWln6G09C9hQ79AJijGoWlICKOzQy1qCgV/A55KGkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygpd2RIw;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D05606A335
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 15:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D05606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygpd2RIw
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso7906735e9.1
        for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 07:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002598; x=1797607398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN+JPGNojvnE422DJ+1Phc5RBTpj1GkEe4vWoASPm4A=;
        b=ygpd2RIwK4vsrP1rh6VqNM7MbUHFuBqPRfpVgWI4jy/NzOif2/+GYnziSnVivp5lKJ
         ug6R/YC75CcvbBy1if9w91LYtcNPpgPwVTnPC4KyfSBsVWoHZRvH+nBeoy14PJ//3cNq
         oQRrfGOkzAGkEsrOqm+qohJ+pmLsqcV7hmYpjxHvrMtzq+kZwMaD2fRzL1HNTEVE07wR
         Bl1VWuTag6IkCOw4mYRnxQ+4sLHpH3AMhNE8ciNImWEXPz37Blt1ZU7f+Wfi9q5iQyE8
         ZDULf/uKuIEZzdYhh5yuCCM9eR+FOcpoegQW1vzidDqGsn3soqJ2TKF8JAhKUFH2NyX+
         K2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002598; x=1797607398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CN+JPGNojvnE422DJ+1Phc5RBTpj1GkEe4vWoASPm4A=;
        b=PPzWnfSX0crVbrnivAPPVLwueESgiukC4DCkTKWHPpacJXCjDpRGaiza3oc37MtLD5
         7AF6BjqsEWbueDZfmVtN8rROCeU8u/QonQC+p3wpB0XRVQHWcUQr8u5UzD5SQy8VY33+
         AYMrshxzutMVtbDr+FEtHchbH7dGh/DjHD0hU5S/ph31V1GLgFRbeszH/9lCbf0dOrgs
         I47ukes9D5SrGp0aA27Z3fuguOgKBBmgwKCHC8VBQdS6S+OwlpyJ3qL1CUb5PH74wXpK
         mFJRbW5jX8oDUP3V/u9yC7Fz8ETFTD8ZwiavkOTnx4w7g8iYagYR/GqZE6XtVvwOTg0A
         jPZA==
X-Forwarded-Encrypted: i=1; AL+hErH18DeFqYER9u8rKV1LZy5lFsssJLiwNwnXhu436EiUL8ayaVQ7OYZTZoTvZPUtglr9dMtICj2OSHiccaH0OxhDJw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZKVOpaDUZxc44WDgCwgPo5RVQty5l8zAMxDyv9qpMxj+N1kJ0
	qXTrfod7l7tHrspP4Kr2aYUTM4LAKw+eZwOKWJ59NQ45D5H9J38698k9
X-Gm-Gg: AZFdTZfhd97U8tQTh2T3R2r4xZwEwGGEkSxP/+UL6aewX5C0CkC6/qzjYtFR3NOT5am
	6R3RcZRzQJz76IvP+XJfJ/3CjYJJFKSjfj49dV9NiIqL5CHtK/kCydaqaEJZ+Ls+2m4ZHNPwVPg
	hUq4MQC639jJbFPalzy8jO7iBA0vUUSbcn8QjlhsqvxSd0oHHpcC4+wJLxahipYtXoM1FT7KrLd
	eoyoJhtGouV6MwptcwDYLK5XqrMdDhp/ixxc+V7v7L/02RfNuypnyFJfTkccHkagTRV2+OHhx1v
	jOc4axlW3KFq310h8NFJw1a1VheLhsT8zgeVRkhEsDuPx8Sj0XQ644ZKsu0iIx5I++BdoS1O/O3
	X5k5WHLYKlUUw3SoRkPSUsnhEkEfLvPfgw2ArS0CV9VySZ5K+Jgt4vGq15V1+tvPr/m8Aj1NkJo
	b+fsrOJx2deOqRAidQ8YoZ6bPNTtrWGO42VWBLdZQlinMCe2VjDiI335JdDVKooUedy5rw5L5S/
	nfELJjm9Ym/ToASI3WU8JAAC3rkstNOLEOuuLE9spEexpc7AM2CnR8tUj6fCX49r50s7AiPQ2q6
	1srrH6mQG6BDERgfoNF0sdGETdbgutjtwmXYnQi4/CIg31Et6Nb+3NGZvnzXrvJVFw==
X-Received: by 2002:a05:600c:3144:b0:4bb:ef0d:80ea with SMTP id 5b1f17b1804b1-4bc27a4527fmr58930545e9.8.1797002597625;
        Fri, 11 Dec 2026 07:23:17 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:6b2c:c0ec:6fdd:b788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm41615075e9.1.2026.12.11.07.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:17 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 11 Dec 2026 15:23:13 +0000
Subject: [PATCH v5 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L TMPPORT2
 TMPOUT values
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
Message-Id: <20261211-sdhi_hs400-v5-1-d885ad14bdf6@bp.renesas.com>
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
In-Reply-To: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002596; l=1935;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=W1vqgETJxTRxnayhClzH3mpV92WTcnlwUx3GSAq66xs=;
 b=x7ZMwNX0P8w+YSOLNV5qltl1dYvfKedefVfifQHMJ9couDF+IKk9eR9SsoqCbqIFTXb4Qtyl0
 ddi+8bes3YkDrJlvOaFhKXtk7/139mcIj48+5cHY9LFTQn67+c4TPi3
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

