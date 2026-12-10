Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886746;
	b=Q7SsBYomCVi/gVfln2pkDWKn7bUyB0aOrvujOVISJzkLc0Scsk85IBXVVDfj/3L/pV8u
	 IXUXgmvqp0Q/b/js6IZELlsVJmsJ9F7Y2eAyDuikZaa61hgX2Up0/5ufQCQIpvM3kpvWi
	 6L03psXrM5f2ma5DQVkmRFcPVDQyZmeK8frN6lQU8IFvPuLn27ML8zZS8Zb6nvGI0wJYh
	 serxmTCxsunS57QyZdYOs0d8p6joM+UVYI6Nw7kdiJxJ1vFyOzm+gyP2+jw9e3WXvgFVz
	 VjbN/e9G7L8C+3qUmSbBwwIHPsoXWVCIwV4ywKDUOuI9dlZGwDODmZ/I31pzNtgwRLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0P4GNpzTKeF5vdNs1BdabgADtrZGoPKz8jrpTn8sCXQ=;
	b=qETl++/p0P1eVgIWUDCVOemdWyJP0L1nI4Ry1wRfEUE5KJnfM4QRyrrmem8ndYZZROr4
	 uEGnBb9ou9EKu7zVq74j7RpHOCR8GsJ0JxPCuC80XvSVnALtv0lBRYRMlD2YUNE49McFI
	 PrUwwpMJDRsxfsQsCuVNGsuf9ducAsgShPqVNz9hu27VB81crFRJcTMds4wgXWe/JypEU
	 ddylUfxLplf8KUSrre1bXTCZkoFQIfgZTOl/BY4Vgzg21+OTsPYSdfAzmQ5q/T838Ab4d
	 K/kcmalCYXPC8p9sfz1bz6ZoLKuiULeNa8xlWLRArrEX4ZS77VhalY73DgmwaNAmplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOPS2tyr;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97891606A33A
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 07:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97891606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOPS2tyr
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so14281905e9.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 23:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886745; x=1797491545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0P4GNpzTKeF5vdNs1BdabgADtrZGoPKz8jrpTn8sCXQ=;
        b=dOPS2tyrOCzTSlqJT6xhWpDklfNoAYuIwsw0RhF5HdT7iEJeTWzlDhGk6HgjCXQ1lT
         0OPgo8IOuhdAqXJBcNEneV3g9OL/+Ja2GieBK/6jk9YIVmj6CKyDg9H8HNXsWrVgNVMh
         UkOXcCzjGX+yJA8KhUy0mcJ4/HgT4Og7vsNXNw1FRnGI3cD/Kip5gtlNVAfJ32dGfmKk
         iMDcJOidlJVPBTKKO+B1YGJFczHHtZn0wqw/X7eCAQ3Ks+LU+xwVEE0poaiAD5bGRyqw
         JIzVfQ0sQAU2lQIo4yGO7jnyuZ5Fb+VxOIIaTupDg1Yjc5NshIBkCsFtp9TxOxN50Fta
         QiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886745; x=1797491545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0P4GNpzTKeF5vdNs1BdabgADtrZGoPKz8jrpTn8sCXQ=;
        b=WZwNWVtO6urR05HsZHjtgC0pEdaiyUqrRf02t8hKfNq4ty2SWNQ7rRbS05gX3SxtRn
         LrZJTBZ6gwsfKt/l+bU6nt1uap8RVyCBb9h101rEeSm8mGPI1cyviaWURknkhE0PC/Kj
         wf8qO1kDyXYGbXwxEEmIM69Ze8eYJ1dDqj5aIyOdmfzhPoxwb+Lj1z1qJIQ1pbT4XeeC
         mU8UqMkgIfMWqqGgYqBhdEwgZnDp76A7UFFYqKKdaCC730nYrpfyTRBMlQnMR2cdPuus
         9nNwZUyjeMv+2QQ4s90IPGStAnFBNy1ODs30oWnEQ3CCc2EC23eYoXsX2rk5Nk1awW1W
         EJ8A==
