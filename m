Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806642;
	b=uVIYUQiG/NSKH0GvPMeczSM80xT4z4nVOxOuXi5tD0hgkSMowd2mDuZuk6NYxwr62fCG
	 D3kCBZP4E1ZiQ/tKkArHsJ+VWK6gd41n/MoJaQ3pmJfB0fssp91f8c3wOb1DPWNexrc9r
	 v/mvxmasQv1adYX7JFhdLOauslZ2wcXbZPY8ysAiNCci+ddD4F+YY7geSsWIzAQZy9ltB
	 33W0FwJTc0dZjfebppyyzmnCW2rBPhuj/8MMTTfaZuHCsNnpwfYc5A+aT1EkeSr5Jo/FO
	 WQuxkjr+qeSOwcgt2bWsYBweLnAsxsTWanxVuvQEKg9p09XFe/468ksAguvGjg5McEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
	b=Pf78nvez5h3A5e5zO3L1JPaEJpG9MOf5xk4Zk7P3yTncGVC3ydiJJn4GVasPCV1u1scA
	 bXqHg0uPNfP3Ood32jgdsDd175mRhTYDHhsJNf8DiX9VWRAtvWc2t2bOr1DTFPE1psGXR
	 s/eZY3efKK9FjPNIMy06l4Ipk9kPTpPALTHWeJr89cxWSuwfZY5CsngmwJb++Ee5zyirv
	 RLWJr1HKm4BaKa6KZtX2Bw4VebhWvW0h+PnPyh5wa4qKxnFUFK2Z6ZanMQRFz2aABrb4T
	 +TgvjHNJ3KR9Uqd/WwVVzLz5AYKNu9GqTVMFeh8q6D2tf0Xnx0ZYGHKSniXBmHS1wCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PDJ0/QQF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B57606A32F
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 08:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B57606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDJ0/QQF
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso400623f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 00:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796806640; cv=none;
        d=google.com; s=arc-20260327;
        b=GNpeeIvYaaFgdf0vJ2msOxX7HO4XptJgkrOVRZoSUps4n0jsSgDV9QdFBEOr2ql+dK
         4V5idwcKMBebWkigLjp6QdWgNsVW+B6OIuRqMG7fMxGzmV+CIPWsfTrTr6tTTXl5f8o/
         9xLeWgz0+GiZG5zKGi1+Ohf5Pj2rqigNZkocy6EOwcsTyawSlL9FXB2je/F1oCLErGgG
         GQJcpIV4nA/XBTyW4HbYnKRtUHn1KPHqE4+TvksLH1Vm1qlg3uFCIH9/DQAYHzUJtUe+
         EWOZ+xjNDMoxvfkGiHhgFnMXLzutKmY1kqAHZ0IDjMdoE/h8XFRgF6qvcRTBjr9/N42Z
         MfKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
        fh=feGm4ayheHXUyaRoXDqsEGWQ91tatAToP1Nvb+3fWjk=;
        b=A33rhVV3oVNZ5z4qcHTc4s7NUjV9JhbV7toqAsuUpcc/QaMNZGR+CtNXiQUgqwL6Ci
         /EoVJtH99ooT9/w4lAZcR/+DTBW6a28dtFFgA+r6y5oQuos08jn9ArMEkb7nLLYOpN01
         8KO/+NY0CgyMPKd+yEgjfiWWGnibdz9jmt3GaIyAqJZN/tuXXCtc0c/gJbFFKontuclO
         cRdt/8H+0goORqrH45M5fOs7V+7Gkpqghmn0J4LWUfhOyGWEhWTFEnNUYHNNgZi8DTuS
         48EiSYufqetqE3433I451l/mo3x2+Kl6oSr0fKAa2rxxTkh0tUZn/+xyoInlzWHix0ON
         moeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806640; x=1797411440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
        b=PDJ0/QQFiOSB3S6EE4pgIsHSs/5kXQyHbOZUDKYflVZGY2iem1Dsg8eLJ18WBPARwL
         SWtkRFa38PwgoeEEarT7ofWoKMlDm/V7VaVV6JpkiIGwF5FBheim/BTTYzffGdGIg7TG
         a90CJKMXQduYczLxLtlGG/76ssEyrjrWez1pOgH4z36zWiCSd/1xIbBEWqw20lavZzPJ
         4fi0A6ZjOp0pH9A4vPB6KWhYR9Si1lmy6nN7gjC/Mek32SIl9KvPSFPxoeJEdAxvI9Aa
         KWZj4lLzGpOXmRKdi/Q7htQKv4LMGUllNVffSG2WQiG2cDnNhacPf/SxNSp4xlsTloBt
         c6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806640; x=1797411440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
        b=qiwGMcBuDbTtJruq1obzEadsuOZ57wADlJcA0+DDFpndEafxDTMx1DpvgT5ixABFOD
         agMTr7LNY9kWvquMGB7xBSFZtz2QvpJrwgNx/5sjHrNovb5bNVvgsvxN0eoBh6vROfuw
         i+42a3wm89lpxF96F9UlPXTzbQ0a8SO8dnBhu1biLzOYemVOx3Rfp8Nh8lS/2Sn9kuFE
         77bthLXfpsKaPC76ilzUOCyYiopKd1ebkk7kRJNJEAN916AZJYfpgrCKOb7uNV5pPOcj
         emR/UKavZ9K4qG6Kf6lIKGNYUslXZPb1AkOD++prPmzrKKI9VSuWbLsN7sLTtcHYgdvv
         Ncsw==
