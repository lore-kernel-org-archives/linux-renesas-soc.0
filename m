Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933264;
	b=EkhIdD7MKTjOs1fgBw7VMxc+gFE/EaLW7APQFzE7dbCMF4ydO9t6rplwLMxvvK+vw4LP
	 D8nKfD3ktNdR6xY03EuI5EadZptSVSUwD3TA2Bgrrf94SuXEwwY9W8Bv8w+5y+zOnrT/1
	 Mx/C4PtrDVuu/zwkTkIM9GaQPO6ssa1xVZoc9I3DuwRo5X/bE0hUcoEY1/6xJKxsps953
	 9Un3T6xJdtpvIf+MG+gPPqEMxH8fSugfIed0336nGsV918e2Je1ujxnNv/Q2zJ2rwp+AQ
	 hx2sgfi3SYfOkfXbXs9SczMh0JVdXWpEDA6ePsdeS9qzA7rmbYnE24G1X+9DOCs7Fjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
	b=trlRi5/S7V3sGKTmQBCY4esOOrdDJJgbSuTSTLAqVphriK34YAoA6teoyVtFxbKLFPdy
	 lwoqG4FILkZjitYwsjGwD5bF3vQI17khax7rS0LzmPdOO7yiEuhvhQd62Ejh2MJQ76F3r
	 d9PpPDhKv4SeXQjyLWUEhlgXmrwhBL5JAfUknwkxYQgLGXGVe6XSmKum0ZSRK8QKQWE4d
	 u8Gm+NUXECm3JIHjS7SEsHZsReNfy9B3LnsLAH+YoqxfEf9fQton5/pi4qDe69Vfaln80
	 C9q4lFPBlyidOMSBQ3kaPCJGmYcjuJ1Rct2fR0l+UYeHIeGKSrBza+eOfHHPC7/3t0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3x1N1pU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE639606A31A
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 09:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE639606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3x1N1pU
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso216316f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 01:54:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797933262; cv=none;
        d=google.com; s=arc-20260327;
        b=qQfnfoyF6cT4hfi8CXtq1qKylyWeUkQdEQ3upFWSRTbNfdbdasUkNaPZ59V74oC36Q
         Zs7U+lc1AaYOzi/NVeLYSfbkNq/VMRhstsgtGqrWEeqBjQKBvYHN4vW1stBW2UBIYXe0
         hjtFl4BX1TGDbaXcJYpcxRnAk0A51WotSrs3ZTpwb2J5948qE50DAx5DKoyGDnM+NNnI
         nCKvYnGKJ0jUp/+gMFE6rZeLj+2ygefmdvVVPJb+x7BM4wjs07mDAjzsNu2XJ1JEBfdI
         aTmD8KxrKIwVeGZO/tUIM+CirCwzH+Kx/xrqaVF57dv2vY+37pkHycjS4GAF2U+5Zb1H
         9KSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        fh=Q69AW4p/Fk4G5hDudpS52icwn9L+A+igSQYLaWWReCs=;
        b=mhg0IvW5w0/tJvlUb2u0knJwiv7MsV2eJmLnoFD2YN0bXKuLg9zazYNZUpYjOtMgwD
         e23iFT7GPWVc7nJYdQPnQGW4LeNHg0PN1VdB8UHZ3JlONXkmjA5qRDMC7jO4P5GIb/ob
         CD8xRSa9gU7bKV4ZGf3ILm2Vl4Xdx1PREQJMuT95YjZ0e7YHkUhrgnNozGoA0iDWVPrg
         VZOYmznnzfdlySUSRqJ0yszlXkiRC0MfmXKaUct0ALXTL0ZVRQ633vtrLN2mkf3U4l//
         1g8vGed4oVQy2OKByc+prUMeKvfhNJh+/WP8ZwpRva1+Fv7M+QJRAvRELAYsl6pJkCaq
         XUAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933262; x=1798538062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        b=U3x1N1pU2DRoM6S71+L/zdX2JSzevm3mWzQ/LQBiStu8AjkmuzjmA82oRuI/zKLmRl
         tA2NrdHk6/Ysxm6A44L+vcGlxqEWE34ebaV/TRPsntsfCzmAuTgcper1AyYUEF0iVQ6k
         /ld76zq4Vitu2eTm0ZIwzxrHmHOUopkBNZic2ZzTlCLDHyYR+KDbzX4GVROYSlInk8Qn
         RJcDaAHlr9ZvZf1MfM05g9ITqA5tGChq48kITDQIjUOsTFh+dHtDxD1DHQf+St/NjtTb
         93mGaXBu2zA99nZBDU9xGnMDwG5F/CB7RN88QN1CDoPZ95Ue4i1SdSuDnL7FZi58JLHu
         UIHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933262; x=1798538062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        b=mJFoEKfqUQTWBMyMbyHv1pwW6GVAfvNFlZcvOvb4lKR9ZWBmiqyZialLtb0jjiBrEA
         kLCBBq8hb1eQqEr6QY3Nuq6Jp92C4Z/vNHBhwHEdrbRHpq+ECStM4OTr6n9cravxmIpm
         YzsYKSkvRCndrqyEez+da0DEmU6ScM1PEBewwR81lTZpjlPct1iBYiivm7D+bvJfpaJ2
         2VeQCXbmltuCQB18jEAy1hMgLSZD0hcXfXr69BMYRqAyABBqR81PhvM1eB1bjKOsTl3i
         TOC7PQ0xTWKUteOH1PFXsgEnvF9gJId2OFwh42VJV2Y7dxHelpE2SOZwUUt63MT32eWS
         T8Ww==
