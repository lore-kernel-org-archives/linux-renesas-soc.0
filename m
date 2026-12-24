Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122922;
	b=dmVp0IXC59xJN3VmwmQfd8h9RejzXNsShoY7UBkpEa7wwEXQrR86J8voJwylKW+9R43q
	 xWfbOBBAzqiRTXfCsm/Uzswkxe4yXMQsTSI3/OM93J0u0Y70TfGfF0e2G8XdIHqvHERpo
	 uO9NHE3dmu7Uh1eKXxuy6N0MXUOIKbjADyks+/RaLl8G1XaUQBlzt185J7QG2i13UrfSa
	 OgBIEkoYKuWHj0hPzQKXdMoKV1uMn0R85rs0QOZk2NKLHn7xccktcXwyBBD3wTUXK/L6M
	 mveevbN2H0MOABjflolp8R2nkPr80ZQA0TGk6JVxYzBz1pgDSZGooMyKY21MLO3fpAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/SDIJ3sH+Wpmb2LojU7qNNOprQ61MDjOkFCDl+S6kgM=;
	b=rwr6n6bSos1CH/GHJD1zVqRIpyMBVEdvtea4LDJtrVz2xDYiUWTYFBCKirzMQJS2i1et
	 MUeg3aAKFNdA9Knofnf9ecslVMtwneCbbc40N40kfL8IgDiF4YgUMiYDY/y2e/qumJaTx
	 DWDYcyHFq1IlUuJSKlVOTOSptL0OG1Sy9Zoyk2k9nYuODXB15g8mqj3zUTFNNZq7Y/MBT
	 LpmJixGxMw/ZximsNctVVNKe4GW+E8PROOmpVZZXh3eKqCrybH8rzoH2ugBjxi+BFFDC8
	 XtjkMqUX+OEhtXkG1DEYJI0Umhl1rYsqEd/rUp6HhqA1GE6w5ASC8snbSwkwI6oRfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=AZT3uvWH;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90386606A321
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 14:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90386606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=AZT3uvWH
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2041529f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 06:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122921; x=1798727721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SDIJ3sH+Wpmb2LojU7qNNOprQ61MDjOkFCDl+S6kgM=;
        b=AZT3uvWHwgQNi58hw0n6KY1vQpOsdxb7cfnKvtixrpu+M76JdTiRA2t/2O6Bq0gh5+
         zy3aWeDf8efUJjcbkJm+yX7PiBknolGtGK10wuKJOOTIi3ycjABf+rZGdm68ouQ5drn9
         YqukREtgLBTsINx89koSQV/dKDU++X0NYf+ILILyW7iY+QgnNSdiWC/TBHx8qqW5W8z2
         MHdCN1CYMWPtE75LJCoJ5K0RnOJPIIPfABUQ/+otNON8NFPtOiWuA/bBXaNQdKDD0N5P
         +bB2Lmm8Y8+lm2KZCUqogH+KpWUvfLy6e6PZ2R2eU+NgsEunhU/Y4k/frYA3YOVGH1Lz
         LnvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122921; x=1798727721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SDIJ3sH+Wpmb2LojU7qNNOprQ61MDjOkFCDl+S6kgM=;
        b=kpr2JRJc/tQ5bau64ie3Ssstj8Pn13sLgGk8XAuraFs4zeS3TeRWTPfDmFuHL3YFGp
         ig5mY6q5e91qPJOglhyJtF8I6wBQCOU96aXgul+0TZ/fVSXjU1Hjayt0Vw4NITUOJmry
         PN/ydMCLt4n5IkRyw5ZMNjhvSbHiLYJwHhN7hRW6jCGfuokW7e+bb5qOzBifNbzkk/Aj
         trQ5ue9Ks1vx8aX/ZKSnIDmWl9zfxAUjAfGplW680uL1r34GxlZtv33NZGYpK0PGvQqh
         /vnFYGvvIg17W8Phnku91v+Cda16LZMNzUQFits+P7pwasKI0diZnfU4QJTC55pLfoCE
         QsdQ==
X-Forwarded-Encrypted: i=1; AL+hErFMCCq0o/yPuhqmJz+gtSvjQpWe6/t1M0QjqFun2IgTihRxqoH1b9XWZamoF0sfgXz7UIG8TMGSDQ1b0MSAoZt/MQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJJb5auZBKW5U82oromPA4ifQnNC8JW34n/+joYxqZE1v9ozAE
	ZrqgymbqseR1Sq1aDeaVEm6+MFuxNUNjUuSw/nBmuWhq3wxdor74GhzfwlFvlAqWR9U=
