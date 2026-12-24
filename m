Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122917;
	b=CFv8aHMsHOr79uPPOxbyToqe91Pwhes+QOi2IYGE3JZo2cfEIt+FHJJ9j6s3znoWYjwY
	 tJIsJmMJOA5ERwJk9wOH/3jljYrBt0h1STfaTBhYs9djlEkSXD8UGVTXjKOcZm9ttMtOj
	 +8igUUudF7419VB8RGSIq0Jv/7WA4BzoHOxc/F7D1o1zjgNF0r28hpUEAk64RH2aEFDJk
	 NdfyX6CKrp70EqlMIj830oqQrvmnvHUWUd9k/IxSNYXAK9aPC2j+SD1LCW103/CFtgfCO
	 0/znq5fxbmPqh74XaPgqAAn9E7UYmZl7MDeCX1jsd/oGlewRUq5Yij5kqIes7+gUzHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HoUn+tj+FRZBreE1kMabpyD96E+TaTAY9S7qKEFblHs=;
	b=lD9cyE3J2r2mVgJ78Gzaf6xtlbsxNS98Rw8PkzYvEh9kDevdPvlGqwkZbjmcc23xGvZU
	 0+qDtA5EBMFeL6lfs31/7ZIEFJ7ARca53GFvyVzFotOTCQOI6O/1vtulvewY3zwDVoXcJ
	 4lVZWz6Gr01AstJ8s/rDX2SxlyGG0K5Kz5DIK6ZD45HNicRakn+p2F5kUDIV1MLn4lX9y
	 ncurlZ3Otr/+VoTCsEaeuqMTBsaHy+DLrgzZEYaLR+I0VWptVgZlyIevvm5/zBfi/Qoki
	 BVX9RdkqJ5XAQgaHRquCNDODdV14Q758VbV0Sef5aRzsC/bj+FCPXKTa+r2GX2UEz9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b="U/c/FdER";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1B6606A31F
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 14:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=U/c/FdER
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce28383aso1790189f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 06:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122916; x=1798727716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HoUn+tj+FRZBreE1kMabpyD96E+TaTAY9S7qKEFblHs=;
        b=U/c/FdER893rMw+s1pDXMcpm1Pv+3vQgYGJJBWybISyh8cBUH2JfqTh2bYK2kmST46
         sT71BodohTKFElZQLnCxsHjHynoxA2egTkAUnBAM1mxANC5z+YDZ1eLB/VflK4ROLHLB
         OOMc9c/RGd3Rve1F2dM00K8SsFvzSsC8zlPkwtCT4tuAUddmQkhNjyfzQN5YzZZ5FZ1k
         bA1ijmv1u4NhMH3LnfLB9kDGBoOfJQ8QWr177RoOggpGKHcu/ukcxhK0oanOboGXRAik
         SnJZhUPLhUcFRCH7D4XGn0rEzVP7zN9yXDPTC/PRhs6ceSwnW7kdDPFIkE2UxPtnJYEm
         lsSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122916; x=1798727716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HoUn+tj+FRZBreE1kMabpyD96E+TaTAY9S7qKEFblHs=;
        b=DGmxTBE3EgfFRz3DHCLnzSIuEO8TUbhf3F4pd0jqR9CIy9Wj8C9Ru7meAFjBZ21D4V
         FNRh3tcUx22S3sfn4wBO0ChPWvlDsa1HJZxIMPhC021+nuz939blD1R27DPwZThW60Ru
         WXxR463tmSeXgVCiq3GiyajO+r+cY29wtO6FzWTAugTnqp1lrZ5sHETO8ir/LURABWWC
         trtrCQZ85juSYBnl+9FWL0dxbALvO+TTBJZox9iPlWBdZaQi7f+ZzLHydBq0cqU8yC29
         x3o0sKovpx8tBZPJkNd/Jb7Ad2pCAEgDkiV6ZKYt3hqYb/ephUU1PLso9S+5sTohmN2o
         Cy8A==
X-Forwarded-Encrypted: i=1; AL+hErHCCpCM6bzFQpXixDQxuoGQZ73hKE5JfKx6kWsSN5kW9rSWUAqiGUBnIPIQsFfd5RLh5S7tHdYN2RuPLr2O7swTCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjRz3+bdjiwFEWUJr1cy/n5pGXaMajZlJ2tf8Os3b+x9Z8oJS9
	jjeuznpbG8WX2w+SSShcMYeyQCNvq0y3HCGm8kvgev+IHDXyYSFIViFWLX/8EcBNKR0=
