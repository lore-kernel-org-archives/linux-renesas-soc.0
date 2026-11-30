Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052664;
	b=Wf8TBwBnJCCKFKGBkLW/qQI5zRNZto+LNBLJwJuTcnHCAA6NfbWQ3TYq1dE4LkyC9R1t
	 UVSx5WRA8WGqtXJvjnDrZZQ9mbCuzKFcavyt8Yo3GZ2sO2t36/Ss/6JxT0gfTcKTd8KGW
	 CFe+sXRq4ul5f56S8ZRj0o3r+he1Gs6F1DdYlxFz0lj5skNHz4PzaZLIUZpPJvE2vuwc3
	 z/hAI+HK9+yS2FM11Uxd+2/0YxFBHIFma1GJED6ViLsamGo7sQ3gDwuGJklh3kuct3zxv
	 g8KoGV885edULVtEg6m4+zCmtE49wABlhyrBp+oSTMPx5lMz4VkPJglVjaVfUpFZ7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052664;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=h/I50GLeoUI/wY2smP09sErVXGzXYQjMOAD6ZV1d8SA=;
	b=c/JwPVtsu9/CIKEwZtxzvA1YQaRbmIi4Icv8FnzSduQE5ymD13RJ8k+/HP5JIou6cqHW
	 n0uiUQfcQNNNY6cAlnQHtg/usGT38egPdGc8IXmcc30eIKTTZTQo9USjm8kcyXw0pz//w
	 N7d/ZTGzAb+KCI/Y35JiO7iJjZuaB22CqVeC3YRlvV7FWC1cN3/pdwMNOuRzB4caLN3KR
	 C07qHeBv2EzNDuDdQBgkgTxFYEUbVYZqwWJzW2YHXTwp1Bkmv6Esy0HuUQpYnfTuko8q1
	 T/8+owTenmF7piCtTOYgQ5Mg95c4kYXUPma2NZzQClqEI6RqiFC6ddo/W0wTM0DJ1hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C2F606A31C
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 15:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C2F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9212a5a66f8so86739256d6.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 07:31:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052663; x=1796657463;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h/I50GLeoUI/wY2smP09sErVXGzXYQjMOAD6ZV1d8SA=;
        b=XhaeX0xth7n6T/spiRO9HzMiBQUmVWAcg9a+ldqWxG7HSnDNsReOb3eHt6CNLwi+ut
         yftFBKiSIWVUU43EYgHYhYOBvkqm2pMc8n90vPYdPSN94KdFR79kGnt5y/m+gE+D2DXC
         LWwOVtLk7802dznApKDmEu3IF3rVGA4sehFIF2RMIusmj0WV6GELr/IZVr0BgkyZTIeD
         SpdjpQpTx71Ux1yIGc3bqaihh+H2CbbPrklPAVGH3kkuGr2ZpIN4ZtEp+sWvf6MCoo89
         Vbi6GIemZuWp/fFgF481xKTK7gdW7ExwQkvYiyuEXjfAvUDRAQSjnPAyoOmDqpSMOuQw
         85Lw==
X-Forwarded-Encrypted: i=1; AL+hErEAvt15z7pqXd1jw9HiLRiw6cixyM9ENSP3OL53jKuySLCgPU29nMYj1s54IXBt4BqNLYaHNwUQWL/oBVOc9bAEyA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9sDJVtDvHOKhpW6GMmCcASCeAXLPJk4zWMQ+F5BeZPnYda6/tp
	eXie/5r9bbmkBwk99HCGkK2S1tJMmOuqFhxR89xrVdi7cBTtNxDbswsjRsTVwB/e
