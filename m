Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117478;
	b=Y8a4VQ859YCcWzXmmEFbyRYmOMEsTKitmFu6gPEL9mgmxOOor7QsbMWi1F8TA7Cj8DhP
	 bF8sBxDFeoKhUDVNgBjLHvYxzDMOzfueqlyYsOLal9aaiuY6gzra11mnr0toSbPu84Xus
	 qUoNK1Qu1De2Fa0dhJqU6KRO/jGtd/DRbNTAo9TVLJS/26t3rrbVTurfLYjgge0OYQf6S
	 Bbe5pOpwTTQuAha/zUVIQdYug8Y80gQ6GY7wbRMepvlYvk3f0AOz5RjKvyXLQdYR8JVlS
	 KvBLMNQTW7XWKsMhtkUdXPgu9Fc/tgmAvRZjWXPBwquNOO7KfFCO9ngVNpDbLhihroQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hhLOpRvdTqxA1rL4k5T3i4e98Xl5kQT23sc5TScOGLY=;
	b=wm8GO3RAFIUjan2Vw9WoltTYbZ/hcWao6ScA33cF9/N6NZt5vIlW3vk1oUwlL1hHyJkj
	 H6MyEnkMWcfQ9wcJo7QHIeKbKItaIRQp8lc7q6y1pr6TfyUtRHs8OqfCDu/VBj05To2KW
	 p9TV4sO3M9mEVzKhH5gVKfmGF/UbVZebheUs2A9tigbyTLPwTNFSRwwnGGLFJszXKAzu0
	 sLN36pXDcw9N3z9z1kaKloUNPa4KIfadlQay7HuL6QwQYL/JuB7vIzN/0jOmZNufdX8eH
	 MC5gOS5dH9Mh2+L1xmLLpo2oBnZu48OvZLlyNAonT+r5U7SaqSUnrKsaG+VzVR/ZLPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=Q1NgvEA5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1BC606A31A
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 13:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=Q1NgvEA5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so946006f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 05:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117477; x=1798722277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhLOpRvdTqxA1rL4k5T3i4e98Xl5kQT23sc5TScOGLY=;
        b=Q1NgvEA5mL4UezXymuI7em2LqFm7U6NSMPfDLYuhsDrR9rdaoYMk4rcMrV+LRuM6/f
         yCkKvriUwZP1AiPeArut2ubmTuEmCUzwmqnsTPzOB7wTe0bJrBn3Ryh2ErZFP9+dbydq
         ohH3fDT6Uv1JZBxy5Zmn4qT1oLz4VGD2Yx6mJf8r4i1IA/x7z302ApvuqawNCNvvhLA4
         H3bsZkXT2unfUP5NmAEx/SyelxH/T4LV1f5CdshLXzXbaByRjsR2oMrt1ufCNDqYFJbY
         S1hJyTd2Z3YOjJfUmh6uwsGW3IKlWU3c2cfdB+m/6BS23hCfVKIVQ5QrpIkGbUiWahS4
         lCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117477; x=1798722277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hhLOpRvdTqxA1rL4k5T3i4e98Xl5kQT23sc5TScOGLY=;
        b=aGo3r+on6Ka2X3Fu1ZTEX9nYeTDiTTrqInY31B9joStZmYzrorNc9gZjCCZzbz/3OS
         4VUa21a4Qpwz2ugYhFb7U3Rn4y3uYww8T6nWeiAJ0HdiKtyC5xXYxdqQAu2lMbW5E+g/
         keflQMkKH+JSPEMp7x6ljMkpcJ7/okEXvm08+mzt+nJZnVwMPD9Twv6/nZoL7hIfGbQE
         vMqGQqzy7diujZUEjA2GjLcdGTeb0c2SncG0td31yKkkR1UKboUSG8nssHMEQ+hI0hf6
         F16tE1Ip5xIAZsYgV8koeKR4NMWZNrrfsdOCyN343qeIKWsiBMGB3XuMZCtMkLOBtrDW
         3eFQ==
X-Forwarded-Encrypted: i=1; AL+hErEjJlOCQgIveZDkryMxygB9QBMKuER9dhqdRJgwPirCFkwLt27gUhk+X+wVdQ2NRbHW20WvfSMWTDGRxtjSNQR6WQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0OIf2SABbV7/BRHNvi46DT4kNYunb9wfC0fyQtTtZMu1Tz3Wd
	gIWAQWyNN/b1qYKQKztTr61AqImkAs98EVYfEgVVUQyL3wsUrneZsxHyd6o0y0tGlKk=
