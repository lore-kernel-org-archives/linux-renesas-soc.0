Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122920;
	b=VsUOcPbvZyZu+KRArlBSLWyo4OWRpNb0HUygPA3nI2eVoDNE+NBu/4Dwtu05Ib2EDZFW
	 rSq++t8bhC6gYu4GQO7+q7qIRyqazRdrdrw1AU5dOIEFcFnt25nyfr49oFROi7i2H7Ocb
	 ItMWh8fBxAJYVgwK1jn/Qg7Et5wt+7D09d2nb1jg4guXiTObTwbDY67TBOFRg6a1PF5Lv
	 +wHPkSiPQLylnG8dtqWUqJMr0+T/GDuY2KXWhitFB63JeeXXfd5GnACxKdSarGqR2iwYg
	 dMwqZGrsOicyDSLvEZq4QZCp9lZw19C4W4bqi1OdyCMAhFx/RDruPVxQ/ptxfqFnPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w9gGwxUmVcl4uxm3dcTbN7ftlFJro9fP0cB0EGbxXgw=;
	b=prXQVuu0lC0ftocLb4uIEtwU5jJCp+4qKHAbqkBIU6FBYl+MGBg7ue47kQTzO5Mvq+sO
	 eNKYY6PeDx0j2dMH3386Te1RNnYRd6OtPA4rIr7LNDaD/LxjQ4N5z66bAh6d/bSCIJOwL
	 4rveBmB60H7fUsrhpoYidGqTTdjobSQAvndZ7q5xeGOO3WgI8sGP5s1TlkFwkwbOf2LFG
	 hcLScJ4BSAQ49XFm+bnQi7NbmszIpWQJS1/fll1BmSOR3g+qRGr4IiOrYewzq9U8HCx1W
	 ywO9+3SNP2ZsyvvhVJPjIe9Aj022Y5nynVwoKdJLqeyevtJH9rVdOat4pSQjjw2GoGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=TpziLzw+;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848F3606A327
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 14:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848F3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=TpziLzw+
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2260211f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 06:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122918; x=1798727718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9gGwxUmVcl4uxm3dcTbN7ftlFJro9fP0cB0EGbxXgw=;
        b=TpziLzw+1g0v9vREO3Qm4ExaXv/DLDeu4dv+jctKkWmSAtfezBhj4aCvvsyS0inWgz
         ISZHkhxj1ZHJmdNdjyD/FBYfDY14HkurE5gGL7nR099IbzZaSEG6KYSKykOAZggLkN4e
         qVq26aLbfTNPO2FB0Hdczt8itc0PwsQi9qgVHd4PO6cDcP/o/kH7ZUNj33gDUu+MNct1
         HBYJiOhajPz61R+gURgc6fYSB9xRpu9adC0ys45mW+KEuwqvGvEdr860Oc1TQmLeK1Qc
         u//i5G3U+Or3Wiy/JWhXThQlEFx4mHcjCebp7XmhOnpUKIgYYrmRBrbiMu0QBkBkUYMA
         m01A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122918; x=1798727718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9gGwxUmVcl4uxm3dcTbN7ftlFJro9fP0cB0EGbxXgw=;
        b=a+QuIvkG3d48oDgyJZ0kDHwlFOga/3rl+JKpePI7DIU/vs2er/iy3aPKfx0Sd+I1ZF
         Ellh/GnqtlF5kzirfM1WfYDTwH8TYd83+UBLHGQQfBVNNrqaVA0RHIwvE8UAS+oUhbwT
         jhr1+PwTPfURgCKt7b50pI/eS8qIag8reDrpATBKhnNu0SX0D+268uQ+hozLipUnsrAB
         TEmLR7l/EdF4zPkgnOAxvD6/xFZXygPGk0SiWrLVPLpBBJgUkk0tAUu897Z/CSh54YDV
         W6AQgskjKmrGWTNo3/CukUqtwmY0Qr+nBgHWZj4Urs146QdXtc7fAWhJyrjtlF2DfLyr
         fsig==
X-Forwarded-Encrypted: i=1; AL+hErHo4UCG7a9CiPzPZx5byq7yVTMpjH9sq9Ls7c8aEXLa2JrywOXviTbX6MI7d5KSj7dHVGWsDLOP8sMQsUerCcS7UA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfI5GTB/ghqNZDEVSxC8HxPCjgq59LCUs3zeQDGZisEQe6b8XT
	nIOaKyeeh0jzfODTMKperNWjJfjSvp1Se62FbQYttqjY6erJz/ECLOdo6dqCpKSjayU=
