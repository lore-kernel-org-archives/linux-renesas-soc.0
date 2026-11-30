Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052516;
	b=zG/E6xTi+o8Xn9h0aOYqK04eVMjji0dYsyWzS3m26X9UUun3IjX69wkLMeB63EuuxVnf
	 A/hrKVXsqOCNLnofIU1AY2JjOCo0hFiUWw309ryBYvEGu9J5PbDV6R5wtkvHgQFb4SRuY
	 MxibnVa75JogjK/7XCxP8DSepqCioLsBToI/QFDoWMvl/f3AjtWXyGS9pgRkfRgNXBzVS
	 hNa/yskfeSYI6iCHgAoY4cQGBoXV4B3chR6CAqJ4zMEJ4xmsw13uvP1eIBMLravWIlrBt
	 OQH4rUBosGVHSWlJnQRPzoK8J7ebWuf03mVK3iMZSPORkl4fN9MtaZwI2O/rZ1FAp+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052516;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f4qGg4WyPASa6+eTS7IaZbnW0jvyycjW52EqPz8enyc=;
	b=Xv7t4YT+EfZSX3sNi45+Vwrt1l2E5sKDh7gkgguSVsFVzYGtr529L2yBHKtpz/iBszHo
	 2tmqOjqbwN5t23I/6lggM6lmfoIjShrPgwM1kISJ6sfZooz1SnKEuDKgxaiDeCldV6SHh
	 7SIVcNC0wzImT3FHplisYW/cV6ch9lUbg51p0Kl+6HKYBKTI3NZu8/cyNWvX2jzS933E7
	 UjXKiW6whIongoJoBUWK93FR3KZXGWAPCPIYEFw9q4mTFrJjj3Q8mqQMPORYWP1qcreQl
	 DnKU/crIiS7Awobj+IcfCuIrL4OAeflPZxyC59KofYiHd7RNzZ/Vbs7kifUhfGAJurA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE1A606A32A
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 15:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE1A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9212a5a66f8so86720426d6.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 07:28:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052515; x=1796657315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f4qGg4WyPASa6+eTS7IaZbnW0jvyycjW52EqPz8enyc=;
        b=BxH6cQXVwd2bpV78e9NMr7nlShxfJF/j45QJ9YK7sCgBxVIcxYby+1LrkR1nCc9J1U
         Xv7+VLQwpUvlTKlR6QwiObGR8o2cbpFyG2NGVG3VTPejn7G7Hhq0+6xrZEcAKAFnA9j/
         Rdp2Lxn4WeRCrztyvBV40yaaY25jrrXuiYv3v70o6N1xM941gP6QvektccKw2rZvc+mb
         NybNzGPwUrEwk9cAXA1IypbXeidkQZC4O4wNwQZ94TdGrjTrN33J/L9N7op15d0uvRde
         OsDR9ybvrpPvzOMZT1VZXa+mTi4QQ0h/5FwJwEJBQg7EuBe5IVeEzAR89lZvDN79wUZI
         or3g==
X-Forwarded-Encrypted: i=1; AL+hErE02wmZimcsgzdmNXkQKWRtgaDwHgD+6S0sSK5xX2VS3Tuam1UCtGzT8lmpfQy9jocKCzodi1MZYbY9s2lby4GIxA==@vger.kernel.org
X-Gm-Message-State: APuU4Z80aRUQ1bFxBONohzxh8mYT+Q7UIHxdq+aILDusZO2pUmkqg75i
	kWhpoCB9pCN9/Ves+J0J2d64dZigJ7A+zo6x8HyI8rf3pp35b/b5f3FW90pXgocv
X-Gm-Gg: AZFdTZdOydFAvZIbPq8h2syPcwEwSL+zOKkExJDFgZ4TmjkbTm55qNZGN/mm7VnDvA2
	/dzsB7CXM/LsOQhg9dOkPUUA26RDg9myWwWAa1vysrqU+CROuBOSzDrcisFodfEKUnoNeziY3A7
	vrF9GG3OP7aaLWsN220YNoPEafHtkzm3/TBSR7QLH9cP9Go2vO7/LPF9pogn4dlQPg1nEDK5/k3
	aTLbdB8Cd9qzUV07pDUM3IAVZgz8hQzQLvKYzISTzrvIpCzk7Gi4QSwLjXYGWQEXlxFInw8VI1l
	gnnn91cLRw3cbJY/kQZMGNVn/gbLqEVMC+l3HiO+R9T0ArVg9k3188A55bAMnxv632LegCktp/Z
	s8vdAKD+X2XFrkKzZycME1O3bR0lHelYmd7XoZmY0N7DC5B6ChvVXWZdKHBGUuEITaNmwTmWcwH
	F9SCsz0TUodljHbJfH2Dup38gAsdofytiwcFEnUJJdSrfpIiAYlalHp8PfRIt5xTam4zTZFooph
	vCFyswXyXydB4KkJgRdEhy+JuGYCnnom3y7pUSDMuAy/n8j9Rgn6kLOmrjnt7lANehFJahLwmBk
	Rn2r1QG6GY8u2KMxWDhI6DfhjV1ks8wwpvj9Xk+BTrZ/eV5qxQAx8cZ88OZbopv28hX6jwE=
X-Received: by 2002:a05:6214:2587:b0:921:39bc:6d9a with SMTP id 6a1803df08f44-92139bc74bamr611693516d6.2.1796052514755;
        Mon, 30 Nov 2026 07:28:34 -0800 (PST)
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com. [209.85.221.180])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bf848dsm300498726d6.44.2026.11.30.07.28.34
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:28:34 -0800 (PST)
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso5711408e0c.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 07:28:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHMSNcxUdRfWAYdRNKTOl70/LGYM+Rp+EaB+ZTwuhyYA/eBHpdYnc7sr2f8L7XybOr/CX66F6wk2fAkHQWAovQIPw==@vger.kernel.org
X-Received: by 2002:a05:6122:616e:b0:5ec:4653:2431 with SMTP id
 71dfb90a1353d-5ee8af08643mr22633285e0c.15.1796052514218; Mon, 30 Nov 2026
 07:28:34 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-mali-c55-renesas-dts-v6-0-7dff41bf7107@kernel.org> <20261105-mali-c55-renesas-dts-v6-5-7dff41bf7107@kernel.org>
In-Reply-To: <20261105-mali-c55-renesas-dts-v6-5-7dff41bf7107@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 16:28:23 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVOojjQWtO0FaeqgNiqvVZm0nhem4AGhW8qhXDbV-NWTA@mail.gmail.com>
X-Gm-Features: Aa3M54oIen4QJEUplZAh7bdl5qLKxUeStf0w9KczcQuparA5SE8xuM1jnDWMfmQ
Message-ID: <CAMuHMdVOojjQWtO0FaeqgNiqvVZm0nhem4AGhW8qhXDbV-NWTA@mail.gmail.com>
Subject: Re: [PATCH v6 5/6] arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Add
 ISP and IVC nodes
To: Linus Walleij <linusw@kernel.org>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 5 Nov 2026 at 13:53, Linus Walleij <linusw@kernel.org> wrote:
> From: Daniel Scally <dan.scally@ideasonboard.com>
>
> Add nodes to devicetree enabling the ISP and IVC that are found on
> the RZ/V2H(P) SoC.
>
> [Rebase onto v7.4-rc1 and sort the board overrides by label.
>  - Linus Walleij]
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Thanks, will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
