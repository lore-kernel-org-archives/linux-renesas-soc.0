Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052474;
	b=T4o4HHDCwUyd4d6dZLcIKLv41NbWNLUsfZR3FhccsTgZy4Svt62UNt/kRIy9PMubPt7B
	 LY8SLL0N7eST6qyj/mbGchT1cKxnckNPiwHybB1tZViVvIifMppaajnUgmGI9g2pm/iPd
	 3NZk8VD80AUgsRAqZVN6mpm0V1/3uPqUazuBvxkYowTtWtQwqEuq5jMY2TyHCmxLd3lYT
	 DiB1MREVwbc/hs7nceLCR1HpkRLo50rXCOwmmIU03+AHlFnRV42T6xTV6dG135NNqOVsW
	 YcxKWbXqpJDgKCZU12UW2VE7VWP9stkkgwSfgm5J0X+bPFgp1PBYyBVqFOKgJ9NfbjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052474;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SYyml4n1OGHQbpwy24yskuOpyM+DuwC3PqCu5AtPanM=;
	b=sLcqYVdVgsTIxn22/Ha7Z2B2IhHAEEZSRNlaxlndvBCr5yBAFPrOxnx3cTK0cOgyhYzX
	 vRMbb4rjzqAB3pP+F1iFqChJHTrKYxTUs3pZuhAci0k2QtLshJRIorSa7B35s0aWXXCZx
	 /tnzAu7BDie3V1S0pIzv5oasiDcyJbkTF3fY+4XSC6YCbu14eJcfQAw3VM2fAZ6SvVfY6
	 ho09IwMYNOFR1EhIn7sGA68D9dYNvPKm77iiTYLXsg8jViyhHt1qT9pMV4x51hnIlZj+l
	 zzDagz8zkKYV3JJWfilfb9JIHoG7W3BMo9pTEkO8fXBN1RIDuNUKr/FC0wtesSrlDaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E521606A329
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 15:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E521606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso90767557b3.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 07:27:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052473; x=1796657273;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SYyml4n1OGHQbpwy24yskuOpyM+DuwC3PqCu5AtPanM=;
        b=nVDjc6fXYr+RXKcLo5L8/0kFMdbeyuo/99NOFDaPsJRI3bKYs+oLvRgJX1+/M8bsCE
         aRaGNyyG5HQb8HZf2JXxJy+kflu6+Jo5n7ct81RUbWZ5J6J7KswkVjOFPDqmAyixfBca
         BaXO9wCZCFXNTaKJOH1AL1ckGjVQRDfoXzlY8w2MsWV34LUEz6donloz+5pd8/s/rC1W
         Dz93RWGLwpFTGp2w1CccBA5q5aZtASOV4ZHTIxx0cSGZKNIhensOLia+u35PsDHMfX9r
         BTnNbx5Ea/iRDWIczZP7KqZ5R18xazVHu7wx/jaJidAz/fjS1UbTwJ+FXmBAicgsQO9a
         vzGA==
X-Forwarded-Encrypted: i=1; AL+hErGybwU2f+eNLgn3fA6kywrerRK396B4OminUaaBArosUwWip+kKJDr2ySnVRa1u0SAS5h5iF0STETSyNS+mgj+74g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+jeU4aC8d5ALdfCpJzBigDSv7vQpW+d7uD0+aCHI1E0RDyev/W
	BFMzGepGYeg4CwlSqCB7anWB2NXzFaUabXNq9dQU0rmwz+H75+x2g0jnbuRWGei7
X-Gm-Gg: AZFdTZdgyUfMZsN2ac2/gN2a2E9t/25Y3HE6D4T3rQlu+vsMwETwAjGVHCFaAK0WT4a
	rZ6OzbZQqNjcdexFwQBqns6/o9T9Axeiq8WQyLev5rdnxpfXOkxfyh2MXsdB8sz2qJOexdST8np
	TRL5citdv1Xv7hv/qAnvk4Fz5Po1q4pnDq/QeAXbkVlhPkcg1/hDEQ7minCRi6U8qTQr8usJVyc
	q5vW47HQtHw1M+DaKy7lrr8QdmmUKnBMUJNKdNZJAmAPsXNYNqCh9+cfdqDQBrmvM57GpvEDp+T
	um3lRvByIQGnyMjuI7sHth7KlAKCsM9ZkJldxQTjEMUgufGls7YyUAAJiBP7VPf22OW8mF1WFMs
	TsBTS7ZOdplZDJ90NLoYNimgpA9uH0Y3FmhPX2IWOv5VcrgnJTDBJYZgXPjOVNBxlMWJnWgpBu7
	bSz7VSchZDA1Yo4uY2l05dCngx6OlzVKZp4Nk75IDGU0WXZdYQ6IHVKMcClfIZd3uJhIKvC5uO2
	9wcAz0JYn+OZjIm3+GL7TlQ5A7VP7BKoJQnJ2A7TkEC+E03wl/3AV7wXCp3jh4L0SLA2OhYV1FM
	OhkFpWQXLK7mn5uLY9416qrxLD/LlAs3j7ojwngt8DJN1o5N0yBFHBJ9lrja5sSEHM0=
X-Received: by 2002:a05:690c:f0a:b0:8b0:a8c1:b203 with SMTP id 00721157ae682-8b5204a4d62mr132348277b3.29.1796052473066;
        Mon, 30 Nov 2026 07:27:53 -0800 (PST)
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com. [209.85.222.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a09477acfsm1341858685a.32.2026.11.30.07.27.52
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:27:52 -0800 (PST)
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99ac154431bso1800380241.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 07:27:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFT9EzzHQbxSP3c2BiZqB1L2c5qaZ7fk/CDr/atfYIY1/wE0YeYQF7z2yYyRR1b4xEhaM5E1jiZN4v6glViHUfFgw==@vger.kernel.org
X-Received: by 2002:a05:6122:62b1:b0:5e9:6d96:a910 with SMTP id
 71dfb90a1353d-5ee8adf0e32mr19622836e0c.3.1796052471638; Mon, 30 Nov 2026
 07:27:51 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-mali-c55-renesas-dts-v6-0-7dff41bf7107@kernel.org> <20261105-mali-c55-renesas-dts-v6-4-7dff41bf7107@kernel.org>
In-Reply-To: <20261105-mali-c55-renesas-dts-v6-4-7dff41bf7107@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 16:27:40 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXFbAtSz3us4_J+U-HfhgyE43=D+BHSQU6R5fv6V6H3CQ@mail.gmail.com>
X-Gm-Features: Aa3M54pFmStyTkbkpJzhChAyGNqZwampkN3ZbnHm_9IZEIExwmKZLPIfMaf2TTw
Message-ID: <CAMuHMdXFbAtSz3us4_J+U-HfhgyE43=D+BHSQU6R5fv6V6H3CQ@mail.gmail.com>
Subject: Re: [PATCH v6 4/6] arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
To: Linus Walleij <linusw@kernel.org>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 5 Nov 2026 at 13:53, Linus Walleij <linusw@kernel.org> wrote:
> From: Daniel Scally <dan.scally@ideasonboard.com>
>
> Add the Input Video Control Block and Arm Mali-C55 ISP to the device
> tree file for the RZ/V2H(P) SoC.
>
> [Rebase onto v7.4-rc1, place the nodes in address order, add the missing
>  interrupts in binding order and name them. - Linus Walleij]
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
