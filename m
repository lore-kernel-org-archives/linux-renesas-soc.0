Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847472;
	b=rO4pvgNTmnyEojzliJKPieEqnBJZZhFy8IRxClLcpcabwiKiLyAKBkjCd/+mTVBP+b0u
	 U+Nt0TTxblfj1BV6NwlSKerSep4c/w8YQuDtgES+E62H9ba9kf0uopVlCZqD8hAAuSlPc
	 ErGEWEjxRbEsGLHb1Sc4IMAos82Tu9WVhMD+4gb39Mb/Jnv5c7eyi3NF4CR3k2H8FLvnR
	 sB71Lm2iXk8t5g0ZgsglvRn+uWOlqGRDwTj/g7hXAS7m4g/UK9ePdePr9qmdZzKUyeiAQ
	 ZTDJgvlM1lLjwPd4HkrGV0JhIJ109RuTKFdvkfbqRvu8hri1LTv1YFyWSZ5jEN5yxqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847472;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uUlK0Mix2QV00XTxgJhLI4nQRQYLtO7q27lRt0yvbCA=;
	b=o73hPqngn8g+fXK8JWzmyiA3ogU7+zqeQEq8d5gmKFKOa7p5cHTmLRm6Wp6AVF48kZml
	 c0TXAq29T3DLoGNIBuA4wSF5G2Mn6Jk0sdsfHD0o8JaDKhVfWvsnWmq9ppq6nC6deexWu
	 YZUg5wJkioL+NBX8RW2fTfEtDJjBESmqxbWOAK541mCfJSNwAXeIj/dAdu/CHx6rNCBmf
	 xfcWrrD/jBJJf4LQxoKWMghnhKmmxqbjyvC/JhesuHNorxt6PHIQuxj5ogYB8ZSfQCS07
	 MOvt3KR1VVJs3PF+QkGlpifByS1mVT8ardkKRZUDFnkcocYZKqZr4Hs2QlSfAQ5A/Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=K8Rzuj97;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89272606A31A
	for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 10:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89272606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=K8Rzuj97
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=uUlK0Mix2QV00XTxgJhLI4nQRQYLtO7q27lRt0yvbCA=; b=K8Rzuj
	97O93eAvwRhMWSTHJnJubsoKD3Hzt9ml/woP9UpEXFTlaS446tU7ZWexdt4cbSjq
	4Hwj0G0on1F2Yyvkyu6089Ea0Plbonu/45gJ9GqP62XvuUVn17uuQfpvY9B3hewo
	jQSmj8jxsOr8OcAfVJUcjXEulrAX88fwxRJlUaRY0KhbYJGSpjOYnQClKDMR86IF
	RTdDHxsdSEI4wGXh/L7HROASBUPM8sgMPolq+4k0HGRztZFsp4niQ0H73l9Gkt8m
	htf1J9mVz4H5XNkwhjTrxnLufpRDS2zDT0qvkjHnUKxoEmdGTaZjbinyrRCvRYRV
	aIhqpexAnWRlKh0Q==
Received: (qmail 1348872 invoked from network); 21 Dec 2026 11:04:27 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 21 Dec 2026 11:04:27 +0100
X-UD-Smtp-Session: l3s3148p1@KpCo+yFjzOgujnsD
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
Subject: [PATCH v4 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
Date: Mon, 21 Dec 2026 11:04:24 +0100
Message-ID: <20261221100423.4268-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221100423.4268-4-wsa+renesas@sang-engineering.com>
References: <20261221100423.4268-4-wsa+renesas@sang-engineering.com>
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

And with it, the family compatible for the Gen5 family.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---

Change since v3:
* add reset-else branch for older SoCs (Conor)

 .../bindings/watchdog/renesas,wdt.yaml        | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml b/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
index 7aebc5a5cf17..5b09765193e7 100644
--- a/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
@@ -51,6 +51,11 @@ properties:
               - renesas,r8a779h0-wdt     # R-Car V4M
           - const: renesas,rcar-gen4-wdt # R-Car Gen4
 
+      - items:
+          - enum:
+              - renesas,r8a78000-wdt     # R-Car X5H
+          - const: renesas,rcar-gen5-wdt # R-Car Gen5
+
   reg:
     maxItems: 1
 
@@ -64,7 +69,14 @@ properties:
     maxItems: 1
 
   resets:
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
+
+  reset-names:
+    minItems: 1
+    items:
+      - const: cnt
+      - const: bus
 
   timeout-sec: true
 
@@ -88,6 +100,27 @@ allOf:
       required:
         - resets
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - renesas,rcar-gen5-wdt
+    then:
+      properties:
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+      required:
+        - reset-names
+    else:
+      properties:
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
-- 
2.53.0

