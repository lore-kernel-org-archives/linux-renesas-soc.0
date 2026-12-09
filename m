Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838634;
	b=qLCtge1J1k9Y7Fmvg5AM/LfYKYCoN0T19a5aDlijzjf8WeqppQeoE6MfORzNq+G5WnRi
	 BST+XuALRRVWChRWgO/JkQfkK307pJ3qN7RU+kEfGAE9jgI1+Sn2hiAOHWuIL85phlckB
	 GO0wEXRrzc+pQ8ZtTqlABR4CYDQPRUeJX9klmCpnXDkXyhdVOmkjbRO5rQX34VZD+eB1m
	 48rq2k6lviKnzhUymxRTBbikXIMuissKsg4Bely0AU0cqKn/Ab24YWApOwMq77UB1PNs8
	 2pI5mgIOHrc/xDh3w1wqm5+fj9g2CEeosm8SGZ5npZNjXxcTq+RFyyNOkKXNbSf0h9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838634;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=850P3a21HGlNnR/khknAAwbzPGkHZpr82cBxv+MCySg=;
	b=IV9qN2RayEJPTu5OQKheqv1Y5KAF9dA3BYAtoLW7YZHTrHNBmWb4PdaTHjOw4iTz517x
	 XI7GpyjdsmFIKYgUKAekqg2DourkQg45wEQr+sW0ba0+v02TDP2giXQCLrxYH97VKdod6
	 vTnvPvDIg8zHA6UtqSjFtWtwHInvRQgQJSEHgbo1dlw+ddjBaJ255dOEp9pIQJu3cuOen
	 hChkQBTCZJYW+hH7dUQf/oXec2FWM3rdMLzhKz8eO7W8CrMWEMby36YTFtl6keIOSP+yS
	 qs+Q0JCIu0XxFmDLth/cADvfUl8UVkBgAOyK56u0416GxQGsfvUpF94X2vTZcindlvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSUz4Z+u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAAD606A32A;
	Wed,  9 Dec 2026 17:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSUz4Z+u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796838634;
	b=ejmBXrowYC0jlBNU4SyfuAHAy1vGNvD26Xe16kzd5JPCkmp2IUFYHgEwV5BJytkQT97d
	 d0KneRBnmHeXvVJR00AoXrKBSja6VlWqe/T0xJhFRX7/TAZt8x1bfXbSyyVpjkyrJT8b9
	 gGLLrDDHku3L4389tnFHQHa2XICstPU8LDgWqzsmzjUhG/ufzO1+88QmVg1c/tUUYgO82
	 eW5iO42T2tK99orJp7Q3kH7hvKlEf60Rvch4QSO2uHFvesCkGEqiXVgzrsrJ7u7ew9+gg
	 awYPBsztwCvUatiXSOMt+oMeUNd8jeiHihBk9sYeJ1l5iD3E72dbcwRrx2P7frIv3vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796838634;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=850P3a21HGlNnR/khknAAwbzPGkHZpr82cBxv+MCySg=;
	b=fYabvJcnqzhOnxmo35c7CkD6YZlx5o6dzijMttBsBxeTxZMnEkVpSxyvKeH20rJfXSAi
	 pGv/Evze7d72ei0YmpdwAaEZ5OldrjERZx96gveBEBHVecetCeGCVDqDapjfgcrVNhyT9
	 pUDHma/OqnL77uv5X9/txOfcKCd02a8UoZ1qW+gv/sT4XPsnP4yM9UP8Do1YZw+GLkOGx
	 JNs5NLM0Xt/lSh/s6YncBGp7Sg+cTaNcr+Ajy5Mgp3bbGWyRdsDkoHtA56EWQJGnUuJpy
	 D/DT12i2U2QOAacFw4876HdJN1aoMztWWhxNop9SrLdm3BYNdZudWLwLvJj/9Pyy2ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BA6A1F0092B;
	Wed,  9 Dec 2026 17:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838634;
	bh=850P3a21HGlNnR/khknAAwbzPGkHZpr82cBxv+MCySg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mSUz4Z+uim+DqmrY512rO939lSyQ8fbuHDpJVRj9GetJ8JXyNKHuEViG8R1cRwvJm
	 GU2+CeZnu/yTG9xVHegSHyejKN+KEVEen+6g44HLTKjw+T7SNrTBjHKab0JtdsQoyq
	 152lt8FH2JPlWrhBOxy9rkBydOAPx4gm+obPHXi8LGAfz+3ELXrlsenWRUjHB1y2Vm
	 1BaU+5gEIzX2AWQ4Ee7HrObgDxHtpUUJ+oNBLZw1oV3N3ZwIry1VJVBjtdrtZ8HsL+
	 2ZWhjJw8edzL+qniVtYzmyg6VIvy7PIVG2GT4bPH4QZ5IzADR1DGsrPj18fb8Ka4k0
	 eWkUdLM4fqfVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A58451AB5;
	Wed,  9 Dec 2026 17:50:33 +0000 (UTC)
