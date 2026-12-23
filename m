Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063643;
	b=ra3DmYPHp238Jv7NZcl/Ui4SK6C8dltDUMentvAgs2cl0SauVpCF3ySqxYfT8xJzJaGF
	 00eUU6EnhJRNa4ztLUq0rr+5KrsUe1bHf82c8JUxLqfapovZq7mslFbNJ7UQdNSMQUpDP
	 h3wxiivm5Z+SXk5p1n1BqCgW9dg7p2kdw4JdduY8KkYil57/m2udN117fpipnh5Wd/gYI
	 fTkD1hP1qSzOuQKjSycKvTxo6CYPMbL/1G4js7L5G3NehaRrFehfziEl/S/cLXJupJw7f
	 4yGqyJG1+YKxB2wvbWZq4XfFBfZnqehJGPmtlmxoT/gC8A05qRSdxEdtV2EQONMbcuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zmTMNdjPmqcItVW4bTswzP1bNVURaYEj44r9mMTlfC8=;
	b=DEVgxsmj7GTiKOSps7YotM2HiJvH88w8aoBAYm89iUeM7EEkiBBzuS5NPUOW4KCyo1kB
	 HuxNdwpztLJ+qZa29uSt+XNbsSsxJOQwrccFdNO1ks9aRM6++gfy+ps1deOhRGXuiDhHe
	 npdL0YEMeoPN9XR5oi1vDXIHHe+FNIBVrHa96yref47pq+YYykebq5QznOSug5kfXypjv
	 MyVOuV/WdHDQ6UWuUuOwa4Dz5N0iSmxfGMGkv/DmJh7hI/W6ThybH8G/r4Kkabnuu15ad
	 azM70mOgHUjZzsb39IdQC2eui6Wc1bKXI0mZuRpbbXE79Y4nipzAOLXWMYyGh1AGvfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpmFN2Ba;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C912606A6B3
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 22:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C912606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpmFN2Ba
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1805352f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 14:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063642; x=1798668442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmTMNdjPmqcItVW4bTswzP1bNVURaYEj44r9mMTlfC8=;
        b=fpmFN2BaGwNomIRL+f9fKda34tCBm4FxQBSIKAJ+xRzQRi+F09dFLCy22cS9wEtDcQ
         D/Kqtpd25ZUXx7hHauRefWbHp09O+EPxS1lrtXiqiq8OF+C/xurtvB51nWmDbwOQ3GXu
         NNwy/1ZVqCr+3Svct42wuk3ZKTsUsDiHtaQUyPRetkXiAm3mkRYM2L7eZ5hkgGjuvlT5
         ujuxa5adYdpKyhtwCbu/BmmI4MgYaEAhWAIRE9R8nrn6fYkQOdxV5ODK2mlv/sF5RSjQ
         QT3wLPUOC+BqUdwUxCmnHVHvySRYJ0Q4trKqYXHwtmSLdo8Dia7M/lPf25dlOgoQXVpP
         v43Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063642; x=1798668442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmTMNdjPmqcItVW4bTswzP1bNVURaYEj44r9mMTlfC8=;
        b=IyYSIT0FlpR1jw86QNvFt28HU1EUWAh3S7iXPVL+o0CshdinOWAj8qpyc0m0pJcGC6
         izjHQmMIvUXkfyEgc03dx/Ax3nEVuo0hdDfMlqUhWFtpuTMU5jAopveEFGHYaN7tBaO4
         YW7HrSbeyuUEgxM1iwrYQv1ZGHueZqOmlq5nG0mWmM5QirHvW/rxUPP8DbtfD2snzk/X
         AK2O3i4rt1xfteTlacFasy5uIzNij2qkPzvJ3skpOyR2Z2IxEcbPf0TZK/G4ay6Zk1Ud
         /vKc5nlVENPheGaPWvNtETUQUzzj0ABwk42wcZNNeHc8j+YTUFI0uZkfxGhPoJf7EEFp
         Zgug==
X-Gm-Message-State: AB4q+uFxTxskonY3tulTSSK/hKA2DoKbNo9sxz7s5iMXfYNtG0j3ESOQ
	8cD/9F/LaOq5CpPhMJXkZoXx4eMsTGTx757E08EoedManudxV3VLArGJ
X-Gm-Gg: AZFdTZd2R4ieBLK8+oOanw9a7RmXAJIgZqrFBPhFCeEgPpBZ/+Qn2QTtPDhLc36b1yV
	WPdTZUajQ+f44QC9j9EphrvPDWo+UAC3V/5+piq1iJbi5muD7r9zZ6fGQFNu31Q6Tf8JmzS9Hfw
	jPJhcntZW/i9NTI6exKll8wQXXYgMrVGWDTEkllzDGMGMAPu51isY3odnwsIP94VI4Tmnpf+5NR
	2mpbZqImp0LfPgX764qpFgrlMn/z4UuL/GImLChg9kLcMSL6YVrwcSVKzQptOiRQ6RnLD4VEwel
	xX1RSPdh/mdtyc65rniLZhu6pu1lj/iRhNh3t9ToHfpoUQ0/4TS6YvILDeYyRdijRFDYQUMejkE
	DHWCunQYZ/JT8GoPbE+TOiCHVJTYyIsCQ0VSsH4MPM6n0yNh79n7eUt9fYSrR7bl1acs/8gsjQp
	ZpiInCcDnPbti7wnZ69fW5ZQrOCSpjhOmAYSVstCn58VBb5pUcbTrmNBZfMJq5lNGhXTQl+GvcP
	BewZj1gNL+NJY7SVnM9rss36tY3wZW/43602znNZa+WEFbb1+DHSYXO04EmWdlOVYOqo7dLKrao
	pTB11FH96H+oCEBSLfmL4k9Lo6bSRHoYjPvbRbaIsX4faHII6N3swLUqc3df66l1L8LKyVAOmkW
	5VuHhY7woxaHnx5HBmvRKFmeWl3ldO7bKv1JrSfI2J7R2a2C6Qac63tTyGATSQysAQSeHtwEcCt
	ehKQdQqUObpK9HvQwPRi5syjXH9jCkeQ==
X-Received: by 2002:a05:6000:454f:b0:4f1:3c7a:5a0b with SMTP id ffacd0b85a97d-4f13c7a5b4bmr5777808f8f.41.1798063641873;
        Wed, 23 Dec 2026 14:07:21 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:21 -0800 (PST)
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
Subject: [PATCH 6/7] arm64: dts: renesas: r9a09g087: Add ETHSW node
Date: Wed, 23 Dec 2026 22:07:08 +0000
Message-ID: <20261223220709.169970-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

