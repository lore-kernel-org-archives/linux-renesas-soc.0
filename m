Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396061;
	b=sQslNLt+HY0iFRndNB+4BlzPGliNZoAvuGd8j3yfdp3vMQG6Aymp9Dk4XIF6iYsbFQxZ
	 +Fh4FX4lpvSWINfyS8QzSRWBX6wmzpDG1EBeJp4qCEaVSLGTfa2OHyr7R611a5JfZqPMh
	 bdCSK6Ys28VmQmrDK3WjoAWrx3qQGBmLGomHujNcA4STteRgefMaOp8AipwRJaDjg6tRb
	 pBF75W/vlNFE3ma43hL/izcXb3jhbtiT6oaLzBt6FAoZCKh0jNsqiJW9yLILbhtIF6YbQ
	 qLmWQId9NZs4ScnXWOPHEBJPU7L1tSB0Ck3EXFAWo3UShYJTGlAcWmldL8iwWAa7q2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HelGfTSxpjizcWjpy0gXcvmPMkPEHOpR8IIN8v7SroY=;
	b=RPPCk7lC0302oxOSY4PWZ5wZj1P4ibd0SPBZhjjDIu3Ytc/E1MIFJlnrf6C+5NzE6Cvl
	 GIB6pJl1w+dvmyKMQQLWl84pFDFcmJidD1GgPTKmAgIOWZxoR1CY+aeeZAOJXq8sU/Tbg
	 NRYg5eo76qUXB4yxsEMximKgU7av/MhMthN/8mgndwqYF8N6Bb4O1UISJegM3VqgkX5cD
	 shssExRTBbb8d+1VYA+vgi0sOQi3aH+xZpNQQf07VcI2fCpE4t2xqvpwPyB6aZIb3vutl
	 s/GhY7/tYTdVTsXbp7ywYqytcsF7m/BSIDDgI5yTXgO764GeaQj60Gle+4uG5vprlTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC3vWxkx;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A15606A33B
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 18:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A15606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC3vWxkx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so42171525e9.1
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 10:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396059; x=1799000859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HelGfTSxpjizcWjpy0gXcvmPMkPEHOpR8IIN8v7SroY=;
        b=iC3vWxkxYlaNEm0CXQ2b3r+c2tiddZXbl+BijdW9mEBXiT5dUAP8FbeOBPO2PrKWln
         6F8FbKYvtau/0hFzgZzy4NzbowYJ/uSd6B4pAeLQksVRudaAtt4+L6VMtjtny+tzawco
         /gu45W1eIs7lQK8dDMEyvXoYeYFza623wzd5FixdbWzi9B8XLtgpIfqDEyrSEsUiqflB
         u25GnUR/OLF5rsL1hN5nHdCnqBJGlfoKSiMiCHj5e//mS5D1VvtUUTZNgJ83X3jhqz5+
         6xPGZWD3e9flgZ583/X93AxKdiZn9k1JR2hZ/6iIrYKCqU17JuLokHPQmTDCaT/jbRjV
         23yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396059; x=1799000859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HelGfTSxpjizcWjpy0gXcvmPMkPEHOpR8IIN8v7SroY=;
        b=shgXYtYgRi1cdXlRoH4P1XSOOSwuISHuRbp6NxZOK9r65jhI7u+bSJ7TI+kR1rjpMT
         pJdx72yJMgv8EweYA+uL65MoA3Q3+guh9egYUP4X95KdM5WfMVm+9GpL/zBgjbvYTWse
         UwptfkGJrUVcrFCMeUNGC9/0j+n9ic/tcliFEwDGzSlw4qWF94Vw0HR505uSsrOEFYpJ
         FNqcp7Kl4Oy+X97Mx0nTs2Ee3HpX57aRIZFGI/m34NshP1Z0rU9U3TD5k/wtVfZCWxSB
         jXW8cJ1QbbGl4HrWNZ780BcS6byBc21y1WMH7Gpn5lez+LTjkYg0r/flrM2ALIpIFiOQ
         NQTA==
X-Gm-Message-State: AB4q+uF1GZqXVeyDr23Qfb8Sv7HjdC88VMGHO/sTuOCMR5aluAw6eO6S
	Mah+vCkvSly5hB+VdNOOt5PJMMVh0byu7tQPCgqnD9qektaOa/CyzZBw
