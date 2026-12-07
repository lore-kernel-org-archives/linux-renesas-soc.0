Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668320;
	b=oqmahb5k6krI2s+SNP+CN1oLcOr5z8FQnWY5OmcauwbYz2KdKDEJq8LFJ60pnbgby9A0
	 pEZQbmfKunMJe+wY+FEHUvIk4fKcXN4ItckDI+sb5SzQqsZNLMhw0isjVKQXVfu974+V3
	 0A1adKrNBPAP6Wu9uaUQWXHoCmxryeYLWrICCo2W26Gu4ePmWGJVGrx+xWFe0lcDXJr3C
	 nR90ZGKCf3UiPTDrhupep40wSVWpPcUonjLpddn3YnjLR6L7DtX99TSMx12DzD92rM5FL
	 3OC/XIhfGzlyX7lT270anYOt4yc71b6g/9y4VGI/+aCiv00naSiGR1GSIy+VPgjc7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
	b=NsitBDoUk8O0STrLuQ4db+pPHZjYkR2+zKWFdHT1onFo15VJHjhUsDkYbrRNuPDSVwS7
	 wqZiJop/hG0d1xGSOyKR+Ni9DBwNsHdD8TaIEUMYTW8gQlPw0spKqB0K8naV1lFRrkdzd
	 tFJWM4rFwqa/DbK+8hms8FLWzL1n/82ZyvrTF1vVZep9by2aRTr7id+Lf++RB9i9sZ8J6
	 QzhUk9UCrLmqd9WoTzGOugPRE4sULN4TfYXaI7F2TLdT0Jt3/wCiMtkhqBxGi0oOTaLe4
	 Uv7CpTmPGpVlSp5/tCB/DBmnxyaG/tzPxob+Z7V0I6+MkCTYb7KSG2qzlOzTXBAmVRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56540606A682
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 18:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56540606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3051740f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 10:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668319; x=1797273119; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=mVk25M5FJicejDC64SulbZMOmSdYL9KzNO6CLNHKuDJ97tAl+VxnMEExx4NcXnMBMv
         BQwSgfyGEJQP4Y9Gu/debrpvLSMkYntj2o0OKndA+RoBPsDxOO+Ewq6tt9rNCqfh+UuE
         rP40ybMGU9NbZdNjmjIGlbs0JP7nr2OszqA1DgGFrK59f6m9Xi/ssOh7pHayGp03/OUx
         VJ5MxU0Oahswt2uLCq1pAwSVgMp0Y1IXEJil/rmmtFHatRuMDHoQlinQPmt/X9DYYVI1
         TwjtcWgjBVTPRWgqTpRf21DLvGj1IKZRmTVQTRcgjKis5eSreRr13c4hFu6gT1SdPMt9
         M/ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668319; x=1797273119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=vPbpGAPm15Lz+AdX10B2yoOn+//FFoYkSEwnj2jOXR0t+Uriyv227XGYps2Zx/vcS4
         Hgrx+LkJ8Sju1/NQqnnog7Qp6IJab8KO2jtsXge6/JKglatUCxU9t4OMoOWv3/x5ef4O
         ryHpBibW3ZDjDVGBwbahPbDJRVvC/Q1BA9ZUw3h+eKZdpxeaJtmX/BxIis+1+Y9pIQps
         ckM7hp/ZZ/1Eu+P5091DtTdjDguvWmC53CGFLX3VxcvSpEOCOCawP/I7XmdlGsZ/0pcO
         v+0KQS6iDGtjGQw2zWcYUgp9/YcO0ObOOHpuNmJwc2D9FGiEAwYWhuo+0CGXB7SVzbBm
         SNeg==
X-Gm-Message-State: AB4q+uEmDJ0O9o1JZ547J5I2nDLjuDYGMsf4xVfIB80R3KHByIAFxnIj
	UvKLrHBOrWntiCjYyZVyptzhF4rH4NQgEVKQ5uNW8mlmxdPzIaKhLLai
X-Gm-Gg: AZFdTZcML2/Ea9XKOo2swsyWa+62xIda86+2bHWpKgPVDt54kqeCDb7HTcPuv9s+gtV
	J/VyWXpW1NQvQygpJUqf3kHT8tl4XBRdjnJOl6MP3QWQ5oKzfh64p5LXjt3b1aUMjzymji0mwxV
	TWdY9YjT4rVDsd63ZSibS78+O4yprfs677iiQV0z/lWjUdUfFRCqkuvWK0dJNkGYvrj9Lw/UViX
	xhjoBtjE4M5286NoDbob1P/l8+zJXF+cjL5EZBYAgU0SUA8sq5hFXZkxXc3mSX6jmOoIeRheISg
	CF8AGho82XygoaeFzExt+0P6/iKFYBgg9nst6ou268LbRPkmq0Qt9rKikunQDGzOPHBS0k3e0z0
	6UZFfw8W8psGGYZ2cjYvoIE3cFJByiw087ShTrM1mDO0NzsymACjpWn0iPvUWDIR6wns82ynMSO
	Kg5CAnbkwKemBt5/svtFPIM9cgNceZsgOZCbA7X0kkozUtSQt4Us6c/+VdEuf6CY/+NWc3awaRO
	ClBg1IIItQH/TpVDzdMbDcj1esfxfqsRJ8soqg4JbZMdhn1l6imYKmCg/fUnfR212bG7ZkXGNzl
	aof1If5Bj/3d8snmHVfGAkwD7R0HfzurYVTEuenX4ugJGSyNb6l/AxSSeUlDJ9wm
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr15038731f8f.4.1796668318736;
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:56 +0000
Subject: [PATCH 1/8] dt-bindings: soc: renesas: Document RZ/T2N (R9A07G076)
 SoC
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
Message-Id: <20261207-t2n_bringup-v1-1-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=1844;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=c64g6fYCJfZ5W4jpVg0SSMG7AyVFqGhfkIXgjD43Cq4=;
 b=elDl7u1shkuTuYopIR1uZHu62oULEwqArCrsIjjbGjGLqVmQ4ERTlHTt0e2FBPxfa2OpIuozR
 hn6CryZVsqQApK3aIt+PByk7IQrcV4mnFYQSvwZCdp/skdpvROWqCf+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add RZ/T2N (R9A07G076), its variants, and the rzt2n-evk evaluation board
in documentation.

Board documentation link:
https://www.renesas.com/en/design-resources/boards-kits/rz-t2n-evkit

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 Documentation/devicetree/bindings/soc/renesas/renesas.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
index 1673005a3d93..06a89f1c3165 100644
--- a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
+++ b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
@@ -572,6 +572,20 @@ properties:
           - const: renesas,r9a07g054l2 # Dual Cortex-A55 RZ/V2L
           - const: renesas,r9a07g054
 
+      - description: RZ/T2N (R9A07G076)
+        items:
+          - enum:
+              - renesas,rzt2n-evk # RZ/T2N Evaluation Board (RTK9RZT2N1C00010BJ)
+          - enum:
+              - renesas,r9a07g076m30 # RZ/T2N with Single Cortex-A55 + Classical CAN
+              - renesas,r9a07g076m35 # RZ/T2N with Single Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m37 # RZ/T2N with Single Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m43 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD
+              - renesas,r9a07g076m45 # RZ/T2N with Dual Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m47 # RZ/T2N with Dual Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m48 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD + Security
+          - const: renesas,r9a07g076
+
       - description: RZ/G3S (R9A08G045)
         items:
           - enum:

-- 
2.43.0

