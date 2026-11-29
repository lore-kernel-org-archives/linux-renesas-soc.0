Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950177;
	b=nNYsH7ISvYGSPF/kH3Oa4k1BpT8tBKs3KlUMC7pf8JeiTD4NjE0vW0VeUkbWLQhTgFzO
	 /gAawIBG9IHqHQ3ajMjiezNgS+3QCmKRr4oA8c1l/GUyLR5Xb8KmamIMs2GQO2dOcKWyA
	 F7RuJHHcoQUGoieR8GdMKl7cYxomgsCHwi6hdYA1K7mzKgh4v5abrHu5S8qJH7AeZU7Vw
	 xXYBpcGvyaWxgvVUbXq2M5diRbOk+3OwAEbEwAeTrvABhTs6nFot1ioMSzCPVWXVBaF0n
	 hhXMhxpI/9kCWYgoHZHUTIn/neKvJ3J7S7Pp6kdyT4Zb19PMOpvvUDkYojfDLWGuUyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=5WpOsHHA3+H8snRjPBOmXkfs5BPBVMUmqan6cyjbY40=;
	b=zcoAYabH2Gv+0W3XVu87TCVpw2oNozu4w+YAk2CJ975aeV1GgRhh/Z1Uc4kVFph7Ofa4
	 zWr0O9nmW/lvaVZ6hVu48YjvU9ziw7gRmdIkHKNEmyAyjf4cVefgj31knFO+qN4G+6ov5
	 x4+uaOL5pfnAfNSXDtlYNwls2VpYSYfymnSu+5U3KIhNsD+jHnJN+8YnIyH86uPieQeIe
	 fY3gZ5GSReShOp+RuHJA77dmlPMoA/RIcMfDLKQIdmrhtLPmGRY54iCzUhu559DhqTMMr
	 JZYkmmS1lI1tIpXGWTiUjksk6O5jh3kfRJiiTPXW2Y76HDUEFR8Ggfx6B68+sHdDtxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Suni6PmA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD1B606A33F
	for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 11:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD1B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Suni6PmA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a42b34e930so8387033f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 03:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950175; x=1796554975; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WpOsHHA3+H8snRjPBOmXkfs5BPBVMUmqan6cyjbY40=;
        b=Suni6PmA/R35tvcuHxcrwNepfH2lKslR6wtRZYh88mVguEn4Sd8q8zvYsKvRUEBDCI
         P5ojjAep0sk+U4czO8uyvvpB1FMyZ173bh2hd1AFhubhMytPv5w+JIk7C0QaLpaDsjvP
         UiPKw5iVaGFqQCt18gAzJh4QhOxgN2X+FpHNKCWPE1oG8KhirSK7Z7zXxmjLaeB4VVCr
         3IyHAGURx64EOqwbRAtHdu2AyVv4PZ78ybwm7Szcp59SewyvLamX1cV77LEBu9LpmNBR
         ii/kWvHPF+xK7riQnv4OFJEO3K0dEVaHASfLInfCQVsW/+DalrYbcaN0VaWxsPa6V0vr
         X5Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950175; x=1796554975;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WpOsHHA3+H8snRjPBOmXkfs5BPBVMUmqan6cyjbY40=;
        b=ouSaZ4Qd+fNCqmPkIWuloyhz+oTJupWIqpIUvymLqihrmyWrGUSgX0auKb2bqm0esQ
         Jl6Pn5eWVv/2PE75UAUSAsW/rI4f6FwlThP31JHdle4E3mh/TN9H6csqTK/Uml4C5MoY
         05ckC3tVXNOEeElKZOcX0C80jLtKSuIjHTT9v51QAVo5HyNgt+jy6X3KDqlinOKt99FB
         IipXBAr0NCrfFSzh7poKgT1wH/pEOMpjp8iM4eCjDN1DDOMGJWi4svYXDDJurWEvPzB8
         H1DaKti9dtLfU2AS1X3PNYeUoaCwHPeg8OSq3TI1pqs/s0tkG72w1FC6XVBNB7GAQK4i
         Drqg==
X-Gm-Message-State: APuU4Z8nnZU1DkxoIq9hyf0Coyr2jgsd/L4hrtGd8dKCdLF8PE5OORF5
	vnZH8tdUsT7OID1ABHujfxJAewVroln1QZSWaunp4aY9KD3uxaoJYizz35CbYA==
X-Gm-Gg: AZFdTZexVXEPMiDJC504Gr1enPagB+uVSVHbW+G5QYYsxpgdb6VEmEbfzBBnMJftLjD
	o/Hz5RXp0GGfzLh7FJLqFAGw8v/i7oTG71uBAEh/u9Khu5zgGMcTrUD10AIyG9Qk1Rcbaf4Z//Y
	VPY+eTpLvvTUAtE5PKjia1MmYAaaqsijjDi+J+/fISUfX1SclEPwxtaVCA6FttVO7vsaO6NTCbn
	hFYnWwaGXb2NoOO+FOUffw9JcMX1cob4C2yL2WcBpY71oN9j3D6X+RKrBN/aRZlkOfjGbqMN8TR
	lYsruYfVwBukhYpEPLT/CmWGbhtt97e2UF8xN1U8jZK5DSF9v4buACeBhxsEwOote8o4P7DOHBM
	xAF/Ip3ModwjOV5O6+NoC6z9/+bBTQO0cz97qiC+kaxLFj5S6EZha10gJgVWzF/ikh7+hGxhwJa
	E9O+ZhY+25uyf6sNXC/CA57voOhaRJhPcQIaidHq4QSGIl8KBdVUh9xAbbj6gsc6phWsY3DD+g/
	ITxD18y1DgjkN8jRO3fWpnHAJgbzOmUBEEpn4IykyFOaLa8T9Xjm82lSJ6FRH5OpQlTnzNUzrcy
	00I7fjHy4R9eIrKfevkMVCVkC4dzkmhglAjrQwhsV4sd1A8VoCZHdGsr4gu64DjD9w==
