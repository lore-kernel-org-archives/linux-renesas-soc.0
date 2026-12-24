Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117482;
	b=TXsL9D2d5J39cYNRKXwwrKlYg54s2dt3zwLs9cwPvwjWGvblDrMVLj9Ktqkvs5oykC2Z
	 Kh/6IOpPh0V77jvbkiHFXrGWWaqhdfHvhVIg08dP4hXyxDm00qDkxeJcvcwCvCKpSrwL+
	 cjtoHQz2/1uEvX4PKaxY/gY6t7QTgGIHiW2h2DhZNkf1fQXZZLkm9w2g1Dene9/i2iRDR
	 TOmBwkLXUPIiIGKdT13PXkJBv+Vq06qVN22+9VA+g2NrsmBu5xOBv1dzcusl6TnmdgjGd
	 MLBGBI3rI9qN6T9b7VqItAjQkaS3Po4vJv+BnKSlo3MSeJmfAyPyhRLuPHKoLwHeaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p4QrhBUqUb3LYLN09NdEWucTaE2UVqcbDBpcxJV+j2o=;
	b=wMuOdVsxcgeshoayhebD4+yqcYCQkB4v+c/OYo1EOQtK1KlqrHbHQZnp8YJ+fLdsRAo5
	 mqRoC0Y4Co7FAHofMHR4GoYDigDwAPdcl5WGt+Q7IwRHcNYh86JVrpdjDRSnwLPltmH/u
	 +iNoEbnLCWzYaT4K7RTxxglLgDcMDn0AqdFmon9XiM9Kw5sw26D/alG1TFb7FexGFMwgp
	 4leuxB9xPbRv9FRFoibTxq+EfWq2uJnHPRzH+NA5rtem3UQ/jZ009jNg5iM6gpycIAu7q
	 kLlefXYOLw5izwHSSv5Mn7aEz416ZCrlf3Fiq38JBj7PJwV7PZdaGdaWYkVHtXv7PgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=hbjyyFjL;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357AA606A31F
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 13:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=hbjyyFjL
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efdb556955so1413574f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 05:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117480; x=1798722280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p4QrhBUqUb3LYLN09NdEWucTaE2UVqcbDBpcxJV+j2o=;
        b=hbjyyFjLKIDz+PkPKQf8B9rT7LgWdmc+BuiTzEwK7cnTK+Ra9mO7n1uoF79deip2w5
         CCvLE/yrdlgnUy8aOSCBzXy1uqJRlYQa8l1YetiWkkmOR7HiPs42XpDlTDyspOMTVnkJ
         qAiXuRTyPJrGu8j4S6G/iLmEe2EbUVkBE2MeFCVPtjjuQWf35+GHIpOJ/IxZRVv3CPnC
         H6/+ce6mEtVKHF0IOR6WfwGIbPDzGsycvJRpV0H/TEXKWIUyjYxkG3XuToashjG7UCd+
         M8wf41W7dBM+UIgKYqaXUCpY2wMOsOB2VGEeZNfOTMzEGyag6IKNGwg5VHlo6TZngTxw
         W3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117480; x=1798722280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p4QrhBUqUb3LYLN09NdEWucTaE2UVqcbDBpcxJV+j2o=;
        b=DPtsYVEsdvgaTivE7DKd8LgTRqxxihOFjhLjFi6gCABMiNqNBodGKmk+P8gVV0baYh
         P4VmxRcmOtzMV2hFBe5lFuOU4MMDOys4BXDzL90j2hwE/W2vR0kqPQBxQL8r4cRxljMb
         epzwQl8GPPULIZzLpIXJAUJPKGjn9r73pn7X3u39iubLz7u1FoN9MtDrYy9JEnzdW82t
         dwd4CxE8/dk+LmtL0aTqW86b4lRZQiARBSpRxDlt4cHBNgio4KTka7Nwz8K5weXv6MgM
         aZMSgvhVRHTWBuCi9kzfQMuWgf7hJfwI/v5jfOxf4o8Xeaoed8UQeushhF8qCOzWcwFY
         Ix4A==
X-Forwarded-Encrypted: i=1; AL+hErEGxsZ1RwHScCDUv0NrY+gwvd5lNYo9yprjgA8IxwkxaemQEJyPgkeCwMWpZaR3a6k1k4cLmvHnkn+qeuQo/wgGKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ/T46rvIuZh1EJkny1Oh8wubAIGo/1Mxc+7UwB6h3lSbMyIjo
	VZ/gQys9JZM+T19abWiO8zIV6ZxA+MFGjzMKgzZ4Cy257qKM1mBz4EsOU5jlba1ki8k=
X-Gm-Gg: AZFdTZfPnM9Ta6UbuR+m3Oy4ReC/XSBFtepmNWOMyqH+h0ktMVCLZjxBzPtEkS407yz
	ukWz9nCBBLglSoaJLCq3tmALLVDFUTk6NFXZ/Cxt9CFw4+c1LVih/mqIxs9D0BfUTgifNCy/VBq
	aDS7OMnZg9dIt/y0FXx/RI8zZd/98/x7ushH3Ekp4Ggy2n30oCfvXeMwJraaNitsHXajFORbx4E
	yXTYEY3Aad5k5aK914bqyp38fPPUDUe0Plib0ucX4xC/TmhmYilPMv7TFxLtT1BPsFL7Xh1KubD
	UOIWftKCsw/UVITk16wLNmwiWeDZSV5r6HzDyzmbpTMmPYmo0T6XO/uYdbZlyiINYIBV315F/9/
	1gcmabZVGMdta4KNqpLjg4sVGVmBaEk/vS4o0H9Msd9ZqsgJ082+aS2Pu/U9fPoZEKm2fkQ6zhs
	lUtfLwer4VaFS1bJe4DfEFx6yvqhK/79NTBUbjHBYqsFOdH7s+HqntkvYB8fa3FVPjddM8OeWCW
	+G3x0GWvybPe6s+KcG/LQmtP28uZEKXzq2d2H3VmYBEjL+yfhFmuh2TGcTbGwKP0weYHNGV0MO0
	nAbnlpO0ZFmdqB2SzDCk9bsF+A2rWB6BlDub1JaxmGzSJoNzAvzLJ/tIyw5VftRHUQOlpl+LNgs
	Yi3vVCpPc7PWUHff8DAR1FqiANpYd
X-Received: by 2002:a05:6000:2997:10b0:4b7:760c:70db with SMTP id ffacd0b85a97d-4effb7a700cmr12168811f8f.4.1798117480611;
        Thu, 24 Dec 2026 05:04:40 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:40 -0800 (PST)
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
Subject: [PATCH 3/6] arm64: dts: renesas: r9a07g044c2-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:19 +0200
Message-ID: <20261224130422.481754-4-claudiu.beznea@kernel.org>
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
standby state control of the CAN transceivers on the RZ/G2LC SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
index ee5bf2c58051..7fca19232308 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
@@ -50,6 +50,13 @@
 /* Please set SW_I2S0_I2S1. Default value is 0 */
 #define SW_I2S0_I2S1   0
 
+/*
+ * To enable CAN transceiver standby state control for CAN channel 1:
+ *  - Set DIP-Switch SW8 to OFF position
+ *  - Set GPIO9_CAN1_STB to 0
+ */
+#define GPIO9_CAN1_STB	0
+
 #include "r9a07g044c2.dtsi"
 #include "rzg2lc-smarc-som.dtsi"
 #include "rzg2lc-smarc.dtsi"
-- 
2.43.0