X-Gm-Gg: AZFdTZfbHqe9n6YoAUr+DvEnOuP9JTqndjyFzu1SDozwm4UxhChGUEL+43EHLF84YGN
	sggoHfS7dmIjjywkLfRiJOLr9EHN5XUgkIZ7St32zvSCDVAzCdv6yfqKayy0LEFcowlLWwOKaXt
	2JDoG8lcprAbQCTTOJbr8XRKapF87x2/W7P5dn1g4JAfGvPHN0RtYBR+iWhXTTGpEQoM2VZtSAo
	ro57k3pMzFOXgT5OPOwawIZytKYr3nfUHNu5Ps/7IpwUloDNZxCj+YeBTFjcRwljuK2RbOckdT2
	Udi1iFXzIgFCWIs4PXKyrdMag3J+eTyNerxS1dDb5GgcZbYgaOwvI1/fPZYGx4M6GHjIw5/HSgN
	XVaMuZh36Jrz7pRKkQEu76YirAgwJIn5EkynkTuTvHPQO11S6B802SIHyEas5pD3krZ1KDNwu58
	uxyLhY9s8N3JpmAdx/qA9XOHwWas0ExC68XXGhp6e2lwqP7DK+7nYqkqEK0A7IJdb11yT5PZRPy
	7L6zkItEy+4XjNbIM0ZIB2niH/yozxODXFunK9WvLZikfM4zncIweO58H7VbRi0+CcAvKFPALrc
	CAvAqUS/F4DRroOxkpYMSmNgbbe1XQgBlgWAL5eGJxYiNUiUDh3IE4atM83vGAnQ/0llZIlMoCB
	Z8VvfJrpySmevPGzfywsTOihjMUM=
X-Received: by 2002:a05:6000:40e0:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4f005ffb7c2mr15874646f8f.26.1798122915933;
        Thu, 24 Dec 2026 06:35:15 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:15 -0800 (PST)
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
Subject: [PATCH 3/6] ASoC: renesas: rz-ssi: Set substream in startup/shutdown and sync IRQs
Date: Thu, 24 Dec 2026 16:34:44 +0200
Message-ID: <20261224143447.519469-4-claudiu.beznea@kernel.org>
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

The stream's substream pointer is currently set in rz_ssi_stream_init() and
cleared in rz_ssi_stream_quit(), i.e. on every trigger START/STOP. Clearing
it on STOP while an SSI interrupt may still be in flight can lead to the
IRQ handler dereferencing a NULL or stale substream.

The substream is valid for the whole startup()..shutdown() lifetime,
so set it in rz_ssi_startup() and clear it in rz_ssi_shutdown()
instead. Before clearing it, synchronize all SSI interrupts (though
rz_ssi_sync_stop()) so that no handler can still be using the substream
resources.

Until now, a non-NULL substream told the IRQ handler that the stream had
been started and not yet stopped through trigger. As the substream is now
set for the whole startup()..shutdown() lifetime, it no longer carries this
information. Use rz_ssi_is_stream_running() instead.

Since rz_ssi_stop(), called from the IRQ handler's error path, clears the
running state, take a snapshot of the running streams on entry and use it
for the rest of the handler. This also avoids testing state that can
change under the handler if a trigger runs on another CPU.

As a side effect, a stream that is paused is no longer restarted by the
error recovery path.

With this, remove rz_ssi_set_substream() and the spinlock since they are no
longer needed.