X-Gm-Gg: AZFdTZdOA5dLGm/4M/vnNhCGddEvm9EIMxTAaSsD8yKFT87iTg077YQcecAC4pFZzfQ
	6wnDokHV3dtntg8Nd3csVP0PlkDAsxFNnyb1enKotiStPjwkXfTWbtrh1gyzP7FUMqsdh46Sp7S
	uWlXmaGM6F3bO7sbjKuPnUOOHPqDwjFGCuN7QRYAFxeVJyyVhO4cNWy2gjRCtonkkN9DKqVudLj
	YD1baAr/w+apG0BgBRn74z5qcNYUki5tE7prfGYSp0eDt7jbtjwEgVeqE4bkR1UH86w0AhqOpy4
	yPFggKGIyQeN4eWR0PU0ldosgkefwGYpQAnaQUs0zz61rbicdMgm40wipNeXp3jgsLTAdfRJ7cT
	KErZ6Rfv2Fa7zc3iJfOJRM9nRUL8hr1x1hClEbDozveXDuMjNZjwFlFrslfwbS1u5iWEZGQtY2i
	5UAB/MAXIUEm7dBVtFoSyBemnMLbIOLFKmmf6aD5VKyGMwUK7tAU+4NXtuJuz97dgJfOjcTuYxb
	apbTzTa0OIQtKvji4fEgu7KfnGcBOprvf1G8ckDAKvjHNHcRr3Mpmd3a3xcDahwXF5KWQux84dj
	S3YEHaYW64oTwOnJd4V/nFCL5m42f6VZZj+eVIjEJLlSFu/j6P61QBsRJDrcyYfH/xdkHbgovhr
	+UkCThhdyVRdtFR/sH3UeS0Rlglo=
X-Received: by 2002:a05:6000:26cd:b0:4f1:4e8c:495b with SMTP id ffacd0b85a97d-4f14e8c4b20mr4686421f8f.14.1798122918004;
        Thu, 24 Dec 2026 06:35:18 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:17 -0800 (PST)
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
Subject: [PATCH 4/6] ASoC: renesas: rz-ssi: Set DMA address width per stream in hw_params
Date: Thu, 24 Dec 2026 16:34:45 +0200
Message-ID: <20261224143447.519469-5-claudiu.beznea@kernel.org>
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

The DMA address width is set in rz_ssi_clk_setup(), but in a full-duplex
configuration rz_ssi_clk_setup() is called only for the first stream. This
leaves the DMA address width of the second stream unset or stale.

Set addr_width in rz_ssi_dai_hw_params() instead, based on the sample
width, so that every stream gets its own value.

Fixes: 9fcaec81ac56 ("ASoC: renesas: rz-ssi: Use generic PCM dmaengine APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index a6b7c20f0c51..43d12f4d6337 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -210,7 +210,6 @@ static int rz_ssi_clk_setup(struct rz_ssi_priv *ssi, struct snd_pcm_substream *s
 	static u8 ckdv[] = { 1,  2,  4,  8, 16, 32, 64, 128, 6, 12, 24, 48, 96 };
 	unsigned int channel_bits = 32;	/* System Word Length */
 	unsigned long bclk_rate = rate * channels * channel_bits;
-	struct snd_dmaengine_dai_dma_data *dma_dai;
 	unsigned int div;
 	unsigned int i;
 	u32 ssicr = 0;
@@ -253,8 +252,6 @@ static int rz_ssi_clk_setup(struct rz_ssi_priv *ssi, struct snd_pcm_substream *s
 		return -EINVAL;
 	}
 
-	dma_dai = &ssi->dma_dais[substream->stream];
-
 	/*
 	 * DWL: Data Word Length = {16, 24, 32} bits
 	 * SWL: System Word Length = 32 bits
@@ -263,15 +260,12 @@ static int rz_ssi_clk_setup(struct rz_ssi_priv *ssi, struct snd_pcm_substream *s
 	switch (ssi->hw_params_cache.sample_width) {
 	case 16:
 		ssicr |= SSICR_DWL(1);
-		dma_dai->addr_width = DMA_SLAVE_BUSWIDTH_2_BYTES;
 		break;
 	case 24:
 		ssicr |= SSICR_DWL(5) | SSICR_PDTA;
-		dma_dai->addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
 		break;
 	case 32:
 		ssicr |= SSICR_DWL(6);
-		dma_dai->addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
 		break;
 	default:
 		dev_err(ssi->dev, "Not support %u data width",
@@ -870,10 +864,13 @@ static int rz_ssi_dai_hw_params(struct snd_pcm_substream *substream,
 	}
 
 	/* Save the DMA channels for recovery. */
-	if (rz_ssi_is_dma_enabled(ssi))
+	if (rz_ssi_is_dma_enabled(ssi)) {
 		ssi->dmas[substream->stream] = snd_dmaengine_pcm_get_chan(substream);
-	else
+		ssi->dma_dais[substream->stream].addr_width = sample_width == 16 ?
+				      DMA_SLAVE_BUSWIDTH_2_BYTES : DMA_SLAVE_BUSWIDTH_4_BYTES;
+	} else {
 		ssi->dmas[substream->stream] = NULL;
+	}
 
 	if (rz_ssi_is_stream_running(&ssi->playback) ||
 	    rz_ssi_is_stream_running(&ssi->capture)) {
-- 
2.43.0