X-Forwarded-Encrypted: i=1; AL+hErHSaZHNzftph8b/XAzNzmuPOLu50t/mUsuoUGRSUJ+0rXbvaiiTKzxRoU+b1XxoJ1kMbw4N/DEoDNqHNMlAWp1E9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRfcuLJdJeWaDmcJHc5bocVQ8Ipq78oh/BEaqItV91I88b4VL/
	5V8r5n6S4WLtDGZKII3oONfXn8MwYVAtRMB0r3Iz8giU0MhlOGqrzps7AOqusgTUP4ed9tarN/n
	bMHEYt7/4MUD+1+TJxU7uGaHkFm/KF+M=
X-Gm-Gg: AZFdTZdpdAyaMsWdzgqbStGOdoB6+KxO6QdByGT23dOjNtNHUFaW6QckVu+maWRAcUD
	7q/+0TVpeRRv3oT0QmUs5P9+g31fwIGH3kerGOp5dbqCIb/IM5Nq4HdO3DxabLw15EcdvOmXolj
	4Kj8dWfyqaTOo1yVi9TYlh8/I7eGh55FGRRgQzorf6pmBTpWajfQrFTcNJlrn6UAhKhYJqCwxD7
	IpTJm7X4WijdtqothfHCwCwDVTS45ej1gONswqCacde0cfk3f8MuE5KFGoVoMi31idF6FAqb0dH
	R67iwUVpxOJVp95bOPHOK88byNlKFVYR8Te0/GRiAv5aCs/uOZdWSgG20UE6/cxWmqJ1o65URc7
	F7SjdXJ/ie8IrMMe3g6Shr1yUH/dtkYWhcSfCkAnSatyMETMEwSNt5WdZW76jhj1gAIelQvX+ZQ
	PX3MKmioQmLDx0sOsr0lbfdDWyg5g3oMsSKLP8Wk0I93wprGXBlrSE0BJ/ewAWzGG2Cx+hEY0hm
	8L/eWF9ug==
X-Received: by 2002:a05:6000:1843:b0:4ed:dc99:c51f with SMTP id
 ffacd0b85a97d-4f00dbfff8dmr2588581f8f.23.1797933262181; Tue, 22 Dec 2026
 01:54:22 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 09:53:55 +0000
X-Gm-Features: Aa3M54qQh4neDypaemFyaOF62YZx70TfAkdLcNZg9bikIx-tb3tJ7m-IB5mIiSA
Message-ID: <CA+V-a8uQA2BFrW2ftHYQJ3XzO4ymOk3O4REbT3bBWMhuJqgDZg@mail.gmail.com>
Subject: Re: [PATCH 2/7] media: dt-bindings: renesas,rzg2l-csi2: Document
 Renesas RZ/G3L CSI-2 block
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Document the CSI-2 IP block found on the RZ/G3L SoC. This block is
> similar to the one found in RZ/G2L platforms but requires a different
> set of timing values for the D-PHY block, supports higher maximum width
> and height in comparison to the RZ/G2L, only supports up to 2 data lanes
> and does not have the CSIDPHYSKW0 register.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../bindings/media/renesas,rzg2l-csi2.yaml         | 23 ++++++++++++++++=
+++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.y=
aml b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> index c5c511c9f0db..ad78b662f9a3 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> @@ -27,7 +27,9 @@ properties:
>        - items:
>            - const: renesas,r9a09g047-csi2 # RZ/G3E
>            - const: renesas,r9a09g057-csi2
> -      - const: renesas,r9a09g057-csi2 # RZ/V2H(P)
> +      - enum:
> +          - renesas,r9a08g046-csi2 # RZ/G3L
> +          - renesas,r9a09g057-csi2 # RZ/V2H(P)
>
>    reg:
>      maxItems: 1
> @@ -133,6 +135,25 @@ allOf:
>          clock-names:
>            minItems: 3
>
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,r9a08g046-csi2
> +    then:
> +      properties:
> +        ports:
> +          properties:
> +            port@0:
> +              properties:
> +                endpoint:
> +                  properties:
> +                    data-lanes:
> +                      maxItems: 2
> +                      items:
> +                        minimum: 1
> +                        maximum: 2
> +
>  additionalProperties: false
>
>  examples:
>
> --
> 2.56.1
>
>
