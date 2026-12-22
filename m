Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938935;
	b=xPe6harq9pANQQRROX9VTkAZ9ShzVPyumyrROBONsamqoxFndKyDWNaMQxGPHeQadBnc
	 ISYJu/9FzB5EjtYCtxPtbixUSEoe+pWUYbjtP1n1W+Z1RwRMVKBiDIr4DHEBVmPmOe/hq
	 nQkNh1qZYVmwix8WiDK7jerviJeFe6gXV7qKK+DOtXW4cUOPA8j40JUGHhsXHsP8H/T9H
	 sxgvgr31WPR1/5T4BGA+s+le3f7gkqr8jY5uTaPVUoDcw5tizFOl08aZvX93Jz5HG+pR1
	 AircMNdCOlEoO8tDcGHLX+NCfZFgK5aTCkzv/R7Xf+tInGP5L/EWnweZf7Ut512m7ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7As/nlc2oyACPmCwQfXKEy0qt9p679p9jjWVR4A9aP0=;
	b=cXo25caOQo/j5p1Zk/wNyZ/oZSB+fNGv5dNfDMHEVfxBlf4gm+ttJdZRPkpazT5ZhBs4
	 jLBlXNVNDYlcK/4cFlYO05pRPsXY+GLMn+5bSYXjXoIypsqaHMYYB5pi+9K9Hf9bGrYdx
	 9IxKwscMW/H2NZgOdSMJ7y3OZGx9prM+J71by0GvqRB1185W6R954h7BKcwqIilvcjIqw
	 ff9bwS8QAMdLO/vM9IdTPFOYFgqxOm7s912WhQ8v/G2HGm8zqTinXKGLz3EvLwQ2ygRXc
	 nZyvhTJfeTAvos7q2AiFJ5vtuEuejHL2FacOV9mJNBgmXqFz05QEh/wXtw7xQ9qDhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzPmVtu3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E2B606A339
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E2B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzPmVtu3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6109765e9.1
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 03:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938933; x=1798543733; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7As/nlc2oyACPmCwQfXKEy0qt9p679p9jjWVR4A9aP0=;
        b=JzPmVtu3NSZYeWyS2DlO4+IXcXzz27spv9Hc/P7U2O12mE01kX8kumJoSVa8FlNYi7
         LWhH/Vj04qybyIscsAlLurDijz/3tMilqcD631L6rwxjmOLH7jB+9qjkqmBHD78ybBNY
         ptEq1M+TEO+fQ6RePhGJKDTmCbzMPVo5LnX0DojcmyU/tHwq8vysmSbAjHCoSET9aMa6
         BPBHS8G/Nnw+ZY2GxzPR5WkmNZSOUxVnrRY7d1UFJZfrsoBChzRpRn2lG2OC/5rqdSzv
         fAX7q7xQyPpnxt3ci6Y5ljNH8GM5X2svqeivd8QJePpKcmzzYhhrfBHD2uVNz/CGccZg
         KBRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938933; x=1798543733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7As/nlc2oyACPmCwQfXKEy0qt9p679p9jjWVR4A9aP0=;
        b=yU25uiCLSBCloNGSe12Em8KMWjq+xyKpbSwdwB+8yxceW+PFIOeeJ2AbiryqCCp7rt
         ub2xmqR1aOpcGIiAgA9frP1LNcdkeJ5cXnWd9/wF3ME2CSG6hKzIUNGzTDqPqTYLG7Fi
         5mtq0aW0p2qaO9D4zdB9RNOyta6t5z1Q9h8RyHch3Rjr2iTb2PDBzknRT3bP244YQvac
         a6YiKseQ5SyEavlYY7ka8e00dxcNUcZfwBiYu6cMWqc/f9UGAZNGlvUs6rwb1QtQ41gB
         iTgYPg8Cqofm9KDJxb8vSX2W5gSIHFoiJJILIwYEfhxkCfDQkSJNP+ixQfgcBPA+2YCc
         zB1Q==
X-Forwarded-Encrypted: i=1; AL+hErFAtBxEKYZXvpir2i85eS6EMmKGDWBGi2szgliueWN08l0AQRAsI2DfCJhRBQ9A7OWI/Dgsk9Qm5UQPARXDi9fT2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGaCNfNaB70GZlE12EKsx8lwW53XeJu+PzgFzVpU6+2/zAFYLH9
	wduq3lyDAdKESjjZly1jaYta/i7IiklxHijr8f0+TSDh6qLU8LPjmyN/YaxWdQ==
