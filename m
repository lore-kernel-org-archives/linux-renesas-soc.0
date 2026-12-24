Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122916;
	b=plIIBnwhJZW0FxgkWgoJIhsMevAIuvu3Bs0gO0gAOb2wTrcYoxCkmJDauMPno5vo2yhm
	 88KD7GQG4pTvhCw2o6X2vqtqPNyVNsbqp3oWsCzeioJCZLV/b00hJ+j42qDmJC1soFJpq
	 TFPO3Ka1S+uJ8uwB0bMDAl9vVuuM48GVlWmfoy2h1ziaTqx2iSJDNPPlgKkN8U/dP1j+F
	 neSlRBKS0dlx5HeZpr0U9KZ25G0qnvIXae2WSOVOq1cVGWSr8X1lAFwkKps555fTjAKcm
	 vz/q3VvD1Aultdy9Mwjy4tnVVgIgCWsCaSVmlAfFibtE0ju++5RjDloA2y7Z9pUHWWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gHfppwhMhSjJZtpMRt3Nn0yyojv9g4xJykqxoy1MTqA=;
	b=41GCFQWJP1ifJ7PTw3OsQjkDXxTQT193zovmX9BFB7LOsPkYvk/QchxR5yR4PIAjJI4Q
	 h8+W3h3ViwT6JTH7mqUKaemFcYNkge3JgJmWI5UJOmP9q6jvqynu62OKCyTPWXb6vBuJc
	 w5HNO9/IUGROJJlANuK7QhY17vHjYQj5pTlFvjogPDiAsH/Bv97XMrQk0F+vi+BDZnkwv
	 KJj7AWQ43jf6GZXeXMCwQGIVGRiCWUtMCIXDshuUO/YcBkwz6BCcre9NaUEFwDuy4b4Lh
	 xsTh+24yPYXAjG9Mj3dtKzNr8r4RWm0zWA1HWjW2P7Q+2jHRZb8uc27+2SRDre3m/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=j4+tdXDf;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9385606A320
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 14:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9385606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=j4+tdXDf
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20053115e9.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 06:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122914; x=1798727714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHfppwhMhSjJZtpMRt3Nn0yyojv9g4xJykqxoy1MTqA=;
        b=j4+tdXDfLe/kfw6umq/BBh5zQD5vlhuOmB+gI0fOM57esulvJzP8oMXor9ZR9JMmdN
         PfK4M2Gt1soPn9iwK1GN5QoLfVBqQ+afjMIHpGGYNNqzuY2XFjGvufay2cEZYRJO1w5C
         tWnxfEsu00Cj1DUHIT3GqYJSWWGE7HuH1nkYF9eehKWlJaqS7jLmdUXl+1t5E//kpg8W
         kVN1ncsj5u6V7C7XkbCLwpeeouce3l1dQdv1byOT/GhrhAbz4M1wwPp4CV1PPirYwhYv
         26BR2QeKXLgAjO4UNxQaavbAsDtyjewmJpH+TRsEcmVNcfU61uqVyae7UM3GSUxd1It7
         RcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122914; x=1798727714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHfppwhMhSjJZtpMRt3Nn0yyojv9g4xJykqxoy1MTqA=;
        b=ugokTdrNkot+7y0zgk5T1GvDt57yegP4XgnDCGBgFxxm/eZRZJzHMNca58SS6TF8bD
         7Iuy7XVL7WkatF6zvRiL2frQRcVagLzA7AgffGPeAcBs8zCpAgQgJm/F1PWHDPznj8Ly
         G+BnGkRuEcqDFwNKti8nX52EOlvtqIZmPz0Z8ZEXGCFCLlNWAdUd3V3eifSoRv+IYZs5
         76jbAwD1/8Q/snq5f/85UdBn4gAUcZ0uAWYQsOXL0/34NTwLe9rXDfmzm2RQpXSq0Dfm
         6mFFY8fQL8/08t5GdNQ61TTaByJy1cKez+A6fBZe91JASeYZr9iyUjK5kRIycoDyAdIY
         aHig==
X-Forwarded-Encrypted: i=1; AL+hErEmkGfQzx+BAjA0xbL70t8k7chITnZQR6EDOr7HkQzjuiU52YgDN0xPpsbnzxIz/q6yfGWVSV4qxeZ1W179rihTZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEY6nT1ITJdIu48zzrEJa9Gqt6BDUY6PNUcSw1beI4RzpOOoJ82
	B/7z8h+fPAIyDEy/expq5KVHUHogAc8/RpBAwIWr2NBzBFPaTdMH95kr7kdh5FBclaA=
