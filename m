Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790006;
	b=IvKCl4ofx8t4rd9mE7bslquIbS+iC5k5lKC/n9TwV5maUrfKAiJJFQ9z50BgG1kvb5Aa
	 j3iIT3mVLmBz7zfXqIT+oV54bilRqjjRcUQfH7Wx2ghH88OgpgyuIdfA6oiWXby/dWTOL
	 WgaA0nzj79n1Zcs2dErxhFbaxCJe787Q7B/DHUJgVkwLl/lv6ppAKcVnu8YfKO5I//93n
	 BlEXrpRJvpf1rMKvhlaohhcq3A1nS5bij0ELV8Zg956aitA6Lz4cjCr5+0CD+PFJKxe2y
	 4qU/DBB27fwLMj/KD8OU5wcpOivKlfSSl66RSDvQ5ue6Uh4XX2NpuXaaXh0jbZ6gcow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3cCZ5ch8AZXoYXs0kzMN7FK+tOdGcv8fiVkaQElOhSg=;
	b=Z8BQYde0Mr7t0S1BrXF3W+HD7dHhIdTMyv/G2G9S5K4RE6uicuaH/WiM/8HsMNpzyezd
	 hd7dvC1gj+yJ/tWuvU6G2p1ZwD3CD65bm3KTldRhU1Lt/2SuGsE94L5lf1F5l55WVutiq
	 0+SktXQ6DmHVNUnbKViyQ0nekhQgQ6lcZbnv+zRc12FVGfFvAIfch4pVGuIBfW45Hud9h
	 WrM6LC5UFT7ZzKa+kUle9972rNknFSoIwIQ84Q4rMEtcF7jO6pfKFiXm1JFvAaN1w9Bib
	 gqNCnr5UcQyo1QaAkBJpOrV1W9cafUlnXXhxmpfBrWSpXaqkNVaR6OifhRYdiEiEoYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0XQ6ANz;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CD0606A336
	for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 18:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CD0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0XQ6ANz
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso4326825e9.1
        for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 10:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790004; x=1798394804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cCZ5ch8AZXoYXs0kzMN7FK+tOdGcv8fiVkaQElOhSg=;
        b=N0XQ6ANz5E3pXbLEab1AMNt9izWutn+k+gJaFlQ1VtDfuvvNhcpSCtYaauDbVrFIoG
         cUsg1N8hnpAnfZhfy88FzabJttTH9GixvECgeEMwsSAkSg74sXH+oN+99P7WQ6ILc/9L
         dvAj07z0jwXzKtcI1dTcG4WDGSRepfTLTFjWlsLAG/rmUarpG5vEIZQ3p4IAD3ixM0T3
         gUYE6ADpwNvSVBXCjooXypUtCa1Zy5mB+8JDOjagfXehCcvz4SDdHXgrRfhQwNNUKvY8
         rxnLB0k/6qfBke5X7x2I2weO4pZ+QC7/g0cNfGOMWmOhGNpGh30KaNqPWzQhowV6Wqow
         6Nyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790004; x=1798394804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cCZ5ch8AZXoYXs0kzMN7FK+tOdGcv8fiVkaQElOhSg=;
        b=VjqzFaWPxwa32SGq/OgvZgwo0MaWPP6Kkr9xY29oShIhFGYZBD9EuVjwBhwaA/f3Aa
         HEQd5AcLab0ohT9tg3KtQTH6jPqFkOE0F7BcAbNLpOmKnJvsERFYcCsRb9w9PMD16jU0
         Z3HQNcUMo1r3xX/ZhqBOG/dDmhYQC4YOmEWvhvpqrUGV/KA0szVOGUBciZNhks7CDxUD
         CTtLOsdBJzszeW3tGZT6LFuh28/cy3kILkUmzZ15UJeLfi5PSmUuaUg7a1y4be9j5UCq
         w7ZpclJ6A6Nm6F4o9zT72+KW8V6QyxTrlSDZyyJ6KBJV2MVVqrxvINP4ayoKnSAYq90j
         /EyA==
X-Gm-Message-State: AB4q+uFjNLQ+QpvL33yIlFK8APuaKubglmtgSiq1XiTWqs5ygGpmp3YS
	QKZf2FPC1eeXyb+du/ti8Q7uv3tk3QeePkd1aXJxF7SaDbbWBBMAvrvf
X-Gm-Gg: AZFdTZdFCJ09jFzj7FjpD5qtxUFvmZjP5GFLhaa3dMwH7M1O2E6ZQAaXyt33W/YXlaO
	yYeG6i44CpJfItwihLQ53ASRgLV3TpJNApyyAf+RTgDifhb/ooegG/nCAAE9Su2Y758Wd2ghE58
	9p5mORfwMKDswJw4lCXGiUrDSuDsJngAIuUBk1JIrYPF7zIW4nkcrCSYOmfWHLYkVn5xN2bFsFE
	y5jJIkusayHQJA/EXhjTppX/5vmxSc6kVg0+wPJMis6n+6srOeetlPd+QgSb+OIwwFZnyU3D0Mk
	Tztsvp31Ezd0qzn642Y3jJbmYmaWaGQLTz7ExlRHP81JqwBxukTZAB+iwTRtMjOkQX9D5s35Uba
	1Qc4yR4vfC7Ewu4c4dv2OdaTUpTOMbLg/eEgGzPuTZ8shbbqnaPZMmZ7rq99bNOH9onQ/ORKH5D
	m+F5gTmID0kNYcQpSlnf1yogvpuf1tKBCQF0NanRVxEh0bjPfXSzbSFX/sG2bUwnD+Hadr8g1P0
	miqmemJfaC9HrXa76z7lrJOAODquZ3rGygJWwUMB2vFgPsJoyX/KoC0O62eh0xdBnapuzfL5eSO
	uAMczmM9iXLxIiGLWJvoXToYqgahpnfKjIdLivDU3cdMK854ZoFl5ipEU23W2/gxR+IWijYgFZ1
	TtEDL0GbU7TA=
