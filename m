Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204055;
	b=s8hm/VJbw5EtE2KOfqLSN7/MSej9JOjitM92fGmQx0/UmEEhEuHc+FEJnRw0HCIgYraC
	 7xK9v3ACbmS8wCn3I8fpAf2mWXZi5hkdrK9gPowRx7k9YA7bX2TESzF1Y3HWMhsEjH4NJ
	 zAqX60+0e1N5D6TFRK5IvTiTf3c/UDDOr8Ec9b4CCyacgOf9wF26VLr+AnI8nibUJ8MSc
	 j7V2vqzst5aiOW/dJSjykYyiZHAQf1GPq6d8bxtBSVrn4xyaK8CkKBQocvjDiTLFQI5TW
	 sqJXMxhe3+xEfX2kIlR/xTrZD/FdE6R8L8+jfevTYf9NOZsTFZnxhFNg+mu4qwMfDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T7sM0RdLOcJQy5PctRGL/dOotq7KymYV0M1F/XyephU=;
	b=eokd3mMsr3cXeMBMSy5zYtmbb0cFcHz6Aq/AUPbtEY2oAurEoX+PPDZwgFaLeemU/gZn
	 QRJegRBqLnzo+puxzqcW7BAXKhkKwt4dSQoKaYg61U4q5veIhZ3lh4tYZqJh9OrGDlElQ
	 JuSOYrTvBjTI4cE6F2L6QvGDD11oPNQtZ6ph+KnnqEZLAuk8h6aajfo62cchm5Q5GjWuZ
	 zDB6fwIIVBqQeDOlzLu06lQ57U3OuNI0KERqpR0ZZP4BaHSSgeOZDQFHyxFMDo9tw7FdR
	 E/3tfn7Eb3Zcmlt53pmHM4tUEYDnOEj3OLk4iOoKtAaulScs6/jLG2ilR6NEE2/qh5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4mi6eyQ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C89606A688
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C89606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4mi6eyQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6974762f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204053; x=1796808853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T7sM0RdLOcJQy5PctRGL/dOotq7KymYV0M1F/XyephU=;
        b=r4mi6eyQ0j/Ll6lEvRZo1ChIF/nWnERAEfDJWfzuD1IRUJHfeV+xrkDEcbzlg5e81N
         f+oSpSDF8mrdTQFA7aDGDx2nIaYKlIvg/mdcE5/pb26SWmK9dtemDCHPMvO5AHhAMxD9
         bPIqvaIVyGywMjgqWop8O3mgTeLMO/Hay0LQHTA7+UP4tdk9fPdCEIk/KmWYwMSOucth
         ZVOo2OQJNEQWUSozkRh2Vj50wdoUYPVtnR0CGmFAgkjb9OF60B6sL8M8bhX+2aN5nNSt
         Q+1hMbQaQCZNjUMiwe5kHb060DTfpSwDArWQuvDBU1aKtspwOIX7xNpJGhk0TWqqo7Pa
         yT/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204053; x=1796808853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T7sM0RdLOcJQy5PctRGL/dOotq7KymYV0M1F/XyephU=;
        b=mmSzPqn5RXQ7lo5yDizU07ZejrMlgwkIYaMHc8QyyKZGgg6KmV3sarTYA1G0XgbR4Y
         AwXCWpwiRtJAapueJjmTU6LHZ2670gQCi7sQ9zm84BkyUqu8SPNsFYrs8UwmQEpegakZ
         3VE2omZVBEt0+3uxMMx4d81aiv1JpSfcRXJDyqx6MLrII6HHE+v2BdpzZ0QQrTdtlWbg
         wWhlmzuI218cbTG1nQsRxX7ou94UYLcP8j0Vi9l8wdymZnYPniMhsQO7bHMBs6SA6rNm
         LzyGy6GpTdKi9nVoz+1aP3DDuSIQjqiSfZK5EIjkVvrDXTaGof0bvlFrimPoqhOZEFus
         IgGw==
X-Gm-Message-State: APuU4Z/B81y1j3lNhS0nD35RlCmonUw44uKtARDwtdQdikWDThQflq2u
	h1eaBh90hoSomDCb9Zz2oI9mjyD5qxM0Tuh/oqXmbdsxCXWya1dVXVKa
X-Gm-Gg: AZFdTZdS/eYBUYALSCw4gruSnUksFfZSoHD3kxgMi0djdVQva3b1bJ+q9cRehRtPa6f
	xeDtSNxJAgcsUb4FvEow663kJ1g78TZJXKlmiS20Z35Wb+XMfsn0PGRQUSTza51EQZ3tIdehEDv
	EVkr46jcr1haae9acQjE/rpbDY5vlEnAgN/ueJmi011KPuAXkc1Y1hpU6gPtw/euFBdW3+RomPp
	b7zChp5KvuwrjMVf1nBTu+tgwRoIoEUI2dyHWUTEcyhlSYDSFxddiQiDiS3FclU7yJuhfFN7gfK
	YlDkVqxDw7v9lRq0GSivavonyFyMxqcbmS5CQALGF7RjIUEJSm0Ely9n2ntxWoW+zUXLc+ScA9Z
	7wHKobF0g7sioKZoPEjMExMcUfXw//Mttql6k0QsbImmSt0cI5TcdVZlFkPg2JF+TiwLsQkzt+k
	U5ogD6WKP/y1ElYyLy/9emKtyPE+gANRZF+8N0QVjkYb7C8gsLQrvrrUWJRZW5kQGpg8avq2OBE
	u/hrwsmGs6XTase8EjLTcwPW35/ipFNdiQnv1oIEjg6JJL4ZpMwSq8kAzMw21QCIhKEFIp1joMY
	7oqrpJB8+wA77kUauFzzdE0ykSlJr+XUCatNs8bQultrnKM7+UiY+43jQxl5Ue5FIaDVkCB1uL7
	2mWRGH4JtaCZ59l3LGOQ72SIC2fMx2Fryk0gh6suQ3sP8P8EAnPaq5hQuDOlRBf/7fwymJX7NPY
	4=
X-Received: by 2002:a05:6000:2913:b0:4a8:7115:fa08 with SMTP id ffacd0b85a97d-4abb0f3c202mr80636503f8f.13.1796204052699;
        Wed, 02 Dec 2026 01:34:12 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:12 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 05/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Reject the "ports" node
Date: Wed,  2 Dec 2026 09:33:46 +0000
Message-ID: <20261202093357.15693-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

dsa.yaml accepts either a "ports" or an "ethernet-ports" property. A
devicetree using "ports" therefore passes validation.

Replace the top-level unevaluatedProperties with additionalProperties
to reject the unsupported "ports". Also explicitly declare dsa,member
to keep existing devicetrees validating.

Also Add ethernet-ports to the required list.

Existing in-tree device trees use ethernet-ports, so they are unaffected.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added RB tag
v4: https://lore.kernel.org/all/20261104182105.1102555-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 .../devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml      | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
index fab6aa6237e9..9c477ceb170b 100644
--- a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
@@ -45,6 +45,8 @@ properties:
   power-domains:
     maxItems: 1
 
+  dsa,member: true
+
   mdio:
     $ref: /schemas/net/mdio.yaml#
     unevaluatedProperties: false
@@ -73,7 +75,7 @@ properties:
               phandle pointing to a PCS sub-node compatible with
               renesas,rzn1-miic.yaml#
 
-unevaluatedProperties: false
+additionalProperties: false
 
 required:
   - compatible
@@ -81,6 +83,7 @@ required:
   - clocks
   - clock-names
   - power-domains
+  - ethernet-ports
 
 examples:
   - |
-- 
2.56.1