X-Received: by 2002:a05:6000:29d6:b0:493:28c4:331e with SMTP id ffacd0b85a97d-4abb31ae161mr37619661f8f.28.1795950175272;
        Sun, 29 Nov 2026 03:02:55 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:55 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 29 Nov 2026 11:02:52 +0000
Subject: [PATCH v10 2/4] arm64: dts: renesas: r9a08g046: Add USB2.0
 host/phy device nodes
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
Message-Id: <20261129-usb_rzg3l-v10-2-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
In-Reply-To: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=4224;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=y4cYl2x0qgn8sc+kjyEEQkb2K47gOecT/S06aKn6aVM=;
 b=15/gU//tMP5rG9Ct3j0JTSGrQL/l70NSmYzEmgl1l2MncTq5y/c84cOmzFVbyZszbrq9cWJiI
 VYi/tVl3li7Djd8W6pKpLCKurk0etB9tm0daE3d/CF0xZTUxaFEibgy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add USB2.0 device nodes to the RZ/G3L (r9a08g046) SoC DTSI, covering
the USB PHY controller, OHCI/EHCI host controllers, and USB2 PHYs for
both ports.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v9->v10:
 * No change.
v8->v9:
 * No change.
v7->v8:
 * Replaced place holders.
v6->v7:
 * Updated commit header
v5->v6:
 * No change
v4->v5:
 * Dropped renesas,sysc-pwrrdy property.
v3->v4:
 * No change
v2->v3:
 * No change
v1->v2:
 * Updated commit description.
 * Added regulators group node and its children.
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 92 ++++++++++++++++++++++++++++--
 1 file changed, 88 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index 953f9d0b0637..e78243a23e2a 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -1413,24 +1413,108 @@ queue3 {
 			};
 		};
 
+		phyrst: usbphy-ctrl@11e00000 {
+			compatible = "renesas,r9a08g046-usbphy-ctrl";
+			reg = <0 0x11e00000 0 0x10000>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>;
+			resets = <&cpg R9A08G046_USB_PRESETN>;
+			power-domains = <&cpg>;
+			#reset-cells = <1>;
+			status = "disabled";
+
+			regulators {
+				usb0_vbus_otg: vbus0 {
+					regulator-name = "usb0_vbus";
+				};
+
+				usb1_vbus_otg: vbus1 {
+					regulator-name = "usb1_vbus";
+				};
+			};
+		};
+
 		ohci0: usb@11e10000 {
+			compatible = "generic-ohci";
 			reg = <0 0x11e10000 0 0x100>;
-			/* placeholder */
+			interrupts = <GIC_SPI 113 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H0_HCLK>;
+			resets = <&phyrst 0>,
+				 <&cpg R9A08G046_USB_U2H0_HRESETN>;
+			phys = <&usb2_phy0 1>;
+			phy-names = "usb";
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		ohci1: usb@11e90000 {
+			compatible = "generic-ohci";
 			reg = <0 0x11e90000 0 0x100>;
-			/* placeholder */
+			interrupts = <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H1_HCLK>;
+			resets = <&phyrst 1>,
+				 <&cpg R9A08G046_USB_U2H1_HRESETN>;
+			phys = <&usb2_phy1 1>;
+			phy-names = "usb";
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		ehci0: usb@11e10100 {
+			compatible = "generic-ehci";
 			reg = <0 0x11e10100 0 0x100>;
-			/* placeholder */
+			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H0_HCLK>;
+			resets = <&phyrst 0>,
+				 <&cpg R9A08G046_USB_U2H0_HRESETN>;
+			phys = <&usb2_phy0 2>;
+			phy-names = "usb";
+			companion = <&ohci0>;
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		ehci1: usb@11e90100 {
+			compatible = "generic-ehci";
 			reg = <0 0x11e90100 0 0x100>;
-			/* placeholder */
+			interrupts = <GIC_SPI 119 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H1_HCLK>;
+			resets = <&phyrst 1>,
+				 <&cpg R9A08G046_USB_U2H1_HRESETN>;
+			phys = <&usb2_phy1 2>;
+			phy-names = "usb";
+			companion = <&ohci1>;
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		usb2_phy0: usb-phy@11e10200 {
+			compatible = "renesas,usb2-phy-r9a08g046";
+			reg = <0 0x11e10200 0 0x700>;
+			interrupts = <GIC_SPI 116 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H0_HCLK>;
+			resets = <&phyrst 0>,
+				 <&cpg R9A08G046_USB_U2H0_HRESETN>;
+			#phy-cells = <1>;
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		usb2_phy1: usb-phy@11e90200 {
+			compatible = "renesas,usb2-phy-r9a08g046";
+			reg = <0 0x11e90200 0 0x700>;
+			interrupts = <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H1_HCLK>;
+			resets = <&phyrst 1>,
+				 <&cpg R9A08G046_USB_U2H1_HRESETN>;
+			#phy-cells = <1>;
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		hsusb0: usb@11e30000 {

-- 
2.43.0

