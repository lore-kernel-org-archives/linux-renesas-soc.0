Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886744;
	b=qmQSH6cUYkO8GlzzOrh7doOkP90wTRsOIh3X92NXTfeyQl08tt0KcaqHar35CQwKmjyh
	 urycCLYMtl/oAsB+vAtZ6T9ekrN/Tesg3Mvg5JlXBU8Wd9igQEsMZzpLxixVzbOeUJcKg
	 3AcFU3r1o5U29pZqUrk2zvWy9UlpOfU0NTejIICEHAFq4FGiaW6OPa5UIBjR8y7XXQ+fR
	 fS4h6D1w9l2YkQfhs4JsvpeXI8XRJDjvEHz0yZnS0/Hrys8NjTBLBNdE/VBwPdtuJXOYO
	 WUjA/j9KV+7sNGXS7R6F5W6hk1TQaciZ6I/fOFirB4a1BeZRCYvJRiQqITiDfd+bzTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X+fuQEsSRIRNzR75RUTkGPebMPAEjqiJIbnKbK9fq5k=;
	b=WwFbjpV8NQ0HQ4RfjXXevv0slNUpuinv41O6t+wDUObrsb/Q3Vgi/98A/xaY2X6ApWcM
	 p+ixdutGAorDBYdp+82CzSv3VOqjCoLi0GUsHllqouaRkEyIv2B70v3qivKP7kexB/hr3
	 pqnUg2rCbmBUK2KKI+b2PNZLklgDYhMl90ynbWf+x57+QRuiBpblGKO1SC80Z6FiVnc6c
	 UJiolZ3qjbwR0AUWjxI96CTW1RV/PJFJkSe8s67qZKkBja0XSleJUY394cX34SXOWo7DF
	 prcPjVgmDOj4W2/6bYB1OJHHc/jhFk9rymdhf4krKG0Ia+Aezw9QJ+32NgsK131Ommw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhRC9xMV;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508DB606A32D
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 07:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhRC9xMV
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso13062755e9.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 23:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886743; x=1797491543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+fuQEsSRIRNzR75RUTkGPebMPAEjqiJIbnKbK9fq5k=;
        b=KhRC9xMVOVP8+uH4k8Jlkxgir4xMPrMskwmA9cVv1GcDy/Nz4PweoEh1sQxVujs338
         2IAlgutao72xi5LnOmAM+XylqlZtoHMEsRfBGWMIiPGbK7tye733hgtxaOJwIRh6n/Er
         CFEb6yWowEz+Ip42nqXup6A3lT4WFdt5fS/CRpaPkY4IHsXf/f7ut03VjyfSNXvWMWpz
         ATVnxToMzy+hk0grPOnpYAR3JjVurbOKvAgqxv0a/Yj27Jd6xv8ozcDB0mzUQXdPD7uL
         D3EsTyDOrWZHWVGcYqdPwFq0CNg7quYq69PGCJ2Q4Dv1G3Nwu5N2MJa+ro+qHrMhX0Jt
         FGVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886743; x=1797491543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+fuQEsSRIRNzR75RUTkGPebMPAEjqiJIbnKbK9fq5k=;
        b=EZEcDbt9hTThii+X6q7GSeMdZHy26yAFL1LTBNRECHdteFRRCi7Zjdu8xtX1VmDkxV
         QwqIniCrJcLHSXZwxhynyUqfvNuDL753xUbFrEvo02SDP7yf6PI3XxY25l96mEnHi74Z
         ol9ZNSBFDYqsl728ElChMahozf8gXcclss+4NC9wRTbdk8iCwKO4dyImJ+uc5UgqvCFJ
         izOisgG4U5b3p2Pb/7U605DR4QTfrOIpJMNNa34kDxxnCBMM24XDXNzvUyn0np66m73p
         16VgSuhmIEQQknJWuEMxtugdXESudBnWovHS1gnPAFCevgV4GjdsMRZGVfniORuJ7/x2
         rtvA==
X-Forwarded-Encrypted: i=1; AL+hErGE6NkcDL8vqR7sUml3fDfKYZkmAtluxyyS0QfAeY7WTJIrNCv1nCcy3z+dG1hxdQG5wkscA7IR16EZADwUuF39vQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/qCyICa/ZawwvaYNVC5l7jBRlSEDp76o+cHBkESHp7PzjW4SXB
	g767x17JxSTw7kOdszXcH0Q/pv1PgwAaYTaw2diIkcF8qRESyHORlgcU
X-Gm-Gg: AZFdTZebuyHm/i4CTS/XMZuL6PtzzyUuPo0IncUD9BHmBUonF+OpSa/EmZibE7Q38x2
	kWhjVASTy0p1aJ/ss4+F99bklTDDi5uyjlG1u3cDeL0Z6D0DayRyRYDAC0xXHCYr+J/vJJidmYK
	EQaE6af8aSfdS55d2ict8e3myplX3ssRyKdBDkn6Ay2dfaMPAloBXhY5OTv7ur7TD11Kc5ca6EG
	3cXXsMSnJdR+FnNNzC/oqqEf3lCrG9Tdlx+0ob7JvL56aSaueCbkH4U1zyJj0e74K5IZigBg45M
	GAXuh+oL08qUpp1H/S4RYJwVmz/nirvhF3R6dsDCJ5RottQi+u2VrHO0NvcR/LgiNscC3lvZYZO
	uhDa+BemYX3MHJSRnuNj17yYbVsC9sD3iZ0b6x3giDLi1weSjWQkt212gX2yEcgDPiU39OvCkGj
	3tuzTD1NkcvzwCoIIjFmDOp3xTrHpgAkSzxncsmYTmO72FOXfZ1NvXMPYJJiRDoudF1gmAVJK3+
	kvw590FJCY70AQ4jdLuf9jsp0kyBEzNRbIrbX4JGXccoKNpsdbpHDzggJ8DCiR1dsuzyTu43xKw
	Z4NJdn3D37aWPby3luYqNCnz3QXHLkdXv77ijEwsaLu5DxeXdGtRgwmGIe1DN+EF/Q==
X-Received: by 2002:a05:600c:8b28:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bc0ed484afmr85712225e9.17.1796886742682;
        Wed, 09 Dec 2026 23:12:22 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:22 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:20 +0000
Subject: [PATCH 1/4] dt-bindings: clock: renesas,r9a07g076: Add Ethernet
 clock IDs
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
Message-Id: <20261210-eth_t2n-v1-1-9ff9eaf34098@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=947;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=0BKta2gx8Aj+DdNape7kZ9L8a9hpQnIeeX1NuWDvTbs=;
 b=ZyH9oxqySZolQ5kyjZdxu3GzMUxkQ6D410aK8tgi7tAbMFqKnPKRKmJ8Y0F0jKA6T41qAAeXw
 NqPF9y+yvkbC/PkhFCpqJ/i3fWiAlNN0eVAqF/ssjQJbGCd9PQnQTSX
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add clock definitions for Ethernet (ETCLK A-E) to R9A07G076 SoC. These
definitions are required for describing Ethernet devices in DT.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
index d554106dec23..ce8dccb247fa 100644
--- a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -20,5 +20,10 @@
 #define R9A07G076_CLK_PCLKAL		8
 #define R9A07G076_CLK_PCLKH		9
 #define R9A07G076_CLK_PCLKM		10
+#define R9A07G076_ETCLKA		11
+#define R9A07G076_ETCLKB		12
+#define R9A07G076_ETCLKC		13
+#define R9A07G076_ETCLKD		14
+#define R9A07G076_ETCLKE		15
 
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__ */

-- 
2.43.0

