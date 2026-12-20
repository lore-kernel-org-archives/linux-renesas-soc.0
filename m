Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797784809;
	b=HyajnRpdgwSTBvyw+XMCudU1gCpjIzB6Yti4mPRT+Zse7CVEU4uDQ7vPrEVK8oWHK+bX
	 KHnzG9JjBt4sGDJt8lqoX06TPqXWdbm8m4ZRWJCvjPqKE0omIYFzm7XMqmcNdRJ8HLKm6
	 up5Vreibl9AASDZgTfcT3MtQee0s2SvOTSnRG4gskk0j47jBVBl2/wTOlsVxZrrdad8Hs
	 pY3gYjKgFIATQtGgpsNE/LZSXWAku8o93md5eVL3HCe1U2uEVpUEfeCmlHjXAS7/MEqhe
	 q8HP9qBTzdl04RldGuiUP2VKQ0sOQgVPBruMrOeEnlW7H1tMcaDtMTOnjhDsofqIwGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
	b=RtbfEkZnuva/DM3w7YFsliIddEjwVg9xEk8mfL7Bxd83ntw69mXGGu4MD2PPphsmFctG
	 xhkzpMUp6AaonBnxDAdhT7O0XETSla9sOZV/rdsXCAVelpvyvMJN6bCjQr7kJyyvctQpd
	 l28gqOLZqfF09fAiucxU5QgIeY4gakqCp7In4+fC8n/48yhewHFIOz60nL6wCqpFVMpx4
	 vgoU7IjMulfKNG6dUmL1xX4eWCvmT6Q1xJwm3quPoJrDvfKsscCY7dYRMGXldwLzvTN10
	 c1wp9uF12YSCwfUP8AVQeLhwbLZibxAyYG9A9/x98XDpxRIlzMbrudnyGYZpU2/OWwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6DxygD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95E6606A333
	for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 16:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95E6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6DxygD7
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56076c6532dso7810631cf.0
        for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 08:40:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797784807; cv=none;
        d=google.com; s=arc-20260327;
        b=MTmg6EU3K6zDLlHPUnwNofAyju3kC1w2D4v3UEQb8v866hb17ovNE4W412fdE0fCNj
         sgwZCozD26fNyP25h2eD5bYwB6Kr3BFNPePrwTPUGwgFZHiNdIAvzxwM8Jc0mmH0UWc+
         ZiDq7HA31wEjf3dHlyq7/iDjwWv5AlZwt3wCgwQErSTnijldRGAWa1BpDpJYxmfHKD2F
         2HNNVtEYnyHcD6nzKdulkqh0fMXGIxp55ZNzsrQ9bGUR7IXs04/ILVLOHi+UsI2U+eyB
         hdZkTen/ilj6Z+fUML8Uj1ozxAWq8U4PZk/Ji3SnA91bRloEDL6j2+wW4uDujwkZH5SG
         U6Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        fh=RlzNHlyldCysfHj/AHdKLDZCYbf5DgHEw1ffYyq4BHI=;
        b=E1klfjjj40SJdUJo/01oHa8nYgRplcO8Ll44UQ9xEIpJIwAXL6eTdUCUDkJHwHVV11
         ZizPKIKNSyZsMgSdbJYRfFCupCAe8yJSk8XVo3lhOE32beplCcAZYsINeaulOT9oVva5
         ylN47vX9T3hFIIeClTnrxCBhVdkTyYUdSyPRENEiLmmWSqvTQByoKlRfnZl80f8NpoJr
         uGcEgioURkGaVVvo4TG2FZrvYxNKQ3wFFaFplso+Ht0XVbyvS8+RWk8UN671yKs+WZlw
         oUkjolhSUmCPqu7t52MQFC/bgT+mOxOqsqqRhIIyh+03IwNXSnVqhxr4Gl1NDeYj5AIg
         RYXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784807; x=1798389607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=B6DxygD7imaqaSZBUimbUMIyt5ZPLSn+uJCbbUwU1RqjB/Y1lgpRrmj78PFKWo07z+
         210LVm01PgMIqsg4vOIRHnPkP3atLubpwsoLmK8Y+wsOSO7ivlCwAeSc2ZsrO70JvqZw
         jkeUYBcDZ6S7tbyJ8y7Hee9lK/HoRBSVLW5lABSocgPlUkjyhOVKRfg22kG5QY85FkNd
         wAKKRC7U4scmbnkTh5ftwEL5PNP63Mkj2KGeAaik/3dj2rxOE8NOqd/A2CVHi/wO+Rkt
         fVpAfx/dnb9iYyyV4sao88PxucXeXZxdn0SqyKoa9hXuZo/N3iw8IVWnYSggt8xy3t+E
         wTvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784807; x=1798389607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=rY4Onw1gx2xCb1hkeGcx14ZLV2IVNNe3BvM0i9HGQVbgNBoIMKgaWIIN8B+ZATCKPV
         q+pwkHJGnetzvzxF1c1pWJerT1eszF+3HuDOEMKq6zsJZAjpoYw12VemW5o6nIR9MBSJ
         rQROZ+VACeKwb++xB565d5bkGc/HHQL6WoAjXP0IFWywyFxs/05cyu9PC3z4jyyvBxHJ
         2JatWtJv3w1mHVm8wT+lsqQ7jevTe5oXPnAktUlG/jiuFp8r9xlzZJ/R+nXEvjOQrun3
         fAAcwb1adsKgvPGER2RW6Wv2ObW0dELebOhQX0QFnwZn/SMFJ/cMFgjgHRdmFIyvBpWx
         vemg==