X-Gm-Gg: AZFdTZcKiiW/smynpz0HnURNBucegIMlGizK/l60UmumK8wtSPRZ6xOlDKf7rWXshZL
	jT5XPKPCKgZ8pj09bFzuOcwpx1TGemxjbRVElFxLicngFhAuieCJmpx+g2PLN7fTVeu3gRRmY1e
	YQJE3cRt2/hGP1EFWAZ3+CVfnP8ol++TMdtVGy+wvLS0tnM0TI/ZzKKas8H7glU78Dr7NSbf9AB
	QkfOdQ/lPqdHPI1qNybgLHxjque/gLQusYWqvAzA9ed16kuVWj7K5RJlGbg6ZK1ngVRJ+KC29Io
	u/LduZoBf/m3FB93xCCclfHIhhmkcXHBMtUqR9NPLBH6VMYBUmyE7QkSXi34zOn1uMyzybkdYa7
	A9mY1yRFqqS9lOUk/Cl0JnzSMFyyHkw8MBF1qXXytWSaR5CS9EYSAFerSnqOITbX2t2+0EbyAii
	UgagJCwENHniNXL8XKwHHr8IMvW2viEX/XtAmkuHERPcDzX+le6Pg++bA2n77a0ie/gQlGOHQ9D
	Ub3DBcW37H609mEY1tD6yOPE0TtAlF3EOqDIhheZNkp15kljuPj//elb1Epk8wldMS5wLmeE1go
	rJzXqGp1Lgfi7QdkJ08VFQcoUuPdVoli/aejiuCA4KPt8g26UD2tNkw/CgxgQtDjs78=
X-Received: by 2002:a05:620a:29ce:b0:949:8901:dcab with SMTP id af79cd13be357-949ba9b3de8mr6313840285a.23.1796052663184;
        Mon, 30 Nov 2026 07:31:03 -0800 (PST)
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com. [209.85.222.43])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb427388sm2558634385a.42.2026.11.30.07.31.02
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:31:02 -0800 (PST)
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so6328970241.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 07:31:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZ2bNdFle5+Y5FPJMbEblyEZg7l1HNckRAsTfgMTuhP+pdjRDnL5SgZgkD8AzxcEJ0LTrNVbg8lkUs90p/x/fcvw==@vger.kernel.org
X-Received: by 2002:a05:6122:c88:b0:5ca:f811:25ac with SMTP id
 71dfb90a1353d-5ee8aefbb61mr21231909e0c.14.1796052662539; Mon, 30 Nov 2026
 07:31:02 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20251010-kakip_dts-v1-0-64f798ad43c9@ideasonboard.com>
 <20251010-kakip_dts-v1-2-64f798ad43c9@ideasonboard.com> <CAMuHMdWrMGGHt3g_eF7q+7WCuDg4DK7nLObszKADD2bxmMJhMw@mail.gmail.com>
In-Reply-To: <CAMuHMdWrMGGHt3g_eF7q+7WCuDg4DK7nLObszKADD2bxmMJhMw@mail.gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 16:30:51 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXhUASbRBsmDzO++9n20Y9worHjWcExyQ+MzodCj4jE_g@mail.gmail.com>
X-Gm-Features: Aa3M54rB4lEskLlyodBbjx1Pw8OS2grDUY0TdNxgZx1GkdQFPt_-L-YAc-izuBQ
Message-ID: <CAMuHMdXhUASbRBsmDzO++9n20Y9worHjWcExyQ+MzodCj4jE_g@mail.gmail.com>
Subject: Re: [PATCH 2/3] arm64: dts: renesas: r9a09g057h48-kakip: Add ISP and
 IVC nodes
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 21 Nov 2025 at 12:10, Geert Uytterhoeven <geert@linux-m68k.org> wrote:
> On Fri, 10 Oct 2025 at 12:51, Daniel Scally <dan.scally@ideasonboard.com> wrote:
> > Add nodes to devicetree enabling the ISP and IVC that are found on
>
> You are not really adding nodes.
>
>     "Enable the device nodes for the ISP and IVC..."?
>
> > the RZ/V2H(P) SoC.
> >
> > Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> > --- a/arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dts
> > +++ b/arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dts
> > @@ -50,6 +50,14 @@ vqmmc_sdhi0: regulator-vccq-sdhi0 {
> >         };
> >  };
> >
> > +&ivc {
> > +       status = "okay";
> > +};
> > +
> > +&isp {
>
> Please preserve sort order (alphabetical).

I'll fix that up while applying...
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
