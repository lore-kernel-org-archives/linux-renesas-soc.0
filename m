Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489794;
	b=LCvgA6S086BOHF+eEK/Q24G1uzdmaHwLXwCS0AgHdrXFiW3xwjDMHL3XXrtp1FeNJy0g
	 WfUd6EakiMBE9uR20SNJPbm2ORDURBnMDpOgp94hxk6Qt1lkpZ8XZcA7N4b9tTZO5Hhr1
	 g9woZ3n1Vw1cxHRlPJL6Tdg5RPizEnH77xuNIfR+afo9qtjt/mI+rvq1/2ZOiZMAjCq1I
	 RlJ6G6ynpt+nTYm1R+B2cLnHuQ5Dsm5oRZ79LBU2whf7Bz6HBgZV66Q5jzVhRpCSsOw22
	 H9wGrhcR3snqIBjzMTagq5R5cSXtjbyLok07P2bj8SEh8GoiV4V355Qo+Z2BsIsPNBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
	b=kae0JDwCU4faTURuaGUhkduX5eyKk1A2mtSrcplDqVP/1lBl0GKVStYDBJ1tHTacvHrQ
	 xMIo9YYt1v1DHCFbBQx8QJbxpChlayGyzrdooG9dXHBp3PedsDTa9V7iCpL8yzngBrfQQ
	 W1ALkX2wzTSw0K3NG2pIRuFi+roJkb311G8IkbeYT+VMbLlEWQU1/JWyNjD3jM8LuQiJ3
	 bejCCAFWZj7FZJRSSPkOUIQ1U3xP2jdHDKrI9rxqe7iJKM/LP1jdRKPz0aWn2YoQnIPVw
	 NA63oy/bZpudZKlyV/rpI6P1mF2NEGGIx3NeWsPUbAsKUji4pa5tTdqK2YYLsZeHwqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huhXqr+I;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3689E606A31F
	for <linux-renesas-soc@vger.kernel.org>; Sat,  5 Dec 2026 16:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3689E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huhXqr+I
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so21653325e9.1
        for <linux-renesas-soc@vger.kernel.org>; Sat, 05 Dec 2026 08:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489791; x=1797094591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
        b=huhXqr+IT16ZN8Kh5TkAf8iqKQRyiHTky3Y1UhvC4ZMlyLbkD5QIWKEGhhFYiDKrOx
         Xck4xTBsS8A0ZctX9dXVeh0Bw5TrEEugvQWwAPRegyqlRu4VPCra/JRi4QU3qm6uSygW
         WKtPady19bDtguhAB2oFY6UaoGsJg73jonQ5I0wyGdW+aWZxrp5iips6q3OtM5qjUq55
         jxwcYs0JjiDRgDAv8veVDONImzJSamfG5BDYtqs+hGrblMfrr9aE6hs2KDxhJF55bJMD
         FhUX6iN6QYRMHcIGgkY8rYuUEiyiEvCpOLWY4ylStVtenhvrUbAvfmrY8nEVFbddgqC+
         GB2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489791; x=1797094591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
        b=K9++LJUNAWW48dZ/JGPiyj6vOiV33ZlMueSFTiXBVM6TFv33aWfsnHe2GYMzVdVhgC
         faW4cJg+gCZoMkz+qa8WKvhs610G650z4Sue+6dpAb/tg5a4muQcu5aHNb0ckeGCNj8W
         n/FYLocCXYBsjOlDQlPG603/zdvh3DJl3/lwpqkic5gRgv5X/BAz/WMRF+QircAU8HsL
         HyxDnZG9iEBeBS3O+NrawiW1sBEqWgnvPMgpJmQxp87uAgd8nqrT5roXJ8zTk6SF0py2
         dq2pPgZWQyC0KM5FhDfROsmAAiCi5ZCm2efRUMTbMChObDHu8ySZqo9v5Q50brfYLxo5
         mOBg==
