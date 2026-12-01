Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118817;
	b=saHqw9FCmOi1soZQMSg1+10MoolMgry/8g2uUpNFeFmU6y0US+zryav1nkEhrDZTgxhM
	 hjJEUAL2xDHK1z8OYkcSqwTSQZZ4fFhFv3URno22hrHfDAnLIPYiGj9zZUUjiIdPcTxG3
	 iGlCWfsfNCZ9RJq/WcfdlZjkRIvOEEVUikaGEWBkIeCqPtGyr+zr1HmElORpQblNFrV+J
	 UETWfcc4IZ+k/C2QmOt+cD5J9UPtjO8Tt+T69u1Ra4CM7IMExSlm80JW3/NaUSJ+T7yyO
	 wKTkXXipGF1g5Kbma/9eYEydQnv1P4+8VaEEKPYTfO14O6s7zZzzGb31zDeQ4Arc+fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118817;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K3H5Ow2ZFzhD6XI8W/vf4dkP0CrNNnw04Fp4tXeYrnc=;
	b=wNTnsHCkeZA9tBSXOwRvATPIEJqM8rdOP6k03cgtgl304ECapW1OZznnhYO5qPOzPCtg
	 etUqe8GQjfcAORrfoqFzhV+x/4nfy74gSYLbA7pnBLMFhe7Cm5yAjgxUoGMpnjTUBhmm7
	 lA6rqAQ9SLgysCM4Jkun7j8/CdCQXNYuWbS7QzOyQZk3SB3B7iRs5fSzVlqRNojXlCso0
	 wjnpWsS7bUJ/NWJKVzLWXA9mKSXKsV59OE/9GnkzrsapoXkUCvFPkKzfFzvbP3p5aeM/C
	 EKB/RZq1spLsoIms5JX3+Sn78uaAn7eMrhGZ8wKznmQygyJzaewqmC4PRKZL8TdJ6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=O1cRIex1;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95386606A680
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 09:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95386606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=O1cRIex1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=K3H5Ow2ZFzhD6XI8W/vf4dkP0CrNNnw04Fp4tXeYrnc=; b=O1cRIe
	x1P8XzAosce9YoJFWupQlqXnW/X6wzZoJ1W5UMTx167y3U7v/y28/+I8mEbWNPRR
	5eHQpUo3Qk7Z5GLZEcywSCIUFrClfhaTY0dLqx6of37l3JlnYxAJKva8E1fi6YcT
	GtYksDHwQzc1jBRdH46w0h/9LA1gDna+8Ax04K+UzyuOc+cPbTSxY4ahsspmWhQp
	rpvwBEa+cvOcIkrPZxP0+lfnSvml2QPFcp1Ii8W0pN6ixyG6NQZUNdVhTRCcVsEZ
	cRDLhgoiZofP+fsfSYB4Dwyrj/Lq+fRHFHXQh+FMeRLmwsEXO5/sdMZXnv1QPzGR
	6oN86oAbBDEsRP9A==
Received: (qmail 218376 invoked from network); 1 Dec 2026 10:53:17 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 10:53:17 +0100
X-UD-Smtp-Session: l3s3148p1@ThPafo9hYrEujnuD
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-i3c@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: i3c: renesas,i3c: add R-Car Gen5 support
Date: Tue,  1 Dec 2026 10:52:58 +0100
Message-ID: <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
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

X5H is the first member of the R-Car Gen5 family. The biggest change is
that only one interrupt is used instead of many. Also, only one reset is
needed.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---

Passed 'dt_binding_check' and 'dtbs_check' for all users of this I3C
controller here.

 .../devicetree/bindings/i3c/renesas,i3c.yaml  | 108 ++++++++++++------
 1 file changed, 70 insertions(+), 38 deletions(-)

diff --git a/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml b/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
index a20d875086d4..ceff97a5ddf7 100644
--- a/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
+++ b/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
@@ -22,51 +22,59 @@ properties:
               - renesas,r9a09g056-i3c # RZ/V2N
               - renesas,r9a09g057-i3c # RZ/V2H(P)
           - const: renesas,r9a09g047-i3c
+      - items:
+          - enum:
+              - renesas,r8a78000-i3c # R-Car X5H
+          - const: renesas,rcar-gen5-i3c
 
   reg:
     maxItems: 1
 
   interrupts:
-    items:
-      - description: Non-recoverable internal error interrupt
-      - description: Normal transfer error interrupt
-      - description: Normal transfer abort interrupt
-      - description: Normal response status buffer full interrupt
-      - description: Normal command buffer empty interrupt
-      - description: Normal IBI status buffer full interrupt
-      - description: Normal Rx data buffer full interrupt
-      - description: Normal Tx data buffer empty interrupt
-      - description: Normal receive status buffer full interrupt
-      - description: START condition detection interrupt
-      - description: STOP condition detection interrupt
-      - description: Transmit end interrupt
-      - description: NACK detection interrupt
-      - description: Arbitration lost interrupt
-      - description: Timeout detection interrupt
-      - description: Wake-up condition detection interrupt
-      - description: HDR Exit Pattern detection interrupt
-    minItems: 16
+    oneOf:
+      - items:
+          - description: Non-recoverable internal error interrupt
+          - description: Normal transfer error interrupt
+          - description: Normal transfer abort interrupt
+          - description: Normal response status buffer full interrupt
+          - description: Normal command buffer empty interrupt
+          - description: Normal IBI status buffer full interrupt
+          - description: Normal Rx data buffer full interrupt
+          - description: Normal Tx data buffer empty interrupt
+          - description: Normal receive status buffer full interrupt
+          - description: START condition detection interrupt
+          - description: STOP condition detection interrupt
+          - description: Transmit end interrupt
+          - description: NACK detection interrupt
+          - description: Arbitration lost interrupt
+          - description: Timeout detection interrupt
+          - description: Wake-up condition detection interrupt
+          - description: HDR Exit Pattern detection interrupt
+      - items:
+          - description: Main interrupt
 
   interrupt-names:
-    items:
-      - const: ierr
-      - const: terr
-      - const: abort
-      - const: resp
-      - const: cmd
-      - const: ibi
-      - const: rx
-      - const: tx
-      - const: rcv
-      - const: st
-      - const: sp
-      - const: tend
-      - const: nack
-      - const: al
-      - const: tmo
-      - const: wu
-      - const: exit
-    minItems: 16
+    oneOf:
+      - items:
+          - const: ierr
+          - const: terr
+          - const: abort
+          - const: resp
+          - const: cmd
+          - const: ibi
+          - const: rx
+          - const: tx
+          - const: rcv
+          - const: st
+          - const: sp
+          - const: tend
+          - const: nack
+          - const: al
+          - const: tmo
+          - const: wu
+          - const: exit
+      - items:
+          - const: main
 
   clocks:
     items:
@@ -89,11 +97,13 @@ properties:
     items:
       - description: Reset signal
       - description: APB interface reset signal/SCAN reset signal
+    minItems: 1
 
   reset-names:
     items:
       - const: presetn
       - const: tresetn
+    minItems: 1
 
 required:
   - compatible
@@ -137,10 +147,32 @@ allOf:
         clock-names:
           minItems: 3
         interrupts:
+          minItems: 16
           maxItems: 16
         interrupt-names:
+          minItems: 16
           maxItems: 16
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,rcar-gen5-i3c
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
+        interrupts:
+          maxItems: 1
+        interrupt-names:
+          maxItems: 1
+
 unevaluatedProperties: false
 
 examples:
-- 
2.53.0

