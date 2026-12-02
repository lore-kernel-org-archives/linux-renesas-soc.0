Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204055;
	b=ltsD7ptAbQRumx+cXsC1o2YGWJbQSwFNPaSBCUQtY/KavMZsbp9kbPDDCxQxp9aDQJTu
	 bVb/sDMIP6FN8xRzPNlT+NtcHNx8ECl12rZgNAAY5QiUTapgWJc5TsRb5OYAFt9iPq1Qn
	 ++gesGyctkWLezHYZRRohq1UW5Y0uioRjXiyUwW3l0SXOLjn3uu1OmTgzuOpKuLraxaiJ
	 tZ9fg3rdWtQ/fhmwzi/ghvOrOuVezbxHhrSL8Win11mxCBp4Y2QQzh6/GiEB0zMcgnGIY
	 CYf3bgdBrvNazrPVGPgvgLhOexnsptW52A8DTzJptHyGSNMSFZ833owizplQNMubxqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6+A2m804+JpOlp4bJ4I7VgW6SOTPgTrFeZEl88sW1/A=;
	b=PY2h98rSr1TZ1kF1TSjEqxKCBj6+MZ0Lk7h8JlQ11z97ExERlFK7eq9bKmflEVxjWwdf
	 Q5TnUIb9/IdkgoM5zgAUQXGuo4ec6q1VDdrA06f8rg5riOasOaZf3OZp440rJVcH7lty6
	 bBB7CoWAwyk9vd2pqBRqNaDxsAnYSyimwC4VtoVL2+UmSEzsK6ChiuATWe3Cft994Z9w1
	 ++Rhd8/rezLyAwTc6Vr/mpdfiuQ7nni+BN39u6/wifLQRNQ3k6GChC72bYuKmy9XiF9tC
	 q7mn17RTyuCzZsoKTOS+ZV7OpX6n5Jmqk91+V4NUSns4gIMnTXwlf+XwdNpwHG74tJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptdpy29j;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3E5606A331
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3E5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptdpy29j
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1425742f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204054; x=1796808854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+A2m804+JpOlp4bJ4I7VgW6SOTPgTrFeZEl88sW1/A=;
        b=Ptdpy29jITVS1wJw9H6+Nma/a/HPKktTWhlNKpy8Zt7Z8WrmKt8f4xl/05bEbchJZJ
         Wsrebt1AZzgM/bfQtBchuNPKLA2Md53Pg+/Pi/mb7iRjNMv6plzfMbgzXlGxsEUYbVRm
         0mNSr+M5fUs3QwgMU/CZPpTczSg6nIciWnOgIZnYJ7BkaDuEyHfkMD2BnFRfFMySs+Ih
         IciVCcEUiV8ONGzHqcEFUvEUZJI98CzzZ3dsr6COY8uSFUKjR0qHqGfz8Elcfmq0aBDr
         f05a/R7r6F6sfmGaIoQPGW/4xMSyJEiMRb6HdQy8GxBKMZABuXWsSohieYvzryQNNBPv
         rpwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204054; x=1796808854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+A2m804+JpOlp4bJ4I7VgW6SOTPgTrFeZEl88sW1/A=;
        b=jK+GQfZZobVk6G0D8lgTZrslBDyWakvyMj/2enj/INv1b+oFo3XXRmecZ6XQZS2i+h
         j9VXTvf7g7wtvKv+hTrmENEEr/XkvQQy/d5dsDXAbVU/Aaa/P/KqWfPxq0VoAe7gnwl0
         7hSV5hkr2CkWk6N307ecCk/h5JXSvAJB3R8WzbZ7klknOIeF0kXmkiFc4mekLoAEJC00
         hT9oDAtkLa5m/Fc7bLVRO6iaw4GI3q6EHJhBaEGTIkjsWKF9WCa357uR8A6PgAbMLmML
         aceJ3ZehCtsM6RGh5qdtaw/qmdcrpntWLjQJ3peIAlx6x2YPxCWzDpl3MVN9nFk90FyX
         qPGw==
X-Gm-Message-State: APuU4Z/kV2ACQQ6duW0b4Tw+X/T9HXZPVx3Oyg8Q6UijR4DdSvJGDYqt
	/VEdyHDBwS497jwirnWuVQ0eLwx15rv3JepjHLiBXsUj0/5DOL+vD5oM
X-Gm-Gg: AZFdTZeQAJQvljfS2Uo81qxfYZC7gmJV13P535/m1WLwvRuznba9JQNXjC9RGSFgxBn
	idfQJNNb7pxrWcKzETM8Uz9mX3kATywJJ+X4ir3IzBISOApvjl0n6ss+3i66A62oRkRrmXBML8a
	HvrOC4VCHY0o1PpM8ECOn26ynb3gsQ8uQP5Xt8PHRoQYxeCl1pMVYZY2Mo92USnHDhTmvmts9M8
	zWJKLRHcijetP5/qpdt9B++e8v0N3PC3qbD+zV/PwKYhlL88tqMSpgepbnebDNS6EtaW+1LeNBu
	d8CabU1rKO0m86Ace8fD84PHT82Z7RKAOJT7h9PrS71YWPl3pj44+0hDXWrRBMjALVGQlFvgMKu
	pqSZg0vZbg89940/cM3nio/vTK/DFJmuP+hPZ4TRcX3gYoD4f1kuKcbdgMgbLarpgQDnp1MEbaT
	E6QGQIYb8eulLzANs5esOMuHwttSNV8s8Ma+DzywVsVh9Uyj6vCAXsC9At6HtCdCpTsVtyTuc3y
	J3LCIghDD+gLue/v0NL9dKZxJxKdd1ceTSZmEsb4YDrnp1qJyzcHyBB87ekffnvEVofuROGnSgW
	qzmvyZNpHLfTRF79j65UQ2Va+hkg/mRmWu8BAe2AUfvLTlqD1cxZje21m7SjZ7SKL8LaoRIBQ0p
	PnOXMLHejQ74NntveYH6ChtZL1vAARrMIxVSzohdcX6Ek9ubfDbvB5bKKkETZGrgF/+jH/GHUNQ
	k=
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr422443025e9.26.1796204053671;
        Wed, 02 Dec 2026 01:34:13 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:13 -0800 (PST)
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
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH net-next v6 06/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Limit port reg values
Date: Wed,  2 Dec 2026 09:33:47 +0000
Message-ID: <20261202093357.15693-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The A5PSW has four external ports and a CPU management port, using
port numbers from 0 to 4.

Previously, the patternProperties expression only matched port nodes
with unit addresses from 0 to 4. This allowed port nodes with other
unit addresses to bypass the port-specific schema constraints.

Update the pattern to match all port nodes and limit their reg values
to a maximum of 4. This ensures the constraint is applied regardless
of the unit address.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
v6:
  - Added reviewed-by tag
v5: https://lore.kernel.org/all/20261120002549.1908299-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 .../devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml       | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
index 9c477ceb170b..30f25b06d62c 100644
--- a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
@@ -65,10 +65,12 @@ properties:
     type: object
     additionalProperties: true
     patternProperties:
-      "^(ethernet-)?port@[0-4]$":
+      "^(ethernet-)?port@":
         type: object
         additionalProperties: true
         properties:
+          reg:
+            maximum: 4
           pcs-handle:
             maxItems: 1
             description:
-- 
2.56.1

