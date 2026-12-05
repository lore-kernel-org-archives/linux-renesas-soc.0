Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495684;
	b=hh9NB7c0N2enQ0IDeyxf3Lwml+dFsRYCaoiNsEb2qa4RrGNyUyUVaXDJE/Lbqc0pbE38
	 5YrTcvLD9/xDvOHT2lcHbd8WR6wZxvfNPgw5nal+cZfK88wwE0WypyOcihhqrImAAklUY
	 jYbezEv8ClGxBNriafoyN+gP3qWFtHrlbG3z29B8SkXnnZqM7UhddxNyJsw47f1q8oX/g
	 OI+pnOXiB9XEaB83BWwxhUu4D9FSRNkw0hp614Oavi8Aw36Opo5mH0hG8MCoRChEQhXsu
	 oAkfDaOlcLpAWagjk6JPc4ORWgZpBdxztKDQ8ne3aoPZXfHRtnfRaU8ShhFKStgMWTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
	b=I3oQ/Jew02Dn/HSO7LuT51F1a2JtPXDxufdp/j0/FUrC8QfLF53m817Xl0ruRQ669nM/
	 JDb2PTx9I5TanYTWLxlr17Hns/rjMPqraUMCGA8Cn+JFtmjLRWAbSEcPApX8HE0HOIrTp
	 FgOfYySCJVAvSQwxRDAN/KOS4o57wmzX2arN6b/9fLqnCrpwM5mEts6Jz0kpL7vJnfHRe
	 vcs/qfgP3qPz24DHbUjd/2eA1baHdl55xT21XPoVoq0Yf9J990quVKEuprLAi8CMRIf5k
	 bhKIHvgRNyvBcG3eERXJW2tYborYlfUwG3m0KH5s+YLueKt+x8ZPk7m3S4U9i/v3HWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VI2/xRDZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44898606A322
	for <linux-renesas-soc@vger.kernel.org>; Sat,  5 Dec 2026 18:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44898606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VI2/xRDZ
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e31e33b00so20785801cf.1
        for <linux-renesas-soc@vger.kernel.org>; Sat, 05 Dec 2026 10:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796495683; cv=none;
        d=google.com; s=arc-20260327;
        b=Jlq96EFuTrK4J3elrYCp3yWK8oLsMJov2FLUvqqxmgz7MCbb+xurdEyljcoK2B07fj
         /SpskpmeVSfHUtwixIvRkOSLl0lNNuxeea7ZP/o7U1AUn6CkwbwBWG01Af0oEK7+e9Vt
         50WIvuSph1dNC/MValDQHWwxBopQWr5mBCc8elyQe+sbX6CNy2Fgrb4WSXhbEa9zEBHj
         6SlgCpc3IqpH98R4lX8+STp6HCJ96EsB2+FY6/q/kMZZbMMUA9Zib1d7vS4gFy4iqnP7
         HaFhZIItD8jrxv7T7zseyQSBrVMKXKhyTffzHLCle7InZGQajX4CFa+qvcokOIQ1jYoQ
         WAVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        fh=2SqiHuXnNc9E2O3BTatH0I6DwhC76mejbx9eQzMIvvA=;
        b=XF5uOvOJSy9PcaNdnsjksur77KO7JWw6QHVEFFx3HNS1PwbG7uG64JzOttPU7vbjDA
         r5j3oPHxstantstMtqiIGCp8eIthHAwWXoTDYjtE3YrlD96i0kFuNf7SfuJIzLyrcGD3
         N/+emxDmO4O1u/VtIwJwLV4Z46LUNor1sKe5DQ/h/5IjK/+gvRsn3FQJOf/BWwyUteEX
         hS7GFysbyP2/WFCgvRFI2dlvEtg67zmsMq2WHGNwvl3AaalG/2JN++P4eRpJ8b/4D/E2
         6FsGSXjOGABEP42fDFbTCUpIUvXuFcXBI/n28FilycO9i7ogRbV69JgVZFl1cAgCeFcW
         gZIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796495683; x=1797100483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        b=VI2/xRDZq4VW89prEmH4BPAwwsk6TMNO9xD5U6hA7e1J+47D6F2rjptk3GVnGhT5Ax
         4uUf9mFuyIMoQ86+tRdIiJibFHnTOf3jbGtBjx5fcX5LB/r5QTl86e2/ca2G8l/2UUDT
         j/QM1zcM/KpFmSOiAwkVKQiQPL+l9XAjauUSuhAbnmH6DI1Gmvu5yFEFXUEKjhx2MU4k
         9zAbx1+HX2P2aXVjbil6XhQNL5OoVuy6oXSqXDea1WUYErrdsPk1m2l9vfXa294W6H4k
         I3sDjxaDRIDCwaTW3TQX5ugNCn8Qf7tjRa7+sOX85LlRHe3QAZ5Rl/UAoNWb88EfzZs0
         nvcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796495683; x=1797100483;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        b=PAjwzuKK8IW/24KLAjEsVKBzhFUr49WQJd9Lu/OwsvKDeuzuWcIC5y8i+PSKZU/3jM
         2//N72fZ/8T+9WDcR1YauI2y1NutCzuurilkJyZfDg1hfXFLfDpQwGCJzbmoGuuWMLfJ
         JKcBrE0Td8zfBaNCTJNQ1mBHDAg77G0Ean+GFQNDLPNePr07C4xu/0SdyxMLHGoTPO77
         rwj3yZVsoopC/mQb+1gco5py34EqYEOOC4/uAlezvK/o1mI/SlPqcm/NMNWVKGr3C8aU
         EQxkRhmVsjknws0cJ8GHeyY/9xDvsgCcD4ZN0Pn5EBnuVGmwHjDsdZxKBXqTAoHRtZz9
         Eguw==