X-Gm-Gg: AZFdTZfIoMRtlcZX4Mw5v7lx6aQUp0Pw9QDB9fAhxVTKtIiUvwqOh51CbOop4BmYWjn
	JDVuSlcjWsSumspOZAf7mjWcP521sSj5qF/k4qxSnDtctnuSIW7W7bdNoE79WcnGa04YOR6Cfng
	S9bicWWHLyvRj2OGsnvddUkWU6Nxi1LslijlqjCn4nc6GMP6uOGQYi5eV/RZdEnO34D6VYNPE0Z
	mcAm658hcA/rNI5E/3BI8Uf5k9J6V1eJo9XUuBJhFGzjvqoqPKT0Cc3Br3qE/NNj3GBEylky3Fd
	kphQqRAR+LsjLLpdAjERCNVqv4kCH9tpxFGV8N5qJvpJSnIlM3o1ZDaPKXCHLSPzVfIWoiedTHD
	aotFN9P0x5hJmVT7inb64aewXKWgiF/SXg9qTP0Mraw7WtrUeL236I9i2psuFBhkbbJ2PJlKpdo
	Ez+I7VJqlfv62UFRPng8SNFmnPP9hN/9PbfdUxyTaMDNhq/pUMA+NlQM1bl8IIFSM80/bGNRsxI
	NwHeWJessKIYFsbYlmt1zB4VtsTKsCCX9jotQN7dY0FBJzo75PWR71UslrhuiwNydM4hsO3tyPn
	287FRla7OhJEyBq75JIb0Z7/2s41D3VDbdkOy5oBUa63bou3ue4vU/AF3oDfz0WmIMZ13WFhpOE
	9gsjiMHq1O42Y
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr31365015e9.5.1797938933503;
        Tue, 22 Dec 2026 03:28:53 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:53 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:51 +0000
Subject: [PATCH 1/6] dt-bindings: memory: renesas,rzg3e-xspi: Document
 RZ/G3L support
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
Message-Id: <20261222-xspi_rzg3l-v1-1-0dce0df2eb7d@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=3640;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=p1SplJ94XoO1K7S4N+bwKiYc/kJEUNIdsDBI7UDk3ng=;
 b=FLRiVJly7JImL8wUq1ly7mPSHs7CMhMj2yOpXKp68tTODBcPy2xxzpBi/zPlQ89hz++sbs7HM
 H9Mtdoih+/hBn+9AzUitpbOJLBfY7vdyQcCkubj9cr6goeStdbXhjtB
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the xSPI controller found on the Renesas RZ/G3L SoC. It is
identical to the one on the RZ/G3E SoC, except that its interrupts are
level-triggered rather than pulse (edge) signals. The trigger type is
described by the interrupt specifier, so keep the existing
interrupt-names and use RZ/G3E as the fallback compatible.

Drop "pulse" from the interrupt descriptions, as it does not apply to
all supported SoCs.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 .../memory-controllers/renesas,rzg3e-xspi.yaml     | 87 +++++++++++++---------
 1 file changed, 53 insertions(+), 34 deletions(-)

diff --git a/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml b/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
index cdeca4c795f3..eaf5ee9a0fda 100644
--- a/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
+++ b/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
@@ -18,9 +18,6 @@ description: |
   subnode:
   -  "jedec,spi-nor";
 
-allOf:
-  - $ref: /schemas/spi/spi-controller.yaml#
-
 properties:
   compatible:
     oneOf:
@@ -28,6 +25,7 @@ properties:
 
       - items:
           - enum:
+              - renesas,r9a08g046-xspi  # RZ/G3L
               - renesas,r9a09g056-xspi  # RZ/V2N
               - renesas,r9a09g057-xspi  # RZ/V2H(P)
               - renesas,r9a09g077-xspi  # RZ/T2H
@@ -46,13 +44,13 @@ properties:
 
   interrupts:
     items:
-      - description: Interrupt pulse signal by factors excluding errors
-      - description: Interrupt pulse signal by error factors
+      - description: Interrupt signal by factors excluding errors
+      - description: Interrupt signal by error factors
 
   interrupt-names:
     items:
-      - const: pulse
-      - const: err_pulse
+      - enum: [pulse, level]
+      - enum: [err_pulse, err_level]
 
   clocks:
     oneOf:
@@ -121,33 +119,54 @@ required:
   - '#address-cells'
   - '#size-cells'
 
-if:
-  properties:
-    compatible:
-      contains:
-        enum:
-          - renesas,r9a09g077-xspi
-          - renesas,r9a09g087-xspi
-then:
-  properties:
-    clocks:
-      maxItems: 2
-    clock-names:
-      maxItems: 2
-    resets:
-      maxItems: 1
-    reset-names:
-      maxItems: 1
-else:
-  properties:
-    clocks:
-      minItems: 4
-    clock-names:
-      minItems: 4
-    resets:
-      minItems: 2
-    reset-names:
-      minItems: 2
+allOf:
+  - $ref: /schemas/spi/spi-controller.yaml#
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - renesas,r9a09g077-xspi
+              - renesas,r9a09g087-xspi
+    then:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+    else:
+      properties:
+        clocks:
+          minItems: 4
+        clock-names:
+          minItems: 4
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a08g046-xspi
+    then:
+      properties:
+        interrupt-names:
+          items:
+            - const: level
+            - const: err_level
+    else:
+      properties:
+        interrupt-names:
+          items:
+            - const: pulse
+            - const: err_pulse
 
 unevaluatedProperties: false
 

-- 
2.43.0