X-Forwarded-Encrypted: i=1; AL+hErHJB+lilHoBf/cK9BNYVxX4EwzZ1H7lRzo/k6fShksVN47c8oT992jgwyE4D6dHtmON7+u8dn5DCH5q//9720sFTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtmAOALzzR3lg/oYP7x1db+Y0Fuc0BTOMrYR6pKVMVlyM02wt9
	czk3uPEXJ/FsTHTnhicHBZjMhJrAY8vgHJMRj/we3e6QviuqcTfOvxtc8Ipk6XTaWV80fraBFCp
	IbJ6aF/XqjMjBHaN2JqkGnuuy8+uS2KM=
X-Gm-Gg: AZFdTZey7VEKyZjMnc99+5sTX9S76pCFdDxDa+Cyz4iwYIhh7Tvau0Aut+S5VKY4vq9
	eHauX2gGRlsK8hnG4cr0xYuwqb0dRlrOYcrGJ+I5U7WrhQXV4X1/SB6UelFxRED9CxOnzKyMQZP
	zOy1jJUGETeaFSbiwxDbU3iyQCK4I7z16CVEmRQZ8oLFJv2U8ftWRu/Ru8qKuGYuL7To3czQPWQ
	WaSc1PtmoO21Bit8ZzVnNCarlNV6+SQuUFJZWv76JoN8eDDQZZ2R3f0X3IXGcZzjJHc9jnr0m8f
	ht52PhxqrZDb1GNJ74fse6MMbh2pLGl8mtw+XGCDqr79Py7qtWFxmw3hrGmrDwqip/P3T0TUZo0
	3mrXRGpgC/XLuNydX/9WpkTHmrddd5u7+P5cjNTMQPTvl5fS5o2xeFhgj9r5RgP+AD2I+3eLV12
	W6XBUY0CAlPrBUYjoLDG8raAd04MP9VFoSB/Of
X-Received: by 2002:a05:622a:1b92:b0:560:1f8e:14f9 with SMTP id
 d75a77b69052e-5606a62aae1mr83722761cf.44.1797784807559; Sun, 20 Dec 2026
 08:40:07 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-4-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278628@kernel.org>
In-Reply-To: <sashiko-outbox-278628@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 16:39:56 +0000
X-Gm-Features: Aa3M54oCUpZOoTrsG_1u1xRQDJ7eB6twL58un_jkvrFbsR3RdY7OT-z5hjWzoWA
Message-ID: <CADT+UeBHUF0yV05B_6v3meU27vWZD0TDbFoadb06Ag61BirP8g@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] dt-bindings: clock: renesas,cpg-mssr fallback allOf drops clock
>   constraints
> - [Low] dt-bindings: clock: r9a07g076: CR52 macros omit requested
>   underscore
> --
>
> commit b09588b16065fa63aca8530a773f024d745824ea
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
>
> This commit adds the Renesas RZ/T2N (r9a07g076) CPG/MSSR binding, updates
> the clock constraints in renesas,cpg-mssr.yaml, and introduces the core
> clock ID header for r9a07g076.
>
> > diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.y=
aml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > index 655154534c0f1..7693bceadf3d0 100644
> > --- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > +++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
>
> [ ... ]
>
> > @@ -65,16 +66,18 @@ properties:
> >
> >    clocks:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >
> >    clock-names:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >      items:
> >        enum:
> >          - extal     # All
> >          - extalr    # Most R-Car Gen3 and RZ/G2
> >          - usb_extal # Most R-Car Gen2 and RZ/G1
> > +        - sciextclk # RZ/T2N
> > +        - tck       # RZ/T2N
>
> [ ... ]
>
> > @@ -119,10 +138,21 @@ allOf:
> >        properties:
> >          reg:
> >            minItems: 2
> > +        clocks:
> > +          maxItems: 1
> >          clock-names:
> >            items:
> >              - const: extal
> > -    else:
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          not:
> > +            contains:
> > +              enum:
> > +                - renesas,r9a07g076-cpg-mssr
> > +                - renesas,r9a09g077-cpg-mssr
> > +                - renesas,r9a09g087-cpg-mssr
> > +    then:
> >        properties:
> >          reg:
> >            maxItems: 1
>
> [Severity: Low]
> Should this fallback branch also re-constrain clocks and clock-names for
> the remaining SoCs?
>
> Raising the top-level maxItems to 3 and adding sciextclk and tck means
> all other compatibles now allow three clocks and RZ/T2N-only names during
> dtbs_check, contradicting the commit message.  Setting clocks and
> clock-names maxItems to 2 here and limiting clock-names to extal, extalr,
> and usb_extal would preserve their previous constraints.

OK will add constraints for non T2H clks.

+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -156,6 +156,15 @@ allOf:
       properties:
         reg:
           maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+          items:
+            enum:
+              - extal
+              - extalr
+              - usb_extal

>
> > diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/i=
nclude/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> > new file mode 100644
> > index 0000000000000..047a40641a764
> > --- /dev/null
> > +++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
>
> [ ... ]
>
> > +#define R9A07G076_CLK_CR52C0         3
> > +#define R9A07G076_CLK_CR52C1         4
>
> [Severity: Low]
> As reported by Geert Uytterhoeven on v1 [1], should these macros be named
> R9A07G076_CLK_CR52_C0 and R9A07G076_CLK_CR52_C1 with an underscore to
> match Table 7.2 of the hardware manual?  Fixing the names before merge
> avoids locking in the mismatch as part of the DT binding ABI.
>
> [1] https://lore.kernel.org/r/cc4eedaf-626d-428b-b1c2-ed0922e3488d@app.fa=
stmail.com

Actually it is Cortex-R52 CPU0 clock (CR52C0CLK) and Cortex-R52 CPU1 clock
(CR52C1CLK).

Cheers,
Biju
