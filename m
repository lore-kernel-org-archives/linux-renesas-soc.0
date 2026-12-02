Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227400;
	b=K5xVxxxF10Azjsj+/vrZ0MflcB8Z5tsrqYlB63nLw+1b6L19lcgy+Fikv3bIrRGA0O5S
	 IcIqGvtlEOJSZmCwkotXZnC4C07EbS0kGOVCR36m6TW0LxZ+rGQDO237+Jbu4wgWMW+wO
	 WbXMiSM2yNmlKzWOMJ6y/zaTp08bCeTFWNq6PAVKjmzbFhHhHw/8gz02SMHt9zI2EOtL3
	 FkO0M7c5I5vHxS/hh25zbn+4zoIlLYRUjdet2n6AJO/Ii5+ybmx/bkPEJ9V2SNm4yB9Gw
	 j8KjBJbkdViMQ7wW7S/KugdK7qzNytVJ+07bJLM3ll3EJix0kYmNCvWumS+uIY1SQxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227400;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=8ywXiVf9YH0cXJfEYoPqTA5+Fn8xzW+St2luxxsYbxY=;
	b=n7UJdbY5g+wMFdcLtxweWn5wmbYUcFJy5eJPgAH50qjwI0uEbX0n316YQGqK3MFmv6fe
	 DBBIB700mlqXTR/4jXjCx0jSc8LiyJ1092v1woWYSrDqHtns7ARuxYadO1UnBB6yi1xp0
	 lH5Hwu8ZKxYbOcbVUqVmSowKjViVtwsNO8787FbPQC0J8qrGz8IMta+LlwIQMC8mZeoTY
	 O/5eTWNWZ/2kBj4A+7vwW7rWjaFKf/MiWQQTjQYb0UeF+qICAhrzbnJlT1Q39ULEkyGUq
	 0ZlddhVk/P1JmU3LR979s51DHJCpJn3Duatje87c/5aVH5rUb+L2eQdGn3Ym+HZ6bSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8926B606A31A
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8926B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9908c849564so3853616241.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:03:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227399; x=1796832199;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8ywXiVf9YH0cXJfEYoPqTA5+Fn8xzW+St2luxxsYbxY=;
        b=ClH3orIGwXknQt82pS6WQGbBzo8vmSoRB3lvMLk8GkDhULCSn8mwSmVQBHSMnWts0Y
         Uce5Im3//qF85F/HVaebQOMaAK4oRK1LSm1hqH8bYa0A8pXbY3vSfzOiIAkbXbSIbaOo
         c3DR/Oa3O+xF5zCBZ4xgIjrjwqamgVcYAEshii7t5FBnsatZ7hOWKYdQiFZhKHuRhFTR
         WPkVw4nDIvl+XYAA32i70qYLm7M8pS9VjpJV902Z3onO6brNGeyE7U6+Ffq8Bxypc16P
         X+fTL+mhtaLRECTljy/G+7z+e6bf9Q7zch/UnlKusO8O+YYBJwTQrYm55xKZQh9suyEZ
         Z2xw==
X-Forwarded-Encrypted: i=1; AL+hErGb0Bf4Ulq1q03wpc6eblMDY1zuA6o49zpu1g8na7NnGmYyolC53EWG3ybdwYyq7hxT6fulYY7oZunV6R63EjxOoQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z99vgikuP/DqNlep+ebaGDw/D3iI8vmXQDZswSs7NXyW3Bu7RTj
	RzdcOkjpbr1L3QvSuY5TY8hjAWspUdVC7HPqpY5QIq69rHys4XKcfSwQMbGJjl1A
X-Gm-Gg: AZFdTZeLZEQWlOCiDWSO/08gSLEMP8yoOTWyNfZ62mSXIDOjVJj4fvEKdMrVB9vn/f1
	Tg3Vq+f3L5dvepu4X3E6rClXE0x3XlmskHPgZvhpi8XJgNVkc6TOXjOkK/palloGkEVyUU+89eC
	YtVthPvbcTCSRH7p6cASBCsPC4u7ZikJKVN0J1JB/l6e5IoP8b8bNGFZgnXVDZcOkh+6K9pCnFy
	uDol0VjhHMW6n1BMXTkG59xJS7ox+lY37S4JXEYTk2FxfgB0H0IUhu+jWA18eyQJenZn4D8OskK
	2K7PDD9ee0M3lqOVe7uKzI3uOoo33zEwd314zkERC6NVnAquHKn1HGhoVj18mak/FjMr+N2y5Yh
	G5EhMVdW5bHTiBptWqhhndiHwLWO912ux/d75WR8Kp1+OHvYrE0DT8uESs48u5VKc/GwYuro57f
	LJBhlZedJjayF4fh5o+zrGAI/WxUxJZNmB14msqAUyFYHd1+Sok5rseaiPrPA8b4bCG/BCE3RJw
	CcNDqp4duZW1+HJkWLCU8NtuaNFnlIifanAQgtcfAJf3JZWXB8PY0QrtgrGzmCuA6W4fkYT/OK7
	j6Wq1q6P4gdnUGgRoTvGPS69cQEvq3W4MYHHEv7F5sqNX/WmPQFwPP5tczym1qOBYg==
X-Received: by 2002:a05:6122:c1c8:b0:5ef:cbcb:3e68 with SMTP id 71dfb90a1353d-5efcbcb4582mr15291999e0c.23.1796227399411;
        Wed, 02 Dec 2026 08:03:19 -0800 (PST)
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com. [209.85.217.41])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99ef5ab0a98sm7067199241.0.2026.12.02.08.03.19
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:03:19 -0800 (PST)
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7cc603a168fso5068865137.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:03:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGw0hwaE4vVkPTNr/UB1ok7u0jfw+z2Ms6cQLTjPyhAo51lNoTm+7sqtFR9BH8qPqcvjT62lVWTUjCrXpI0tVshzw==@vger.kernel.org
X-Received: by 2002:a05:6102:3713:b0:7ce:645a:13a4 with SMTP id
 ada2fe7eead31-7d7395a933amr26127183137.20.1796227398857; Wed, 02 Dec 2026
 08:03:18 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20261009165710.1320233-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261009165710.1320233-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:03:07 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWNF6HiMUtx-=Wzv516_5MDmyq8qqd+NGyFzHZ1nf1YqA@mail.gmail.com>
X-Gm-Features: Aa3M54pkzx7AZ2DJ5x1fNZT1ScuFfjdMkX9B6vLUyuS46iXyvws2s1uYQfo0BO4
Message-ID: <CAMuHMdWNF6HiMUtx-=Wzv516_5MDmyq8qqd+NGyFzHZ1nf1YqA@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY
 for RZ/V2H and RZ/V2N
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 9 Oct 2026 at 18:57, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> The RZ/V2H and RZ/V2N SYSC drivers register auxiliary devices for
> power sequencing, which require the pwrseq-renesas-pwrrdy driver to bind
> to them.
>
> Select POWER_SEQUENCING and POWER_SEQUENCING_RENESAS_PWRRDY from the
> RZ/V2H and RZ/V2N SYSC configurations so the power sequencer driver is
> built whenever SYSC support for these SoCs is enabled.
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