X-Received: by 2002:a05:600c:a0b:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdb254b21emr83391205e9.6.1797790004181;
        Sun, 20 Dec 2026 10:06:44 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:43 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:38 +0000
Subject: [PATCH v3 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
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
Message-Id: <20261220-t2n_bringup-v3-4-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=4529;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=wra4Q3ciFpFjZlFbJwj5/SDF0n+owvfvBmw5W+wpqA0=;
 b=fQFhAVZtinE+qqiYTLdNEFBX6dOPJwIbvUBISUh4o/1VjSB7ZpAHDZopBw8qOD3Zqr+zIBWYw
 S75mApdYgpzBJhE5J3/zR9E6m5Ri4fzJlaghPKcs6MIgTbXIpVIx3sz
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
binding.

Unlike the RZ/T2H and RZ/N2H, which take a single external clock input
(extal), the RZ/T2N has three clock inputs: extal, sciextclk and tck.
Add a dedicated compatible and constrain clocks/clock-names to these
three inputs for the RZ/T2N, and limit the RZ/T2H and RZ/N2H to a single
clock. The remaining SoCs keep their existing constraints.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- Restore the previous constraints for the remaining SoCs by limiting
  clocks and clock-names to two items, and clock-names to extal, extalr
  and usb_extal.
v2
- Updated commit description
- Added missing tck
- Fixed the header with *_CPG_MSSR_H__
- Replaced the macro R9A07G076_CLK_CR52_CPU{0,1}->R9A07G076_CLK_CR52C{0,1}
- Collected tag
---
 .../bindings/clock/renesas,cpg-mssr.yaml           | 45 ++++++++++++++++++++--
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24 ++++++++++++
 2 files changed, 66 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
index 655154534c0f..26233ec26b06 100644
--- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -52,6 +52,7 @@ properties:
       - renesas,r8a779f0-cpg-mssr # R-Car S4-8
       - renesas,r8a779g0-cpg-mssr # R-Car V4H
       - renesas,r8a779h0-cpg-mssr # R-Car V4M
+      - renesas,r9a07g076-cpg-mssr # RZ/T2N
       - renesas,r9a09g077-cpg-mssr # RZ/T2H
       - renesas,r9a09g087-cpg-mssr # RZ/N2H
 
@@ -65,16 +66,18 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   clock-names:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
     items:
       enum:
         - extal     # All
         - extalr    # Most R-Car Gen3 and RZ/G2
         - usb_extal # Most R-Car Gen2 and RZ/G1
+        - sciextclk # RZ/T2N
+        - tck       # RZ/T2N
 
   '#clock-cells':
     description: |
@@ -108,6 +111,22 @@ required:
   - '#power-domain-cells'
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a07g076-cpg-mssr
+    then:
+      properties:
+        reg:
+          minItems: 2
+        clocks:
+          minItems: 3
+        clock-names:
+          items:
+            - const: extal
+            - const: sciextclk
+            - const: tck
   - if:
       properties:
         compatible:
@@ -119,13 +138,33 @@ allOf:
       properties:
         reg:
           minItems: 2
+        clocks:
+          maxItems: 1
         clock-names:
           items:
             - const: extal
-    else:
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              enum:
+                - renesas,r9a07g076-cpg-mssr
+                - renesas,r9a09g077-cpg-mssr
+                - renesas,r9a09g087-cpg-mssr
+    then:
       properties:
         reg:
           maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+          items:
+            enum:
+              - extal
+              - extalr
+              - usb_extal
   - if:
       not:
         properties:
diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
new file mode 100644
index 000000000000..047a40641a76
--- /dev/null
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__
+#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__
+
+#include <dt-bindings/clock/renesas-cpg-mssr.h>
+
+/* R9A07G076 CPG Core Clocks */
+#define R9A07G076_CLK_CA55C0		0
+#define R9A07G076_CLK_CA55C1		1
+#define R9A07G076_CLK_CA55S		2
+#define R9A07G076_CLK_CR52C0		3
+#define R9A07G076_CLK_CR52C1		4
+#define R9A07G076_CLK_CKIO		5
+#define R9A07G076_CLK_PCLKAH		6
+#define R9A07G076_CLK_PCLKAM		7
+#define R9A07G076_CLK_PCLKAL		8
+#define R9A07G076_CLK_PCLKH		9
+#define R9A07G076_CLK_PCLKM		10
+
+#endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__ */

-- 
2.43.0

