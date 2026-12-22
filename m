Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797941255;
	b=nk0dVun7bEvsdc6eeXzuBscF4OA34E1EYaLrwhG4T8jEMgnQaOAjoTFINtc6sl/j8e2w
	 mzvR5SKJL46PrBW7alPp6iCkulHoLJu3Oxy8626oyT08tce/NkmC5wYRg6vJUxmqNGGTF
	 9DDc2UteLiNde7qT3O270M1dBSO7+gJsoGml9hrXFhVayzRCeRTQrfbVg71vx8HawZiZ0
	 6BzxY6ULSxfQDbpVWRSGW3ziWIp04VbYtbWi/oSnCe5sRSz8doNt7TfQtF91kSx+m9CyK
	 oy2Jh6gxSnt7htkyGuMlEP2QHLw2AMNBPbcJ8mQBIENWJDM025wXL0WvBcohkXX75mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
	b=mjZOcF/6MnDmhQF8RzeyFqhjNeE44A9RuOxd19IDr/etKysV3oCJWNqjNkoKP3RgJJ3f
	 QBgEuyKOZ2hIfwgQQjZezhMua+kj11IV7+Z4cTuSC6SLWmWPF55NYe/dAi3dXGlNKy2ym
	 LYPsXufvmER7ZWvv/DMICL8QdcmHuYxiS8NhwW31NZ3NkyZnUQ5SBSzPYQ5v39mcgteLz
	 KXcRJVHyMyuA5ARjLtvnY0Ausy41sylZN9do9PDuGc2l1zLpW5zu6mSODOanWFFHYCzYP
	 Q23ePVqlQbfsXvDQaobGBLS/l51b5cOnkuwU5bqLO4k1QzQRJ15BrdAb8ACdozSjg8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDc02ifs;
	arc=fail smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93113606A334
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93113606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDc02ifs
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so554914f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 04:07:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797941254; cv=none;
        d=google.com; s=arc-20260327;
        b=j3B9iqENbWQCKJT57Xm0yhJroztft3qPkfTMCz6SNm9QPabDlcRA4d27UTmkM8rZls
         YR16JXiIEW7jHkSx1MGWdyUVBnhsgceR5NWTL2SIdtcBBDgnphl3BNcdwKo9++NFLQB1
         hqC63tCM6w+sdvLMsKqtrJ3UPedq6hF0joDpL0aWu/VJvVvrsxcNZv+BTA/rbcnXeP7x
         DxzmOJQ15jc7oqzYvqQdDi3mWwtlbT6LBd1v+Nthw8mfm5yixesAln3SJO187EuBeh7T
         rVGWQq7CGV4h1BNHpKefKjggxyha+2yz2dnrfwso+P7YgxMNPShksxVwlGvHuFclg94t
         +iiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        fh=GFUzfKQoHZgve5M1nC3MmwKHmZQQVmyoO9/+Ye4HmOU=;
        b=qeAAml9bfogRNo4JAsS/kgXRLHch6RxrZ65/SZ0vsvTOnh6/0giYg8ZjpnlNfwRS98
         vmR2BOhvjzFo1VbE6dewCZRgR2MGVeCavrttREWwj0AwMnDlgKaO6bmhuoqa0B1GhhQ/
         pIZr0DZjXYpI9HinF75dKIeILBMr6GLl2n64VTOPgMhMXkXdoLcl0bR0cvN0yBCiU21S
         7CIULISiLrdO11iQ8yHOsWH+xi9BUGuf9wrKOiyUScfIPMxbCh/UjbHQKnc1hEqSx4s6
         JfVcec3E1/mgsZXXo0V3DQxwFj/tDs2BLPaZ559XpaPUzdrwENwdk9BbQNnBdBTZTOM/
         Kf2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941254; x=1798546054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        b=ZDc02ifs3MxuqIVhyKC0/hO+jKXchueS3DYoymphoR8nyZ6Bi3F/7kE3+tP11Wbvdk
         FVd+tSsXDcBEoO1QkL5/DbKRJuW5hASVgyG7W2gZsxhVrHNg+I1eUZlm8q9h+O/f9yQh
         vLs5lwOoynYOcefKJEkyBM1/2lek9AapsGfv/Nn3OdeaaczT556bzPzwR7g55Adu/NJQ
         T2RNElWae4WYWgtNYi+X6VhDyUgLbKUCXpqZxXv2oghox330FAB+Kgdji9pm9iY0DQAS
         qju33AFSvVZRfJTFsQ5jbsCZIKQUG78btnEfR+5+O9oZ9E7guO/pWCxLUnLtgjU6YbJo
         aAvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941254; x=1798546054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        b=w4t4V3vWCD2y6iZEGIwpzt6Mo8jnghjmb8A37QqBEIuqn2qL87YOgK78SXBUqs9qKR
         ixiJjanpdDLbJbjFUmlyDZHuNgHjm5QxIEdCnpIUB0ddNcFtEbK8413CxnllnPzSBE2K
         k4ArEyKtFvKKZgeNqm6DAQVY0yfAUQ4p/lo334TVvLDH5I1Xp0xlOoaA4Fm0ZWAW1j0z
         Affjgwgpb/1Twkf9FHdWsPJ/QeJdmH0r6UqY5xSuop7gi0DP4smNaP6Btnx7WqGmbbeG
         dADoazrXCtvwXjv1pn1jd/8L9NKgJMWhTSNsXpQnllmSQjpNrKm+XmzHv7BlWqoWZsLd
         e6fg==
