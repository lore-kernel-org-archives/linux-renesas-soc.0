Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796996380;
	b=Kg3s9gyw40QHE1eTPqOS+90UFyP+NzZCbDPyflrIbT3dkpMwn+E40dPVrn789cIKswXa
	 RASJWrLm2qPOeSc5P8XbHcnlfWM4VYaIPFKsbgLkN1iFNSrjXuBHBTAY5oR+/JDGsKLJ5
	 2EcrHFMl7sRX3EMqZviKVeG1uBiyzs+haOBLf+ApleqMh2J/NPQRomz98YoK/HwPOVuKq
	 f2VM/FWjRjxO/HIlOxrhAPc1H1jCCjgdQbxeYv8SXqObzW0dakIyUQfulDAZDbZDGbrWJ
	 CiVcm1mRg21CrosI7PjPAqscm13pdBdRzbm08Q4BI6HQlp4clVBn2jfG9WC4ALQTbGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
	b=tzDjl0obvGnY//Pcu1xEZVlbCz35emvQqx7Fta75VHTpA9kZLFOwjBzTXkiyR9BpUvJL
	 gdvvqA19KgtOraqFVzQNG5Ijob85xcqYPqwkXai3Y68sOGZm/c0CxPNTYhdcphEWhXfvh
	 fuqwiRYudcymCngC1CtmOeYSt/ukYOoCqzwYvfycHgtm1UQJM3UI4QiV3gzXb5T3+qfyz
	 18u0xmHII6mjYn9tyQsVXynymdWzpCHFHGG8mMm2hKsehwf1t0c+NhJdm3B4flMuplL95
	 FI20IZCGGrWeZ7lki0stm4NU88hT503WUPHUe49fx0ne4KZYuiGPFJeZbZHWvgCz40Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DHX4xRA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAD6606A68B
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 13:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAD6606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DHX4xRA
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso457232f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 05:39:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796996378; cv=none;
        d=google.com; s=arc-20260327;
        b=NJgCAYzIMn2CyfHtimNBuyIgPMusMx1fWyZ2N3zjnbBGyT8CNDyQ6pZOVPY65T9Wi0
         vNRQ6ilaMsbskqqeNbEujob42vKklJ3XQTHWyNoBRfiywCiySG+z6KZgGMCA+mAnQalY
         qEHwDxZIKrnhtjzNENbE6dMwYrpGc7/IJau3a7WB7XOVjmTyxM0QdCLBIPlFucxadZAr
         uAAERFUJe3VRmVf3tNrc9VyBIlfhQfTYzUmv/xo2J9DCu705QvHk94FB0rq52AMyQRqD
         mP5Jg21Ia+spyfPzs9XIh2LypXvIM94AQu+/CYUpKRrI2jJaE58cbNYgqREFlMXgEq6w
         e4ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
        fh=feGm4ayheHXUyaRoXDqsEGWQ91tatAToP1Nvb+3fWjk=;
        b=Atnp4mH425Lx/xE4BjcRFr8VuoCaNXFMicW3NnI/HR46MQ29ZQIDoEDTsFhMoWPzur
         tNL0MNveWQP4F3h5KaetXBhosZ6MKyOFp3dpJnQE9hTAE56QttBX8CZyppHo+Z2sqLNm
         N8GgFPllrrbZLN/5UtNM8hSqvpGXtS4WV513N0EYdDZE89m+NfiefHud810VBj/9yHv4
         05tQ2W31HvC6KKHSYs5WMPZVE4e7dt14hwttFQFZ765ZfNExYt8TleBMVW7ULctU7/6T
         hIHQQdciCOgWUL90e+J0asaezpQgQk3q9vxa64eGEdJvwrxh6sET8kHETmBNhMoX66o5
         e+zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996378; x=1797601178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
        b=0DHX4xRAh+4ZUgy7BnTSIltz5QdADSyqxm6+6NzqBzjYPYONo2hv4AdkWhilI7D4Ji
         pc9qKc/2/Jf7lZ/lJP3KIXD2xbaIh3PvIWBnQa/L7+bSQO89o3Wpa0kiy8f/tm8JoXJD
         ZnpDVSTFuR9ASDqQ7hgZ8z15PhPPjFGDPN9n0UpPF3dxNE+bz1+CM2UEeK6Bor32wbKf
         HlRy9mlwCJGq+Xv4sjdAlePGj/0vC7a6dqlQH9fzqC1nglT3q2H5WeFoGB2PavlTayhW
         OydDiivFqAtMzNZcPsnlxPqf7/87/qQpCrtSDSer9IxSePOTj/v6DvR1n7yUV4sCu7xG
         xg4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996378; x=1797601178;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
        b=Jix6LS/vzkmBKJSKF7w30F6uTYQRhthsRbcNbs7j1wAOcL/JsKtIFgFm0/SXHQq9Kh
         NAkTzVfCrjBPm5BQe4Vt+CVmv45MuxK5VXpAj2YjferZwkXKlW8IHpAFK5sJeuaWkZyF
         LiXEhyREV1u8wXyPNEfxLpzv/iUl+FAsdS67NqgMPOYLevjZ4uj6UvBvB+8Zz36LBMyf
         RbMCwLH8QemevcK90ENHydXJ3Ri6xh9Tn4ohhgfqEIPjntkvk5fHn0KsP/Ceh0KovNvP
         RDH/jtbvu7HZ//Hy/tqie4CR42/0+y12L+GWObjpbsIuipoxZZ9Lwciu8j7Houwjowjl
         duVw==