X-Gm-Gg: AZFdTZdpf+c1y2ZlJ4/P0/9jZgpTqMhWpsimy1BTv0JDYy6yqfteTcsnbNMH0ga70HH
	f9eHKIRd7YGLW11YvR00Bf0L9pVpuEgrKCLt+HYk0WpsQQCEknPDOrhX/gZzPpKj25WjJJOSyAi
	FEZ2sR9/Wl0nmkuIZB2j9Pt2S4kj7eL0X77/Csj8cOP36UUhHy76zrTgSYUZ3/eXnJ3mhoE6944
	cz5/DeeBTmueqvBMXYgJZJLZqfcvLI151pqlXrEikxRz7Dix8L9QhBDVT6tLPm4KIHnokgKy7GD
	E6J9hnwQo7xbcJyS0W+e/ygaM/6lX4RjYKUddGTKtWoKA+jNqEJJiZdn3na1yiTXuJgjC+uma2R
	MGnHdr3Cj39Hxx96a0qIib9gTFJneUntIVinx3pA4NOvYBICrnfxwB7Ln5rcRtE3DuHWnsmq0Dn
	l4oEIfuPyFfOUZaOrbHNWuvnqI6j2mlGQgl88ryb+Jc6jr/r0hsDL+YXfyhCIgWTxXEENZzzZxS
	vYSzmM8sXe0Fw4dazy2OtRCsEaRBYmh7yT980C2xPtqf6Gqqif3J4bVpEB4yl4qFWf/cJfxLHjD
	hdEANwVEJOhvZha8iicduyj6CuVuJC2qFl/gcAlSSp9z8PJF7pkIbg58UjgLGRJJca6CjtQnrEk
	aXwmpcnXcXgpWuLOlqUGRym5n45M=
X-Received: by 2002:a05:6000:2504:b0:4f1:52c5:8b6f with SMTP id ffacd0b85a97d-4f152c58d3fmr2859284f8f.14.1798122921001;
        Thu, 24 Dec 2026 06:35:21 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:20 -0800 (PST)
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
Subject: [PATCH 5/6] ASoC: renesas: rz-ssi: Scale SSI state change timeout with sample rate
Date: Thu, 24 Dec 2026 16:34:46 +0200
Message-ID: <20261224143447.519469-6-claudiu.beznea@kernel.org>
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

Enabling/disabling the SSI takes effect only on the next frame boundary.
The fixed 100us timeout used when waiting for the SSI to start or go idle
is shorter than a frame at low sample rates (e.g. 125us at 8kHz), so
"timeout waiting for SSI idle/start" warnings can be triggered when
start/stop is requested just after a new frame TX/RX began.

Compute the timeout in hw_params() as 2 frame periods, store it in
struct rz_ssi_priv and use it in rz_ssi_start() and rz_ssi_set_idle().

Fixes: 4f8cd05a4305 ("ASoC: sh: rz-ssi: Add full duplex support")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index 43d12f4d6337..5afeeef49170 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -126,6 +126,8 @@ struct rz_ssi_priv {
 	unsigned long audio_clk_1;
 	unsigned long audio_clk_2;
 
+	unsigned int state_chg_timeout_us;
+
 	bool lrckp_fsync_fall;	/* LR clock polarity (SSICR.LRCKP) */
 	bool bckp_rise;	/* Bit clock polarity (SSICR.BCKP) */
 	bool dma_rt;
@@ -296,7 +298,8 @@ static void rz_ssi_set_idle(struct rz_ssi_priv *ssi)
 			      SSISR_RUIRQ), 0);
 
 	/* Wait for idle */
-	ret = readl_poll_timeout_atomic(ssi->base + SSISR, tmp, (tmp & SSISR_IIRQ), 1, 100);
+	ret = readl_poll_timeout_atomic(ssi->base + SSISR, tmp, (tmp & SSISR_IIRQ),
+					1, ssi->state_chg_timeout_us);
 	if (ret)
 		dev_warn_ratelimited(ssi->dev, "timeout waiting for SSI idle\n");
 
@@ -377,8 +380,8 @@ static int rz_ssi_start(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 
 	rz_ssi_reg_writel(ssi, SSICR, ssicr);
 
-	if (readl_poll_timeout_atomic(ssi->base + SSISR, tmp,
-				      !(tmp & SSISR_IIRQ), 1, 100))
+	if (readl_poll_timeout_atomic(ssi->base + SSISR, tmp, !(tmp & SSISR_IIRQ),
+				      1, ssi->state_chg_timeout_us))
 		dev_warn_ratelimited(ssi->dev, "timeout waiting for SSI start\n");
 
 	return 0;
@@ -881,6 +884,13 @@ static int rz_ssi_dai_hw_params(struct snd_pcm_substream *substream,
 		return -EINVAL;
 	}
 
+	/*
+	 * SSI enable/disable takes effect on the next frame boundary. Use 2 frames
+	 * timeout to cover corner cases when start/stop is triggered just after a
+	 * new frame TX/RX start.
+	 */
+	ssi->state_chg_timeout_us = 2 * DIV_ROUND_UP(USEC_PER_SEC, rate);
+
 	rz_ssi_cache_hw_params(ssi, rate, channels, sample_width, sample_bits);
 
 	ret = rz_ssi_swreset(ssi);
-- 
2.43.0

