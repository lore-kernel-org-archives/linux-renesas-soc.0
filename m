Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950180;
	b=SGEmIOC0+SKPWkQJLFANxRb8ZDGt4uAjWFGFU/EBqg5Pu8z7JkGJTjARlhv3z+fgy2Yx
	 D+w4o1J32x2on0/3feW8QdyW3qq0jOqT3yDvTMyOH5XQl2BRGfouLQ1u3uXJ9oOi75YGG
	 VD9UtFwXzdz4BdTof3Th6m9LSEzA/gXr67QG+xcpBo39L3yCOm/vRdNnqfejIyvtH1EnQ
	 LpQL4Pt7Ibn3EHv4gnEND4ET/cWNB/w0v1ieaRNWrJELS8dmlw0qhkSC4prfhYuTf+Il1
	 mFwIJK29k9bhJylFwlAeOntEaupVa/OJPcKIerTzWH2m1YCa/ibJ8zcNWhkepc8SEcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Fa7T7cgVTr9WCNSpUDmKrU7eURLiQ4+YYZrLAk8g9iM=;
	b=Zu6lZQj9LwynG0ykx7GGfj7pS1p67YbeBIbHmvg3nZzI/x222BQwMnz2cCTOLn9CSFT6
	 +LRZMGVd9FrY+tjrACzYHKexEt2dJ6MpquF/u9CjZEUBleeHUqPUfzl+OxBp0PNlH1mmG
	 BWkB8Q9vkKebqwkpw9YMHZ7KH6nYsfLpy7AOWL6KVtELE60Cxz4uNKmumWvbHwfcZGtfN
	 TpxckTTeOJo1SMOnUL7aKH/8OBjm6AI+X4nUyJ8kUo9bCoUzo1yxQ1qM1OadJsx0vaKQE
	 w6UJh962cgTxVDa+4w0jJPGGi48Vb/9pT56RgPnfUwu5C0l5ItJYdE0decVSDWu7K6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWvqtfJt;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5B3606A69D
	for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 11:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5B3606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWvqtfJt
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4000277f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 03:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950178; x=1796554978; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa7T7cgVTr9WCNSpUDmKrU7eURLiQ4+YYZrLAk8g9iM=;
        b=FWvqtfJt8Knd8qiHDvJtGYVBJqRikPLG1+UWUpmFwIqWdiNZGttTA1PnZ+Hi0fgU/C
         IVwiKB9r+NDJgwyol7YoSapOWCEJnhdXf8A+ngyOTJVCSpUnkSH8u5ycnvOk5Y5rYjJJ
         2yqwR6ufDz8QWDNbTsnytlXL2xJSU71S1UE/l3heMsI/d0ncsqrVqpWmrG5SdXjuWP58
         jVezRipAj4QUuVN5F2R4ofKqdXRT0fsucZ/30EZckQdLg6s0AagoW9alNj0ipwKWVGUg
         kPYhO1Q0tjDc1RDo7WUZ8e+6S7cm0U1s9RoAl//y71Tn/xko+sZoa6gs4dmOwASEFTKg
         SVuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950178; x=1796554978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fa7T7cgVTr9WCNSpUDmKrU7eURLiQ4+YYZrLAk8g9iM=;
        b=nCULvvyJxh3DAQz0l3pdpIie6Rvsj7i6T38joRYmNwpgEfjJPQF45JulZ0a5dPbYP6
         SVKs2peAVoHonL+1n1+wAPtZUmM/ul2YvMJCp3cd/Y9k5chcyShwwWdu7gPtu6u0//AR
         /WlB7yu3IN5XOViDYa0BdR3uqwW7I5fTv/UsUwITU6w51jDxZ6+8Qgbl0gg+4RgT/Xfm
         ZNyfb/L5tK5Cmzdo5GjszraKjqxK/LDMZMfLhoGE9hifeTY6IZB2ebrrI8AthXWriEQP
         +NAV/XSanbuQQoY/hCWUZoNlz5RRZ8TmsJ+Ql9QXytD2X9Up2cgUSTBLVi6Elo0RiCrZ
         WRQw==
X-Gm-Message-State: APuU4Z9Qz1QzRbQZmf6Cw46YjW9awyFS9QaL752NoHaEz0tQugqxLS0I
	loV8xVHiKhTTfa0u8ES5q+9ycD+swrmmYQg1QynemdCziIJNKkGLrId8
