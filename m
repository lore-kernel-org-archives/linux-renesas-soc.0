Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714974;
	b=IUNvNavHMlwsnqDV0dWQJosqpzzq900DCJMA+s8BNjszkCETITb9DQYh2Yiu+2Vq6bfw
	 IElh4eh5jlC9RL4opHRgm0LovkIIunOmlFf7pB6CjhOA6PCFKu45h6oIMq3cAR/EG9EsR
	 KTGapPqBFvO3uvE9ySnJVBd252iXinecFeXhbAlNGCTLTIh/PQS3wIkwPU+Ffiu1W5Ssr
	 sqaNCMX96CDIFRnV5SXdZ0Yu9ZL/S17v/I+PHBD1+ySXEsaq0FAhRgF6FU38tBW8LFAd4
	 iaiFx+4rnzcnT9EZCIBHzx4RW4jwOjiZZPi0KwhkjuBsPAU1GWuOLC8L2z8jebnrTmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
	b=nPwCaWdu2pc7j1V7E1HT9EpXcCevjg3/BSWX3PYHF9kp78tFwuNCIizWL9VjcN1sebq8
	 8q8wneoogDjU/bCkvmIJ2L7Y56CJ5J+WPrqKvMlIoHW2nCodB7bVRiI5GLb+Oq1iN6BD8
	 SHwWaTXNx+EsA2UBoSqyvz20FxQYyMbV04HoGVHvasxMn2WsxsMFcFBpnfRZrnSk8TY41
	 yWI4OoQDMkYaxdB8/lGs+rAC7+IanFqkaHCTxp1Gs3hsyXwG2Kce9btwb1aVZzNPG1SDh
	 2dSGcD5xpM5fR2sr9fP+ZJqZd02d+5SCegdUZGoaHAJOma506cVtZN1PMZqg2V+L7Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0TI16i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F5F606A32F
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 07:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F5F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0TI16i
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f2f2edb19so410484685a.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 23:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714972; cv=none;
        d=google.com; s=arc-20260327;
        b=AtkwgFYZbFIQCn4Y66JLLfd+R+HCaK8l6d2qikZohVdJvMMClL1QViZqKVXAaJWqv6
         6Y97O5klCElcACVcFfNN+mZfLxAa//AU/6HyMIvyq2i7RbZkNT6Ni67lS2z/6Kp8Jk8n
         LOW+9GozGGYoWCeoYQv2s+DJhX8IcX3IKdxVc7148s+7UD6uVciUileUr7Yb/EvLUlF+
         N6mGQLZU5GWC0ztnKldX08F8gpGl1Jk5Gin9GWLAGCybaRulDm42IqhMzGM/FG2yvmQf
         KR6fGk3wc15TvxH1R8LtR1vqEe417UWZFt6BluYDZg0MuNJMLtfGSITCxmHe3wiKZ5mQ
         dxbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        fh=Wi1BX/aB7ehXHWQC7UfxlMh62HIXTchbd10SILjefvw=;
        b=J6GC+V4aics0L9s9FKU5oRw9Un/KvFV0hbSUUNDxl8Ap1aPb5uClVOehtZKZvDOYsH
         Dg8Tf/HXBW+OaWcDXWnSe4GTqnDtmamna1KEYtQiV77c/dAOamTOBdUF+MDkUIP6UORr
         VBXZNWdbzGaYDpXcQ2eNMx3tdJcLaY6D7rnVkh2Y6J3U3sDjBpBddikg6eXSIqfHSowy
         cDps8YwqsCS5SC3xbbLKH6dYVgsK5mItUBsDigyhW7zeV5J+qe132ZCmQoLTMknLx8aN
         eLdd8ICNiSWiWV6UcuYKlNY9FEz4le7mJaKMMxn4tMHqyT21bXrDop4r2P94yxOsAaaZ
         kgBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714972; x=1797319772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=vI0TI16iHi12Dw0cW8JJEAB1HtVEqVkmEEyCLrRyu9qQHwMDBeIsVfhN+SwxWYouLg
         jRGNi/ds5mWhYG/tv6g2GJhoRYwJsvKCTocX0uUTSaOcQLg/bNUtPycfuPaLxKBuh9AB
         rmQAYJy1WMojADueR3GPXlg745ej44C7KkiOYC5Ihbd3kFg2ePbFsSZKb9LK5S4UQR6W
         HqDn0MR1ALK/f91R8sBv4uVwtCvQBOgrGQUK9fWN6DYZfAPAVkz7ns7FJmoLELX4exE1
         FS8i7/JOvW4jTQnS6zxf6/fDrCKY6rmXu+2B4cHS5ZGEtqcj0jyMrMK1ZewSYakh3Lk/
         M3fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714972; x=1797319772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=yOOvYiT3uAeqb4sGUQ7LLiGcn3ZgTaqBVXHy0Yd/UuLqzaJGsA/qnumePDTxjlPRWw
         njNiFgTBtoG/XSYSNDwcAZGiXhGfChBFsiXE426j7SgUqHsw2WfexfrAcYG4QttYCL55
         L0ziBhr99w1mOt1f4ASrcYnXdPkzNX4VOX64WAZoFfaCJgOxnOlOfeeZoU3OR/cWW2Y/
         2wTFYnpEiTvB80ffl0eOfmHMdis7ky+utMhiYB60MX3EIIhRKO2+cmDlYfjHYyEcYwk0
         U+ivwAX5UIDvo9qK0tAX98h02Qk6c0dBshFf+01rLa6rJj10WjRt9Lp2bPsuq0x6TJOc
         GW6g==