X-Forwarded-Encrypted: i=1; AL+hErFI+7wjrEXtyuqEjL2dSpRAM5JNm2OtXjik1xu4BgBcGhDtLTTnq/0DkQ5KYFE4yP+jGAeiThOQ76749XAhMCRneg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8YTbNqynYCc+6611jRlmJBdh9CEN0QM7nl1boeEkQsxOkY14yu
	GBOPWVjkuMxmhXO+xnJZOLUr/U5JEw2uqnrKcLPaRaDaZwK4h7NLa3dM4FFpeno9J9Yjk5CF6+F
	JLIKOWFm/LDY/lKmEy2JVu7bfzhTkYEg=
X-Gm-Gg: AZFdTZckoDNAQV2tt3DNvL7tYupuJx92vUR3dOwjQRf7WZ0HiyIsxlxG5UKiWicWxXm
	/AYxF+/o6ZC0OsejyTvoO3rh3GWaVj1NcKCY0YkcBnqmaJwAafDQZ/jY0WyC/dJElhkfMR1yN0V
	hysCod1/pFS6GbO38pxBoCSD+b1d+dSQC0d4WZTYe7miuBJQXfhs0OMCd/Ux2EpScDqFt+zP5mH
	oMR5qJ85du1EN5ZN9IErWLyVELs+BlaRlQJj+ixE3ZBVuKozchvSXTCt0MBuNYiKFZc4heZgs3q
	/kYh94jiEnkIctiVYRYk8wSs16XPJyI+gEFeSwGcoxV3R0zzR9wuJQl8NWaeCX0HzGTCk4ZrLBv
	QxoIR8AMOV5tDg69mlnFCEyKtKzBtI2E2vrfqGfQONRSLy1ITZE0tixx6bEE2wej+RKtIRo6d82
	SuvugMEWNlXb/PibbGGRYkdZl/s28=
X-Received: by 2002:a05:622a:1f09:b0:55d:1944:a2a8 with SMTP id
 d75a77b69052e-55e38d78f9bmr77303131cf.50.1796495683159; Sat, 05 Dec 2026
 10:34:43 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com> <sashiko-outbox-251754@kernel.org>
In-Reply-To: <sashiko-outbox-251754@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 5 Dec 2026 18:34:31 +0000
X-Gm-Features: Aa3M54qjep_P83JbsqRHWt0NXQl-zvNNE5dmcs7qLrMTiWaRRN_uCEYzvl4gtzs
Message-ID: <CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=ttLaaM2+gPD2d-jw@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: serial: RZ/T2N compatible rationale contradicts
>   RZ/T2H schema
> --
>
> commit 6726688cff01b759b63a07dc6671eeb693fb433f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: serial: renesas,rsci: Document RZ/T2N support
>
> This commit adds the renesas,r9a07g076-rsci compatible string for the
> Renesas RZ/T2N SoC to the RSCI serial binding and applies the existing
> RZ/T2H property constraints to it.
>
> > diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml=
 b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > index 85ebb3056066f..4fc9a7b0a9e89 100644
> > --- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > +++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > @@ -14,6 +14,7 @@ properties:
> >    compatible:
> >      oneOf:
> >        - enum:
> > +          - renesas,r9a07g076-rsci # RZ/T2N
> >            - renesas,r9a08g046-rsci # RZ/G3L
> >            - renesas,r9a09g047-rsci # RZ/G3E
> >            - renesas,r9a09g077-rsci # RZ/T2H
> > @@ -102,7 +103,9 @@ allOf:
> >        properties:
> >          compatible:
> >            contains:
> > -            const: renesas,r9a09g077-rsci
> > +            enum:
> > +              - renesas,r9a07g076-rsci
> > +              - renesas,r9a09g077-rsci
> >      then:
> >        properties:
> >          interrupts:
>
> [Severity: Medium]
> Should renesas,r9a07g076-rsci declare renesas,r9a09g077-rsci as a fallbac=
k
> compatible like renesas,r9a09g087-rsci (RZ/N2H), or are RZ/T2N's clock
> differences missing from the schema?
>
> The commit message justifies a standalone compatible by claiming SCK on
> RZ/T2N is fed by a CPG mux rather than a fixed bus clock as on RZ/T2H.
> In fact, RZ/T2H already defines operation, bus, and optional external sck=
,
> with r9a09g077-cpg.c driving sci0fck from CLK_SCI0ASYNC and bus from PCLK=
M.
>
> Meanwhile, this allOf block applies the exact same interrupts, clocks,
> clock-names, and resets constraints to RZ/T2N as to RZ/T2H.  The follow-u=
p
> commit "serial: sh-sci: Add support for RZ/T2N RSCI" also binds
> renesas,r9a07g076-rsci directly to of_rsci_rzt2h_data with no clock chang=
es.
>
> Because Devicetree bindings define a permanent ABI, omitting a fallback
> breaks compatibility with existing RZ/T2H drivers if only the upstream CP=
G
> mux differs.  If RZ/T2N instead has distinct RSCI clock inputs or IP
> differences, the schema should constrain them and the changelog explain w=
hy.


RZ/T2H hardware manual does not mention about External clk connected to CPG=
.

From the clk frequency driver needs to distinguish External serial clk
for RZ/T2N
and program the  serial register. Currently the driver does not support ext=
ernal
clock as we don't have a board with external serial clk to validate
the  feature.
Binding describes hardware.

Cheers,
Biju

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-t2n_seri=
al_bindings-v1-0-7d98125dce02@bp.renesas.com?part=3D1
