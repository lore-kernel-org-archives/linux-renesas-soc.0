Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648998;
	b=Uocj13ukb/qHS7iiChaa2OWETrzQymBqkZew8ULhpT1zbcWIkAvU+3BgRi9ygr9p42JR
	 3Ffahxi9CJD47ZEpYPwa/zqPxwJurRc/HFwA00ZCnwHJMqdfu135uX/bYcVjYnhn+CUc2
	 UpFhVQX92lxXRwzVU6IQNtAsaF9zwWHoTNRxx7/yZ9wPoEJY4QNopoHFc+WTLcmzOpxHC
	 Mr48ONLt9XC7Q9yYxy1btf0SGWnt/3iobBYgJEbrjXja8MarvIRcvo4Z3tKdzhLDWV6Q9
	 0NfvPz/yDo7k3DiQygKU8xvnRjSFeIJOO/oJ6+OC+ZekAp9JZC5o/qarhDmz5vU/h4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
	b=T1kGSKz7wNSgvN41Uwc7DYsckUfKItmvazt1Y8GS3aMU0y16/13A2xcFh9lc7S5PekRa
	 7URfYud7gvGLZwsDax+ul/mHVvQVmExhJ31+IqAuhMIrThloraP4TgLuCx6SRDDp4URI2
	 +QuXVAFofvA4yLZKW0zTUtPxx4/FgrsWB0FJdGZ7AgGl5TOzdpHwKPQUuPYV758mCQnFI
	 LFt6mIlO3dROObgLeRAIJ15aISsQMsV6YBUy1Cqv5xaoJhsANghTh006Q+ql2GlOO8oDm
	 6q/yhs34P40CLSarFiPcrci5iYimy8EKJ/s2Ub1s6S0QvRjeRi8LrjpliRpB6q2XC7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bcFKgIXJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BEF606A684
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 13:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BEF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bcFKgIXJ
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d543b6b6so17782767b3.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 05:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796648997; cv=none;
        d=google.com; s=arc-20260327;
        b=sNkyIpcgLONinoU1aPtkRXL/AcWlKM46Q8qJv+OQf8QBspj+U4MbimwTaQzx5nKdNA
         2BRaprv3wBeBQ+x1RAleSwezf4nqS5iLa+WtMDPaP0nJZp/FnOiPgdaEsGJab1zuSgsL
         pHAeuaR2haGdyy0FgfAqE1NqI756Nsh43w4TuPzQ86pMOhXgAFZ0xCXMzUTb3Yu/ESaQ
         HSAFz0piFoKglTF+PaDx5eS5nRvFwgLipNqFBXb7Xbp3IH/iahkxvqt9rJ/HBDExCWev
         Avg3skMHVYUP+3UpqooR61A2uQcAyW/bN6iaCNB1795CvhBa8D4uuBANYlpyS/mjJbqh
         LFtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
        fh=+y54e2XZvW5uv/ynF8DjOvbAYhmPMSuwl5aJcUnTdTA=;
        b=FRGjK8B/7MSSkA70u8E4YepkL2GRAvpl8yMprhp/rk8x0yyzoAfMuCSlyo+3/VTRLq
         tYOkyCC5u7z58JopX6ctFjvsiejeeWqd4T43VGDOjdrextnADx3SOIfMXnNkmPFcsxXd
         MKBvO7UGvW/XLSdHhimmJVwMNHpiFFzkQqrBBz2Sf38pzyX8qCfdAoVA8TkMvuXDIaVI
         FaQOaSLO7/cP5ar82Lorv1OTRsXfrNTeMV6b8iWzlfSvJqCtOoTPLU9pjy8rXjPYOF9y
         PixZUIQJjxABB9aybWPo6SN4VhaWM/WJQMExHJAsWBT19qR0Y7VIVAAfS+ZfrtZdWOv8
         fylA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796648997; x=1797253797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
        b=bcFKgIXJ+U/4ONXdjMGsh0FcmYrCBakhPEcvgYG6BglRrsg2Cr64GleK5J9he6bnWZ
         xaFEA088mLMgZhP9BzpgGqsOwp2JehNpUPhgqR9njMUBXz8ozFzT5AWM0BzVTtefHbsf
         f5OLyr9dSIxLPQXYrNPFTjBYV3T4VEWPMAiTw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648997; x=1797253797;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
        b=YKwbdFolVhfZdkVCZpbgBMEBlO8LylWwaQgTQVK/SfIRLzi3tV0ensQ9QsRJlxxKtf
         at++px0HRFtvbpgOsWHuLqcB9989Mo2VCOVbhT3zJ9wvAwQLEXjZvfQ2G79q9GdBEUqD
         WmzNQW0XQWE58pZ20M0Nm55WDRipD8A0F287/4pN8nN3G2zj9LX7X5Go/fd5mzije2pb
         x/atoKkGGma2SY54G/4J39v9XIEhcZc16BhVZ8PxfPWCNL3T9hAtJBVlYnkUsSrpJ+qq
         91O+vcLt6FnysGYM4sWH3kRyXd8cZI8PUvz7O42j6gajeAE0fgd67H57g9h8xdAKfnI9
         S+Iw==
