Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117484;
	b=bBpVm8yAuR9bzwhG34OgURPeSUTY2grn4kkpqX/d4LtR8YcrRtGa08bOlfGXHfIgDy2m
	 JTPnoa0h5T7mx35ktkd5my/0Fy3dgjPr7Gcjt/caVlEzyOZ5ZMq0Lwf7r1vKVTIzV5ooF
	 yav9+FFVVb0M94YmkI9ezlOx3oZGOIsHi/4TxAd0JwTyNVfcdJFHVkyQ2W70TBOGxd5II
	 zb2CCi2IDCAogMdWhTPLIPJjzxIoQsohF0lbLcYfz7jRHdcKDll5k7RQ0lvaIT3F5Y9a9
	 JTgSDs/Cy76riRS0C43FTUGSiR//yf4lyKVqjzvQhYza8l6+oLwVYIp39aCHrjN2U7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JWAj7n38Q71vCR1t98kzkLdk23+L9ZFW+qkgsna5wEY=;
	b=mPrFaJiDeD6knuLz/EM1uR+umrZd/9FZWBZTYugNkZknPexK5ajp+AbG7ThEksa0fu7/
	 RA6oS/ImHBmnmC4gZq6jo7KFRPNxRzttKlExAQ4v1GS0dvPk52M1tMj5Nd0hYJ4wV+1v1
	 PM0t0gCI3jR+k05Po38KK8s30M96PnNo2X2+noOzJ3JMJZSuWIKuVndeQxLkoXTbOldea
	 GAwgzhtZLx01XkwaKjaPz0+eYf5whb7Q1/c7DGo7OEmngDtzdenBfe/2V+H8kroryVEEC
	 pk5mX6QD3rnJrFwuqXbhj0OwnRFHvkNuwGoF/NAiD5ph6wHgooHLj9CogApTsMNPnaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=lMywCdLM;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C121A606A31F
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 13:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C121A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=lMywCdLM
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so20823945e9.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 05:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117482; x=1798722282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWAj7n38Q71vCR1t98kzkLdk23+L9ZFW+qkgsna5wEY=;
        b=lMywCdLMeXDzWFK2bI39+lbUIN9KQQt7Jke+HAXUtRHu3MBL1BDV8I9AzNSQ1uZBBl
         7Syvasgi9U5dpPHNlLSWwhL9fwF7RthyQlaSznddjR5/GGi0wKLfnTuj285or2B/6tiJ
         d/BGfS1AvEAT/h3Slb98Sr5TFdAj+KMyEQ7wWX/L46yzJUpVZJcD8jpvjddMicioqEoX
         JkzVvVDzjXPFigXpBEl0MZ3OsPWaDDJBH5bnAmgx9O/9T/3HBfVU1k33kAdsqf9p8faw
         MuBSbNKmXgYNfjI8lmpGjnx2TgAQ+pZxyUTk/0yV1AlxQzcCsEhw6vunTZi3BvgaGWrP
         rD8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117482; x=1798722282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JWAj7n38Q71vCR1t98kzkLdk23+L9ZFW+qkgsna5wEY=;
        b=i2KeykgBSmNjp3Su69Z1f2NN95Sskej6dzSPPXG0DNVWAr5AGFmTW7pgJ+Jx7Xh6Nt
         s3c/azkBgZda6PLtWWJWPwaQQX524yV0y8O0HS0ILeN806q0Y6HGsEnZXHYonZQZPCdl
         0OMFRJVtdqWxqdd0pNxcKlQLFzeWgYqhlEPMPwYnr5sYo6Lod/RqahIkA/s4y51HRLqV
         fJ98GRHzCy0w+OdXKKe8lW5g+ttrDsm8xgcbnPmmGaIq7SaMEQxCR2YHXwYNBgCPVKdA
         FikBo1cPK0Myj3WM4Q8USoBIG7w3HyT91NIEJJzb3SI7E8n/hwkiEMu6qKydslgmQ/JR
         qdeg==
X-Forwarded-Encrypted: i=1; AL+hErHk50lX5D+IUhUkk+mtBN8uB/4rl8NxAdhtXeQpAV0JoLb7b+/FH6jqqnyhLzxYNR0KF9oKSm0+B5wV1eQbFxqF2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3qLDtFVwHSxlZ4fFsnPwFMXsb+h6m6sV1csqhxV1qjzZay9f5
	/6jJE2E4/40dam8wtHnCsrPpC1Thl9mDza3QVgBds6DDJuY7RqTzttATv2eXtfzlHZ4=
X-Gm-Gg: AZFdTZfWfYoh6UY5OtYbCph6tfeNNVgOCwMRLzLpalMsqRvt7wo7BKGhtgTaemDGJna
	3d1a5meGQiqd1QZKYXNULx7aStGXmLayfafskQ9qSZ6vok3QHyAEdmiHMUrMOX5BRwAByBO06KY
	Qw765GuY6p0sGme+FgUC15ck965KkU4ZACVYwgPKFzjBZ2xl62GWSA0hkUIh6xFVHgnnD/dkXkW
	/j73BkX4KVQIZxXF7L1IVA/Y/+/UK4ReOjtJvDtQVInofa24WNVZUiXMHyv13vLiyiWy1KZSUXV
	e4fvEm1Gpeh56S9zzUya6mS/yfQdMXt3LJApisfaJTOXSwq0DCR4qlj2XZ59O28+9vMGLZhWTxI
	K4FIoahKH0ZGr1wvWhTs+sqBMTfvZ4n98lIDECjr9+nnH2jCUelaDIoyCLiF/e/9z5Jq1HoQbNC
	k8WHWmzFxvc/H9ljotUl9IzwAUX+aBHIhL+CfBK4/1Ym7ia0FeOqMPCPQa6QqBo6RSH+WDRQdID
	QkET+EPSlsqbrfh5ykg1vgF4gPlyb+3eSNWMD4wis4tEaNBuG54fe2SndiDaH3+WmgpMQsjFdQx
	3znw0TcheX2jSiW8JZc5N8zG5aN2nmfU/Diunk9HQIV87pKlsJ0927iloSxrPR0zS1IDSFB1vkO
	nk7iq4lF2V+ytwdZlYAmSk2azsE9M8ghvJOl8/0FQtN2ahwoF
X-Received: by 2002:a05:600c:8594:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdcf8d098cmr135185525e9.21.1798117482139;
        Thu, 24 Dec 2026 05:04:42 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:41 -0800 (PST)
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
Subject: [PATCH 4/6] arm64: dts: renesas: r9a07g044l2-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:20 +0200
Message-ID: <20261224130422.481754-5-claudiu.beznea@kernel.org>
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
standby state control of the CAN transceivers on the RZ/G2L SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
index b36749f94ccb..2c9b10ad31b9 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
@@ -34,6 +34,20 @@
  */
 #define PMOD0_GPT	0
 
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
 #include "r9a07g044l2.dtsi"
 #include "rzg2l-smarc-som.dtsi"
 #include "rzg2l-smarc-pinfunction.dtsi"
-- 
2.43.0

