Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122924;
	b=GO5sZI4tWNGW4w3YiwSgp/MnGlh8WIl80Tpa6J3AOVWFkAgl60ET9+dE/uqaHkXq7lai
	 zXOMb9RgPnF/gsIWz9IWgwI9MpEBHN/e3R4vlxhXyEK6FwvOvRrX9o7r2JPvWe2+MQMSG
	 zYnZJjpgKhx4WQL1mS2B6yeNwASHRs9g9pGT3AqYBfyn43MD+DN7pFSXDVpho3FGkmJIF
	 uIDBwHOfJXNVG+mg4urbT0JflNodVxPE0XTmpe/APBiSI5FDAqDRqGb+ARF8pMJL65B55
	 4sg4M3ce+ZXG4D6bvrUnUFUyDeFQyzH/vblqDx5xPJf6JklYwCMPrGBdW1RVrVtSVGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YHUMxzyw+zQzC12atgLpBqs+G7H2qRs5n9evgZ5uLtI=;
	b=0I1BiNhnrCrGhO+dM53p94glqptXVOsyl5B9R6YueagVD4aBfoc54VhrbAx4TCDeke2G
	 y8pIEQYdpXZaZ+GGEQH7l0ZivTeC4e40JT4DVrb28D1tgKcuvh/TTdlfEqPo9KLPE5V+l
	 18ihnMgJ/DztyMFFNVu1/eh73HG6qReN16FpgwUhr22wH1CDCjLozafi4Bkkq2q13CQGy
	 wa18G3iUSw9tb13rpZdSahFwG26EOC8XpGtS6Ki5sjFKOBOiP5pCDxS6d0Je+Mqhaw6jX
	 VUnT6rtrEn4aEBiGUyuMrKqNC2oyzT/62dQhmxAC6w6tA2SwdwYpfEwc4PgcE0BvVjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=SPTafXRi;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44344606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 14:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44344606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=SPTafXRi
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so2392639f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 06:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122923; x=1798727723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHUMxzyw+zQzC12atgLpBqs+G7H2qRs5n9evgZ5uLtI=;
        b=SPTafXRiGZMBNv99I6j65e8QDNG5rXkfG6H2izSFXMiw2x+E4F0iPcMzTfIE1bjLNF
         MsfhXZABfEwUYrh3QeMfdsW1dUYhEe77SEmh1r1L8+F5MmwbImkPPcWTvI/G1m2E9ALf
         FAE4V8VurZclqixqkR8+Fh3/5bIB1P6+QMZrCrnO9RgYFKSwoL4rzA7s+mAdontUmjwt
         +FlqJkjxfXsUCyjgC6a/dq250lcPDFkuvrXGUvXkfyr3Iwjwwxq4zxkI6vJhAZbQOQJ+
         4Qt2GHLUdaKpK1gJ26OHZjVRqdF8lp7yTySoyPSsj5d8wHWoqNdLNoCdJ7QQbgUx9uKy
         NKxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122923; x=1798727723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YHUMxzyw+zQzC12atgLpBqs+G7H2qRs5n9evgZ5uLtI=;
        b=eOO3D60k3oCgkUA6Mz5RojqYbkEYX6cQZ4esi2UJAj3VXcz2+1kyvdKsOEa7Bw2Csn
         sClvqhenfUOp0xDHLhgWA+1BpwHcaT/hMJWJW+7XVIgrZi3PEUesH4LDdkum34yjV9JA
         rRkxckqoECgluP1rPOv67KsNwT4wmUrgPAdiR/J73D1jq7zipPpc0/RVRxzJ8KIBzc+z
         w4fwb6bGLEfDF4SE/m2YqHW5XnlZmcjymv73rhbzSB19plXnn03/4WORVS7707zJRZAF
         TM+JTJvO24EFA2v8b99yAPTEM8YySzM3Rt2Ua+yF3LKBTAI3x1uP/pTXKQiOoWvOJPng
         tJTA==
X-Forwarded-Encrypted: i=1; AL+hErFkB+NQ422v8GGi83Hvr5CHLu8ohcdiMA5spEaoCoxN44Tl63sIoa/aQq7rKnB7kV6xM51Cmlh0oORD/f+IHrmaIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uExrX6SbM2IkApGzfKLEaEFLEa+cdngFrSg+SulAjQmmmHQz1ym
	/igCfFHmXjd6itCzH/GuDMFYYzdSB3jz2gGPTQvEhS4eHM4aj5lT5X1CraNolOvWJ7Q=
X-Gm-Gg: AZFdTZdM6wqNKd4/hMMNMFah3jd5z04pUJfJqJEHJ4V4So5lcAj5Myf/XbqiX3UUVHm
	+fUrP3pIO4QPsZKixyLC2cIclSTiH4fPl9xVzeO0jUyNOffUJsBzC1ShqLavxPAWID2iaJZuHSa
	asOriPQDr7Rz7qMxj99xx+7DybSJlxPvX0UFB5Bfca3xSxsWHSLlCpmUkbAjV6qw4w3yYFduNea
	topVZg7J7DDY8Dzs59Q9+0M/SM4zUdSRhwkZj/GdIQWOtJ5swPLbiE+3FOjOO9O97Za2kGBwLJr
	Mt8di3p2Z4Cv4xnC95vMSuqwXuu4zLvxST50x1DZ83yS+oCsC5E6s/votoH1sHzQGIvpptNjb8e
	6lNKv3LKSRRarC9mo5CkWqaMVozpFtnwnya4RszO+uMBmBg068OUQuWT7cuvPq60ogonhtclOQ5
	awP1jDgTjcdIvBwoASR7b95YxycD9ylImLYOWZ1yxziD4As9/NEs55SQGlz+/k/PVHja3ksW3+5
	PxrDcISEgt6O+PwM8R419abpV18LOtLOpuvLAEdXwPKkt2jCZ544lUVuyYbyrcAUozzxmcpPdHk
	CKAILBgtN2NVaP8CeuiwtAFKxJjOKT0FYlJ4FKmYCvhRi2STq55fj2PtGxamnism5SGjvMpVwtR
	OTvFYnMJLtubKsoZ94M1JJPOgIpVpvd1mE8ep2facVO4K/0Yn