Fixes: 03e786bd4341 ("ASoC: sh: Add RZ/G2L SSIF-2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 99 +++++++++++++++++++++-----------------
 1 file changed, 55 insertions(+), 44 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index 2dde30a20b5c..a6b7c20f0c51 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -111,8 +111,6 @@ struct rz_ssi_priv {
 	int irq_rx;
 	int irq_rt;
 
-	spinlock_t lock;
-
 	/*
 	 * The SSI supports full-duplex transmission and reception.
 	 * However, if an error occurs, channel reset (both transmission
@@ -175,33 +173,14 @@ static inline bool rz_ssi_is_dma_enabled(struct rz_ssi_priv *ssi)
 	return !ssi->playback.transfer && !ssi->capture.transfer;
 }
 
-static void rz_ssi_set_substream(struct rz_ssi_stream *strm,
-				 struct snd_pcm_substream *substream)
-{
-	struct rz_ssi_priv *ssi = strm->priv;
-
-	guard(spinlock_irqsave)(&ssi->lock);
-
-	strm->substream = substream;
-}
-
-static bool rz_ssi_stream_is_valid(struct rz_ssi_priv *ssi,
-				   struct rz_ssi_stream *strm)
-{
-	guard(spinlock_irqsave)(&ssi->lock);
-
-	return strm->substream && strm->substream->runtime;
-}
-
 static inline bool rz_ssi_is_stream_running(struct rz_ssi_stream *strm)
 {
-	return strm->substream && strm->running;
+	return strm && strm->substream && strm->running;
 }
 
 static void rz_ssi_stream_init(struct rz_ssi_stream *strm,
 			       struct snd_pcm_substream *substream)
 {
-	rz_ssi_set_substream(strm, substream);
 	strm->period_frames = 0;
 	strm->buffer_pos = 0;
 
@@ -218,8 +197,6 @@ static void rz_ssi_stream_quit(struct rz_ssi_priv *ssi,
 {
 	struct device *dev = ssi->dev;
 
-	rz_ssi_set_substream(strm, NULL);
-
 	if (strm->oerr_num > 0)
 		dev_info(dev, "overrun = %d\n", strm->oerr_num);
 
@@ -470,9 +447,6 @@ static int rz_ssi_pio_recv(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 	int samples;
 	int i;
 
-	if (!rz_ssi_stream_is_valid(ssi, strm))
-		return -EINVAL;
-
 	runtime = substream->runtime;
 
 	do {
@@ -534,9 +508,6 @@ static int rz_ssi_pio_send(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 	int i;
 	u32 ssifsr;
 
-	if (!rz_ssi_stream_is_valid(ssi, strm))
-		return -EINVAL;
-
 	/* frames left in this period */
 	frames_left = runtime->period_size - (strm->buffer_pos %
 					      runtime->period_size);
@@ -592,9 +563,9 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 	struct rz_ssi_priv *ssi = data;
 	u32 ssisr = rz_ssi_reg_readl(ssi, SSISR);
 
-	if (ssi->playback.substream)
+	if (rz_ssi_is_stream_running(&ssi->playback))
 		strm_playback = &ssi->playback;
-	if (ssi->capture.substream)
+	if (rz_ssi_is_stream_running(&ssi->capture))
 		strm_capture = &ssi->capture;
 
 	if (!strm_playback && !strm_capture)
@@ -604,7 +575,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		bool is_stopped = !!(ssisr & (SSISR_RUIRQ | SSISR_ROIRQ |
 					      SSISR_TUIRQ | SSISR_TOIRQ));
 
-		if (ssi->capture.substream && is_stopped) {
+		if (strm_capture && is_stopped) {
 			if (ssisr & SSISR_RUIRQ)
 				strm_capture->uerr_num++;
 			if (ssisr & SSISR_ROIRQ)
@@ -613,7 +584,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 			rz_ssi_stop(ssi, strm_capture);
 		}
 
-		if (ssi->playback.substream && is_stopped) {
+		if (strm_playback && is_stopped) {
 			if (ssisr & SSISR_TUIRQ)
 				strm_playback->uerr_num++;
 			if (ssisr & SSISR_TOIRQ)
@@ -625,10 +596,10 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		if (!rz_ssi_is_stream_running(&ssi->playback) &&
 		    !rz_ssi_is_stream_running(&ssi->capture) &&
 		    rz_ssi_is_dma_enabled(ssi) && is_stopped) {
-			if (ssi->playback.substream &&
+			if (strm_playback &&
 			    ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK])
 				dmaengine_pause(ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK]);
-			if (ssi->capture.substream &&
+			if (strm_capture &&
 			    ssi->dmas[SNDRV_PCM_STREAM_CAPTURE] &&
 			    /* Avoid calling pause twice in case of half duplex. */
 			    ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK] !=
@@ -641,7 +612,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 				     SSISR_ROIRQ | SSISR_RUIRQ, 0);
 
 		/* Add/remove more data */
-		if (ssi->capture.substream && is_stopped) {
+		if (strm_capture && is_stopped) {
 			if (rz_ssi_is_dma_enabled(ssi)) {
 				if (ssi->dmas[SNDRV_PCM_STREAM_CAPTURE])
 					dmaengine_resume(ssi->dmas[SNDRV_PCM_STREAM_CAPTURE]);
@@ -650,7 +621,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 			}
 		}
 
-		if (ssi->playback.substream && is_stopped) {
+		if (strm_playback && is_stopped) {
 			if (rz_ssi_is_dma_enabled(ssi)) {
 				if (ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK])
 					dmaengine_resume(ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK]);
@@ -660,9 +631,9 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		}
 
 		/* Resume */
-		if (ssi->playback.substream && is_stopped)
+		if (strm_playback && is_stopped)
 			rz_ssi_start(ssi, &ssi->playback);
-		if (ssi->capture.substream && is_stopped)
+		if (strm_capture && is_stopped)
 			rz_ssi_start(ssi, &ssi->capture);
 	}
 
@@ -671,17 +642,17 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		return IRQ_HANDLED;
 
 	/* tx data empty */
-	if (irq == ssi->irq_tx && rz_ssi_is_stream_running(&ssi->playback))
+	if (irq == ssi->irq_tx && rz_ssi_is_stream_running(strm_playback))
 		strm_playback->transfer(ssi, &ssi->playback);
 
 	/* rx data full */
-	if (irq == ssi->irq_rx && rz_ssi_is_stream_running(&ssi->capture)) {
+	if (irq == ssi->irq_rx && rz_ssi_is_stream_running(strm_capture)) {
 		strm_capture->transfer(ssi, &ssi->capture);
 		rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_RDF, 0);
 	}
 
 	if (irq == ssi->irq_rt) {
-		if (ssi->playback.substream) {
+		if (strm_playback) {
 			strm_playback->transfer(ssi, &ssi->playback);
 		} else {
 			strm_capture->transfer(ssi, &ssi->capture);
@@ -803,14 +774,52 @@ static int rz_ssi_dai_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
 	return 0;
 }
 
+static int rz_ssi_startup(struct snd_pcm_substream *substream,
+			  struct snd_soc_dai *dai)
+{
+	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
+	struct rz_ssi_stream *strm = rz_ssi_stream_get(ssi, substream);
+
+	strm->substream = substream;
+
+	return 0;
+}
+
 static void rz_ssi_shutdown(struct snd_pcm_substream *substream,
 			    struct snd_soc_dai *dai)
 {
 	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
+	struct rz_ssi_stream *strm = rz_ssi_stream_get(ssi, substream);
 
+	strm->substream = NULL;
 	ssi->dmas[substream->stream] = NULL;
 }
 
+static int rz_ssi_sync_stop(struct snd_soc_component *component,
+			    struct snd_pcm_substream *substream)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
+
+	/*
+	 * Synchronize IRQs here to avoid accessing substream resources after
+	 * these are not valid anymore.
+	 */
+	synchronize_irq(ssi->irq_int);
+	if (rz_ssi_is_dma_enabled(ssi))
+		return 0;
+
+	if (ssi->irq_rt > 0) {
+		synchronize_irq(ssi->irq_rt);
+	} else {
+		synchronize_irq(ssi->irq_tx);
+		synchronize_irq(ssi->irq_rx);
+	}
+
+	return 0;
+}
+
 static bool rz_ssi_is_valid_hw_params(struct rz_ssi_priv *ssi, unsigned int rate,
 				      unsigned int channels,
 				      unsigned int sample_width,
@@ -903,6 +912,7 @@ static const u64 rz_ssi_dai_selectable_formats =
 
 static const struct snd_soc_dai_ops rz_ssi_dai_ops = {
 	.probe		= rz_ssi_dai_probe,
+	.startup	= rz_ssi_startup,
 	.shutdown	= rz_ssi_shutdown,
 	.trigger	= rz_ssi_dai_trigger,
 	.set_fmt	= rz_ssi_dai_set_fmt,
@@ -992,11 +1002,13 @@ static const struct snd_soc_component_driver rz_ssi_soc_component_pio = {
 	.open			= rz_ssi_pcm_open_pio,
 	.pointer		= rz_ssi_pcm_pointer,
 	.pcm_new		= rz_ssi_pcm_new,
+	.sync_stop		= rz_ssi_sync_stop,
 	.legacy_dai_naming	= 1,
 };
 
 static const struct snd_soc_component_driver rz_ssi_soc_component_dma = {
 	.name			= "rz-ssi",
+	.sync_stop		= rz_ssi_sync_stop,
 	.legacy_dai_naming	= 1,
 };
 
@@ -1090,7 +1102,6 @@ static int rz_ssi_probe(struct platform_device *pdev)
 	ssi->playback.priv = ssi;
 	ssi->capture.priv = ssi;
 
-	spin_lock_init(&ssi->lock);
 	dev_set_drvdata(dev, ssi);
 
 	/* Error Interrupt */
-- 
2.43.0

