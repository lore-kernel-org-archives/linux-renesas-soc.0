Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668326;
	b=Vmy5RxCSVoBrLXs3wx0wOCCbjDTB7AtJxOY0U1/ZDgGYwQ7BI1jVs2k9EtyZMZzsmmGZ
	 Bb+5dEOO6KtzHwHI7mEiL1SG9eoQnItQOn1HkQPSoZdo33xL2OUomfJWHwZ2nJ8N/hzht
	 bi58zTfUPOlfAGwyobEBnyvGBmJUWMYiWlJ8fXx4Pyzn/6auT60G9sZOfeP9RUoKFw7lt
	 3MMb7vr0k0Rr0AKYTPa4UU0wopzK2EzEoB2BCxv7Vht6f7pf8hUz8Ez3OEOD1NsLsPMDV
	 78/+OqK8+bhVEa5u+bAVNcB6KhcUngoOKfZsvdNQ/D8mkuZyk9NBZW646mSckxzeanA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=mHbcXlP18rjg3RRF19LIsnTAMF/PFhW8rwFobXJEkSM=;
	b=c6cO4AVFYw8+t08bLSMkxxO2dhzs3ZvyqlAyTKPfyjRIU2ro6GUZ4463zVhBlxMpwd/d
	 bA0k8TQf1uukGp2pL0odCCkcNNh/FScICpsHhbjR/8/0+QMNTpXu6RLI3VvuDQXMkVy3K
	 6iB40ORSoMjjNnbkz1ac5zI6F6ATKGVRHKVGVy+ecbVDgvFl1kXz8LUXwr4TkyTD6ufzc
	 zLwCRFdtVgR5s4tCJ+i+NzTf62ezEzQEZ/G+W5C5GwvNm5Aa/Zr2uwWlfJNHdygSJDTVb
	 YI6MbYalTUqbgx7yiXaSYwLwEPfIzNlks0mL5sAib599AH4haOorjbiu+UVuPowVlbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QB/hPs/2";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6CC60A262F
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 18:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6CC60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QB/hPs/2
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so21265f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 10:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668325; x=1797273125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mHbcXlP18rjg3RRF19LIsnTAMF/PFhW8rwFobXJEkSM=;
        b=QB/hPs/2W6cHKyOk7wIqNekqN5JFTigdMFYO205zjWJk843jsxCsZiHBcqqCDfEkJt
         wxkVXpHDdWJ9dAy0h7a/MpRVlp8f6rS6hox0iua/ezpyypjp87UT+Ltq/cEy6qIZrAU/
         GBKS9dVWa0kR8Vgha3p3uIHu/NizaPCmgCBBuDGuN96XTF24zoceiAuoEIvnkD5m9Uwx
         A4GUeUhvaiGesxAWba/jRY5G9RPvi1SJsjByjsyU0ESK8f/i3n6cYjVPLGTVgFZb5jjX
         u/K6neDpLvOIV9gTGjnqgA3sJ/xhuBzBCHwfJWcvR9zThaH0hj99NR4Po5AcLiUM6AtN
         e2fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668325; x=1797273125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHbcXlP18rjg3RRF19LIsnTAMF/PFhW8rwFobXJEkSM=;
        b=ohrPMSO7CtzXX9FWv6yRHrFNElhBKbbiY/9qwBOQLZGWPmxucHkpfHvU3NZk5kq1kB
         IBRKHI5+hi2lDrEElNGTSujSYfUJT/Uodm1/oh6LfKBKjEchBPkY6NI+GTR392iPgCBA
         ZuQrMEdfv0WTxphyG0RDTPMVfHorAAFsUZB/aSS4zvC/a8AO6I5Kpvau39qtfoYglOMl
         Sm98clKoQ4k4qu11Bpaj6X1A1poP5tNbVT6aiMbg6+R8Uk3uJvx4UafHx4zwNRurH0Dg
         lsV6RdqdF/1JjxNUtiSEwDudsnFMQn1CyJ27l/hubQU/UbpTSdZQ/aPAnK4LnKcLnOzs
         vhUg==
X-Gm-Message-State: AB4q+uE1eqB2XDM2mSJNhQIqi/sY8Ew1Ze1ir3h9N3gVUmXQb3NSXwar
	Yc8/sSqBt1u7/5g1qmy7u/ZpFCCzyDInAq1cM75ZcXwziZgo3tOOBxHU
