Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706215;
	b=FZZvquNypAGfINhI3miFwv5ddrezoYeyhV7Quh+5yRuow+rZauETjJIABOhOZjG3Vuey
	 ZpkMcLAsI5UvzvgIIN5M0bMvZtvhNZAZGkkXJ7btnWy5Xk/D8J8hNYu3N0NFJkTWdMDos
	 3Afoec0q34uFRLIuvjX6EZUOaWiab368aH9uxBMCMYqzdMb8rZmrNgg4lNQ61y7OkIddv
	 DnXXiVtRcPGJMiID+tkIuRr7zKOaLGwABDUQQY7J80w0/PtM76+l5ve5UHY1kGvobpNeS
	 Reqw1t44J/hCY5lmIBuzysGHDrhKVhtnDduHggxHKUce95iJDAd25flJg4vYepqBF/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
	b=1i2+iPSZBN1dgxPKRcG0AH3XOtm8tNQjsfVfuIPLLS+R9KspoytNrvt+CrNXEqzKq+CT
	 7l2WJaLPoWcDMesP5mpgR5h9jadLupWRzljPwc/tcL/e5cW6xSax0dEOotK6u0J2L5k7R
	 k25M0/2YWEjSsGsrNTVPQNsh5gI8kiNf2Jj19x3iPUiZzyZXsdBF9xfsSAIA/L/WGGC75
	 h3CI++Cw+tBU+VeD3nDqkkfcpgN0nxNxhSmkgY/sd3YEw7PdTrh37CTIVSgL1iF9fLEGl
	 ess3oTjyrV2vjNDGV3NZ6ZHthYJCMpGZvulHOchU15Z+jyf8wCltg0/sknckDMJQwmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIPzhTzV;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300B0606A681
	for <linux-renesas-soc@vger.kernel.org>; Sat, 19 Dec 2026 18:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300B0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIPzhTzV
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9ad194012so309844a91.0
        for <linux-renesas-soc@vger.kernel.org>; Sat, 19 Dec 2026 10:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706214; x=1798311014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
        b=eIPzhTzVQedcmLLCld7FerTqtp2yVz6QLI/T1VmotIUQH0KaaJr3KEFnmkvxj6yD9D
         1CccPruU2NHzziBMXlx3MGBmd8n76r2hBAliMkuv0UQvs4DtOGHdOktKoE8u4RQKnhCl
         tRFbJIwaIN4wZt4L50nvOKIeCJ/5K/e+cY1iFsVlqHIOjk6moSBLHdVqL4DmLGpidaQw
         CsjZs7iSlv5nrcFYk2bWqttVkqZaxc2VkkN/AvUy6LQetxohJ9ozP2AewOpM0IxrCd9l
         3o5aTXOJjGnxd8aGK/BMHBLBqd1KZLcm+3t7NH8DGFjczgkr265Q8uQFDEiktHsg+2H5
         DgrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706214; x=1798311014;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
        b=YaDc2MqbstUG7Mm4t7GWosEgOq2rE0ihG4DCvlb+ltenS6MDG7pQDDBTCDuF6gxbHW
         4NkFtk2R/BwjzN16PIKuTHPfjWHFH2EU6x350/WR9XgOwbBM/4cudjNUzsJTznubmdQg
         F90aS6wCXiRVPY0ez1HfxvL4Rxx1IXMJlvZ6RQL8gsezaiXkRtGeMDJERh2ZNTgVLaPF
         RupPtt3gV4I3uCAs3icSl2cpRDFIa8QEaIXTZ6slTYIDZor56fWiB3RLfAR4HtMRbvao
         qz0UKippdirFSZgXIq9XonzhdI2qJ9ty5PuaX4ZV0e7Uluy1A9vjRCQ6fnIy1YWg0DdK
         vwvA==
X-Forwarded-Encrypted: i=1; AL+hErEIIy3LbQ7X9kPeel6H0uQ+KRfcD5g0t8COyLKfRdm9821FDd9GtAC2GqqgO3Da80RwQdLxrBG14gjTJv2P+99c9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ZbAtuGwnNpzC+LAipHZz0VOT1FvUYUBBLZmn/QEvazCgd7ZK
	me6an/eGvHWR6UnYqfDjb+bGowvjcUIrcBBcPbzVpPLreS0/daH67Ps/