X-Forwarded-Encrypted: i=1; AL+hErECIC+IkaM7eEPIFADqBAeYHVEHo97hJgpaweTD4ygOCYzzTRLBbMojhTtdCDclNOl89FUQybE8wpwJTavkhzSEBw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/s/U/Uyyb3IFQ7NLMcStX9IAMX5cokdmMCjPziu9tmWgxsOxhA
	LDxWYv0ZJfFmXtE7shijYFXtkBUJf6Uh4z2mSkNwgQx1B340OBRihL+u
X-Gm-Gg: AZFdTZdkYZHBgGLxZWAk+cn4bWxan9cxzeLG7TfVzDrupKDmGe+OzXKU1r5EJlbtOH/
	EXkRCU6vkDIBoukbdpCADyOV3r0xgqTp343RhyfBK0bZT2vPnV08smj1OymlA1fDLqStCyqfqSM
	3td2dKlVJe1o/wUHlbZlddp2CeYcnLY/iB18i+BRkNF2njKtUva87po3SSrigTEMfgNIi6zfBJB
	b3X4Kms2Pxh3ED9U5ZyImKOzNQtcGEuGXO91iOrx8ZCE/PxORO5RSTbzWNbt2ACAegBw12hS3kv
	y9b6kPiv+pxq1qI3gAvnRfr/TcgXiPD/jiYI62YzxTXVIY3v1qk7TmbFndUx2K5TT63rQzlw9EN
	brMns9BZkGCQwkuAi8Zy353mFr5BRN659u1I5WHmXrZPjSkGn8/UrgEiLUfm64wFBh/kZF+6EPL
	29he+de8b6vedSw8bZbJIeGRMNBP+FLGBG6Ds+NwFG0I6cCiduCbq0MkUaUn198vvsiP1DYTHST
	qe1OSh0/Z3hEql9dFd9O20mUwJgrby8E9L/hD9mWFkHCc5M8v08qpcAP7aSJo8YX0B6MaFWbLQ1
	nAGODAd43bwSYhpaeOZPBBUDg2XoPlvNzJxjopg1W8NEO+z6LYoaF/o7Y1UkXQN3
X-Received: by 2002:a05:600c:348f:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc0ed3be9fmr85031825e9.34.1796886744796;
        Wed, 09 Dec 2026 23:12:24 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:24 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:22 +0000
Subject: [PATCH 3/4] arm64: dts: renesas: r9a07g076: Add GMAC1 node
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-eth_t2n-v1-3-9ff9eaf34098@bp.renesas.com>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
In-Reply-To: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=5097;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=Rstk/riLqNTxcA73aY1pGGVwm5Mbh9ET0TQHNayBL5Y=;
 b=lnyLfbYWVubeE9VLAagMCIpMaxXh8V/Mbl2dSraLeM8tob95VgxKMEnCEHRoFpu89Bd6Q+iRh
 sL0EDBEGtmiDLuFGp5XiXR41TwbffkqVLILayaD2fu+Mn7EtEVlpx2+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the Ethernet MAC (GMAC1) device node to the RZ/T2N (R9A07G076) SoC
DTSI. The RZ/T2N integrates three GMAC interfaces based on the Synopsys
DesignWare MAC (version 5.20).

Only GMAC1 is added for now to ease development of booting with NFS root
on the RZ/T2N EVK, relying on the pin control settings configured by the
bootloader.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 161 +++++++++++++++++++++++++++++
 1 file changed, 161 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
index ec9ec25a6fe4..76e1dddf22c4 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
@@ -103,6 +103,167 @@ gic: interrupt-controller@83000000 {
 			interrupt-controller;
 			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_LOW>;
 		};