X-Received: by 2002:a05:6000:4b07:b0:4ed:3542:562c with SMTP id ffacd0b85a97d-4effb7a702fmr17877724f8f.3.1798122922710;
        Thu, 24 Dec 2026 06:35:22 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:22 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	tony.tang.ks@renesas.com,
	kuninori.morimoto.gx@renesas.com,
	claudiu.beznea.uj@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-sound@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/6] ASoC: renesas: rz-ssi: Do not use read-modify-write to clear status flags
Date: Thu, 24 Dec 2026 16:34:47 +0200
Message-ID: <20261224143447.519469-7-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224143447.519469-1-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

The SSISR error flags (TOIRQ, TUIRQ, ROIRQ, RUIRQ) and the SSIFSR TDE/RDF
flags should be cleared by writing 0 to them; writing 1 has no effect.
The rest of the SSISR and SSIFSR bits are read only.

The driver currently clears these bits with rz_ssi_reg_mask_setl(), which
performs a read-modify-write. If the hardware sets another flag in the same
register between the read and the write, that bit is written back as 0 and
the event is lost.

This is easily hit in full-duplex operation, where TDE and RDF share
SSIFSR: clearing TDE from the playback path may clear a freshly set RDF,
causing the capture stream to miss data and overrun.

Clear the flags by writing the inverted mask directly, so that only the
intended bits are written as 0 and all other flags are left untouched.

Fixes: 03e786bd4341 ("ASoC: sh: Add RZ/G2L SSIF-2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index 5afeeef49170..6544a5d601c3 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -293,9 +293,8 @@ static void rz_ssi_set_idle(struct rz_ssi_priv *ssi)
 	rz_ssi_reg_mask_setl(ssi, SSIFCR, SSIFCR_TIE | SSIFCR_RIE, 0);
 
 	/* Clear all error flags */
-	rz_ssi_reg_mask_setl(ssi, SSISR,
-			     (SSISR_TOIRQ | SSISR_TUIRQ | SSISR_ROIRQ |
-			      SSISR_RUIRQ), 0);
+	rz_ssi_reg_writel(ssi, SSISR, ~(u32)(SSISR_TOIRQ | SSISR_TUIRQ |
+					     SSISR_ROIRQ | SSISR_RUIRQ));
 
 	/* Wait for idle */
 	ret = readl_poll_timeout_atomic(ssi->base + SSISR, tmp, (tmp & SSISR_IIRQ),
@@ -368,9 +367,8 @@ static int rz_ssi_start(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 	}
 
 	/* Clear all error flags */
-	rz_ssi_reg_mask_setl(ssi, SSISR,
-			     (SSISR_TOIRQ | SSISR_TUIRQ | SSISR_ROIRQ |
-			      SSISR_RUIRQ), 0);
+	rz_ssi_reg_writel(ssi, SSISR, ~(u32)(SSISR_TOIRQ | SSISR_TUIRQ |
+					     SSISR_ROIRQ | SSISR_RUIRQ));
 
 	strm->running = 1;
 	if (is_full_duplex)
@@ -488,7 +486,7 @@ static int rz_ssi_pio_recv(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 				*buf++ = rz_ssi_reg_readl(ssi, SSIFRDR);
 		}
 
-		rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_RDF, 0);
+		rz_ssi_reg_writel(ssi, SSIFSR, ~(u32)SSIFSR_RDF);
 		rz_ssi_pointer_update(strm, samples / runtime->channels);
 	} while (!frames_left && fifo_samples >= runtime->channels);
 
@@ -547,7 +545,7 @@ static int rz_ssi_pio_send(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 			rz_ssi_reg_writel(ssi, SSIFTDR, *buf++);
 	}
 
-	rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_TDE, 0);
+	rz_ssi_reg_writel(ssi, SSIFSR, ~(u32)SSIFSR_TDE);
 	rz_ssi_pointer_update(strm, samples / runtime->channels);
 
 	return 0;
@@ -605,8 +603,8 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		}
 
 		/* Clear all flags */
-		rz_ssi_reg_mask_setl(ssi, SSISR, SSISR_TOIRQ | SSISR_TUIRQ |
-				     SSISR_ROIRQ | SSISR_RUIRQ, 0);
+		rz_ssi_reg_writel(ssi, SSISR, ~(u32)(SSISR_TOIRQ | SSISR_TUIRQ |
+						     SSISR_ROIRQ | SSISR_RUIRQ));
 
 		/* Add/remove more data */
 		if (strm_capture && is_stopped) {
@@ -645,7 +643,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 	/* rx data full */
 	if (irq == ssi->irq_rx && rz_ssi_is_stream_running(strm_capture)) {
 		strm_capture->transfer(ssi, &ssi->capture);
-		rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_RDF, 0);
+		rz_ssi_reg_writel(ssi, SSIFSR, ~(u32)SSIFSR_RDF);
 	}
 
 	if (irq == ssi->irq_rt) {
@@ -653,7 +651,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 			strm_playback->transfer(ssi, &ssi->playback);
 		} else {
 			strm_capture->transfer(ssi, &ssi->capture);
-			rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_RDF, 0);
+			rz_ssi_reg_writel(ssi, SSIFSR, ~(u32)SSIFSR_RDF);
 		}
 	}
 
-- 
2.43.0

