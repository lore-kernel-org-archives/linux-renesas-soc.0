Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293445;
	b=M1luaFPWeGoRzd4f3qZ02uy7lBBKlJ7igHwV1O0/khhmFMKtcu3tYj/NdGWLHVZVF9qW
	 qUo1epwpG3NwUCiiNC8UDoabua94sRgEm2Z2OoKFYZ/oo+Q19sEdA7eMkepC27GrfFIi8
	 nfDnhazHr8fZA5ihuNALXbS0IqnNjXARB3N2OiVEPyTbHWPOgSHgBU90Lv8K/+L0M+OTu
	 7dDICgOugs3FwBJF63UGr4cKRT+v6KTOI3YVFVTbQb91m2qb84V6J99EuwijO93Ztohin
	 udazuYq9RaY3MbKhIOtuVgvvw5rmiGkfKL5ZdenV+VRu2in49G/VZFrpL7etMlojdrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293445;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
	b=3H5+hQ3QzUgcv50lfN4AOwlVg8bf8BXjWwS5jXC1ewOO0KreR4xblHqOUqIc4poU+VW6
	 DdHpt2f/8VhFA30MX3+Ii4VJK1LI/ivh0mi6edwhaicyWEf0egM66cFbQ2NIx4PHMzTmI
	 PcyVMdIE/DTURcb1S8ckNb0mXxpL24OjKpy4Dn6qzhIJSjaqbqlHSSo10VDa9mGLXWPlE
	 wobGj9QXaYywz1wVoru3LZqr5NTKHRoZJhji3uBIU0PDoK/EHBeHAWGBAZ0iE+k7+edJ1
	 g9DZ5RwBNSLpx6eq2MhhkUoF9swioR9dWhidHWibrcYEpJo04mR2bU5hyZ3VQ5K6BiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CDE606A32D
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 10:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CDE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso7649192e0c.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 02:24:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293444; x=1796898244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
        b=tQ76XiwodC9RWjcjtOQQ6wtNn+iUsQNoDrOrapQ0wG1VE1TWLhRfPKmnuEYocsSYoz
         c/gsUSbvHidoFkOBBy0ltQKhR/i8uVJlg3VdoWjsVqLMNF7/cOAyXg+fGTvWhyx09Xnk
         NENbTJRpkjjxS0lEKiwv8Lgm8krKgqbpnVxhMV4SGCTneyTRoVniJADwEvDlTragL6D/
         U5Nh3JSfZjq2/stwOdFYCrW7+LR6VKpx771OrgmHdlHMtLrUCH9/fKrm1I9Lpmw5AR4A
         dqA1mrPbKtL7r/6Qml0wX2auaSxcVysP7ZeMO5N7lP15k41pVSLDpYUFSB6Y8/RI9YDG
         YPoQ==
X-Forwarded-Encrypted: i=1; AL+hErECOx+lTwn7OBtlBcvzNeNyZB0GhjE6eGseuhwXhgKQ4Xf5UgdFg9wv4+HxHSxsihi0vyHVdW5SPOU7AnQqfhfmFg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NoczkgOjGT6oQ5t7qnYTpqZ7s1VUaIydhki8oQ0EAFiF04ng6
	oua7jvhLwPUIH7S2D8wwV5ILcJaq7jhM7H6AkKfhwsLjtzpcjlQb/m693BAaXYrS
X-Gm-Gg: AZFdTZcx08Ndr2u4eKlCyYczNhsyeXn1rjyQT46YeIpwjEJcCkM++AikTJ48VRumgUo
	m1iUVFK8eRIkASZgIohU+A1nPJOqKbkKsYgGzbSppmKl4R9ar2SlJXJmWJgv12DPGM2/QzUt3+E
	YYD4Bm0qxRakl9icwoLt9Yhs3cdi1apjlnBxUIO7w9kLtqZvQbYa+Z/bRFYkrFZ5kzMize/xh36
	WDIlxasq5i7bKiRPmNPciVFp5l18fi7b3JoxWrMciuhBA0mNK4DrJ18QsRulSsnx/NGZQ6JWZsM
	iBwZeewxNsGNT+nQtYUsa6Gai54DPy25b+qf3hy3z88fiDCM5WPiC56g7cr/TkZqMwdDG8qjFii
	onp66uuxmrG6YuShHOcEwmu6MmUis5DNpzeQfIxG4fspunXc1ZwtC/C+ET34tJJnZON8baBg2S7
	xMIxQDRMpyVusZicZI8Dxh/VonrwD3lq+jVvuVk/2JwNfqzq2RN5gUy1wfYJrkbhAcNa18d0Gy/
	Wt3lCCRtHKn5EVuPw8nLkTp/xgLctBKkbPDTLl95EZi4oKynqLSqiveFMrKaUSK8o5mj8WzLjCr
	ihmy/Hwvj8xFqokYx6prXJzBMBQ23m0rNDxtRMHOvaHMxi/dxz8zMm1EQnFDbSXNKWk=
X-Received: by 2002:a05:6122:1d42:b0:5f0:145a:1b5d with SMTP id 71dfb90a1353d-5f0145a1c79mr94883e0c.8.1796293444117;
        Thu, 03 Dec 2026 02:24:04 -0800 (PST)
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com. [209.85.222.41])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b556db7sm40853898e0c.4.2026.12.03.02.24.03
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:24:03 -0800 (PST)
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99075306daaso7005775241.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 02:24:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGeaOHaS+wI4+8l0VSqpVsi8jvSt1+PfDNxIYMMSDTDl5k8jtr00DkrDY+E36ed4AdKcSFtW1gfVJSHdtt6tqqkdA==@vger.kernel.org
X-Received: by 2002:a05:6102:508f:b0:7cc:174b:f7c3 with SMTP id
 ada2fe7eead31-7d739674d2fmr28027763137.30.1796293443435; Thu, 03 Dec 2026
 02:24:03 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:23:52 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
X-Gm-Features: Aa3M54qT18zfl4eQLR7zy5Phf2tR0JCfsL5YIQMWsxliGAxVsUR5ej5HuY0rFkY
Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Linus Walleij <linusw@kernel.org>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 26 Oct 2026 at 12:37, Diogo Ivo <diogo.ivo.sx@renesas.com> wrote:
> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