X-Gm-Gg: AZFdTZcyNFP9LhJc+oVGszwDH/wi6PaeUYvpQ4fgaL3UgKQvIote+A/a+K46I3t7gze
	0KaMQFqJA9YtLMRCjIpgppJ89NaRj7Gjg4D1rJ4PHjupMEYNeXogK7UZNziNQ8YDGcEfM8ZuQZe
	EMGtvEDVJOA4flUrQvPp1hZUyIdM5Tt2gGn4Sj4FqvJer28SmPz/EBQq+WPdFZL3aqHiuJ+iQok
	zKrTJaHz6kb2jTHcdnpLOx0AnTSgi7/tdDUS7QMN6e3uppU24aBPo0xkFxqWocuCq6Us4UzQI0e
	V0uYkJb+3gByya9D5o0Acz12LerOZwnABLnocn2p53MHHZt4hfxA2XUADdjdt2Q5jRwY4y2+BQZ
	3U0aVzykq9TqhjHHcDnCuR6J6qZOcTPHaWO6tBb3NDoSbeL1aysgiDJH8Y9t9NtZTWz8r0JLZQX
	ftZodl6knf3hV95EpIqOiw/JLUiK63NllVerJrKg5RloBVrlxhlnNJWsf34qo4NTWRJ4gJKP3vN
	c9M3WJxjb/qvOn7JNaNZJidgE129B3Gmm9CKtW1fxa+SG4927giLF3RksWHJybAM/RmoaRx9qdi
	DlOaQC7VWyX15B+7zASVCCzQKRs2ZpQ9z8rDbpiJxEKbJjqdlKKt4d1SOpWACLmtrgRrg/oms/5
	gkEpYacR2lzU4klAr2ZtXaI6+od0=
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr146974555e9.31.1798122914205;
        Thu, 24 Dec 2026 06:35:14 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:13 -0800 (PST)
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
Subject: [PATCH 2/6] ASoC: renesas: rz-ssi: Fix period elapsed reporting with a single period
Date: Thu, 24 Dec 2026 16:34:43 +0200
Message-ID: <20261224143447.519469-3-claudiu.beznea@kernel.org>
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

In PIO mode rz_ssi_pointer_update() reports a period by comparing the
index of the current period, buffer_pos / period_size, with the index
saved at the previous report. With a single period per buffer, which
rz_ssi_pcm_hardware allows (periods_min = 1), buffer_pos always stays
below period_size, so the index is always 0 and snd_pcm_period_elapsed()
is never called. The application is never woken up and its read or
write eventually fails with -EIO.

Count the frames transferred in the current period instead, and report
a period each time a whole one has been transferred.

Fixes: 03e786bd4341 ("ASoC: sh: Add RZ/G2L SSIF-2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index 8bdffb48df4d..2dde30a20b5c 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -89,7 +89,7 @@ struct rz_ssi_stream {
 	struct rz_ssi_priv *priv;
 	struct snd_pcm_substream *substream;
 	int fifo_sample_size;	/* sample capacity of SSI FIFO */
-	int period_counter;	/* for keeping track of periods transferred */
+	int period_frames;	/* current frame position in the period */
 	int buffer_pos;		/* current frame position in the buffer */
 	int running;		/* 0=stopped, 1=running */
 
@@ -202,7 +202,7 @@ static void rz_ssi_stream_init(struct rz_ssi_stream *strm,
 			       struct snd_pcm_substream *substream)
 {
 	rz_ssi_set_substream(strm, substream);
-	strm->period_counter = 0;
+	strm->period_frames = 0;
 	strm->buffer_pos = 0;
 
 	strm->oerr_num = 0;
@@ -442,7 +442,6 @@ static void rz_ssi_pointer_update(struct rz_ssi_stream *strm, int frames)
 {
 	struct snd_pcm_substream *substream = strm->substream;
 	struct snd_pcm_runtime *runtime;
-	int current_period;
 
 	if (!strm->running || !substream || !substream->runtime)
 		return;
@@ -455,10 +454,10 @@ static void rz_ssi_pointer_update(struct rz_ssi_stream *strm, int frames)
 	if (strm->buffer_pos == runtime->buffer_size)
 		strm->buffer_pos = 0;
 
-	current_period = strm->buffer_pos / runtime->period_size;
-	if (strm->period_counter != current_period) {
+	strm->period_frames += frames;
+	if (strm->period_frames >= runtime->period_size) {
+		strm->period_frames %= runtime->period_size;
 		snd_pcm_period_elapsed(strm->substream);
-		strm->period_counter = current_period;
 	}
 }
 
-- 
2.43.0

