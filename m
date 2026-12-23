Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031102;
	b=q79BJEI+dmJ62kDwnk6uEKVDEBXAXVVNU+AOW3tFonCatzW8amBD5jw+GBWIyN8mfGDL
	 drkDF8x9uzJcElKfRgGpF6yTCzI4awNEkseno0oTXsk33c9w3BZ6BU8vAhKDafHbco1cq
	 mM/gELEtsORH8fjhH9u4l+TWWf4Qw3/wkRrCftS12AfZpo8RrtSpeZJ93hN3iTQc2wk9n
	 6PyhllxKWiljE1rlrVknamlZlKBF9+a2C9gGPYi0s6tFD4P4nT9ffjTE0g3ihppN9+TD2
	 N3YPrnmlvn4EQV7NnO3SmxOLCs2GmloXBiKKy9Z4vi/sha8x2g9Q4BBA2omGKGOtoIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xISLysg5ypuKTCx6RaoMfDcn3X5WtH58VZ1vnNdyc3U=;
	b=Ca8IB6DUlJ7/eGQgXWpX/UE5AhOKu0fGvAbKVFRsTu9OxJSoylZGmmupepJe5L1GMB55
	 sXqO+xMMvG6NrHd+fCMkCEhs7r0V8Sp+Fsp3cS59NvDhBbFGmbq1upA8N83vlG9Ift435
	 c67LawHt4R9qbY9uyV2rfGq4y4EAzyKjDkWfFeI/JKjqXd6PzXoapA8hGAucF+D4Uwntc
	 i+MpgKyB2NShe3Q4vAu/Tii2gdzQDeG5fIQRq/ESLNLvOua08SekdeyIc9MPv+ipvW08a
	 q5zJGK4v99sO/07iPMTrR2lcDhlzobiLHCCVJ8oU2KgfWhun7N7plOprLYd5JMcc5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rqyW/xWB";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D3A606A685
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D3A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqyW/xWB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso983194f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 05:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031100; x=1798635900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xISLysg5ypuKTCx6RaoMfDcn3X5WtH58VZ1vnNdyc3U=;
        b=rqyW/xWBiKLOnGuNvyLbbhzaPh+8nT3xIZzUIyxCjMuO8ecEpAQyMs4toMRR38xHgm
         Fppul7bfRcvtdDtWOyJjN8AeqpZdlQA0109dtPYurKOIDnhUpSzXKySv1fHYMXpIgBkM
         vDe2OOlMNbbR2gT3BcSxBa/H0fjCghMQLbkCtmBKSomPoe/fwoEU2fxhqn/UexzW+Qbt
         IpVWIRK8RCCYBEhWDdVZfwkSQ291zmh+G2ZngFtPfcru5bl6mATSjA5GyUU8kKXA5pQE
         jqn3M8JqTXIaclutbNTtNzbxDtOCkWSbIhzSeV4TgIDDHP/Fs7+pOKjWQnkDNKjf1qmI
         O0/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031100; x=1798635900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xISLysg5ypuKTCx6RaoMfDcn3X5WtH58VZ1vnNdyc3U=;
        b=TgJJ/QYKfth0JDrHY9dQmA+dmrPSkHzsIUXh+VRleTrSk+JFQlKU0R+6G/UQxwJbM5
         sJmouL89ZL4xe0F0PovVT6jRt/3Zv0IeurFMrYiKyzn99OqC21Nl3dA6SYIGsfyul7DE
         xsQs6apb/MnBOjfkq2QP+xn1LnI0qqOud8YPS23cQfLT35f/w7gRKmOZFVzt85FbZgT6
         iUK1iCmUHj+nZiTjnWqB2dotbsW0lqDMmGO4B6ePUOXaSbbsLQE8SiJEIGBXcvUdGG32
         WcQi5kFVE43Y5k98loeH1bNObUDSyZzGtz2X+fhUChP5dCs8NnnQ7BdwV95HYr6SxexD
         x23Q==
X-Forwarded-Encrypted: i=1; AL+hErH2OpDsuASpOQc/bCYdJHUqz2ZIOw3lyzLN6vGUd+FGDIYd/gGTH5AfHTLuCdtTJUAAFB/HjuMVdp4ubP8Sfu1/GA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEenuOCGzc9ansNXNEaZ76wOHuCMyNTGWfNoeVYCjXlVNby9TCs
	4X9tMMtsZM+M0VuWjG+WfQcillGwauM0moevBvsyo1CQQXQJZ4pn3faAO3qcLw==
X-Gm-Gg: AZFdTZe4ZmvHbE68ScqP+89NPmbX5n1/GcWqrHMnCyGWdL5YU2kKxWtMhLi4hEOLIHZ
	+ycxSXKOsaiXy/TYaXWeUSxR+50JIOHU0elo7ttFVtJhoMMAe02qwq4GkBPeF5GaRA9bpG8DTOE
	XiwIrhFLQ1g/BmGWP6ivBWj4O/7r+FNLSVi+jcA135eIQqeXd61oS0IByp4AvX0fUa2w3F87yq+
	A9EbVrsRAVPUb9koNHXBmjLZ3JX7hHezAijTt+fgsvxCAe6HNDWlLT6v6mZWWe/D+5vfLmyF6IN
	dsdRAxFbqdzX27+4g8SYcR7YJl0jdTUkvG77CDzeWLNzW16RGu25BmkWqOHoaa8ecFWsM9FWDnm
	7BrAzxQnyk+Iet94dpCBVDPhjYiWngi/KBYgaEDU8cC1ag9KiFQ9js/VMYINJwqXJIc3bbycGlE
	GGsezs38tfMwVxggZLDrR+KzHnVwnchM8PO4KY3zBnYpXjWXVHyWTnvyzQK8/fYbpLnhur4Cq5Q
	d5Yj4KLK2tD84E/93ia9UhyRa/YF+xHUwF+CwP26gKQ7s2LgfodTm/spmS0oabB8je3fJG5aZ59
	POGVJH5X2jQ+ZKa1iu0Y2WL7lgNdth+rZXsCCrr0nfsYqeIzOeMv9Xxf3rOi99qNeEG0Xj3+D/E
	iof406d0b6d2ZtGc1BLKjW+8OTAnjoPjx
X-Received: by 2002:a5d:6608:0:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4f00dc052a4mr8538629f8f.30.1798031100137;
        Wed, 23 Dec 2026 05:05:00 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:59 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:24 +0000
Subject: [PATCH v2 3/4] arm64: dts: renesas: r9a07g076: Add GMAC1 node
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
Message-Id: <20261223-eth_t2n-v2-3-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=5172;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=sZSxN/6ZuUjBv2woTUO8Zqznr6CXNMDyEIvv1MrRd5Y=;
 b=CSxMWMYQ0P3u+R8YwOOpiqQN4krMt3yEHh5nVKqYssXeST6IPdm6Bjlegno5lsNwYk024tQQq
 1RHIXKurH9kBH6h9ae0fhkE3Gbv9rm/ffyjNnivymisU6Bgxbq3OyS+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the Ethernet MAC (GMAC1) device node to the RZ/T2N (R9A07G076) SoC
DTSI. The RZ/T2N integrates three GMAC instances based on the Synopsys
DesignWare MAC (version 5.20).

Only GMAC1 is described for now, as it is the instance wired to the PHY
on the RZ/T2N EVK. The node relies on the pin control settings
configured by the bootloader, so no pinctrl properties are added yet.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- No change
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 161 +++++++++++++++++++++++++++++
 1 file changed, 161 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
index 09044cd5f480..e2270e21dbf2 100644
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
 
 	tck_clk: tck {

-- 
2.43.0

