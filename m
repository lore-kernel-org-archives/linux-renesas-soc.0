Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892186;
	b=AnE/0/Uf4kTSVzzjjnfgtJ49Qzkdcm2ebztmlPACw6UQCIRGH6oTf4pEcwbwBfT3GeEt
	 gQMUz4AhkJlWHEPzK0ilVWMgbYDX2QocvPUIwTfwPMWW+YOZK10+34PK8/IAxOBh8THhj
	 FtNMS/PBGy11rS9PDPARCYCJaP2SPjgQl90B4Ac10kVjiihFP7iqAv/9k8POfq/V1pj5l
	 ujX7aC/4wIEXrRmMgo5K78nQPkskrznDy3IeC011b6TIlulVp3hliifXJqXM/At86F6Qv
	 S1IzpNy+FOdwY0ONyRewTrIEdO8h8mIjREYv3CxpVJt44sSwjgh0SbW2iAaaHleSbSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X0524ic2/yWM5pS94PV4stcTBpu/bJbGXd8VxXqqI3M=;
	b=x3U2r6VyCkBnyiSTDpJlBvg4yM3XMKHiWdUxIizNuKFa18Q755o4UraHZtXbXKXian1a
	 2dvaCWiEmhydGwrkVO15tper9stJoAGf3jSM0tlGohd3fihYpFIptJXzRhgSN8P9I90oC
	 wd0h8Dh19YNduaYcSN+zteMP2lRN5VXf+Tu2pcqc5Oyej/zI2SJypuAYPX5fGNZczjFaf
	 XflhxoT9M+EhqzWWnjXXI1lhPhkoZqb5lbx+ueeqM7c9J5xdkQYVUTuXRb8msYZdAXH7q
	 v90lI9/wI96J7iZokoPCd585WywLU/3wtm/eprLJRuBNYcjZNK74z8hRKUccsU76jyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTSVskg9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6F9606A31A
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 08:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTSVskg9
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c48582654so18673801cf.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 00:43:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892185; cv=none;
        d=google.com; s=arc-20260327;
        b=bdjyUp7f5dpScO0UUYQrMBzyL3HiZ2RBe4ajvOc9W2XOQ57i8AjGi3ARjaMxlxtu4Q
         ukjwebXA3JvpXV3WS2XxIGIuY4otY8IeBuRoRovenfTC+wKjEUv/BVpTlXeAcMWzVLzQ
         H/aR7JLr9qkjIUbY1l93T+QkHY7KUc0HTz7R9Bl8u6hsaJJIlIo0Nb0GM+KSEUhWhme6
         xwoe1jX0c6B29W2Rmohi7vBh6bMIydubRp6D2T8CcgqUSByoTYxsprH/lN9dXJwQP1PA
         aVrLMPBfSBOu8eBjm0jU6/zbvmmGiQqEtMX8sW9CQYR0fpOnbA08IsHBFEirQyAfQalb
         7HGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X0524ic2/yWM5pS94PV4stcTBpu/bJbGXd8VxXqqI3M=;
        fh=FoFYikmro2i35LUwAiz2qD823FSU0+//xODM5bLdSh8=;
        b=s9UeiK4k9rZjooqRObB6a2vRsyr8mQ7jkEO3jJm1xWQlujgJbChWOed22OtvdiREDI
         iFDt647U5NMGJLQ3FOxVItB6oF2Vb+wHWDLF0i6NKdzQLTx0gx/lBhaOTm9CL6UdpjNM
         SLWA4XWbw2Qk/VmHSGI4iAdvTgkHhjIPLo88cD1fYDo46nAjlKE3NOqLcHDpeMwq6wuT
         KvMaqW9Dxz03ncFONO7nhP8vAHS+115QR0jDSM3J413ptR9JiiySAm24GQVKPCqWPkAv
         M/mPMlKFTqk8KR5Pq2xn/DZ37tHS4DrG1EgJnF6pp5HvD9+r9s+qBlggTqq6NLpJ6C2M
         zu/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796892185; x=1797496985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X0524ic2/yWM5pS94PV4stcTBpu/bJbGXd8VxXqqI3M=;
        b=nTSVskg9N9kFRy0NyONXI0sSJZpYUZbJdJ6USxV6/P+NExFSHIRT9w/gXz/z692mgD
         HAlmN0Fef1QTJjox4HOzChiaUvkcB2DjwVPkmJOVPTfatt+hLYo5gP8wmcaIYPvAnSvk
         Kyb1Q59EelAgrWRo/gQpim4eroglb1wbXMsANpvm/JwbuCCv2SqN0Npo2XVw+jjfGn2C
         H0qeiwKglxD/7NXv1D+8Jedb2xUKD80xL2SsAZE3rvqChYr7YzAs16tzuA1dJ9v2mSKC
         QE46TNqs8bzTL3k0gIFyyPrO/HMz9YsAHzTIHlrND/rG9/J+qfddMUdVVOVyOV1VtfcJ
         Zwcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892185; x=1797496985;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0524ic2/yWM5pS94PV4stcTBpu/bJbGXd8VxXqqI3M=;
        b=ExBwHIzdC4E37pTBm0VYN4M/il4Vohn5fBErNGqPNxRaSmQUKezlnSSEWGKIVVPWiq
         dinVD4LLl2JvEqEiQ73fWrDpU6FwuYbljActWC/XGC7wUz0ThjtuIKQNwrSDsHDAaHxW
         L8ZcziJBeuiSIypjj36p6+L+w6O9UhFZEtweEZaTCBv9SLhsrfpA/XLxhWun3Dr7eOUy
         Aizo7ARy2LIT7arhiHcF1Ri5YvI7OJ5CRvWqX0TonmPHhVLgvnCL7uyrcQ9NfKPkWGI4
         +B7loGJ3n/6lV4Y+2cE0jnyJpBLyjNKg3bgWa4EvfjQPzmgn6oRct4vIDErqXzGZFTRG
         2c5g==
