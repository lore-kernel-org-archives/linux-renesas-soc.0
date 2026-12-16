Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450459;
	b=Ldu90SVWAD7BrJSCa92NNtDIXWM0YU+t1n7GnUjH9KLkV6AS4Kz0JtVUETqne4mUh9Hz
	 BeUXBO7NNBWZGcWd96dVT6zlpYZoNv9uq69ltGwmQbLPAIeowqQebdKWYf7Fge9D4XasE
	 0BwE7ibF9dQqLjDPkI8rYOSWfL6w62fzup6nSIwx69CfJvbWLNVLzXJj1g9P7vEJQBegv
	 wBK/bNJ0fWipcjpMfWLoFsrJ7c7kYdD8ZdBKO8005Q3IijwhyXRc9+L4561l4ruh0VEgg
	 sEh6xUVb4J6MDtKoD0E0G08i5KwEN2CMN+7owNCEY9UG/hf5el/JS4Ro7a+Z7qtoNsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s706xB1ev89q1vGvs2K8Uwgy6EWBNhEJX0zajz32S4Y=;
	b=essSfhUBL5H3gvZXbn/cTUyAeL+GDvV/HC4bxPg+m8TeiiNU0VufkrAQ0bumd16QbFx2
	 d+tKrp9zwVUZZkprToWKcVIH4G/sTEosAqnbXhfz3hVgFQxGIAkkyuIyIAKkD5ZZsKqmV
	 GvzRyoU2itQSmwF9Gpz36zFFhcdLaCTC07Ym6nga4Y7IAZezBqyQoty7ueU3ViHHwa0Bv
	 KZswqN8ULr/8hKTmvRyCo4+auEdHQa4ibNRrt6KX3mJElDDNIXpv1j/H2elFbPZp2Rrgl
	 A4WgZpL/R16CH6MwBx9f4RP54RR2EWXZmDhCRlrIP+NfkR/CFLxESBj0Kta9ske7DGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYa9GtU4;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C05606A321
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 19:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C05606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYa9GtU4
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1895094f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450457; x=1798055257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s706xB1ev89q1vGvs2K8Uwgy6EWBNhEJX0zajz32S4Y=;
        b=sYa9GtU4NFDQ/RBjYtCunjbZgnR0Q16WCJdg6UBsrBsjGgLuoaKH0S7Hf9kEAMFTqo
         zMAB1cAk4BMfBbWWjRPmSI/uiOTDiOakGev7yPxsqqyW0qohVJi8f3TQMQLYa+YohyHF
         0LoVVnZL3IVD8rUFIPBPcWkbCHdh81e+wE9ON9J1Ahq9cOnljBB/difcpd9BD9gEABIF
         LnsLDZkV5hwS0DbCELggN8UsgY0I0uBZGkVCLcKSnQyXNEjPlSeIwtLUClY/AtRTvO90
         dnHEVSCKKfPuwWXBhbOLbBvAcCkaHKg/zK3k/eyF7hyFK39I6tQQ5nlasroNozVhk8TK
         uuLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450457; x=1798055257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s706xB1ev89q1vGvs2K8Uwgy6EWBNhEJX0zajz32S4Y=;
        b=cjSbyaMcsq+tWwd2n0hlTwVt+B8lsGOaPY34JY/yoJQue6tkWumzmXfHwj53RPhRU5
         YbEk6fZakNRuxRnjD37cScA8IhJNIbutCoaOQvg/9G2AI5Zax5gffAVrmt/IQ9cSGJsm
         qShYC4PGkkwjTq0X24eWz4Cdm162oY3wPjZy37nfuBeZJtYUGbWbBLoL3CNVWBb+SB9w
         DQeeH9/xA4KFIoR9LGBhRJdPWHQf2Zl+4DG/4FZqCmANSJrs4pJyl/tnfW7UdE4r+ay3
         FWvbpH6ECQSpdIej1N2O512qjOu8Voj1yw8lWjN8k97xNNzZJMSKQ/JapU01GoUnZO7e
         c8hA==