X-Gm-Gg: AZFdTZfFWJ9XPHQA5RiK3WlRwqrjfYekWdc02ETudsV/cMtOu+IABS4o2+NucUpgrde
	5Y08ENwU0H06jfvEntsu9zT4COYXZEscfo2y3cYYYSCAIHSILDk0dszBtYgRXi0IGym0J1jsEKe
	757D/aPd3R8Y2WqCBDf6DoXW8OyvWbJkE9D4YMCwIvzYxdGKlpJDRpmJHodlJwFlXCmZ3NW6uHp
	NTVHUYk/DBtVvTTed1LGfBlG2GWyvPKhrvARk2hec4PysXGNmJ14zYAGDvxSBZHaeaBRLz9ibAB
	r/tB5h0dT7K0zLGYaEs1+iDYA7DzDfjB92hQqRHAtYQapsUwDkYxEe8PsWgCePSOnWhIwi30qCr
	yB9ts+jtIqp9oSQ2W9rbwTk9m3K4zVA0dRoXorW5m5/TBMle/Plc4Qq9AyBfWiGlh1Zqu3vZNDA
	k0wq58QU/h4IzB2rBBOlTrdPhwV8TOD9glnoNymwSU4mm1y3HbohaC+5yQJo8BCQtQVztUf1Ys6
	B1PE0NCwYA7AdwwzXy5TQqHuNXioVpfRSUuf52MjJnBkU5E0SFyCxJjLU/umT/ecAj89t74gDzi
	qq0gxjBzSmv/lnth4K4puknJyWGkNFlfAzGOnfJrgN4YpcUO3fERatS/EodasqwAnTm+B/Q7wnU
	VIE+VpOFSxK0FDlwhFHkFdSRq+Ei7
X-Received: by 2002:a17:90b:2e51:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b9b34872bemr2079884a91.3.1797706214548;
        Sat, 19 Dec 2026 10:50:14 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:14 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Sun, 20 Dec 2026 03:49:50 +0900
Message-Id: <20261219184950.913310-4-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but none of the rppx1 block handlers that call it checks the
result of the write callback. rppx1_params() then returns 0, the
remaining register writes are dropped without notice and the truncated
configuration is queued.

Keep counting the pairs in the writer once the buffer is full, without
storing them, and fail risp_io_params_buffer_prepare() with -ENOMEM if
the count is above the number of pairs that fit.

As the result of the write callback is not used by any caller, change
rppx1_reg_write to return void to make that clear. The rcar-isp writer
is its only implementation.

Not tested on hardware. Build tested for arm64 with W=1, and the writer
and the prepare path were checked in a userspace model built with
AddressSanitizer.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 .../media/platform/renesas/rcar-isp/core-io.c | 21 ++++++++++++-------
 include/media/rppx1.h                         |  2 +-
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index 611dfbea52ad..1385d070f88e 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -503,20 +503,21 @@ struct risp_conf_dma_write_desc {
 	unsigned int count;
 };
 
-static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
+static void risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check */
-	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
-		return -ENOMEM;
+	/*
+	 * Increment the number of pairs but ignore the write if it would
+	 * overflow the buffer. The count is checked before the buffer is
+	 * used to detect the overflow.
+	 */
+	desc->count++;
+	if (desc->count > RISP_IO_PARAMS_MAX_PAIRS)
+		return;
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
-
-	desc->count++;
-
-	return 0;
 }
 
 static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
@@ -541,6 +542,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The writer can not fail, check that all pairs fit in the buffer. */
+	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
diff --git a/include/media/rppx1.h b/include/media/rppx1.h
index 2e761046db38..0ea4c7e41265 100644
--- a/include/media/rppx1.h
+++ b/include/media/rppx1.h
@@ -27,7 +27,7 @@ int rppx1_stop(struct rppx1 *rpp);
 
 bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
 
-typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
+typedef void (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
 int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 		 rppx1_reg_write write, void *priv);
 
-- 
2.34.1

