Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796522071;
	b=M2Uzf1yZlmrfp7fJ3fMvlbPQDNIiD8F9NcuG7sfoJ/NFUt5aE5yKI/RBb3j7zDB72AoU
	 JeQwhSvm2/LGafHoRfzFAEA2wbxXyWFW1IEpyx0aWmEEUZA65Y8jpLSxgg6e3H96xJ+jw
	 1/IayMiRk4rTpF8ug3wvt1s1HktRAYWqENStI5fMTSLn38vVpG/kUUaz62aMy3SFlsocV
	 UurLM61i2PX5fxFsc4vJFvPA0ygWT9bg+XmXw/pkpbhsA+ow1QJsZsppjwF0RH1CS7hx3
	 CIHOlud/2l6VSeLc4w1WSIJX2ZvoQRuqj2881VEAckQUBILXkqsxfHxOlpkUnPN7oqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o22LnmdhnrqrOlSNOqldEdjnC+cm2a7MiEqW6TGI9Ww=;
	b=atfYo11fYm+U5r+hmFmwvXYYfrNqWh5BAWgRSImLXgDbbNDV9IW7OJDqAL/527HjfGm3
	 WZa9FFcFMOJEppnavdYQCKrMnOxLYWuiIlZbTq+xZhpiXTbWS7nD9MrOUKea6uRIENdx4
	 JIj/D5mIMU7GIciDLZHJGjJ8XgXXZ6lZfWU5JYJ3EC8a2uezvSeoDINxyNuqFfJ1SZ5l2
	 UZjxRF45kE+TlYTJg1N2je7k0O0eIRetJPsMUsENy4oIxSqxYMCT7BAJ0PZckf4zsfyuD
	 W3zhIpqQQcP8a49khJUAiNFu0LNKFgd3uzNfGPr6nneXmklXL6KH2uoqzGZSS0okfQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCemYMex;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFDC606A31F
	for <linux-renesas-soc@vger.kernel.org>; Sun,  6 Dec 2026 01:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCemYMex
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921df7e7f36so30715666d6.3
        for <linux-renesas-soc@vger.kernel.org>; Sat, 05 Dec 2026 17:54:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796522070; cv=none;
        d=google.com; s=arc-20260327;
        b=PBmXspW3tRyFpdDYxiFC5AS5H51KabFLaA21s2ih15FHRv0TKUelkG013QjHiQFcO8
         xSG690TWB0tYK53+2aajqlpbMSA+o7n2jMYfSKi3mSfrS9l74+e/t4nxFuMlQ3bf8JxG
         uQvx7VdpD1tFZ+FOKZeBWLOi69tEXhwvmVfZ28gSf3O/a6S6GXALQX7muw/XxiNhmAH2
         VDuCqwnoh56wnHnyB0KXZ140/bJOYvjNu3a6MqDGoz6th9R70hJ38q14Oa6RXQx2xmHt
         Cn/RwIXbrBzdJ7ThVyOjqwE0yII9ievg5W9LpoyZxsyaku/Md3WPxch/Mw/+9CJx/E6A
         tLqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o22LnmdhnrqrOlSNOqldEdjnC+cm2a7MiEqW6TGI9Ww=;
        fh=fZ9DLa/R86N66Z6Kln72Iv8Vppv3Rj3hR6lSzVYSq+c=;
        b=QZu68QncKkHsjSHA0zjuTDwS7NeXQ3V6H7rvkzMHufczP601OGlnHJpwbwLH2pxSdy
         xKIUcuWRwBtuKhN3Wfc6xyhIcxvH76J8n54x8y/+GrLJprmba2URq2rll2ieaM7dbtdG
         PvCKhHEZCYig+vdUKSetMC0PFvEaDk46qMjlkX0ctpnz4VKZ0mcgKUSABm5YPp/QldvK
         YQxwNTWvr5vjm+4g3/NFR4i2yKJX0JuiM+MAEBWe4pyd/VUf/35hI2RYGMnqyfxWvR5f
         Y0hJUB8PQH1UI0z58iYmoN2U7EnUH7tl3MKeclLjRRoa6qx1EViaXJjA6v5Tpd8NBS6l
         K2Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796522070; x=1797126870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o22LnmdhnrqrOlSNOqldEdjnC+cm2a7MiEqW6TGI9Ww=;
        b=QCemYMexEY6gG4QED+uCFRXXkJL1AYKhB7au40CH4MzEtezBWusEP4NFzmoeSWflLs
         U9Le0ByEwMDo2cASRgMiN+gqzZvG5N5iH8rZpmsvTXg55y7IED56BNd+CqtTVd1ehV9v
         KhjRTbhuJiRZBrWoLcwhQiI0wZtt9FXFaC4ibYr2oGCNEB+GVQpfe1oC5MWX+ezzLkJ5
         9lxCwXYaJdBx7Vhbmb5j+uwVxrhUrT47/sDiy8brP0Mw67Tj2DEnOh9+VwGVrlKbkRWK
         fbuvTjN+IxfrHe/xl/Sd59svQ6bkbLPvCRWT5vtC0gJq8UYfaHjGk91MMCnb4nIFeHQV
         p2rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796522070; x=1797126870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o22LnmdhnrqrOlSNOqldEdjnC+cm2a7MiEqW6TGI9Ww=;
        b=KySpKj83y/H47/4jNXA8EaNAsL6gSm+VOUP36+bHnA55VKNHkQvpm7Z/XXBNf6OpgR
         FVINZhsyJ9a5ubdpr6LNOZ/xpEi6fqm1FvaxNA4PR6ZAAvh14D1y4e3iooDA00R3NNxF
         pc79NXExHEevtOxDihjloREDxiUCYrnzFxuW2zD6lvG7mYTWEaXth9HVb8M4oC5eb0Pp
         1pj6TjXrVfjwtVWyDxOa7SIhAb+v7cYF3G23KhXSsb95WDaXITyPt17KPUZr0kOQiT5+
         gJ3EtL6MIvGsJLUyd/YzRBfDZaPWr5Ki9z7x+k4+0yN0aLSCiJwE28fjAlKFsC4SPkUl
         WYqg==
