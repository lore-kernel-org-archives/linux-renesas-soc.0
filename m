Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797401807;
	b=r/oeTxc1VHhLMMY5yrMLgGxQaufBn5Mgl+h28uJUAP8S/n7fM5vP/nRgmJWhro/IOC07
	 ZDZ0wYkcWEbnzcFg3TSqbKiS6674snV7SdS/Qu7dN8M1P7dFvOJT6+UEDIQYvJABMC0cb
	 AxQswS3yy2NmtddcTEwbqNsuqGRz1+BqmH+s4v1ueGnEz1H/GbAOeauYh9IUBdKDEYfcA
	 hBUKtfzzVDJ2ddd76cddmkCZl0xNBqfRQyIi2IiAvRd76Xk24bNFVXSPE6fJ5/ls+BnBe
	 4LS1JYUfGMKO4Q8HRTEQKn3h8LSw2Oxk/2Er3beBzfrFBIrywW1d8ahW2/uajPE0A3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iBoWPrfPzrH3N8wy146McmC0HiXfAvnFSm5UUM3lCic=;
	b=pXeOYXEWj2du1ohVJcdkHrsb/yY5KUhkYde7f6dwzuTpmX7nQVdXH6Kmkgokdu8kMB9X
	 xdrspqCO6MzdubuXrtyWJogev1ZwU+RlosrKOolcbczHNA+dqNI/DGI+gZz3RZq+VSg5E
	 78Co8iWqRtvmsDPiGGiOnzGxO6LqXfQqJPAQA65yhNKtlUzm4V8CoeyElVypeNC3mXp3M
	 hOpCiXUnI/k7Qf6d9LyoNhNOqdTAw4qREiI6f6JFkZwGGtmVrS6rvczsG8Fp71iVQfEuH
	 ct9P90CcUy/xgqGvGUxm6bIsEgvhyiedjwnPoV2TyFEh+hVl4/SoerBkTUJndGzTgxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTyi2O5u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0AA606A31D
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 06:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F0AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTyi2O5u
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56026665960so19964191cf.2
        for <linux-renesas-soc@vger.kernel.org>; Tue, 15 Dec 2026 22:16:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797401806; cv=none;
        d=google.com; s=arc-20260327;
        b=md0JWMW95vJzNG6oWVHyLvQ+Js38p9zsX5eehMBz7LTEKu88Re55nAKbximRjm2a5C
         PVAVEj1Umu9A+K1tVuLLx10ZJ7QxY3dAfYqoCzfMvxOWwvgRZVsZQXeTPQR8jVXV6Pd1
         602X/hY/Peqe/QuAPn9Os8iyiO4+vkSuTiIRmHwxGS9/ov1Mtj2wGTw1zvGn95qqazew
         VM8EMllmtH2LV5GQgovLyK2QS2nQ8jFGdANVAO+TaWEEUf8KMTRfPu0wky0qUSf76sGN
         AAGZCNedlQM1EmuqwoBSH4Dr/1Go752sbkQa5YAePEpCDYPG4jIMlxqffAGx6D49+pbG
         lvUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iBoWPrfPzrH3N8wy146McmC0HiXfAvnFSm5UUM3lCic=;
        fh=XW3ubiIY4xLIKKgUMRhag+lDkBvhHKWHJn9/i1Ooeuc=;
        b=mm/2Xnkj95U6qZxSSl2j/EbwJ+li8ry4I5SMCOWqRlPMPoQyteQz2ZsxFtBBOR9XqY
         SX89t8VcAf1AJcb9MxrgszfWgqjegL7XkEVvO4c/Igw808vu/YTT+RAqy2kCgHk/Rfh8
         Qp/+eUDzSFNtUAoFxXIwxgu2nN76GKVoIazVSwyBEpeyKN3n/VXYZcf0oEOHjNJzF87B
         oKyIIf5MW2QSg0T6KYVyFAyh3aKssOxWFIZjTYcMGtt/EZuWgUNHifEYTP9amBRW/ZJk
         w9bRJxJDMPYBP0JImRZQ3rJXr9tSYq498dEvHnseQzx2KBpcsu/X6fXnc9oX+L1jQjVg
         KQCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401806; x=1798006606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iBoWPrfPzrH3N8wy146McmC0HiXfAvnFSm5UUM3lCic=;
        b=OTyi2O5uVhQVOAWUEAdIkDJii9vkDvTM56BAWM7o5pCLmi5+WOVBXVOxtTNCLa1u+h
         JcSENQKTWZHarnt0VTdQIBbt7awvDQOKW/Bki3bR1YKRcCKzMdLY4UUdQoW+krs961ej
         BGLD59dfg2K4bvU+DJ35bRXKwsiU6iGgguAI9GihjBdynNuo3hj0DbbVLU8Lxow3OYFZ
         N88OaWZSCTHsR8gbY6TiWvRL9G1XskEmgP0sEd8JJwL5L8dZexVrbSgNzlOXgSxFflPB
         xVReHgwwxTeYNHyn3C58DKCMPxWVOKnCJQCwAaioXiiQAoEEeocGTQqt1+Y5j/9+AGZX
         OTMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401806; x=1798006606;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBoWPrfPzrH3N8wy146McmC0HiXfAvnFSm5UUM3lCic=;
        b=iJgSJqAF0t4nxhZ6kdVl4yPT9k3Xk0mVsgv+PaM6aWmJB2ecQsr9FmvH+9zQZ/dZI+
         uX4o2IbGO0Nl5A/YRewn8+EDY6YVnboRFMkofoXgFK7AaZhZaoqTEBJWoithBu8bqj5+
         pKcBouvFwY5SLdyw/Cz9JN3310E8jPB3P4iiZr+6bHl4KMxLppMsqWNWGPGrN5qvFiIn
         ZfvwhM0h5+Zy4+CGahtCmg6owwNM+OK2M3SOtBbaaLhowmTuY8YnNBcuSRxhrqnzrTvA
         n6SGuXxSyS4K8XPKPsm52LE9kw7GUXp7qhMJ7G1hEmDSspBXzBvXZDpxDk3qs76YTdJp
         uaiQ==
