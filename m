Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117485;
	b=tzd0c+NY149g563zjxGFjoo4iu6AqscCo4EpI4rEH5GhLwgbsSVfchrdgvsUc8/y2t9f
	 yXRW36qq+JVEHBruagV3Ra15h1hRfEJt+fSETzZRGW6UFBftx8QpDe4hTAPZa/Z1kplA2
	 FYx99rQGY31KH2hvkmBsEcwm6BCdmtwXFfbKUq2OUvR1DzBK1vep/TBIRFdJh2EobH+oz
	 FS3Vl/NCzkaSAN0c1n2zjX887k42lHV2NqxrY7HlzlPXLB65aiOM28R36Kkmzih3iYAsS
	 SNxmVwNymSYTxZ3PSPcJWoCIFyeHZ0x+8qhAC7RrTvBqlB+GdKbQdywCrGj/Wx2w1Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=42whbtP+WgI6elFzD2zOZiaDty3vxwMe+M7IddXo/g8=;
	b=q2imS+fs2L698cuLBX90hruOkAp7wi9bbLele5pkYoUk9Z+XZ1OEbgXi13npdAWZ7jAw
	 lWpJXXosHKiIG6DCxvQbvUHHIET106MLKpHkqZdJdyeZKWqjwxSBNNLfyINKEtgO6BR62
	 C6XbyTh4iI9BaECtV45A1It3ai0gUrfbbczx9NaimUlo566Y7OCK4+igy7TxoV4kzFg/T
	 zy/spqX6JNLtmFbyk/RW0wkH6y2oSGnQsx2ZQOfPh7BEj9fIWcivRbFx2eRDT9th4VpK3
	 zgq8PyyL84SG8rQmiai27pAJBqhP4aN9WH4Z9klhv2GxzfXujh96MPt5Mz5BUoA9U8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=FuT51i7x;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8795F606A31A
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 13:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8795F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=FuT51i7x
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso22627555e9.1
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 05:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117484; x=1798722284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42whbtP+WgI6elFzD2zOZiaDty3vxwMe+M7IddXo/g8=;
        b=FuT51i7xRhtonMO9gDKJ/5ljBizfuj50bS4PMfe9Jl+DYanyqFiTUKJkzMBwIJQG+c
         G19+bM/jC6U0a1AgpbxCjuSXepzk8c4qDYeUiF6fiA786Vv6ZrJQO32gIQzW+tNEkr87
         i3aG02SluUdQisEMmm5TF2TgO1mS2GkJvxr3dphCH8q07fMQSjVdta7cnvF/cgSWjdzE
         HBOCK/EuxbXzEULwPHu4WSCoLypcYVYErvwf5IYA6tBh/47jplFKU7Nx7R84Q/tIPKrS
         nlOI1aho1hP13oCpT4q8/64ejiazL+M+RqyyxO+lU9VRLaPR3ERLQYQtj7EFhEAkUnCQ
         8lJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117484; x=1798722284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=42whbtP+WgI6elFzD2zOZiaDty3vxwMe+M7IddXo/g8=;
        b=XbGwAbBYahdZ12sCV3RyYhcoy/GQsnLMJdCdKtJlQML3Z+s+afK2rtvxPEooHTGjjD
         X/TK8IboQenTWmXqo/htwtCR5aB05CpsMtfngToLJM0Idu+OqUI97qvUJ+lwi8j47LdP
         YAXI/o73kBVog57LhZ+rP2NLShFQ2NwQTsCWnQao9Hnbx9mhRsfoxriqVwX5cpDIRTsW
         EqrvVzTIBHI+fnUAO14I7NHpDCL7iLlZoHUs6ktAHTW67XifB+vFltB4RsNW7aisZZwQ
         UuYPFepVgh8A32Y5vXWtF4se7Zkb55h7zh2r532dM0ffNuuoqThGhEbAMqFdDxTVoGmA
         GnTQ==
X-Forwarded-Encrypted: i=1; AL+hErFxbzz3xDro+HKCWoUAC4y/MpNZAxGmsVyQoooAN/HItH5s+vZ8gbK9CXrxfQT8KpU6hZnNtOIOJ4V3TdgJfWKiqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF77dvpUasry6EZ7qC49nZVqy9HK/b0WE/XpktlyxB96xcncnRX
	paGQ2SC2rB1W0Syy49hWIJCPoWdcEZcgDsdBf0IQeq2KNxx0CnhZB0wq7w8zsOR5ticiH0OHncS
	aY7r9
X-Gm-Gg: AZFdTZcvUnIDPXv4bGI1hLje3CcyQdh5ZaUfJTQXj+jD4zuWwf2eTg5MR5aCDfUFFsY
	zfIvHg+4VM0iCCadcSOdgCqVqYhSC9XbYYjQuUeBm3qD92KeqwK3gKLpBcVV0WHr2lhEqfZkE+k
	Hxjzu/0kv9kG3WKvShvduG/kmCsbaD7MzWj4xMapeOmmLpsgl6IIbYn598lwHkobsn4R5G2TtgC
	TXezFXHjolE4X6zbmzLuDueGrewWuY8SgRKn40eR5t5wgTjTCh78sAr6icjv3BnBcgdYea7bbjg
	GSvqJiFr7o1ZP/W9JeZk1KAOF/PL1AdrjxMdXoXpIpY6P5HkRaa5TAzMB1LDkbjy2PNOfaX9fg4
	KJ7RFprznVEHJjd+FAwk5hUq7vblEcljjS6yHwBeSl+cB/ErF5B/MSimjsCqI4TDgNdbMLzRnju
	pcFPIRDJ98CkhGYmWDT93UqKHo1cHV6bwuEOLwb/R7lFd7bUJmq2O24BP3tnrfiEiDZOEr5e1jR
	3G7RnDWV8SYI6JmDAui/xfuwsKEFrJ8olYIT5/xVZ3P3LqAZGviISxdshM3C35htbSQ/U+HPowK
	RO84uAAUlLGD3op5sxibEPRJtgAEOGmXxAMwy40eCY69yiStomsx1ICgNJOzjoZWOZF9vrzyVbY
	/ihhOIP1g5Cif2zFRv2qxSZTOyiM=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr156888485e9.10.1798117483800;
        Thu, 24 Dec 2026 05:04:43 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:43 -0800 (PST)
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
Subject: [PATCH 5/6] arm64: dts: renesas: r9a07g054l2-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:21 +0200
Message-ID: <20261224130422.481754-6-claudiu.beznea@kernel.org>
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
standby state control of the CAN transceivers on the RZ/V2L SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
index 43c456ffa63c..cfeedb42abde 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
@@ -33,6 +33,20 @@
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
 #include "r9a07g054l2.dtsi"
 #include "rzg2l-smarc-som.dtsi"
 #include "rzg2l-smarc-pinfunction.dtsi"
-- 
2.43.0

