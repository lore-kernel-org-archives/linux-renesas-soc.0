Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419744;
	b=PNYwbAEDWi1iX1u3w1ViGDK5sYBOTvc4cCfykwNlMSHUOXMN9hYCnk9elqUzq6C22e5n
	 8GKk49w6JD2USZziC2980kNWXdIRF24e1EJDaV4I4Qf+HVyjFQ1cLxQbbav0gXptT39Om
	 rxZZZzdnxS6Oxc6xJ0FYKTJ6g2+HZW1Do9+NKMglZfRje4KRnSbanBon2ThjlYyLKnR+R
	 Bx8UA3PvMf/OxcripsuGTVLXjg0WodyvpMRiBYaMYYgznhxu/bXmhrM8FU3zGdC2hbGlo
	 X/RywPkAeK3UuCccoMaeJ3j4DLHfDo+8sv7pTQ51DcM+LGok04bPRWA0M74qT847oPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419744;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9zexzBI6n6sVkjsCsGgNKgzrGrYx9T5qzZL7k/ggc0M=;
	b=CWcbI9eIaWhIsPlgm3wQSW9T8gmTpXH2HpEauigSkxUj+Te7fn+JewNmkxtS+TMVPLwQ
	 LL79lRqoUZIYUkV4KA0hawI/Qe4YMZSBhgbMvoS1lxhH73D2nWujshhPVRSrU9Ran5uyi
	 0P1392RxkTfNUMoXb5L3HeRhyHKkSPP0gRLsudYMVWksrEJH537GuTcGbiZMEbfBC6itr
	 sg5HRjBS18uVMjvbc7EjQmFGh+8GGERvMwsjyFUSY6c5OEwhMI/NGgOlxb++jHkNLi3jk
	 zooE1P5K6ODUNajESi/LdPupskPaRt/n816VsEDJGxcW+VcW5lOnW7YvKzz8qaGK8bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=bYOrr5il;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658D0606A31F
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=bYOrr5il
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=9zexzBI6n6sVkjsCsGgNKgzrGrYx9T5qzZL7k/ggc0M=; b=bYOrr5
	il6r5lZXyTnmR0R0mC64KG8eqZfZl2GBB4jcLLbxziFZOgCqrOkgyQLDIOmr8dmP
	YSN9sMg3SbfE1YMvhBWvcA7elx+tBQ0kgO38VIalRbn+QOswCSGC0fam4cbVVbYN
	4Fnj3q2+6VPBofyalPmxHsGjOSruh0VqZTBt/hMoVmEjmFpxWZZwCbdasTqT+Dcm
	ctjWYzjeVrIIlO7aGhZWANPnxBnee3hvRz6uOmxxYp1MEuB8pD1zWd6y6lnDpn41
	aK9/wRHuTcUJI10qNTVftuNyZ67sG8wPZjs+0kukp8FKStL3wDWhSvm5yJNCFeZS
	GP+HM98NpR5QOkhA==
Received: (qmail 1020341 invoked from network); 16 Dec 2026 12:15:41 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 12:15:41 +0100
X-UD-Smtp-Session: l3s3148p1@xvouZb5i+ooujnvj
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
Subject: [PATCH v3 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
Date: Wed, 16 Dec 2026 12:15:29 +0100
Message-ID: <20261216111528.5204-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
References: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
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

And with it, the family compatible for the Gen5 family. They use a
second reset, so add description for it. It might be that we find out
that older SoCs also have two resets actually, so those are not fixed to
one reset max yet.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---

Changes since v2:
* add a second reset for Gen5
* drop tags because of substantial change

 .../bindings/watchdog/renesas,wdt.yaml        | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml b/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
index 7aebc5a5cf17..6051bf820a58 100644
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
 
@@ -88,6 +100,21 @@ allOf:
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
+
 additionalProperties: false
 
 examples:
-- 
2.53.0