X-Forwarded-Encrypted: i=1; AL+hErHfLlsIRFXeF/svbOPj4eWpBrYjgfCwkxnmX/VSYOLj89oeIfyQ2nDz3HJj4p9Uu1OPpTRl8GPwUyGedll2YFyCpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+wjCX2OZZc9rmJN3NLT731S4pJRplVboElG0F+u+HaEiYqcJL
	UihDJ+V2SYuA/bdHy9X0f2C1hAmYXyHlP+d2Kn5Ca1lynMcfLoeIU7bqOkz6aTQGPkZLsUab6LU
	by7QZp+kX1vsU6WZ8lNyWQtf5bl5krQA=
X-Gm-Gg: AZFdTZdTgVmG4Sd8g5B4QK6RVYYzBbceo5KtObRuUypvDmcdI12Gc9rDEAUaG6gtP15
	fm6M8zjkY+99NGGUlF+hAek4YDUxASH3/QmcAj4il/W9UQ5KizXFYmrHXI9HtDxUU2FHORPNoUq
	ML+kvL3btK3MdJxmmYxfv0aDpLdBwdxyOhMkFWy23Y7sY1JYyLmZUsxrVT8XX86M60I50BZy5At
	CgSwpW2maVBacAFYTLacjeVPPCYXBZifoGtR5OoNRg2hZeP9vY4QBSbL/HtXOHe8BH7MpwLS0ze
	1CBgrW0rr1Ya3t0owGzj6ulZUwiadwRg533i5WdxqD3DJAi9GWXjkIJfXrt6W+0yzV0eqFuicpB
	JfouyWC4cRyTvFNGyPBdJmXzJY5JV4h5SCAquNb1QaJWv7uB4NkW4BuadeA==
