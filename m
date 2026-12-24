Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117480;
	b=chndzM/gS6XdVMxtYkD9XGwgYnG2UQGhFT3niY+35F+d70kDRBEYLIJYs7rYNfSe4lO4
	 WR/3kD2wP8fLvD0tjhCQrTukRIHONHYD/ByV0Q2Uy+N39jLMqF5rGjs+rWJkYJU5Jud/0
	 ULsBXIyT3impXIC1tCYXAiUUdnuE9R/XideDtKhrsAR8+jd6Ae5yzakjQrrQqVXmdbPPL
	 GIR4QfvbCeV0QIintvzaTA6G6Y20nVTSR0vqRK9x1OUQrOP1A/60LW16p08xyZ6z7/R47
	 2gvMORr7H+cxS3HWx8s4KnTKMW9q3GpEdeljLYll6O2BkVYpZ3tUDHaCGDbPBvENPjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=weFrjEVWRkwoy7QmMCfeV/KXI3cuxGRoNuciPncx0N4=;
	b=Zh6eL1QtzsUE02aFvovwqHgAoMbR8y/oPEUkMhnpHMaDgUxB+FXXInOmOe8pFl9NkTIw
	 GTwNNbUM7FHPKxBrktEkKEIbE2F+xw1dcUHzQUL+ab5H2v+cK9Vdz08YnQSNOH1j0+KP9
	 3T5+GFXcTKTgtkS9z0nKIsfh+rPYPvoQQ54cYwLCLbeYwM1O+u76esha2LEeWQkzLOquG
	 OE2rBscCcCDxhgH4O1KOu7rTfupkPSLjBhHv3+5nPfdVmhJZkZByBs41PCElxRPxhYt/N
	 eKzfYxSgeB5kFXcgTOUt3O8SxMOc6RBullRVtmDgyj6YFNQSze4tp9C75Jh2t8mhBxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=NtthLOg0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95048606A31A
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 13:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95048606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=NtthLOg0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so20791945e9.2
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 05:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117479; x=1798722279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weFrjEVWRkwoy7QmMCfeV/KXI3cuxGRoNuciPncx0N4=;
        b=NtthLOg0yOlvfgVISS2lB6uESCWFZsT3Vv0zwThliIRLgRFzBNk268x0yj1oj7q23c
         h8Gu2Jil52w4EDSTmGj/vIzNZK1ogIthXKnjLCW+4j7PavJwGi3Zmpf+vh40rvYRR5Xi
         /onnRFuxIJJQI2UT6PNImGmO14Wr2tkMFVzg7YC0+m7/jh/mUsB/Rl8s2qqiTf+nKNFk
         8x0knAASr4SBspiacpPYZWuVTjzpVLyZ1m5FTgdZGCHCSs3CasWyl7kaGVt1DILChpYx
         BwFFPY6PZl4/UPesxR6tD1D/jnOr4EVqa4Dv3LZt9F4rpnza48OusJYJjxNbwT0dPI7Y
         dyvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117479; x=1798722279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=weFrjEVWRkwoy7QmMCfeV/KXI3cuxGRoNuciPncx0N4=;
        b=ppYT5anghZgqFEA2aEmsPzqtWCtzhLZm3YvN7HKhAvICzrOqGaG7VywTrraAmjm9xJ
         UFDzFPZSMnEe/t36yNmV4KQA4s3DinuzyYVvoAR+vJomsM2PFo8Ei5HRZGygBUEX6H88
         INwWlDMTlf5lZ//ekD+4WchTbP80Bj5In7t7kt2BJcSPFVtmTvlA8uYc6nFmbYPgqSZX
         VqHAiRFP9tYp5XJcIKSNuiYI7VFzKKPtYEUtj1ZYXN+davUczR1F8TBrJ+RcRKTzg/Ev
         D92jVespbaE6k/CmsVijtQcN+mPV/AEur41D26nQ0aKyFnqUjZHnQZ+r8tk56nzEty45
         dZMw==
X-Forwarded-Encrypted: i=1; AL+hErFdTUSQ4s+YEKUGWdun0szSDE7zx52RgWqa/LlpGCw0fXo+qkUhAzOdOCOSpcmYrnvu+tzc+3rYqQoKky1SvAv25w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFFuIbPqOSFx5IsfiYv3l2pd0hlie3V39MaLJyCGw5L2dmnpTR
	/tlPnghKbGXES0ZHzmMAsRowCaldFmkBPmkMgBZt2f77IHdWjujbMzAOJpTNGFc0R/I=
X-Gm-Gg: AZFdTZculXleIMk01df1nfkcgiEy/pd/8Xa9JDv19K8gH7ngVNr6ydT59qJnHmsdVmm
	nWSZvYNRlbTLSfxAMFaPnckfL9afaGtFPAMHoc80TQKZ7dJHOr0vmKZpgRJgPW4KWgeiLma+Ql0
	zbmnPrMZlyxuEqBq9vM/vbBktMl9BBiTZCvRJRF36Aafb6uxY5v3TG/xocYUgYqDR76QGlwqjHC
	M0ODEGhrBUwf/gkXFY1TBRaQekR/ni94uk20K+nCPbtR3/9R+uhi1jadOPZcpzAtvgDGzIPzWzQ
	hJMje8Ud1HXyJs8zjwvTDve0zZ26uXAaEcYhiN5ZZ2IvAtzQagDba+tVr7kB+xWt8e8ndf+eFTv
	pKsv1Dp2KpQvlcWIe9uprbh/abkxTigFtD+u4sPGj0rVTMB4TAdsuPFl+dBUiFPL3hgaEBd3/wX
	Z3YnSzHt7YwzQpVCD8zaxiV9SU0KY2wraseTfgFvAX6HvZFJu4oD7FKjwgyh3l9pf9QiPJw0Pdh
	O6RxqjZEOdNYCf+fI1khPX9IoVNVCrHE9v7QypzxQixMZ2kHQ9Yzq3yC90I/BN9Ac0ld+6YU0K2
	bik10Vk4xgGb9C2CLapScczstgIGSRyzk4gZiTA3EnUJpiLwXuCYhifUbKUpW9EXiTkf9KR5CzD
	5YIwUTaELY4n0T8m78JEM/i4ezbA=
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr174801425e9.24.1798117478984;
        Thu, 24 Dec 2026 05:04:38 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:38 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 2/6] arm64: dts: renesas: r9a07g043u11-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:18 +0200
Message-ID: <20261224130422.481754-3-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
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

Add GPIO8_CAN0_STB and GPIO9_CAN1_STB defines to document how to enable
standby state control of the CAN transceivers on the RZ/G2UL SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
index 8e0107df2d46..8213c05176d9 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
@@ -17,6 +17,20 @@
 #define SW_SW0_DEV_SEL	1
 #define SW_ET0_EN_N	1
 
+/*
+ * To enable CAN transceiver standby state control for CAN channel 0:
+ *  - Set DIP-Switch SW7 to OFF position
+ *  - Set GPIO8_CAN0_STB to 0
+ */
+#define GPIO8_CAN0_STB	0
+
+/*
+ * To enable CAN transceiver standby state control for CAN channel 1:
+ *  - Set DIP-Switch SW8 to OFF position
+ *  - Set GPIO9_CAN1_STB to 0
+ */
+#define GPIO9_CAN1_STB	0
+
 /*
  * To enable MTU3a PWM on PMOD0,
  *  - Set DIP-Switch SW1-3 to On position.
-- 
2.43.0

