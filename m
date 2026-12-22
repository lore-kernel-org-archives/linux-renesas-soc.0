Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938938;
	b=eVrQDvDlvDvCaIRnvQK79K9cgmbUvYqBv1T5H96joByt/nsQMXxZ8w5I4Iz9iZaTxa/1
	 mc7uYtkrknv5Z1vAdlFwcMLfjr4jiw+vIfCwxYW+lBiq01K6/dTkb9gGOT6dqacFzBO+9
	 a9d6a/YvL6k8q4hSafzQtJirI27GckR2nkx/ZpkGOyXK8/SPUn4PIRsFDjjOVxmGnZ6+Y
	 juy6e9rmofO7LEs1FDXz5ikmYLoF7kNmtAOZaDj6GV8EbT4z2AyEYXNK6MR7g0opYpSRn
	 VwOiwsDSn48OnDDtYQ7H3fV01YWyvJW/pXvJNIZwniPQut+ovLAe6il5F+UN5a2/epQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KAkqiAuMZhrRER40NPPRU1NNH5x76zvnFN0h2uXjQf8=;
	b=Cf/1IH64iffhNE4I8FJ6dNZ+0KFnP5ZPvWiBJs75EfCpQzL+f4T/Xf0rrKzqkCK4zBfT
	 I1+woLSj/hviLVsI832q9hk4Edl5DPb1hiBw0662bb4cVZgArXbH19Q30ydRsFjP7ug8w
	 oe0uBlVdVKl1vo664XbHVkpDb2FuhIZyk3ar9dOcraSY8y8AXlevv7zPuZGMH0o0WYp4W
	 oS2O1a2J9eQr3e0PqC0tQF/3NzmD7jI/Bh/RgqG7AZFtQEf4V9D9cnR8tJ203vhW0QzY3
	 bHmLO2sscDLUU7vey4F/4ThklSgA9/w2ZQws4sFSh/aMey22hoivYvXeydYwZOHfhBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vetv3U2h;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D091660A2607
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D091660A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vetv3U2h
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efdb556955so303840f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 03:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938936; x=1798543736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KAkqiAuMZhrRER40NPPRU1NNH5x76zvnFN0h2uXjQf8=;
        b=vetv3U2hE0gea3VKh6CEOQu4JQwgrcCPZMMcoGYv07hmNR7xCx3Q9lxTk7RSK/wXZH
         BeQ8/+2AIV3kYyQ8XwE18t7iTFrV7/2HQP3tQS11fJ6BLi+XNnzq+dDUgYaxo9/DtpAN
         bqH/6TPmblHDEZsCvSGct1PirXLL7iYqdQrTPQRuUERtFFgKF93oK2eULoYZ9Pb/reIb
         rOjR41Lwit2FThNLa6xTSby1YaoFhXh/v45titP/IpneM2h5giq5yTskNRRahVHtqxla
         0AzZuDHpo0FaRH6RpyCOJ9ZIMMOKL/RpP+iM1aFr/M226s/XUCAuK/UCKe+6BnxzM4QD
         UBVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938936; x=1798543736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KAkqiAuMZhrRER40NPPRU1NNH5x76zvnFN0h2uXjQf8=;
        b=B1Mzac2Z7qSmpTDy+x1ZR/dvNlWdrglqjmsdHy+1k2JWMWAOm7YflkoxF5jTI+SniM
         xMxx8Fv3F3ytj4B6qNIGCV3RUMwf1chcGHpyIOTfffUQraMVHJm0Co2OlSj7QNfcMARi
         hCvryyYuWP02wBhsnepVeER2jAEiKT484+lNua+da3KGyrIcoC2ph9LaBzw2eVQjLuRU
         jf9TFSWAEO6Zb/t5mBX8aR6k4QYKEtXpMiuwKd2ZlFYvJ0H2+14XFjvh0HNasisfe/x0
         x0C2aGOssS6n7d2jsh9+3lLPy5O3oDVzx5TJ9ZChmFgT+xhfz20DxKOvBmJP8h/GDY6f
         4QHg==
X-Forwarded-Encrypted: i=1; AL+hErE/d5uPTJ0tbfBx4Oi8crnN3rRt9LCzuKb1sb0WtTaW7fmH2HyFIVLJJgZ2amLyPIMGl51E8x2eNdI1a1RTZL8FYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFs+hG8JF3dgaRWlvBhmu+8XSmGdV9Mg2sLVNaDB+IfKiaN9AQo
	rTBo0utGk7n5kKOYuBKC0W01Q09Rtqrak/aZBpgoHz9g5XyJE9MTs5NZj0BQNA==