X-Received: by 2002:a05:622a:650:b0:560:3107:4186 with SMTP id
 d75a77b69052e-5603fd21edfmr20125281cf.2.1797401806168; Tue, 15 Dec 2026
 22:16:46 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
 <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato> <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
 <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org> <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org> <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
 <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org>
In-Reply-To: <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Wed, 16 Dec 2026 13:16:54 +0700
X-Gm-Features: Aa3M54oHBhCEXcALdJmwHdRofD_sxNbjSG40PXrjl_d6g4_RyTUwNNKEFUixcA4
Message-ID: <CAFQZb6Je8QqJqWJzMLg+tVCZ9xof9MXV5FsAv16y_82XCBQMqg@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marek,

Thanks for the pointer!

I'm already using the resource table for VirtIO/RPMsg, but I haven't
explored RSC_CARVEOUT for DDR allocation yet.

Since the EL2 monitor is started by U-Boot before Linux boots, I
wonder if we could keep a static reservation for the monitor and use
the resource table for the guest and IPC memory requirements. I'll
look into this.

Regarding MFIS, the issue is that Linux and the CR cores share the
same write-protection mechanism. A protected register write requires
an authorization write followed by the actual register write.

I'm using the Bakery lock to serialize this sequence across
processors, including the readback before releasing the lock. On the
CR side, the lock is managed by EL2 rather than Zephyr.

This works in my tests, but I'm not sure how to establish which
firmware components may use the shared write-protection mechanism.

Wolfram, do you have any thoughts on this?

Thanks,
Duc Le

On Wed, Dec 16, 2026 at 11:48=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.o=
rg> wrote:
>
> On 12/14/26 10:36 AM, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c wrote:
>
> Hello Duc Le,
>
> > Thanks for the suggestion!
> >
> > I tried this approach on Sparrow Hawk and it works. The EL2 monitor
> > uses its own physical timer interrupt to handle requests from Linux
> > independently of Zephyr.
> >
> > I tested this with Zephyr hanging with interrupts disabled and with a
> > kernel panic. In both cases, Linux was able to park and restart Zephyr
> > through EL2 and restore RPMsg communication without resetting the CR
> > core.
>
> Nice !
>
> > What I'm still struggling with is the ownership of DDR and MFIS.
> >
> > For DDR, I'm considering static memory allocation through
> > reserved-memory in DT, with the corresponding reservations respected
> > by the platform firmware.
>
> Would it be possible to use the "resource table" for this purpose ?
>
> https://www.kernel.org/doc/html/latest/staging/remoteproc.html#binary-fir=
mware-structure
>
> "
> In addition to the standard ELF segments, most remote processors would
> also include a special section which we call =E2=80=9Cthe resource table=
=E2=80=9D.
>
> The resource table contains system resources that the remote processor
> requires before it should be powered on, such as allocation of
> physically contiguous memory, or iommu mapping of certain on-chip
> peripherals. Remotecore will only power up the device after all the
> resource table=E2=80=99s requirement are met.
>
> ...
> "
>
> > For MFIS, I'm using a shared-memory Bakery lock between Linux and the
> > R52 EL2 monitors to serialize protected register writes. This works in
> > my tests, but it assumes that all users of the common write-protection
> > mechanism participate in the same locking protocol or are otherwise
> > excluded.
>
> I am not quite sure I understand this scheme fully, so I cannot comment
> on this. Wolfram ?
>
> > Do you think this is a reasonable approach for V4H, or would you
> > suggest handling resource ownership differently?
>
> For the DDR there might be the possibility to use the resource table,
> but static allocation might be just fine too. For the MFIS, I cannot
> tell, sorry.
>
> [...]
>
> --
> Best regards,
> Marek Vasut