+
+		gmac1: ethernet@92000000 {
+			compatible = "renesas,r9a07g076-gbeth", "renesas,r9a09g077-gbeth",
+				     "snps,dwmac-5.20";
+			reg = <0 0x92000000 0 0x10000>;
+			interrupts = <GIC_SPI 387 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 389 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 388 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 398 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 399 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 400 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 401 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 402 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 403 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 404 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 405 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 390 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 391 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 392 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 393 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 394 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 395 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 396 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 397 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "macirq", "eth_wake_irq", "eth_lpi",
+					  "rx-queue-0", "rx-queue-1", "rx-queue-2",
+					  "rx-queue-3", "rx-queue-4", "rx-queue-5",
+					  "rx-queue-6", "rx-queue-7", "tx-queue-0",
+					  "tx-queue-1", "tx-queue-2", "tx-queue-3",
+					  "tx-queue-4", "tx-queue-5", "tx-queue-6",
+					  "tx-queue-7";
+			clocks = <&cpg CPG_MOD 416>,
+				 <&cpg CPG_CORE R9A07G076_CLK_PCLKAH>,
+				 <&cpg CPG_CORE R9A07G076_ETCLKB>;
+			clock-names = "stmmaceth", "pclk", "tx";
+			resets = <&cpg 416>, <&cpg 417>;
+			reset-names = "stmmaceth", "ahb";
+			power-domains = <&cpg>;
+			rx-fifo-depth = <8192>;
+			tx-fifo-depth = <8192>;
+			snps,fixed-burst;
+			snps,no-pbl-x8;
+			snps,force_thresh_dma_mode;
+			snps,axi-config = <&stmmac_axi_setup>;
+			snps,mtl-rx-config = <&mtl_rx_setup1>;
+			snps,mtl-tx-config = <&mtl_tx_setup1>;
+			snps,txpbl = <16>;
+			snps,rxpbl = <16>;
+			status = "disabled";
+
+			mdio1: mdio {
+				compatible = "snps,dwmac-mdio";
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			mtl_rx_setup1: rx-queues-config {
+				snps,rx-queues-to-use = <8>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,priority = <0x1>;
+					snps,map-to-dma-channel = <0>;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+					snps,priority = <0x2>;
+					snps,map-to-dma-channel = <1>;
+				};
+
+				queue2 {
+					snps,dcb-algorithm;
+					snps,priority = <0x4>;
+					snps,map-to-dma-channel = <2>;
+				};
+
+				queue3 {
+					snps,dcb-algorithm;
+					snps,priority = <0x8>;
+					snps,map-to-dma-channel = <3>;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+					snps,priority = <0x10>;
+					snps,map-to-dma-channel = <4>;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+					snps,priority = <0x20>;
+					snps,map-to-dma-channel = <5>;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+					snps,priority = <0x40>;
+					snps,map-to-dma-channel = <6>;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+					snps,priority = <0x80>;
+					snps,map-to-dma-channel = <7>;
+				};
+			};
+
+			mtl_tx_setup1: tx-queues-config {
+				snps,tx-queues-to-use = <8>;
+				snps,tx-sched-wrr;
+
+				queue0 {
+					snps,weight = <0x10>;
+					snps,dcb-algorithm;
+				};
+
+				queue1 {
+					snps,weight = <0x11>;
+					snps,dcb-algorithm;
+				};
+
+				queue2 {
+					snps,weight = <0x12>;
+					snps,dcb-algorithm;
+				};
+
+				queue3 {
+					snps,weight = <0x13>;
+					snps,dcb-algorithm;
+				};
+
+				queue4 {
+					snps,weight = <0x14>;
+					snps,dcb-algorithm;
+				};
+
+				queue5 {
+					snps,weight = <0x15>;
+					snps,dcb-algorithm;
+				};
+
+				queue6 {
+					snps,weight = <0x16>;
+					snps,dcb-algorithm;
+				};
+
+				queue7 {
+					snps,weight = <0x17>;
+					snps,dcb-algorithm;
+				};
+			};
+		};
+	};
+
+	stmmac_axi_setup: stmmac-axi-config {
+		snps,lpi_en;
+		snps,wr_osr_lmt = <0xf>;
+		snps,rd_osr_lmt = <0xf>;
+		snps,blen = <16 8 4 0 0 0 0>;
 	};
 
 	timer {

-- 
2.43.0