X-Forwarded-Encrypted: i=1; AL+hErE452UJLvZnd3a4xZIHybkjXZdPFBIEEH8lFHCUhdoEemRpdUPLtD6oJYwvKJ7So1IDzrnlH6aj1Uf/vDOyniDQaw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ixQ72yX4nzlX3JQBrzmNS+O3xE4D3NMgRFUTCu7G87YdM5nOu
	PsnlFJdiCAThjkjVD4B7zArQz3y9MJAgvGxWIL9ymYatXba6qiAPQgxFFsEN6zTRm5DINjIEDy4
	6UV0w5AZgF7gqTxzie0O79peZwQLDbr8=
X-Gm-Gg: AZFdTZfsS4EHJwxE340b3dzsvCd5Z8HOIeYi+DxXwTdM3T68oOl5+twYWtl3E7MS46Q
	JwYLj0ApmrYvvYGsN972/G8vkXTpRPOqW58ercUyN3uXjnGgNuQ07KsDKRy29VAPI2gJ0bPh2M2
	95/+YwJLnRduAv7guLdaHcVmF0E2kGnE7rBcBbV/QZao8wWhWj5UiYa98HaEf5hBl+2O9yVSe6M
	cKtHlT1kEla9yEnNlXWuSkFT57H6dnHHskJDVVD5SoYBb9HJaMcww2MWjDoPi2SZ2ovpwfNG87D
	9KV/HkER/23MWCOCycDDkXIQnRPc5PLK3TN4lkf17zZsTCW3034NVX/Nlw/kHdbFLKANZJ2kw9x
	9WgAHBROXmAP4HiSaVTOz2LcRW9WC9UojHDKi
X-Received: by 2002:a05:622a:613:b0:55d:776d:c774 with SMTP id
 d75a77b69052e-55e7da30d0fmr79132511cf.31.1796892185191; Thu, 10 Dec 2026
 00:43:05 -0800 (PST)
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
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com> <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org>
In-Reply-To: <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Thu, 10 Dec 2026 15:43:09 +0700
X-Gm-Features: Aa3M54pfmDcv6_WXALV1Pd-7V2QwQ22oPnDSG06Ja-7TKt5e51A7SeucdiFfb2o
Message-ID: <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marek,

Thanks for confirming.

The mechanism relies on a small resident monitor running at EL2 on the
CR52, rather than stopping or resetting the core at the hardware
level.

The sequence in my current prototype is as follows:

1. Linux sends a cooperative stop request to the running Zephyr firmware.

2. Zephyr quiesces its RPMsg/MFIS communication, performs the
necessary cache maintenance, and enters the EL2 monitor through an HVC
instruction.

3. The monitor acknowledges that the application has been parked and
waits for a new start request from Linux.

4. Once Linux has confirmed that the application is parked, it can
replace the Zephyr ELF image in the reserved firmware memory.

5. Linux requests the monitor to start the new firmware from its entry poin=
t.

6. The EL2 monitor remains resident throughout this process, and the
CR52 core itself is never stopped or reset.

I have tested this mechanism on Sparrow Hawk, including 100 firmware
replacement cycles per CR52 core (CR52_0, CR52_1 and CR52_2), with
RPMsg communication re-established after each replacement.

One limitation is that this mechanism requires cooperation from the
running firmware. If the firmware hangs and cannot enter the monitor,
Linux cannot force it into the parked state.

This has been tested using a separate prototype on the BSP kernel,
rather than the mainline remoteproc driver.

I'd be interested to hear your thoughts on this approach.

Thanks,
Duc Le

On Thu, Dec 10, 2026 at 3:17=E2=80=AFPM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/6/26 2:54 AM, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c wrote:
>
> Hello Duc Le,
>
> > Thanks for the clarification. That matches the approach I have been
> > using on Sparrow Hawk, where the R52 firmware is started from U-Boot
> > and Linux attaches to it.
> >
> > Thanks also to Mathieu and Wolfram for the feedback.
> >
> > Before proceeding further, I'd like to check whether there is any
> > ongoing or planned work on Linux remoteproc support for V4H,
> > particularly on the attach side.
>
> Not from my side.
>
> > So far, I have successfully validated attach-mode operation with RPMsg
> > communication on Sparrow Hawk.
> >
> > I have also experimented with a cooperative parking mechanism that
> > allows Linux to replace and restart the R52 firmware without stopping
> > the core at the hardware level. This approach has also been
> > successfully tested on the board.
> Could you please elaborate on this mechanism a bit ?
>
> Thank you for your help !
>
> --
> Best regards,
> Marek Vasut