X-Gm-Gg: AZFdTZfetuh0L8OpBFnzazIxcWTVtVgaAVFx5mRoZJUgchvE8bPeweZGwBkdjw7tJ8Y
	FY2xzc+9IRItnW0Bpg3eZFKMy7Id0dSAYdvx/mwH9LjIaI+2k+qeEt7YouOhtYywAQvTtECLLEM
	B9ISBtkCr48cItlws+bI+x8GlwMrGnktgmwmSIgREuWZdWtIxzU1cu3eA7sRM+53oDD0h6wuU4Z
	zvD9Iftr5Fbzuwg37Tmyh2NqefixopJnrMx+kT3FmsJ5xVrr+4dvno9Cm2ZBhTg55X2xeuxOKev
	uab3FwBLE0UF2Yq5uNLhiETN+xvH2e3ef4aqoOX1s39rDEL/vxo/WEg53jKBrFsCLfyb14pVCs6
	lBPqYsajHMWBKZYfIEUgZ+WV+qkh0aQVBP877eXx68GTTx5fpzRM+0Gf71ZhXiHyUKvnESKqFlj
	FreO1Kf1C93ZyaqjXWqkWrrY7wybjqsggBZ1Bsj8pwSTbW8f6nVI4opEuidGO7F4WrVe5cCI0lT
	eFFb0jhj8CEM3/w6cC5j5+j3AaxRl6HxhzKqV6DQ9yn24A5gCWPN1QiUQ/GQmYcGzIqB+N1mvAW
	8TCZy4Jy7ADr5ycdYvE7y6tMXdjgEsVHiIVSstfMHT+3f7EsAlr+dvgz065sqySw2mPMizIFkEM
	MoTtOVUCQTLncmpLZCzRaEcjgQPvfxDZ+yrkTEgvDyqpgkWYb
X-Received: by 2002:a5d:5f47:0:b0:4ef:f30f:28ed with SMTP id ffacd0b85a97d-4f00e1e60femr15560613f8f.53.1798117476581;
        Thu, 24 Dec 2026 05:04:36 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:36 -0800 (PST)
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
Subject: [PATCH 1/6] arm64: dts: renesas: rz-smarc: Add CAN transceiver node
Date: Thu, 24 Dec 2026 15:04:17 +0200
Message-ID: <20261224130422.481754-2-claudiu.beznea@kernel.org>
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

The RZ SMARC carrier board has a TCAN1046V-Q1 dual CAN transceiver whose
standby inputs are controlled by the GPIO8_CAN0_STB and GPIO9_CAN1_STB
signals.

Add a device tree node for the CAN transceiver using the "ti,tcan1046"
compatible with "nxp,tja1048" as fallback. This allows putting the
transceiver into standby mode when the CAN interfaces are down, to save
power.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 .../boot/dts/renesas/rz-smarc-common.dtsi     | 19 +++++++++++++++++++
 .../dts/renesas/rzg2l-smarc-pinfunction.dtsi  | 16 ----------------
 .../dts/renesas/rzg2lc-smarc-pinfunction.dtsi |  9 ---------
 arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi | 13 +++++++++++++
 .../dts/renesas/rzg2ul-smarc-pinfunction.dtsi | 18 ------------------
 arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi | 18 ++++++++++++++++++
 6 files changed, 50 insertions(+), 43 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi b/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi
index 63fa5cf1061b..0fa4ddbb1b10 100644
--- a/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi
+++ b/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi
@@ -32,6 +32,23 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	can_transceiver: can-phy {
+		compatible = "ti,tcan1046", "nxp,tja1048";
+		#phy-cells = <1>;
+		max-bitrate = <8000000>;
+		standby-gpios =
+#if GPIO8_CAN0_STB == 0
+				<&pinctrl RZG2L_GPIO(42, 2) GPIO_ACTIVE_HIGH>,
+#else
+				<0>,
+#endif
+#if GPIO9_CAN1_STB == 0
+				<&pinctrl RZG2L_GPIO(42, 3) GPIO_ACTIVE_HIGH>;
+#else
+				<0>;
+#endif
+	};
+
 	snd_rzg2l: sound {
 		compatible = "simple-audio-card";
 		simple-audio-card,format = "i2s";
@@ -84,10 +101,12 @@ &canfd {
 	status = "okay";
 
 	channel0 {
+		phys = <&can_transceiver 0>;
 		status = "okay";
 	};
 
 	channel1 {
+		phys = <&can_transceiver 1>;
 		status = "okay";
 	};
 };
diff --git a/arch/arm64/boot/dts/renesas/rzg2l-smarc-pinfunction.dtsi b/arch/arm64/boot/dts/renesas/rzg2l-smarc-pinfunction.dtsi
index ee141993d93a..4b843dcd9186 100644
--- a/arch/arm64/boot/dts/renesas/rzg2l-smarc-pinfunction.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2l-smarc-pinfunction.dtsi
@@ -17,27 +17,11 @@ can0_pins: can0 {
 			 <RZG2L_PORT_PINMUX(11, 0, 2)>; /* RX */
 	};
 
-	/* SW7 should be at position 2->3 so that GPIO8_CAN0_STB line is activated */
-	can0-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(42, 2) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can0_stb";
-	};
-
 	can1_pins: can1 {
 		pinmux = <RZG2L_PORT_PINMUX(12, 1, 2)>, /* TX */
 			 <RZG2L_PORT_PINMUX(13, 0, 2)>; /* RX */
 	};
 
