Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706212;
	b=VVDZaxdM2AA+vpY8zSI1/IR3uJJzmb3ragsS/+JsQJjRXY1IeIZrAT+SBKXpJy7+7C6h
	 CsoIS21z1UrHBzh3gR59k1qi3JQXAuwDmeOi3FtYmS+VNnTJMTx+IAtCAtVy4zRkqxehU
	 kmwoCtxMlGymOEBgMDtIK288AD63zh+udnISw/fuAj93OpIFYZATCd4UkD4hWPZgH7hb5
	 XflFK6mwORAfTao5I2Kyeych7x60L11IQcveTNIgYEVmYcjIht+YhYUQjN1Nt/aF+3LhG
	 UBC0jUffPZRp3fve+6g9iWF57POsPwgLug0CRVnAICwH2lTNImEhnoUX4mBdKEZHfSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
	b=G0IVB0M1al8MS5MD0oT+0GVJF9PNAM/LJSr43RLmVv9LHeYto1RXp+wK8MlQxkr+NKXw
	 6M8Y9c3ft5yfkmJFXhPrbhKZWrj3wS+CnkI1KT1vofbDnlHyz+TWGnyGqq/Q8GrG12FfN
	 LQoeNVJb+eH2RxwatyIuxZl1x5gQhOyDVB//aM0+MIBDtCcqLB/XfRYAHT6zx53EECYHh
	 ZLlxaP31ZgqaHrOEGHGuaR0a35ll7ZG/xp4+3CPNPHhh6nFg965CvedZwGBkqmVmz6MqI
	 xnudkP1gbcNiGz/0eyFqYhNAlfNrrACJP1+A9XilXAOPgtU4xjFsSH0s7HborxorNyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJKD47IC;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAC3606A336
	for <linux-renesas-soc@vger.kernel.org>; Sat, 19 Dec 2026 18:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAC3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJKD47IC
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1622330a12.2
        for <linux-renesas-soc@vger.kernel.org>; Sat, 19 Dec 2026 10:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706211; x=1798311011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
        b=oJKD47ICGWWFmRRHZd+idjlnPTO76tzTewVMsAhklK2kOTRdRTPOXbf5P3iJlJxwCx
         suY8FfBfHddaZdYr7+Y17brFkUFECIgpiRy+Y8PTT/1QAjzyBXG4zDqciqUszTk9U/Vr
         xo4jKeUztUSNhWatphPrlT1ajGET0KOR7ISUDtNq9LaK6aVKBuP07n/PSOJi/F29vluN
         5rWS0lXDtQnG0VaOpBwA96slmIra1kAYYR93yQjqAAKW6DnNEsjHfg3lRxkot68UyIkl
         /tBglsgRBtNS9s03BZJ1W8Xb3JMe32E3lftF57VbPETJkFHm0UjUN/7LHNnlzJe1siqI
         R7sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706211; x=1798311011;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
        b=IlXyYorznhdZnHxN68Ww6exaaeSxWp3lHAbGOq19wMmwQhoSV6S2qPutZ5R4VQV/b2
         +tJ/xWN/I/EEc93JLE5mKpJVPLJr4d5yeT7iL8OkzIr7c4FSxb0ln9WINKkP3oz5VChJ
         WKFzulaMJAnIAgNaMPdaE1w3pNvwpf9V/Codkxc+jtCWyauicHG77HWqBTAWtFw7QuKy
         C+0nzDKSpD2CN2C8EtYm0+czW03ze2mdqKkg+a6hEY+J3Dar+xBRu1UGwS64pgsZO9b7
         QphxVRzLxZ5AFIH60AiI+qdvgDPRrd7VWYw3R8JDDWCF8Zo+23ED0qvEG2LB4eXnRx+d
         ReFA==
X-Forwarded-Encrypted: i=1; AL+hErHkG7CrMKlDtVqU2mx9vqX5x5mXpFmK8bc9oDKq2B4CHgqvo5AZv0T3uBcA2YsExsZ9p7PVJwRaUWGnaH1nh9PYgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4aLh4j+Geqo9iMIukqN+R2FrhslmGwUWuwg4BajwkS8BZpseV
	EFi2NJ7rF+M1u1reNe2Ah//TxEVx1jWk7pNXf7Y7kpbSzIY9s50wV9F8
X-Gm-Gg: AZFdTZeXZYhmtf1RHP0AaJCNWMn2/Nn0ezCFpXeUj6mOEjeRgbhMrcEp1jSNhz5gpyU
	+MSz6PYAkazou31g5r3jm1IV0qL/MPJEMrvJO1wBC5D1PTyYj2Qyy91PKCBDiANL+e11xIC014L
	cSdukA9D1aDvEfX8i3lppyTJ5rabBR3kgJg4IkUgJ0fKshysYsNe+Jjpm59ksIAFjs+w48ltg0E
	kjkthSCUXW983dwekh4kB1feFhwUPIt6XEhhLZTU/hnrLXtC4LRPnKDvg+K95kaCB7kmwk9AIlM
	SG++R873aNvRdikMbTCc2TncWJFV6QJ7x5amVLoTaGY1EMzYyVNJ3+/SjYmqEk1gSMwy4ME1AXb
	LGGWG722dYmUA9vxEGKNfzSE0xkqKiMbUouNx4SFHEMRqMSLpWnxwE7XeWR4VdSGCdT7IdrW0ah
	LPe6DGH8+AMkvCORwfelQh58+hvtRrFwl9khvOEbjR27XYGSHouw61b3HfFAtHpaeQH6PUQSwGp
	n2vM+YhFq1ZxhqfwFZDsF9X3OTNFF17k0hGnnQa7Nh1EUL9B6H0+H/O9+kd2i7T15f0hTVLXB14
	/0DxZDAMR+ID5EPSp6thvOiJnpTShRnrs1F/zC5k3iEmt6wVMsibyWBa73Bs90XbO0uSQj8V1B+
	XL8V3rkrtR/pv5PeOgdVOoKQPfjsx
X-Received: by 2002:a17:90b:3c8b:b0:3bb:6668:32cc with SMTP id 98e67ed59e1d1-3bb66683d35mr452856a91.47.1797706211284;
        Sat, 19 Dec 2026 10:50:11 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:10 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
Date: Sun, 20 Dec 2026 03:49:49 +0900
Message-Id: <20261219184950.913310-3-hyeonjunhong330@gmail.com>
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

risp_core_job_prepare() limits the number of address/value pairs in a
parameters buffer to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16, counting 16
bytes for each pair. A pair is two 32-bit words, 8 bytes, which is what
risp_conf_dma_prepare() writes and what the VSPX transfer size is
computed from. A buffer holding 1024 to 2047 pairs is therefore accepted
when it is prepared and rejected with -EINVAL when the job is prepared.

Use RISP_IO_PARAMS_MAX_PAIRS so that both checks agree.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
 drivers/media/platform/renesas/rcar-isp/core.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 586a5adbedfa..d62bbbdd8847 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -274,12 +274,8 @@ int risp_core_job_prepare(struct rcar_isp_core *core)
 			u32 *params_buf = (u32 *)buf->vsp_buffer.cpu_addr;
 			u32 pairs = params_buf[0];
 
-			/*
-			 * Check config pairs not larger then buffer.
-			 *
-			 * Remove 8 byte header and each pair is 16 bytes.
-			 */
-			if (pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16) {
+			/* Check config pairs not larger then buffer. */
+			if (pairs > RISP_IO_PARAMS_MAX_PAIRS) {
 				ret = -EINVAL;
 				goto error_return_buffers;
 			}
-- 
2.34.1

