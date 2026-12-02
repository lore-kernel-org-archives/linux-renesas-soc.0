Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227368;
	b=XRG9VyWrAIZ3TnFO/0VVGGcYh9oYvKWCW4K8eY3tHWMxWWd4dIMVabMWIy8tKKSkYunM
	 1CSDmhzWzEsZTxLO5/1GhA4s6H2Tqrulyhlol3YdW0s2vHw9C9UB3Tv9TKvMzCuYpHljl
	 ly/z9Cm73vtol9ihjuy71hiXs+uLZkDPAZ+LJTmPZozQuzaLQDTNgDdngtqWcfHvXmDsP
	 VXLeTAF0xwwYY24ucxm5G5tP2gwaW6mG7ef0ewTFyo6goK4qZq/oQ9WLUJ0tEgxdQ8mXX
	 38pqPaoA/0CjCn4rT2Er2HcN7qYGsRMcKRh2R2z9ZtZ0f42ddvRwdOcQmKS+yBhzvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227368;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=U905Buq3jNvM1+vdznA4mZQW9AM/blTNvhYp5HQBFs8=;
	b=Ymhw0EneVws+JdFwEomEL067Nv4CZ8QiqACgWL4ZR6WCshlGkAboR2Vx7SNucGUZx3ZZ
	 n42IyTEoopflJac6oqEjrmMjNWPG/j80JjwcRmfyb/sm/TPWDsis2h4o8rSa5XSXWdXV7
	 2re+2NLf9xylEUlMeD92YXSzirv2lnymtQ3qlEh+BY3YKhBuX0Jcq0A7Rcu/0+z72MN7w
	 A9myvDIuFGBrwnvNcVDKK8Cp83rG3Tc45dWL93YF9p1uf3xpuABNPZVIeAT39bENlyYLf
	 DrRElz4fk6LBJ3yFcS3vNnZ4/cftgQg3QOOAh4zoaPwbiBnpUf4UvBm9kDoaLFFFIfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EC4606A332
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EC4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ee1e4e3abcso4752414e0c.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:02:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227367; x=1796832167;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U905Buq3jNvM1+vdznA4mZQW9AM/blTNvhYp5HQBFs8=;
        b=sxuvArC1Ws8KEJ+8F0sSyFPtSaZNn0cl+9ae7fjjd4gMg80mejOeCDzf+y16okhxnA
         P2UcMWa4+GNYQwwQ7supRh5/xTw0XODEY0PjI6QBlP4qRbLU6np8WRqP/pC2UwElNuV6
         GL1cSLGeKfJP1g70cZZ5KA1WsoDI7f9U2nqOJSmFvsZ62QjbGmdAy2/skE066McbyGgc
         YwoaQLdyQR/j1+0jUyrG4/Sliqrd3UgxDk1x3kedV5chJfPmVrCMeoJamunGwjQh5UHc
         tsq3S9JGeLeYCaguwsQaYCShxFtlk7oTbtiTABpHMHlDmK39Qwh5oOiyGFc+QuASvntj
         0beA==
X-Forwarded-Encrypted: i=1; AL+hErHcD0Lgk1uxpf4OuXRzHamoq1KWDX8D5BJU8kAPyVbDsD36RAPk8f6kmgz9Dxk7udrXH+idesA4j+U+lWnuR1mwRQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8YQxwk7vlnWUjBHd88swZyQn7GahZglQi7QfBwRT/O/KbSnwmH
	oqfp5o+cOE/S13OS4yQPiPlwtOznP15ya+0uslDeBB3FPuReoLWIvv4KyosCJaHq
X-Gm-Gg: AZFdTZcljTMfElAgX28y6NLzpDveczSaeOl3Kx0V18wZEIz89T7kLka2ev1N5yv+H4k
	29Oss7GOEIaqkYkz0yEtjWwEoBncose2bLk59p3XbmKwQOlOY3t3QGeVCQp5g2FEwjlEF8v9pBf
	3un6GLZhLStryHN9nmsyYk4VeA0Wakza2thpmfrYpgK0JaWSNhsGqQ7PqLMMKHDXmgxrefVM1aM
	Iok7iAqJfPxRr5/Iir68VZrHz0p6OxsjUCVehHUnPGbDIaJsytDcw41afBlajFVJrixJ85LZCtj
	YJb3LaAXyOpisui0lDK4IHJLOEUAGtP504F5gLnYHlm4FXF08WklluJV0eYU9KrFVr7X1wntPkx
	Cn/QVfNnRGOi8KL6EnJWJHVy2DcxJstz8XBtbFTHMxZO+p8MHfssj1i2xnBqNwdWbTV+GK3rjBO
	x7Aq6bm2wQm+25RfSBAFIL5F9T3+86mUy+fuL3N2V8WSSZyTnbwum6dQoxNHglfZLDpkl2+Yg4m
	QMxMR7sMlBpjnkbOEDWJHCPjuXW9VzIqNwNdEQquExuF55R+fkcTT74tCPVdXurfn1eGcGqTamV
	6ZU653ODEgSilH3cXi8DlksGfUQfblVQFiCe8X+sROT3AfGE4ngZqVtE0Jc5zkFSaA==
X-Received: by 2002:a05:6122:e247:b0:5ec:e128:2c19 with SMTP id 71dfb90a1353d-5ee8af7e898mr26497129e0c.23.1796227342391;
        Wed, 02 Dec 2026 08:02:22 -0800 (PST)
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com. [209.85.222.43])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e03fa0dsm42048536241.8.2026.12.02.08.02.20
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:02:21 -0800 (PST)
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99e0b348a05so3666537241.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:02:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHUWnOZXZDDZGYkqN8plieV3Gqwx3UiMZ+4OJR/2g3emwZUpCtQ7osg1uNxLL2tsjEWLsMsO7FZFJfUs9sSisysJA==@vger.kernel.org
X-Received: by 2002:a05:6122:628b:b0:5ec:e6b8:eb94 with SMTP id
 71dfb90a1353d-5ee8aefcf60mr30804286e0c.12.1796227340552; Wed, 02 Dec 2026
 08:02:20 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20261009165710.1320233-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261009165710.1320233-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:02:09 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWjRQuo-uco=pU4cAroz++pWL20inzk+WmDKevVZgZ+ng@mail.gmail.com>
X-Gm-Features: Aa3M54q7XENqv8RtsIAvDuvgxcA2F-pinjxMmC4ZAzqf96tILUWtMP6LaPx5Rgo
Message-ID: <CAMuHMdWjRQuo-uco=pU4cAroz++pWL20inzk+WmDKevVZgZ+ng@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] soc: renesas: r9a09g05[67]-sys: Instantiate power
 sequencer auxiliary device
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
> On RZ/V2H(P) and RZ/V2N, the SYS_ADC_CFG.SY_MSTP_ADA bit controls the
> power state of the A/D converter. RZ/V2H(P) has a single A/D converter
> unit, while RZ/V2N has three units sharing the same bit.
>
> Instantiate the power sequencer auxiliary device for both SoCs and
> provide SoC-specific auxiliary device names so the power sequencer
> driver can manage the shared power state across the ADC instances.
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