X-Gm-Gg: AZFdTZeuLMA4tDvX3ecNgKbGkbs1dZT1P3PfNfnyK2Uuc/wpoCStsJ7D201GU2Tbn2d
	Kb5rI6DAyLxWzk1YRjyyAlE8LaMWzlz8gOKGRkkL26NSLYYKNNFf0Ll2gQuIl0NqHssg6p78oCq
	wbuz4pfsMZcw9Lpl0XOvjPvZCqiV++BY1KcRyfmyMy5E+UqQW2v2rgs28WW/6Ya8zkOYNZa8+1X
	PcPnooe3lR04YNI9XP6m3QC2HK9jN/4f+4c3LomMGdYAJi0YO1xQrY2EWdp5koruZWZOUxMCF/o
	uxSv58eUPzHraqOTtTci8kW2FbDvX03TpqaxTscEwFbT88qji6u6qvFj8croz7CLG8i727D1n40
	KA3zXTGCJkwx1bCDbJ8EYiRX+Zm5qqQyK5hPkSVNucVN8YHoKMF69vfNcV28+mDUB59grNqI2pd
	hvNDNqnk6W/htNio4eNeF5AJshDpwb5GYhefXSYmnGSi1KjiEhAlw3GFzpmpx5YjPWo0w5eOfEp
	Bh7mTLmuvHVnMh8Ai6Om2w23ShpzLHkEHPGj5XmHhoqmf1SnEkcxMe6/GZH/svFpBrfPLlaUJ/X
	+37iIws+/+QZG7gxPnzeaZExFX2rwdBRTF85f71+0vKKGGxD7z0N3BWLls5JHV2i
X-Received: by 2002:adf:e00e:0:10b0:4bb:c87d:62bd with SMTP id ffacd0b85a97d-4bbc87d6304mr17676926f8f.23.1795950178438;
        Sun, 29 Nov 2026 03:02:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 29 Nov 2026 11:02:54 +0000
Subject: [PATCH v10 4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable
 USB2.0 support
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
Message-Id: <20261129-usb_rzg3l-v10-4-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
In-Reply-To: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=2693;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=UZAYFLIgnFc6cNRyqH3MZAoBuvTmvkw9nM+mmb6O6H4=;
 b=c8X1L29d4C/bmAuxE5vAqEIiRTCTJXWo1kme1GvHK2uL/9A1ysBBCL4RFkWwz00RtlPzROevw
 Qt7Fe7XtXjhDg2AQfsoQR8iyBvhNFXfZTnBWEU8+y67nkhoWDILvk5P
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable USB2.0 Host/Function on the RZ/G3L SMARC EVK board.

Drop the explicit "disabled" overrides for the OHCI, EHCI and HSUSB
nodes, as they are disabled by default in the SoC DTSI. Enable the USB
PHY controller and both USB2 PHYs.

Port 1 has no OTG pins.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v9->v10:
 * No change.
v8->v9:
 * Restored usb1_pins to fix over-current condition during boot.
v7->v8:
 * Updated commit header.
 * Dropped redundant nodes from board dts as it is defined in common
   board dtsi
 * Dropped usb1_pins.
v6->v7:
 * Moved the patch.
 * dr_mode changed to 'host' as function is not enabled yet.
v5->v6:
 * No change.
v4->v5:
 * No change.
v3->v4:
 * No change.
v2->v3:
 * No change.
v1->v2:
 * Updated commit description.
---
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 49 +++++++++++++---------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
index abe0ae7cbc44..c96d742422b3 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
@@ -132,18 +132,6 @@ &can_transceiver {
 	status = "okay";
 };
 
-&ehci0 {
-	status = "disabled";
-};
-
-&ehci1 {
-	status = "disabled";
-};
-
-&hsusb0 {
-	status = "disabled";
-};
-
 &i2c2 {
 	pinctrl-0 = <&i2c2_pins>;
 	pinctrl-names = "default";
@@ -195,19 +183,15 @@ &keys {
 #endif
 };
 
-&ohci0 {
-	status = "disabled";
-};
-
-&ohci1 {
-	status = "disabled";
-};
-
 &pcie {
 	pinctrl-0 = <&pcie_pins>;
 	pinctrl-names = "default";
 };
 
+&phyrst {
+	status = "okay";
+};
+
 &pinctrl {
 	audio_clk_pins: audio-clock {
 		pinmux = <RZG3L_PORT_PINMUX(H, 4, 6)>, /* AUDIO_CLK_B */
@@ -352,6 +336,16 @@ ssi0_pins: ssi0 {
 			 <RZG3L_PORT_PINMUX(H, 2, 9)>, /* SSIF0_RCK */
 			 <RZG3L_PORT_PINMUX(H, 3, 9)>; /* SSIF0_TXD */
 	};
+
+	usb0_pins: usb0 {
+		pinmux = <RZG3L_PORT_PINMUX(3, 0, 12)>, /* USB20_OVRCUR */
+			 <RZG3L_PORT_PINMUX(3, 1, 12)>; /* USB20_VBUSEN */
+	};
+
+	usb1_pins: usb1 {
+		pinmux = <RZG3L_PORT_PINMUX(3, 4, 12)>, /* USB21_OVRCUR */
+			 <RZG3L_PORT_PINMUX(3, 5, 12)>; /* USB21_VBUSEN */
+	};
 };
 
 #if SW_SER0_PMOD
@@ -427,3 +421,18 @@ &ssi0 {
 	status = "okay";
 };
 #endif
+
+&usb2_phy0 {
+	pinctrl-0 = <&usb0_pins>;
+	pinctrl-names = "default";
+	vbus-supply = <&usb0_vbus_otg>;
+	status = "okay";
+};
+
+&usb2_phy1 {
+	pinctrl-0 = <&usb1_pins>;
+	pinctrl-names = "default";
+	vbus-supply = <&usb1_vbus_otg>;
+	renesas,no-otg-pins;
+	status = "okay";
+};

-- 
2.43.0