X-Gm-Gg: AZFdTZf86yUbdMiXvTN9LIEcISC4mtmB23i69/ZhlG6Dj6v4hBUEqyJqAJRL0BE13ZX
	GeQy8AlLQzdnYBAjhVRCekVao+H0F/YlkcU/g5CS8K5zQFTgB57bWwxY04NJ/BR0xccwVgZo00Y
	ufVJ632R+rsmt5fOXH7THJOSOHnSKgSgmLnwb8UIKMdogz+yTzUUgjG0Ivj4spqkqV5+YZgCbNa
	h3E5vjNCRIDh0mZNTi5WhvyvBQPJdDtXnIi3Yg6ubbjZfbHvroso08Ts4Qc7HY5dt9kVglKOy+q
	SS69FG5qJnEYGXyMrBRHA2lDOdf0Kobx7F+PTiL0sCKbSo7Xdg4foItnO4No8/2Eq/1z9HT2lIQ
	GbO5MJWutqUHOw5czHm2/R/LaK1O7dAe+wnqYNzIu9YB4+YhVS5vbvGXhykTLt9ijMMM/XTpBOk
	B0ybXeyV6gQyZfdka+Xo2bapx8F2R99/r7VpH7mfLMLE9HsUaDMIITUTEQHIsrlWfCfkbOWpjB0
	sh6uD2ZBTkBaE20A7La5JDWJN1tjOxcZ8ovozr4QykB4cOPOX1mSpOMfWb5DcT4trM/arekexaY
	gyzUJs6S0KJH6tvLt1tnzca09p7Hd1TI3MfMrZPmW489Xc6Abv4xCx7UFlTay6LuRv8GzURPyrR
	N+TMl+/gNPrqGWa9E2mrpFWK/XmQK3j0H4ewEHv3MQk6YX4XvlGsFK9vgpeQ4abrjSAwvruis13
	wp+GHYrOQnGHaYALSQyCQ=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr210379135e9.13.1798396058997;
        Sun, 27 Dec 2026 10:27:38 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:38 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 6/7] arm64: dts: renesas: r9a09g087: Add ETHSW node
Date: Sun, 27 Dec 2026 18:26:43 +0000
Message-ID: <20261227182644.3573308-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add ETHSW node to the RZ/N2H (R9A09G087) SoC dtsi.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - no change
v1: https://lore.kernel.org/all/20261223220709.169970-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
index 1838ffe4f2e1..1a7f3090c90a 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
@@ -1030,6 +1030,84 @@ mii_conv3: mii-conv@3 {
 			};
 		};
 
+		ethsw: switch@80120000 {
+			compatible = "renesas,r9a09g087-ethsw", "renesas,r9a09g077-ethsw";
+			reg = <0 0x80120000 0 0x10000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 562 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 563 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 564 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 565 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 566 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 567 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 568 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 569 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 570 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 571 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 572 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 573 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 574 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 575 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 576 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 577 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 578 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "switch", "dlr", "prp", "hub",
+					  "ptrn0", "ptrn1", "ptrn2", "ptrn3",
+					  "ptrn4", "ptrn5", "ptrn6", "ptrn7",
+					  "ptrn8", "ptrn9", "ptrn10", "ptrn11",
+					  "tp0", "tp1", "tp2", "tp3",
+					  "tdma0", "tdma1", "tdma2", "tdma3";
+			clocks = <&cpg CPG_MOD 401>,
+				 <&cpg CPG_CORE R9A09G087_ETCLKA>,
+				 <&cpg CPG_CORE R9A09G087_ETCLKB>;
+			clock-names = "hclk", "clk", "ts";
+			resets = <&cpg 402>;
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ethernet-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				switch_port0: port@0 {
+					reg = <0>;
+					pcs-handle = <&mii_conv0>;
+					status = "disabled";
+				};
+
+				switch_port1: port@1 {
+					reg = <1>;
+					pcs-handle = <&mii_conv1>;
+					status = "disabled";
+				};
+
+				switch_port2: port@2 {
+					reg = <2>;
+					pcs-handle = <&mii_conv2>;
+					status = "disabled";
+				};
+
+				switch_port3: port@3 {
+					reg = <3>;
+					ethernet = <&gmac0>;
+					label = "cpu";
+					phy-mode = "internal";
+					status = "disabled";
+
+					fixed-link {
+						speed = <1000>;
+						full-duplex;
+					};
+				};
+			};
+		};
+
 		xspi0: spi@801c0000 {
 			compatible = "renesas,r9a09g087-xspi",
 				     "renesas,r9a09g047-xspi";
-- 
2.56.1