X-Gm-Gg: AZFdTZcAh28nXii8Ns0IjpS/B1bMdL9aARNMYfnaMlI+c7m2v5UmvZKEKHQllFMLGY1
	L5AArN6ElXyv7xFxAMhMOt/D4Dlo3xKtIXAlSWL93O0rVLuQUEVsa6CE4cPalZ8nFJmxOQwq3es
	vH92uw3r49uq1cfV8zbwLB9HH6RK0drgS1/wQhzkrIHqM04bNTzbgOqLK3L6LE5jomGROyNAteE
	/Jp6KKUg3P2ZrJGddwfC2MxJSoI9qWjAh6SAD2WKFm1nFiLwU4WlOv3FAc2qxdc8ihbCNRn7p18
	r0wtDxNwrMyH69kOmSVvknh4adY5zh6d7BhEHcylLPliuckhW9WJhLSh0+8+rGFOIGARsGQ/9/M
	6nIO6qn2Mmhp33QMwLskHjGScMS+lp3jbNyHhyXK0TKxm4Ba+wvQB7FEva58ZRdpMDwfW7xMj2J
	wkLDyHtGOPdgeoswEGbFtpn14h3XdbTTnavKv6bngMsXW4fOrp3L5oI7Fa9MEZcJRnbv4qEnmaI
	oPPEo/ORcd13PE8SrwgYol2aDoHXyphkfMb1KuhwPAeEXrP9XF8secG1E4t2AWxV00WMXavaEJo
	CdF2WqLancKMut1t/gZho5Y84moxAdtJ9cUQqdF7T4YN5lfKs4afTkm4d9DvzXCyaJ2B7bssysP
	HOvIAJc6RdGJO5A==
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id ffacd0b85a97d-4f13630f810mr2067962f8f.47.1797938936392;
        Tue, 22 Dec 2026 03:28:56 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:56 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:55 +0000
Subject: [PATCH 5/6] arm64: dts: renesas: r9a08g046: Add XSPI node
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
Message-Id: <20261222-xspi_rzg3l-v1-5-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=1673;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=/yLxvmMEEQAqCT1KqmvwwU4G0q+yBWdYWtEgB0pkaB0=;
 b=KSO23sdQZrHWqcGYGt/gvUiBdkm8VgQB5M+6wSB55Etskum7Kr4aRy5Ism8DRHm9gJdA2UgcS
 sEP1glmA+NlCsWwr7c2eln7y90mYqSyKkLFNyBJwPSxYS8DJZEp87iQ
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the XSPI controller node to the RZ/G3L SoC dtsi.

The block is compatible with the one on RZ/G3E, so use the RZ/G3E
compatible as the fallback. Unlike RZ/G3E, the interrupts on RZ/G3L
are level-triggered.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index d31e238e8909..4f00d3912063 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -385,6 +385,28 @@ scif5: serial@1004e000 {
 			status = "disabled";
 		};
 
+		xspi: spi@10060000 {
+			compatible = "renesas,r9a08g046-xspi", "renesas,r9a09g047-xspi";
+			reg = <0 0x10060000 0 0x10000>,
+			      <0 0x20000000 0 0x10000000>;
+			reg-names = "regs", "dirmap";
+			interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 43 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "level", "err_level";
+			clocks = <&cpg CPG_MOD R9A08G046_XSPI_HCLK>,
+				 <&cpg CPG_MOD R9A08G046_XSPI_ACLK>,
+				 <&cpg CPG_MOD R9A08G046_XSPI_CLK>,
+				 <&cpg CPG_MOD R9A08G046_XSPI_CLKX2>;
+			clock-names = "ahb", "axi", "spi", "spix2";
+			resets = <&cpg R9A08G046_XSPI_HRESETN>,
+				 <&cpg R9A08G046_XSPI_ARESETN>;
+			reset-names = "hresetn", "aresetn";
+			power-domains = <&cpg>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		i2c0: i2c@100ae000 {
 			compatible = "renesas,riic-r9a08g046", "renesas,riic-r9a09g057";
 			reg = <0 0x100ae000 0 0x400>;

-- 
2.43.0

