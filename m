Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439116;
	b=lsev0T3JpGbtbp7APORGnP/GMhCrb8FyiwoiWD7ygxrQmLP/fgayNmMfPveuak6f5w+k
	 A7JLzJ67HiqLvk5SNrr3xwUKF9oGh5kacfr8d1DNDWyyJoodV3zAxJLJXRtOTNFl2q2pJ
	 H/lljoHsb9s5r53GKC+mAINbu5J1RB/VC+feYPpw5pTLR8KfQU+NCejEjRBerdfiP1hiT
	 Io7TnVF2kJdkfu2/Ij1gtIHTS2AgruUst3nfe2cfHelFBYKuiKB5Ab50rh+elIUyO64bw
	 DYtitVcVCDwRPuFGDCWdZy/264A/mKj41nJpwdDdM6bFJKV8ta4Wb3tPxE+xUtOLfcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439116;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vMUC+dQ7wq6b+x+PeeyofnCnqC4j64pW+HXMl0EhfoQ=;
	b=uYjwn8a12peLeXINDqzA1y0fHueIFJ83B+TogXkKHMnhJMY69yd0IUPLB53Yr2fMAOMI
	 7ls/jfivV8xH9jjgioEWo3stc225z4cMXDgcvQ+f/2ihdzzzBNNhQ1yzAJq139AOxIvtU
	 9pSvMEBSHZ5T4VwTUPkKTRYOWcBwuE4lUDfIUgh37F/W6yL04P1qqSMXhVNEa0079hM/+
	 2Jj791mwFf/onITXewME1xyjp+eIQrQk2p8I4CNvbU8bXMq1m0Klamz9e6b8CPeHCurHI
	 CzOBoWM1wrfjBjg0IGtxJZJGmEsFv3t88OufwByjo2NlJqDmohxWynv5HlbIQ5JFDiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=IP9Z9BRb;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE93606A32C
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 16:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE93606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=IP9Z9BRb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=vMUC+dQ7wq6b+x+PeeyofnCnqC4j64pW+HXMl0EhfoQ=; b=IP9Z9B
	Rb81aS7TjWSxZforr1RiW+xbjeNvLUlH3SoI2Yx0Wj6LGnwWGGXQpNEeUwIvC1uq
	8UxLcdQxpESESg+cTBvp8m9hSew+1nho4xe8Cc9SNDXe3yeB8c93jKDwdPf4yUqc
	QIRW1L9QpfXm76RruV5Fhi1aBCcUcWUvFk27HpwaUYXPj9wMj6dEqc0kNAlB0M6s
	JYKAPTwd9XNT0jXE4QlTYrkNNS9GLN/q3tHdVOHFY3UOQCmDv5H38qJ/1dfJIjCL
	yi1AH03SfVuLjQL1zO1zv5PlMkeWc7mhkaFADSuJq2be+zw4xrQ8BppxLjj8CsN1
	cJC86dWVYIqjXfDA==
Received: (qmail 1113835 invoked from network); 16 Dec 2026 17:38:31 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 17:38:31 +0100
X-UD-Smtp-Session: l3s3148p1@cAu258JiKqgujnvj
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
Date: Wed, 16 Dec 2026 17:38:21 +0100
Message-ID: <20261216163820.25441-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216163820.25441-4-wsa+renesas@sang-engineering.com>
References: <20261216163820.25441-4-wsa+renesas@sang-engineering.com>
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

And with it, the family compatible for the Gen5 family. This instance
utilizes 2 resets, but only 1 interrupt and clock.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---

Change since v1:
* add else-branch to enforce old settings for Gen3/4

 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
index ffafe9a6d3f5..fc235fba4171 100644
--- a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
@@ -26,25 +26,34 @@ properties:
               - renesas,r8a779h0-wwdt  # R-Car V4M
           - const: renesas,rcar-gen4-wwdt
 
+      - items:
+          - enum:
+              - renesas,r8a78000-wwdt  # R-Car X5H
+          - const: renesas,rcar-gen5-wwdt
+
   reg:
     maxItems: 1
 
   interrupts:
+    minItems: 1
     items:
       - description: Pretimeout, 75% of overflow reached
       - description: Error occurred
 
   interrupt-names:
+    minItems: 1
     items:
       - const: pretimeout
       - const: error
 
   clocks:
+    minItems: 1
     items:
       - description: Counting clock
       - description: Bus clock
 
   clock-names:
+    minItems: 1
     items:
       - const: cnt
       - const: bus
@@ -83,6 +92,7 @@ allOf:
             enum:
               - renesas,r8a779a0-wwdt
               - renesas,r8a779f0-wwdt
+              - renesas,rcar-gen5-wwdt
     then:
       properties:
         resets:
@@ -90,6 +100,33 @@ allOf:
         reset-names:
           minItems: 2
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - renesas,rcar-gen5-wwdt
+    then:
+      properties:
+        interrupts:
+          maxItems: 1
+        interrupt-names:
+          maxItems: 1
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+    else:
+      properties:
+        interrupts:
+          minItems: 2
+        interrupt-names:
+          minItems: 2
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
+
 additionalProperties: false
 
 examples:
-- 
2.53.0