From: Kyle Hendry via B4 Relay <devnull+khendry.reliablecontrols.com@kernel.org>
Date: Wed, 09 Dec 2026 09:50:28 -0800
Subject: [PATCH net-next v2 1/3] dt-bindings: net: pcs: renesas,rzn1-miic:
 Document rzn1 resets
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
Message-Id: <20261209-miic-reset-consumer-v2-1-6fb77b895200@reliablecontrols.com>
References: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
In-Reply-To: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
To: =?utf-8?q?Cl=C3=A9ment_L=C3=A9ger?= <clement.leger@linux.dev>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, Kyle Hendry <khendry@reliablecontrols.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796838631; l=1782;
 i=khendry@reliablecontrols.com; s=20260813; h=from:subject:message-id;
 bh=PwJ9gT0ax+n7vLDGa3HQn9EiBVIxaKYlzFcOBnrBvd4=;
 b=EXpYSvgzv8p3ELsU+qN2JWrNH2U1sRBiDRUrbMwL8tCyqyiL3UglQDvs/LGZh3T98khlSl8+h
 Q0VaD1Um8NfCtdIVdTYd/+NQms0Y0j/UUezDFtbiJ9/NQOejQTafWNY
X-Developer-Key: i=khendry@reliablecontrols.com; a=ed25519;
 pk=gbK6oghz3qBlBiaGCsEzALLOtj5VklmsuolHQNhDV5M=
X-Endpoint-Received: by B4 Relay for khendry@reliablecontrols.com/20260813
 with auth_id=946
X-Original-From: Kyle Hendry <khendry@reliablecontrols.com>
Reply-To: khendry@reliablecontrols.com
Content-Transfer-Encoding: 7bit

From: Kyle Hendry <khendry@reliablecontrols.com>

The rz/n1 miic has 2 optional resets that are similar to the ones on the
rz/t2h. The first one resets a different component on the rz/n1, and the
second resets the mii converter the same as the rz/t2h.

Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
---
 Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml b/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
index f9d39114e667..06cedcc37202 100644
--- a/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
+++ b/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
@@ -52,12 +52,12 @@ properties:
 
   resets:
     items:
-      - description: Converter register reset
+      - description: Converter register or timestamp selector reset
       - description: Converter reset
 
   reset-names:
     items:
-      - const: rst
+      - enum: [rst, tsrst]
       - const: crst
 
   renesas,miic-switch-portin:
@@ -109,8 +109,6 @@ allOf:
       properties:
         renesas,miic-switch-portin:
           enum: [1, 2]
-        resets: false
-        reset-names: false
       patternProperties:
         "^mii-conv@[0-5]$":
           properties:
@@ -229,6 +227,9 @@ examples:
               <&sysctrl R9A06G032_CLK_RMII_REF>,
               <&sysctrl R9A06G032_HCLK_SWITCH_RG>;
       clock-names = "mii_ref", "rgmii_ref", "rmii_ref", "hclk";
+      resets = <&sysctrl R9A06G032_RST_TS>,
+               <&sysctrl R9A06G032_RST_MIIC>;
+      reset-names = "tsrst", "crst";
       renesas,miic-switch-portin = <MIIC_GMAC2_PORT>;
       power-domains = <&sysctrl>;
 

-- 
2.53.0