-	/* SW8 should be at position 2->3 so that GPIO9_CAN1_STB line is activated */
-	can1-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(42, 3) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can1_stb";
-	};
-
 	gpt_pins: gpt {
 		pinmux = <RZG2L_PORT_PINMUX(43, 0, 2)>, /* GTIOC4A */
 			 <RZG2L_PORT_PINMUX(43, 1, 2)>; /* GTIOC4B */
diff --git a/arch/arm64/boot/dts/renesas/rzg2lc-smarc-pinfunction.dtsi b/arch/arm64/boot/dts/renesas/rzg2lc-smarc-pinfunction.dtsi
index 92ec7935025c..285b73f030d4 100644
--- a/arch/arm64/boot/dts/renesas/rzg2lc-smarc-pinfunction.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2lc-smarc-pinfunction.dtsi
@@ -13,7 +13,6 @@ &pinctrl {
 	pinctrl-names = "default";
 
 #if SW_SCIF_CAN
-	/* SW8 should be at position 2->1 */
 	can1_pins: can1 {
 		pinmux = <RZG2L_PORT_PINMUX(40, 0, 3)>, /* TxD */
 			 <RZG2L_PORT_PINMUX(40, 1, 3)>; /* RxD */
@@ -21,14 +20,6 @@ can1_pins: can1 {
 #endif
 
 #if SW_RSPI_CAN
-	/* SW8 should be at position 2->3 so that GPIO9_CAN1_STB line is activated */
-	can1-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(44, 3) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can1_stb";
-	};
-
 	can1_pins: can1 {
 		pinmux = <RZG2L_PORT_PINMUX(44, 0, 3)>, /* TxD */
 			 <RZG2L_PORT_PINMUX(44, 1, 3)>; /* RxD */
diff --git a/arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi b/arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi
index 0d4c6b37d7a7..5413d74ef35e 100644
--- a/arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi
@@ -46,6 +46,15 @@ sound-card {
 };
 
 #if (SW_SCIF_CAN || SW_RSPI_CAN)
+&can_transceiver {
+	standby-gpios = <0>,
+#if SW_RSPI_CAN && GPIO9_CAN1_STB == 0
+			<&pinctrl RZG2L_GPIO(44, 3) GPIO_ACTIVE_HIGH>;
+#else
+			<0>;
+#endif
+};
+
 &canfd {
 	pinctrl-0 = <&can1_pins>;
 
@@ -54,6 +63,10 @@ channel0 {
 	};
 };
 #else
+&can_transceiver {
+	status = "disabled";
+};
+
 &canfd {
 	/delete-property/ pinctrl-0;
 	/delete-property/ pinctrl-names;
diff --git a/arch/arm64/boot/dts/renesas/rzg2ul-smarc-pinfunction.dtsi b/arch/arm64/boot/dts/renesas/rzg2ul-smarc-pinfunction.dtsi
index 0be666c9049f..1ca96dbbfdf3 100644
--- a/arch/arm64/boot/dts/renesas/rzg2ul-smarc-pinfunction.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2ul-smarc-pinfunction.dtsi
@@ -17,29 +17,11 @@ can0_pins: can0 {
 			 <RZG2L_PORT_PINMUX(1, 2, 3)>; /* RX */
 	};
 
-#if (SW_ET0_EN_N)
-	can0-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(2, 2) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can0_stb";
-	};
-#endif
-
 	can1_pins: can1 {
 		pinmux = <RZG2L_PORT_PINMUX(2, 0, 3)>, /* TX */
 			 <RZG2L_PORT_PINMUX(2, 1, 3)>; /* RX */
 	};
 
-#if (SW_ET0_EN_N)
-	can1-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(2, 3) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can1_stb";
-	};
-#endif
-
 	i2c0_pins: i2c0 {
 		pins = "RIIC0_SDA", "RIIC0_SCL";
 		input-enable;
diff --git a/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi b/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi
index 433860987f73..68cff1181bb2 100644
--- a/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi
@@ -10,11 +10,29 @@
 #include "rz-smarc-common.dtsi"
 
 #if (!SW_ET0_EN_N)
+&can_transceiver {
+	status = "disabled";
+};
+
 &canfd {
 	/delete-property/ pinctrl-0;
 	/delete-property/ pinctrl-names;
 	status = "disabled";
 };
+#else
+&can_transceiver {
+	standby-gpios =
+#if GPIO8_CAN0_STB == 0
+			<&pinctrl RZG2L_GPIO(2, 2) GPIO_ACTIVE_HIGH>,
+#else
+			<0>,
+#endif
+#if GPIO9_CAN1_STB == 0
+			<&pinctrl RZG2L_GPIO(2, 3) GPIO_ACTIVE_HIGH>;
+#else
+			<0>;
+#endif
+};
 #endif
 
 &cpu_dai {
-- 
2.43.0