X-Gm-Message-State: AB4q+uGzgVloxMV70NsidIGFE1L/eY8T5Ys9f+JJepnKMZMkLfddxzrz
	84A/GV+xBlk8WBv41gNwp7q87Qu+Q6TUCTEI5kvKANnttWdgLGF6HQPvq46HOTT05RmSugMztSc
	4dSUCQFSDWwa+Lt8T5OutPHwhB/RVHIQ=
X-Gm-Gg: AZFdTZdLlmMl5lwpbMoUApyMSINwqLKmxI2fs5V7jumN3PUkJwVqsU88rZ5PSP31x8R
	R40IV8Ozj21AX8kBwP9DeOT1+ZvdbYhOdiEwp6mTcSe/ELcAppAY2woKdRBU48UBNB55ptCpsSq
	Y6uNSFiDi+EK3hF5QU3pyboXVBNzC/OQLDHUMzKOosjbbIsrCEhSXcUS+0pJkFmDwHuBwdfmyO4
	Yd+Dr77eQdXQnrexy/fHN5w+B0NMkFMUHRronK6j64DgY9TNs24PcS7wcWCOhUs6zwu3uSBX4rc
	P5Ul2WZWabrknnfl8XKxj5N/2vxL79yGSqiUcom/HYD2qh3ymTOp+9HhT9qgQGRth1x5COkRgYW
	7PK5WncEMJQyBHy49l9LhEucwG3IQm+I3okQwOFIzqEsRj49zDDu7FmM63SVQkKyTeKpXUTYyH8
	ukoxQuwrOW4PMR84KOwBiZ3pdoTlEeotcqFvDCXeFTrBYdR31+9IS3yrzSu3jI
X-Received: by 2002:a05:6000:1449:b0:491:a219:8506 with SMTP id
 ffacd0b85a97d-4e0484b874emr3912180f8f.48.1796806640190; Wed, 09 Dec 2026
 00:57:20 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org> <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
In-Reply-To: <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Wed, 9 Dec 2026 08:56:53 +0000
X-Gm-Features: Aa3M54ogvs2PvSivWYQAkG7oRCzO92soFGFWV8J0ZGBH5_IC0NsTgyrBDguXJOo
Message-ID: <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Thank you for the patch.

On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> interface. Describe it with a SoC-specific compatible followed by the
> RZ/G3E fallback.
>
On the V2H(P) SoC the CRU IP is not identical to the IP found on
RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be an
input to CRU1 (and CRU2 can be an input to CRU3); this configuration
is not possible on the RZ/G3E SoC. The driver for this needs to be
redesigned. This work is in the queue and should be posted soon. If
you have bandwidth for this work please let me know.

Cheers,
Prabhakar

> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
>  Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.ya=
ml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> index 47e18690fa57..e2768609eb9b 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> @@ -25,6 +25,9 @@ properties:
>                - renesas,r9a07g054-cru       # RZ/V2L
>            - const: renesas,rzg2l-cru
>        - const: renesas,r9a09g047-cru        # RZ/G3E
> +      - items:
> +          - const: renesas,r9a09g057-cru    # RZ/V2H(P)
> +          - const: renesas,r9a09g047-cru
>
>    reg:
>      maxItems: 1
>
> --
> 2.56.1
>
>