X-Forwarded-Encrypted: i=1; AL+hErHUmv4EMuk30QpbNjM8/N/nlLpdf77AADayw1wImdSiBaUCdDuHG5vubOF9uiOeRWATcX+RkPnMnzq2u+p7aUjpCQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LomM9CHVoKZNAmESGXiJt4kqW3C5QuLoiuFwe/WaUdBvJXWXo
	FpcqJGJYjgX9Cwl5TxPZGqhopVUF1YbZU7IhEH/9foXGY/yugO2eaI0c
X-Gm-Gg: AZFdTZf+BXzJRCsK6iKtjJl3bQk78X60FumpBcZ/4VR56mcdgtn/NgTWlNDeVnAp0+p
	8JNjuIqT5M851Iu0wsZ35yVOMBDtwbXTmYmh39UarHv/DQRZpXNs+kO+aki27BA3G6ivsjDNnkY
	9t3JBmM+0JxC3AcC9HdDurW601xp7b/VJ6blpbXZq70VeFvh43j1r1Tx/pqP5+2WxySq4cYlcgI
	SXmL5tEzDj1FqF57SDCIuZQOYB4pm+A/O0Y876+wk2JaUJfKT6l165jgY2jEQZ+vuFPUc2CfBBm
	YkQbWYov1Zd3jU0gviUBeqIvFVo4y4aSjE0dLTU1V8jFjXUUqbQdWsZFwXL1oIcF68mg1azMhzr
	FBjbXSmg0BVCMZALDcIbEe4wtYryYD1LzQ5gJXE229tITCU7yDYz209q//ALeA1CaQznflDU5zf
	Ouvy8w/+rBzoZpMID4RAfUYLgnLM9hky9Jz4S5DZ/Utn1hqUXSjlsWPbYLdHvIUFVCrf7KPIMHz
	mQFypKMArn8h3Uph6pasKYWgLG4aw2wECR9dOHe7wsak+5uC7nTCl4WCw7VsPTKoj87B134+jMA
	PoZ17zpp4ipEu3vA0pxKQL33CSlqL3tEBEUzbCI+5QsPIS9ugALXm+W54nVBMDL7vw==
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr107945325e9.4.1796489791546;
        Sat, 05 Dec 2026 08:56:31 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:31 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 05 Dec 2026 16:56:29 +0000
Subject: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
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
Message-Id: <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
In-Reply-To: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1514;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=8G1anHnFTPYyGk4HBRbS4bFP9NeT4Gt5PlaT1EK0K4o=;
 b=9ifsmVs4e4AB7ZPuqGlsOtPkfgHUUzFWZuHSwxoIXAzk/FE4YZiFl+4S6tH+NnLfDFMYLEJUT
 /ZJHbVNNB32BuE4vMlHsptlwU0GXmV+qV3nhH2x29zGvV8Pdge7ZVnD
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the serial communication interface (RSCI) found on the Renesas
RZ/T2N (R9A07G076) SoC.

The RSCI IP on RZ/T2N is similar to that on RZ/T2H (R9A09G077), but its
serial clock (SCK) is not a fixed bus clock. It is fed by a CPG mux that
selects between the PLL1/PLL4 dividers and an external clock input. Since
the clock topology and the resulting clock handling differ from RZ/T2H,
add a separate compatible instead of reusing the RZ/T2H one.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
index 85ebb3056066..4fc9a7b0a9e8 100644
--- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
+++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
@@ -14,6 +14,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - renesas,r9a07g076-rsci # RZ/T2N
           - renesas,r9a08g046-rsci # RZ/G3L
           - renesas,r9a09g047-rsci # RZ/G3E
           - renesas,r9a09g077-rsci # RZ/T2H
@@ -102,7 +103,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: renesas,r9a09g077-rsci
+            enum:
+              - renesas,r9a07g076-rsci
+              - renesas,r9a09g077-rsci
     then:
       properties:
         interrupts:

-- 
2.43.0

