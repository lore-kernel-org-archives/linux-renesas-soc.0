Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286911;
	b=c8KPmtlObutmuzpckbysG0iqUkXuYTcxfoUliEd8pcdRBZUDF9RC4IdhTX3Qu5L5uqnZ
	 QxgjjmtzMggUPkL+q2EMGFBz+ottyE2a0BDEKT80GBP8xPzGGr5OEexbh7YPuBoFmFsv3
	 c8dVmlpWQpl+/UWBBcD48I3SXdg2iGyKuYVJID/N7Lw3G8qVOyJ2GCeYv4FqrHcg48vFH
	 j/jwOH9lh6s0zRPB9pwwnR4Xpbu6cE1Fi/CJ624+YJ1tEkDwvAjZtH2ionceN9BMJKZQR
	 vbbptrTxR28vZpRJC63ieXRcfepchRrHiFs9hpIlep2+VYxqllyIWn32W+VLaoz/RiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286911;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=l5N8bttShKrR4F6yFW/KO9nK0Dn2wLDbtmHN9iy6d+c=;
	b=4Tepxn8YqS5mcIWaNx9O7+w7+VlINwVBb/acxOw0WSA2Xq7NAJNC8mym1hLueEjLZHo/
	 q0D+QLMvwcV/xe5dHbyap8EkMaTV1m/92rvOqt0/Rx5+tH28k4/lNasTpQqrHGCEdItEK
	 10zqQ6W1hshVoOXWyHjWPdTUW+Kz78S/4qxdSN4d/3tUL+GQRn7q5mObhMSg3gGxtVfO4
	 IHWt/2+pv2E/94pYoyYB7H1yMwgAJbelHVr39To0FuwdgHfZ5FKHqnnKkzFJcH2urTAoF
	 Zi1X1dthwqXBa9HazKPkuIxZscaR5xkJl7Axu4WOtRbkVpjdXn/b9ioCgqDXSjmIIZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FAC606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 08:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03FAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so4035414241.1
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 00:35:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286910; x=1796891710;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l5N8bttShKrR4F6yFW/KO9nK0Dn2wLDbtmHN9iy6d+c=;
        b=a1rWYft6PxujF5dHGwIfgQHiQPrGodObbpllqHZGb0gQDrWgFDMrwUQ+lGy0+8EAZ5
         FQg3eR4CQbOkBOfOQEo7jCqNzKmiCnYHkgn2zN8MDC9UmVGA+1gWVnCHyRrH44xPOCR3
         P+jErAYtnu1oCtCfQeEwDUDw+NmTbsoQ/TTGYluuCfA5OF/A1aczTDCVHLmj2cQ8y0Cx
         cf4XOnTy9TrKn8hzcIBOZJxcnH2ZM6U/rc2tZ4iD2oM+BKppRigeWQhEhRuklWPCZGaI
         gQptEPwjq2PJJrPiriV+Ipf5an8VSzU2+uohfRjQJJUqgOagxhVRjwuh99mcIftLVwk6
         uAbQ==
X-Forwarded-Encrypted: i=1; AL+hErE1KbQy+xuUPgOcAozZtMlWTeRIT/Qnm4miYYdHt5noxalh1pzXibpMe/Mi82+CBGClanQJMahC30TLforFheDmOg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/0popIq6IUqW5FLmvivMSrsCR9BlczvmlZbxPlOAzHe8L++4jD
	vEAbEYraTp9lr9iRTLXSXwhFUc+aH5t6ez9mU1h2WLxQggkckD3X8dxdkrNyDoNR
X-Gm-Gg: AZFdTZd8cGwR7e6D4qN0KHF+LGsxhWlwMzAhV0Vd/on4mdE//YJnTz0Nof1Gr1e6Bmk
	rh14ROdA5udRqBUMYfMaF9Jf8Fr6E9dWuVLR6/YhWepKEZYYkKbUIel1iVRHmEP0c5OoGoha3NI
	cNewmLUyr84F4gCIG8uIfThwxt5D0B/T4HJ4Q0E7aA4luirB8uPGpMfMNt3tsiGILJEhx7MoCA7
	yS32H/rPRva44ne3tJxwAdjbF/J/uXyLlTTl4UpVTMzf2VQTs9MGvS/1TUDL/KFVAMG0K0MZYHd
	rFkUeDfGxjvIkZXPaIEx+4MhE1RewNsOcNn3PeJPvQfDEFl2y9wKXnV6JNvKXNIk7aRNvtCapnS
	KSiVTbTtGth+PuDICrIHWyFXbSm7MGK1QQ7rEVExJB6uM7GFyMiwo16Z2NbOqfWKvCjt1SOfil8
	A8vQTsZBGCn2LIfdDx6hctZiTQaZ4WPfZ/dRGAbEnTrQ9eP2HSd4QCDTNqOFQvjyW/GKWXEMj/g
	wwajEl2HIRXbsbbBZyxrUBbZUmaZaGo2PRgfpu52bSnlWQbuzK6zflD1vS3PyQF9uzjDGTHW/fX
	qjTmYIZVSA4jwKfkMd7NqgmsTsl50RhZCUPWtHzRJb49PyzV8nB8kuTZkA3ebwxssRqs48FFrq/
	TpWQv92fofUcP
X-Received: by 2002:a05:6102:6044:b0:7d2:7266:2c7e with SMTP id ada2fe7eead31-7d7393c48f0mr25413385137.6.1796286909876;
        Thu, 03 Dec 2026 00:35:09 -0800 (PST)
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com. [209.85.217.49])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm42552121241.11.2026.12.03.00.35.09
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:35:09 -0800 (PST)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so5297902137.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 00:35:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHzcs0ydnR52Fktd3u/dlfUhmXzA14ouQ2NP5SZIvwXReY/fswLKwgwj30MUusLOriVnyZZfbaUxMRGdkM+8RqtKQ==@vger.kernel.org
X-Received: by 2002:a05:6102:580b:b0:7b2:7490:fd75 with SMTP id
 ada2fe7eead31-7d7393c670emr29218067137.7.1796286909487; Thu, 03 Dec 2026
 00:35:09 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 09:34:58 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXphoc2Yv=6QwWO9KL2dF9t_9SoAuJawPfVhZf9=0St8A@mail.gmail.com>
X-Gm-Features: Aa3M54pFsBFIy9uW9H7AvuQVWQac31oE_5LEnQD0xp9mkknr3_LNPy9a4G1BIGU
Message-ID: <CAMuHMdXphoc2Yv=6QwWO9KL2dF9t_9SoAuJawPfVhZf9=0St8A@mail.gmail.com>
Subject: Re: [PATCH 4/4] arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Enable ADC
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Enable the ADCs on the RZ/V2N EVK.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