X-Forwarded-Encrypted: i=1; AL+hErFxqsauk4109cYY2rNeXCgwFED+ADG6ubJ72nGjfbeYy66lAites56QUJMYioU7Vwbi6kUbDKYMbrTUH8LNmkCY8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uERX132e3kXAxxDNIu2aI14sYqrhLzD3+1EizlYDCmO0qSRQB+r
	R3kOScmBuQ42iu6xiimrqsM0n6g+hJWOWuoi2+PKkeymmUiehI/5ToUqNZMEKng/j7dba6d5rnw
	uF+6vd3wYdD/gAFMsYb4Hhz91Do4S2r1rolMtdrc=
X-Gm-Gg: AZFdTZeK8+GtwgbbWnruSH7zHEiSoTZl/8vblXXToysgzfp83dPvrmF5SxDFyZvte56
	t7QPcHhENKzuHDBU71GaKpId7uuSD4OFq/+rnKMoq/81dspodQUkMi8M5z5oFTMxCiIs/4Xvlej
	pLF9DD7QyS1NvoX67r52N5PWMbu8Axtg3ZKzrPzyDaDyAjZ1Lqjkpplah6jV/xfTDZozBiDJbZx
	KpPAuHEN7CNiZVjLEj7ZUL0ToIzJmqfB5ElJQHlDkxyWoNpZ/6dbK/FL6yZehrZeDth27ZXei95
	kbBBHDUyJLC476RcwuDQDbtv/DOlT6p7A11o3ZpgaL1Fo+8fYr0WKZufgJc0pjVj3P9mVupy0HT
	e6dUJm1oaHHzxE1Iin5ehByobw2JYkWJF7+B0Y27Z0UlX2qrDLyP/AK79fQmGcTZ9ul2dbw==
X-Received: by 2002:a05:6214:d0c:b0:921:9b01:489e with SMTP id
 6a1803df08f44-921e2676decmr106938496d6.49.1796522069908; Sat, 05 Dec 2026
 17:54:29 -0800 (PST)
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
In-Reply-To: <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Sun, 6 Dec 2026 08:54:20 +0700
X-Gm-Features: Aa3M54pnVEwwRFBYN6r1ZjLSiOgM8m8PRah0n9P9159i5R7yZt_0zLISQqBPAtw
Message-ID: <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marek,

Thanks for the clarification. That matches the approach I have been
using on Sparrow Hawk, where the R52 firmware is started from U-Boot
and Linux attaches to it.

Thanks also to Mathieu and Wolfram for the feedback.

Before proceeding further, I'd like to check whether there is any
ongoing or planned work on Linux remoteproc support for V4H,
particularly on the attach side.

So far, I have successfully validated attach-mode operation with RPMsg
communication on Sparrow Hawk.

I have also experimented with a cooperative parking mechanism that
allows Linux to replace and restart the R52 firmware without stopping
the core at the hardware level. This approach has also been
successfully tested on the board.

Thanks,
Duc Le

On Sun, Dec 6, 2026 at 4:51=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.org=
> wrote:
>
> On 12/3/26 5:13 PM, Wolfram Sang wrote:
> >
> >>> I've recently been working on IPC between Linux and Zephyr on the
> >>> R-Car V4H Sparrow Hawk board.
> >>>
> >>> So far, I have managed to get RPMsg communication working between the
> >>> Cortex-A76 and Cortex-R52 (RT0) using MFIS, shared memory and OpenAMP=
.
> >>> I've also run some stress tests, including virtqueue rollover and
> >>> backpressure handling, with good results.
> >>>
> >>> Currently, I use U-Boot to start the R52 firmware and Linux to attach=
 to it.
> >>>
> >>> While looking through the mainline Linux source, I noticed that
> >>> rcar_rproc.c currently only supports Gen3, while the MFIS driver
> >>> already supports V4H.
> >>>
> >>> I'm interested in extending the existing remoteproc driver to support
> >>> V4H, starting with attach-mode support and reusing the MFIS mailbox
> >>> driver.
> >>>
> >>> Before going further, I'd like to check if anyone is already working
> >>> on this or has plans to support it. Also, do you think extending the
> >>> existing rcar_rproc.c would be a reasonable approach?
> >>>
> >>
> >> Extending is always better than re-inventing.  We can revisit that
> >> approach in time if need be.
> >
> > I asked Marek the same question at ELCE in Prague and IIRC his answer
> > was that enabling cores on V4H needs to go via firmware from Linux.
> >
> > Marek, do I remember this correctly?
>
> CA cores go through PSCI. CR cores could be started in U-Boot via the
> rproc command and placed into some waiting loop, until Linux attaches to
> them, since the CR cores cannot be stopped once started. CR cores
> currently cannot be started via PSCI as far as I can tell.
>
> --
> Best regards,
> Marek Vasut