X-Forwarded-Encrypted: i=1; AL+hErFmBku8ZmgywkilBPBc0SleuT7s7KJ4qPk+CodPliK9O5FyhG8gL26hNFhForRjXcJmxghKteO5YxKyo6FmPstRFw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Cv/y73eIQRE1v/fvWeK1N5RdV/8fFSQh9aK6TvNVGfNgSEs8a
	xP85gkp9BrfFIYPujjbSbZbT83ZaJWZ558g24HL+m8P3iunOq9ZPq5ztqXBGe24CvykEIWd2JKq
	uYil2ELbMn+xf4HtPglw6k07JqnUAXps=
X-Gm-Gg: AZFdTZdsH2crq8y8VeWtmc5+lI7VgsADARZCHcFTNPl1mPAUYUYoy/z0A8K8BckOW6V
	O7Dhtsgv13jtZ5i51KchuWyVWt288USlvlQJO2l6yLZVHpcakPXwxw4rcQc12tgSfF89gkwqw/Y
	QXNmfCd++W9BjDzpSfZFXNEYF95PCJB+W3a20vxSTnXM2Hc8EnQdmZFtDZrM3GkRLFswX9TfomO
	DS5bxvPGEYCR/pOC0Ee0pEGkFXvphRogMgVF6fYT/LkefzpUaHXLG1/l5cjiMYbPpOIJvcdtHnc
	W5gAnS6oFYX/oplD9tMt/dRwyAEAj/zl2GOw/FVYi08U/sna5iCnD/fvgLC/9o1OdxkaELOdQqN
	3JMmi5MF4McaM06aB8ukQqPTBsC6fM2FWA4SmWzKOXUW/+k1V3B3+r5TvVDtivsV5rjkhYQc=
X-Received: by 2002:a05:622a:486:b0:55d:31e1:fe1c with SMTP id
 d75a77b69052e-55e38d7fc10mr188707531cf.63.1796714972540; Mon, 07 Dec 2026
 23:29:32 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com> <sashiko-outbox-255013@kernel.org>
In-Reply-To: <sashiko-outbox-255013@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:29:21 +0000
X-Gm-Features: Aa3M54qJCB2Rjt_g-Wl9RjmgyH-nQHvZ2UudgkRAwD4MRStlj04ovPK4wtH72mY
Message-ID: <CADT+UeDSNM4mrfS0HcxGhXHsHz9jojhy1RPVJHVb=Ssn76Z9vg@mail.gmail.com>
Subject: Re: [PATCH 8/8] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:27=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: renesas: enabled sci1 console has no binding or
>   driver match


see [1],  you already reviewed the patch.
[1] https://lore.kernel.org/all/CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=3DttLaaM=
2+gPD2d-jw@mail.gmail.com/

Cheers,
Biju