X-Forwarded-Encrypted: i=1; AL+hErHmgLgcl52MI0A9Ybh8y/edHYqZRDrH2zxzAPmtqmy7OtSRpTJj4CfDv5QQUoWO3PMXeOfKn7fLrvn8y4+RGoknWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEL8CZHr+Gi623Y2Mc1lJd9adRHrHLCsEQgo/8H8rCIfJZpbag7
	G1oXSNeUThKetMFXW0afawMr9SAI2aGqo4Gg4iDO/632MalVO0NZA1nrRr3XCjplyY9MjKaItTh
	GIvM/iFzRsCsLFuL11FnrUV4FrUjn3AQ=
X-Gm-Gg: AZFdTZfTtU9ubgbfaG6fJ2FrGfQFUZy/lt0qyIzkoVM/ZZrmIrMO/Lj1NkIRpW9zwCq
	wcKQB2jUa97hXz6Ip1wmdsVEWAZoU4gNIvx9bH4B/eGOEJbSuVEzo5Zw79C0M2JH+AthbAG4Afq
	7V2Zz5Ng/blXVCIAV3AVuXPDY66sYhEM/eytHx4Wsd+BpRo+qG7OWNTo4PsO4WlzK6iAKNdESII
	hc2E6SMcn7CCEqvkCwgqDD8nnkPJp/vKgrs9lylj295Wr0IKpg6kQL5TvMYbD8yForgLuAi6Cop
	VPj7cGMuqco19zGi5K2z4Jk0uzeAvKySRk9h4k5kIOOSWwKttiVQwpYRbucoKm9J5XjMmW20Hsq
	hWW88qKYHX1tDyJviDDrQcKguewoDnP1ObsN1fKpjI7cIeNKTcBjZEmYWerlncBm8qaO3Bx6L61
	XYZzcLRDdqKlPPea0aV3D+zMtoO2WWVye+3mJguuff6U0Fr0bP3DrP/FbtXzD9w+WJtWR1x0e1n
	PqurCcZ1w==
X-Received: by 2002:a5d:6f0d:0:b0:4ef:8e1d:4cec with SMTP id
 ffacd0b85a97d-4f00e1d9389mr2699166f8f.54.1797941253812; Tue, 22 Dec 2026
 04:07:33 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:07:07 +0000
X-Gm-Features: Aa3M54rnEZiTiIPeCjf434EA48NmQrUJY2PwZgibMMOFzP9JRfkR5vO4SM7fmlw
Message-ID: <CA+V-a8vNEL1RoJ6FivRrxo2hgdciqET+mAQeeiB60KuLdbuY2w@mail.gmail.com>
Subject: Re: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document
 Renesas RZ/G3L CRU block
To: Diogo Ivo <diogo.ivo.sx@renesas.com>, Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Diogo,

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Document the CRU IP found in Renesas RZ/G3L SoC.
>
> The CRU block found on the Renesas RZ/G3L is compatible with the one foun=
d
> on the RZ/G3E.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.ya=
ml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> index 47e18690fa57..8ad70cceb261 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> @@ -24,6 +24,9 @@ properties:
>                - renesas,r9a07g044-cru       # RZ/G2{L,LC}
>                - renesas,r9a07g054-cru       # RZ/V2L
>            - const: renesas,rzg2l-cru
> +      - items:
> +          - const: renesas,r9a08g046-cru    # RZ/G3L
> +          - const: renesas,r9a09g047-cru
On the G3L there is an extra bit CRUm_ICnDTVP[420UVIS] which is not
present in G3E. This is fine as long as that is handled appropriately.

Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar


>        - const: renesas,r9a09g047-cru        # RZ/G3E
>
>    reg:
>
> --
> 2.56.1
>
>