X-Gm-Message-State: AB4q+uGSL9w9oeK1JyuRULigi09APC9/Iphoqyf3y86MdZ1DZByZrcz0
	9oiEQl4hREIz6rYh5fZcyWQtLWcanmr/27HOQUVGUq076Vrb/eyoFQM/C05WXFN1jUEdWe7DFPy
	airtEG/Rf77sVShSZ58JTwkZe2ISqB0s=
X-Gm-Gg: AZFdTZdHLfruNUubQQvkAQ2KOH6LCYYhPrfCk5hUvjNRETXX2bq5psX5GgFuk61hKXm
	gv2cae0gyJgd2P5o650+QvgxYszxUkSdVDnyKYD+lOBayLVbSdbvnIfUbmNXvogldL3rMOTqE57
	ShsHgWwByOhhJUCzpCUAJ/7DE1YCoAHBBJNVyGFk+W7KP1HebELfDarjaYwP42KNH4f6kpurJLj
	ZTIFP3heDAFlZpHB7Gh/0GK4JZLm1zbLNlesSfxGuDu9U5goGjFKMtaGz8pK2hdg8JHVfjMLFrd
	YtLXKiX1vuv/vcb9WAnjZDMRzqpM1lGhVYky8HofMiSs7gshWf01nw6yG8PZtFLGYksk/TTodMk
	dCJVMikw6GqTw1SbDGzFf+V+1Wg3tdFz6KnBSYKuRqb/3USnfXSlyt0FVBii2ldIICnB0Dk4qbe
	ZxTTOzEOyKR+IDcC0TviwaDei9oZ0YQ3IOn8FKo73yhInEBIdhV7QHv6BLGMMvk11BSNbSphSiX
	NCOdrdtlA==
X-Received: by 2002:a05:6000:2004:b0:4e2:b53c:87b9 with SMTP id
 ffacd0b85a97d-4e393813044mr3569928f8f.25.1796996378025; Fri, 11 Dec 2026
 05:39:38 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
 <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com> <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
In-Reply-To: <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Fri, 11 Dec 2026 13:39:11 +0000
X-Gm-Features: Aa3M54oVaTdmHd5RLq7NiEaLRO-mqPvDZ3QrDLQOc824xm4GYeirIcKixXlvHlY
Message-ID: <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 1:21=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
> <prabhakar.csengg@gmail.com> wrote:
> > On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.or=
g> wrote:
> > >
> > > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > > interface. Describe it with a SoC-specific compatible followed by the
> > > RZ/G3E fallback.
> > >
> > On the V2H(P) SoC the CRU IP is not identical to the IP found on
> > RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be an
> > input to CRU1 (and CRU2 can be an input to CRU3); this configuration
> > is not possible on the RZ/G3E SoC. The driver for this needs to be
> > redesigned. This work is in the queue and should be posted soon. If
> > you have bandwidth for this work please let me know.
>
> This sounds like I should rewrite the patch such that RZ/G3E
> is not a fallback, simply?
>
The media pipeline for V2H(P) will also change. Since CRUx can be an
input to another CRUy all the CRUs need to be in a single media
pipeline. So this would mean we also need to update the driver.

Cheers,
Prabhakar