X-Gm-Gg: AZFdTZeYpcwNtiNgpam/YMszMJ70UhGXNwSPuYsCwzC3uplvhAgvLjuXQNL7hg1TC9T
	KSA5rJOoPFcArUQMFOiiFEZwhNj4hSGaEcVxvDyD5KVcP+eFzb+J+6h8IsH8eeXtAfnVSZ8x5XA
	nxliFC8wyvp+WOZErH45/PRv0pQPplI9XMHDT87ZuPBuPAsj9zTuqYa5okOMeoQ7jhnfoq/dCg1
	/sDM/fu/jvvHKRVsdtHv8fx12dLF4fbmi8V/vtHoGefupYP81LZyyOgDv0V5ns2f/s1jviKXK2T
	GIBY2fsq2Jx7FEuiz5xL8wZVDCPz0e/GZ/LRaCsln5PBUiJOILEaU1rfsT1xzV/61PmdDTIdfRs
	RJrLbcRIXR3jWXjy7w9Cdz1Q0xGi3ql+0EqJQ9froGi+nup2mjQjiNHkjydybyZQrFkIS8ogsKQ
	Q1ADsXqiOSoa8Zn/rOQHoElKnhrjhXrRInc/U/4ahqWI6bF0V8vJb5L+8QacW6aC0DH0MLirifI
	KBe1vXdVvwlT4b7ymGaXAtTiTsl8nhFEg8aTpifj4ZvVRB3yUqX43ReJYHmQuIcoujBYfSMl4ut
	AU1Nr7PdiARQNJPH/E4IUJISOm5wkhbHRxRK7Kx2jPr6PQ8TsLLcp4hlAbPzmXev
X-Received: by 2002:adf:e011:0:10b0:4b7:6d41:f12d with SMTP id ffacd0b85a97d-4d1e909ad1bmr16562820f8f.27.1796668324806;
        Mon, 07 Dec 2026 10:32:04 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:04 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:32:02 +0000
Subject: [PATCH 7/8] arm64: dts: renesas: Add initial SoC DTSI for the
 RZ/T2N SoC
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
Message-Id: <20261207-t2n_bringup-v1-7-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3749;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=VkFBjQh73IawCv8CKWgCM3DOhZygLIy2gJhg+GOMyyc=;
 b=W3gy0yk94fzkQ3AF9G8xACHMZYVdEQqoF7T17slI0ZSeIMQJ1rWToZm7IinX4T54CfGm9gZ+g
 ugE4P5np0ygAbk1cN4Xxnl76PwHj4HMwYhTAPq10/Oa73G1RcHwGFCi
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial SoC DTSI for the Renesas RZ/T2N ("R9A07G076") SoC, below
is the list of blocks added:
  - EXTAL clk
  - SCIEXT clk
  - 2x CA55
  - RSCI
  - CPG
  - GIC
  - ARMv8 Timer

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 117 +++++++++++++++++++++++++++++
 1 file changed, 117 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
new file mode 100644
index 000000000000..ec9ec25a6fe4
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
@@ -0,0 +1,117 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Device Tree Source for the RZ/T2N SoC
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h>
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	compatible = "renesas,r9a07g076";
+	#address-cells = <2>;
+	#size-cells = <2>;
+	interrupt-parent = <&gic>;
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			compatible = "arm,cortex-a55";
+			reg = <0>;
+			device_type = "cpu";
+			next-level-cache = <&L3_CA55>;
+			enable-method = "psci";
+			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C0>;
+		};
+
+		cpu1: cpu@100 {
+			compatible = "arm,cortex-a55";
+			reg = <0x100>;
+			device_type = "cpu";
+			next-level-cache = <&L3_CA55>;
+			enable-method = "psci";
+			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C1>;
+		};
+
+		L3_CA55: cache-controller-0 {
+			compatible = "cache";
+			cache-unified;
+			cache-size = <0x40000>;
+			cache-level = <3>;
+		};
+	};
+
+	extal: extal {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	sciextclk: sciextclk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	psci {
+		compatible = "arm,psci-1.0", "arm,psci-0.2";
+		method = "smc";
+	};
+
+	soc: soc {
+		compatible = "simple-bus";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		sci1: serial@80005400 {
+			compatible = "renesas,r9a07g076-rsci";
+			reg = <0 0x80005400 0 0x400>;
+			interrupts = <GIC_SPI 469 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 470 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 471 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 472 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "eri", "rxi", "txi", "tei";
+			clocks = <&cpg CPG_MOD 9>, <&cpg CPG_CORE R9A07G076_CLK_PCLKM>;
+			clock-names = "operation", "bus";
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		cpg: clock-controller@80280000 {
+			compatible = "renesas,r9a07g076-cpg-mssr";
+			reg = <0 0x80280000 0 0x20000>,
+			      <0 0x81280000 0 0x20000>;
+			clocks = <&extal>, <&sciextclk>;
+			clock-names = "extal", "sciextclk";
+			#clock-cells = <2>;
+			#reset-cells = <1>;
+			#power-domain-cells = <0>;
+		};
+
+		gic: interrupt-controller@83000000 {
+			compatible = "arm,gic-v3";
+			reg = <0x0 0x83000000 0 0x40000>,
+			      <0x0 0x83040000 0 0x160000>;
+			#interrupt-cells = <3>;
+			#address-cells = <0>;
+			interrupt-controller;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_LOW>;
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 12 IRQ_TYPE_LEVEL_LOW>;
+		interrupt-names = "sec-phys", "phys", "virt", "hyp-phys", "hyp-virt";
+	};
+};

-- 
2.43.0