X-Forwarded-Encrypted: i=1; AL+hErGoPMCTcsF7G2mFX5Q+IyJ9bQL3pvuFZ+SRykAaux/LSIEkxZ9z1UV4zWsz0/i1AkBFy8nyjrnHyA+WcYzc6bEErg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Z5LOCdlbil2jJcf4bM6uRfSBVK3ntOC/S5emgjH9rshGS5ad
	VmhWR3aXMNmw3UmvXKoH7PoNMgYgKR2sW9OaieJfyK3rDSBWXW/SYXvr180Dwy8uDb3GbSKAXp9
	UoopU26uIYSc8B6lNrhiMNMs4M3QeShLsLki5bJPn
X-Gm-Gg: AZFdTZeoxXH15G2M/7+QHMVqyGso5DKzi00cCcNcpGrvDVAKlY2AeXS0juIADw7FqX6
	+TQp+qBCWuQdPx2C4oRSnnGMDzHZ80ILY1jGmkNIIq7LBKR4sClyCEHJ00Z7WmYnMoxUcQBmESA
	HNKRkjjqyvHgjSZrgrfk/xTVBl4+kxFfzvGm0USACvxe84YNpJ+ki1voowCnSWLJ+GYhm5jYxw8
	XCEqif93cqEAMcZ/GtlJnIPeGVs7vcB7x+UujznTRd+mNLd8NUMjY2+ZJVeCwfQG0VrSGKmDTa9
	YlbeL/IZVzT0Uqwf1xcMbdyK7mB7gKmfKP4n2ovM6UgAXPHh/ygh5UlVzuVJuydmZvdLhqyrQWA
	DgPvLbvLNk7utueV8ouytXOzHmi+cC3p53o8Ll8G9sMpl9o/W2Ro79gHhYkQ=
X-Received: by 2002:a05:690c:6b0b:b0:8ab:40c4:ed5 with SMTP id
 00721157ae682-8b660deb3e3mr37184927b3.111.1796648997158; Mon, 07 Dec 2026
 05:09:57 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126081155.501493-1-wenst@chromium.org> <20261126081155.501493-2-wenst@chromium.org>
 <CA+V-a8tqzDTbMu5375vub=DBHmpJWW2TvUGKfsuPf_gjpSuC=w@mail.gmail.com>
 <awgoaQTep07E_w6i@shikoro> <awhNqrbdy_pJ9r0T@ashevche-desk.local> <ujnzfnj666gkvu6zdpsqt7qovc65fnthxirlykeinjcgy6islj@ya35vuxrl4cp>
In-Reply-To: <ujnzfnj666gkvu6zdpsqt7qovc65fnthxirlykeinjcgy6islj@ya35vuxrl4cp>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Mon, 7 Dec 2026 22:09:45 +0900
X-Gm-Features: Aa3M54qhHjN2xJYxExT_5e_wx2X9_RL-O-7k6eGucJdkm_x1Jn9Xh-KSTUYqP0k
Message-ID: <CAGXv+5HXS17bhQ5Jv5Bu7ctqYSETiZcq0vdGDewmDWgDxoka-A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] power: sequencing: Allow desc=NULL in
 enable/disable stub functions
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-pm@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Biju Das <biju.das.jz@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 12:33=E2=80=AFAM Bartosz Golaszewski <brgl@kernel.o=
rg> wrote:
>
> On Thu, Nov 26, 2026 at 05:18:02PM +0200, Andy Shevchenko wrote:
> > On Thu, Nov 26, 2026 at 01:39:09PM +0100, Wolfram Sang wrote:
> >
> > ...
> >
> > > > >  static inline int pwrseq_enable(struct pwrseq_desc *desc)
> > > > >  {
> > > > > +       if (!desc)
> > > > > +               return 0;
> > > > > +
> > > > >         return -ENOSYS;
> > >
> > > Bike-shedding alert: What about the ternary operator? It is nicely
> > > concise here:
> > >
> > >     return desc ? -ENOSYS : 0;
> >
> > In long term this may grow to something else and ternary would be harde=
r
> > to read. (Gave a comment with my true love to ternary and Elvis in part=
icular.)
> >
>
> I prefer an explicit early return.

So I guess this is ready for you to pick?


ChenYu