X-Forwarded-Encrypted: i=1; AL+hErFcYxXXABB1lCV1IEPpXURQkzdG+OOlaSc9vaLt50D+YSboEWlEaIg1zaFlgR/s7nZUx50wViKtfI5EeOjsvDeBvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/8PeI1JIW9Su0rsQ09dwQbBZJmx7p+JdtRDFzK5ieYNQU8Za0
	iSTfw1feQCRjIqUt7+UE8wSuK8Ogc2C/JeShLJX4+dxAfyrx+xBxMEJC
X-Gm-Gg: AZFdTZfebVCwHdq/0L+FuBoz9ZLyHkY9NHR0Cg1061ju7oAQ6S7KCyGiese0VBCe98K
	hHsQgBkEQx9wd/V2L22okS34Ce5XzYpnbKALlF09Cmr6dXvFo5bP2y2YSbCg0PP27pZxY0i0m0E
	i0AuoSYdDonvmj/jEY058ltwIMJNp9g2tFCpPB2es23luh+Pt9UzaNr9vx7WMgeXdyE79NkkkPv
	A4neu9cMkRlvCQl+bK1vdpB9Wa5Gd762nkSHe+fWjVTxLzIopX/EIZffWmur5m6CV8YYhE6pwZr
	Iqodg35b4E4vZDjz4LmMNwwY54Sbe4cdKixuKr2XggPp7bo5mcpg/j2HBjqLNfMITdL+Zk64F4d
	3GhEccTVMpT5YkvgnpVpdhPaFVxi20hOkor6Fr2DU1dN9ouMJhzwbOXmlkDeL4l9yOWz2V9Arns
	5Es9t1T+0AV9JJvoNXxTKQ3tmnSsJk+LfT0/frZidlzVzNArdZzots89rTaESRt8Tg1ohsmJvuk
	hhq9WI7pmmqoLviCymyZ86AheFOBVQl4CbdRXTTZvqyICWL9GEhTrCuGlrzeHvsP+PJirs6V8eh
	I2jhhElJm6BYZKKsstJ8stLklJEFMaMQ4CUCeTVfSX5pAZc31hjOB+mwTuZOe+AYsouggfRZr0e
	XHvl7xyk5rxM7Ou3hNxCcuETv1VjMVhVPNJD31qPOZbuqCoNcjlMh7wj5h67IkyuhRFJzUbqA8A
	7p4mGmhW2e+Ubw
X-Received: by 2002:a05:600c:5249:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bd92d37f51mr74716965e9.27.1797450457325;
        Wed, 16 Dec 2026 11:47:37 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:946:dcb7:a13:ef9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93499b26sm30279455e9.4.2026.12.16.11.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:47:36 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH] dt-bindings: media: renesas,r9a09g057-ivc: Add RZ/V2N support
Date: Wed, 16 Dec 2026 19:47:27 +0000
Message-ID: <20261216194727.3026064-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The IVC block on the RZ/V2N SoC is identical to one found on the RZ/V2H(P)
SoC. Add a compatible string for RZ/V2N.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
V2H and V2N SoCs have Mali-C55 ISP 9000043.31032022.0
---
 .../devicetree/bindings/media/renesas,r9a09g057-ivc.yaml   | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml b/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
index 75ecb47422b2..a56c88d09d8c 100644
--- a/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
+++ b/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
@@ -15,7 +15,12 @@ description:
 
 properties:
   compatible:
-    const: renesas,r9a09g057-ivc # RZ/V2H(P)
+    oneOf:
+      - items:
+          - enum:
+              - renesas,r9a09g056-ivc     # RZ/V2N
+          - const: renesas,r9a09g057-ivc
+      - const: renesas,r9a09g057-ivc      # RZ/V2H(P)
 
   reg:
     maxItems: 1
-- 
2.56.1

