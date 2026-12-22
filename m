Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797913426;
	b=HxNrcXjFpQrb9RImQM4IaTLZrsG4QRAxo156pcByDBYrCnu9ZcR9hDyLPEAu7GF8aX3P
	 wvmo76G4uaMOyoanfikkKMMasU4EIgrJVpBG4Gd2KUzEt9NBTANiyB8zS/86OtZfw3dpT
	 CURQfOQdPXlbNYYCiQA5RoFytfGF/UhyEDe583PC80tdV55i8AcsPzseSq73pX9nkjnjc
	 sjHkUrUW0i6KjwvP+CTviY3C7+MNbFbQfI2LRnuW/6mi9AwnNWYJgf+jtmqHz6Od0K05c
	 PtKso7iT8JIZYoB8pfg43uX5180bjksJOANF1PRxGwNVDBWpKpOP9QcYYlzXHmi6Axg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G/bwrYp1cmkE8pH9xcNwlphEWUSGt0LdpVBtyg1MgCY=;
	b=fX8EA25k9IlXQRXChm9hgycuZI5qIWO12HDf8cK1SVYXwRvcVXq+BTX8CPwj9IjXzUcV
	 VCJSMnZKVGYJVT22FzXIHDw3vsuU/8YvU51VOXVMdfpHOe/IT642PkdW9xpLbKSGKePDK
	 IHsXQbX5nzh83HknVX9t/C6W+TxCPnAvF+7hhiK9irRkdgIhHoMLlRweAI56wgy6Szyc/
	 Zw/eeVn6s9muDI79VvMpsEBP6idhUDP0AFLx1NNVh5K9RocS7/g3t8ZeLIKb3SdA5Fl+B
	 U1U3RD9kGPU+md1mtcs4mONIbcNmd0TnrAn013dGueQuLuc1xhEQKopmq5g7uV5Kcig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsuPgRMd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E044F606A69C
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 04:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E044F606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsuPgRMd
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5361e313e63so3986771cf.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 20:23:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797913425; cv=none;
        d=google.com; s=arc-20260327;
        b=BXIosBbUVqG2BdYoCBMHIuemXUYYLgrFT6T9+1R/cjK5dkEUPgUU9waVarbmvquLV1
         PP0PpYHqkde1dEUI5sVG4MuEOu2hngBojqohgjr6obt4ra01dA/rezVSUrJpCkxIpoaW
         bI3h+PrNMpw2BkgKhboSCAdKHfNZZ3GkM+HyX/BZXu4R4BOw1QN1brFVZdMElx8cnc6a
         oaCvF85LK1B8YAsg2R8fRQG9Qs+AyjGxw+WaNhZ7RBR0VAiEezhd8GCwhFa5yH7Mdz4Q
         hpZvbd7qVWb/80MQUVV9gCz1jJk1+GTzm83+N4kdwPpC+NCNiwifDbk+1wpBnd4WbXDa
         v/rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G/bwrYp1cmkE8pH9xcNwlphEWUSGt0LdpVBtyg1MgCY=;
        fh=RO18/XzNnU5/iaKRGnB9s8fVaRTr5An0m2Zej+Zqi5Y=;
        b=L3sZHlF7KGyRyGDDepNSTbYPgzuMCMEe8jA/aBlSz25qbYGAAxyf72ZBuqSCyPO1xh
         blDfhZnfSrNW/IXSRqr0jU2bBhCIzqUSqj1OUMTc8L/ez+hr7uBtR9jtZAmM3niGIHPP
         bHKcZXOYD+QDU31sII7biDJ+OUtgEWAMVBAwuAwzHuArp+xCitYPcYJRLCseqWXgS6uD
         c3h2baKKj6WhjeYu7RXT7SlLYDkMgubo7chIYg1nbqG7MXVbS6N9kWYFzpROW/4p5CeE
         cSWvJFg7VuOCSv4mNLDEkrArOW2fMswc4j8Nm3tjsTH9rZf5w6KvKAihJ4M7ORQtrB37
         u1FA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797913425; x=1798518225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G/bwrYp1cmkE8pH9xcNwlphEWUSGt0LdpVBtyg1MgCY=;
        b=zsuPgRMd4pIwAgDeRwSxzRw0U0L5YpBAqGBUn7MJAQdeU3hFRkFoxo0bg9tA+KFVhc
         1mGP4fRQnFUb9Jxzu4NJiW2zYpSVfo9EfZ6ivc0veZBXmlJ5JvHHG1ODM/If0SGDgSvO
         4eUpO9eqsSE+0KerXGfnmv0Zko5kxtPI1ppe4HRXSRYI1h8rXF9AF68D+kFyQsGGoPgI
         YbjBuKjmv0AsWe7xg59SqkdwtLpaPngcS4XZC2SrL5xgKCJWmYgFKsWa6Eodiu88ruhC
         1dFniqTaRVRL1X2zny1hNQ1Zvt1WmusqQa4ojid4MvcO7Y2QY2xT18b492NlQXCNR2tY
         H0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913425; x=1798518225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G/bwrYp1cmkE8pH9xcNwlphEWUSGt0LdpVBtyg1MgCY=;
        b=nddyPOQ4+yWVOyRuvkRCoFvFu8xWJOqbZ2T5Hq93jfGkotw8B2uhWFtIxSKz3goAJP
         6TrPRvUf30goFNu0P+AZucJBItuBaT6y9ee7xH4FFceM682ZiP9+/2UgI13gOZm6Ap8h
         TDJ5rjUAB+Lf6q4OhHywXfSW9w6drzH+dsDeAZMEBSHNgVSYgj3F3AhOZx0Xu6UJMt0H
         uWVNq7rcH6zdiJdu/sOMCssc5HFOVWnXrEFxhJTChGvWG/K963wEXHrYqoN5aMOqCN74
         W6mnP7KBV/Ln2IJqRFDkTGXd/HGnThsPqfZgySgh0kYZIjgpJL2LtzR1Br0P5nFFMRq8
         ja+A==
X-Forwarded-Encrypted: i=1; AL+hErE6Ygc53/8jZvrmLarbniKRIlgvRg1qdvtQlCTljNFp/1BAljNAcplhuTxD+0QD4WmPWh6ZvBYak+zt5XJla3/tgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEr5/ozDQEohoqtRIopb45LV4ippZMaz+x1ATJ3+LJxoQIPZNEE
	LzslCJazLZp4bnqQP58YCIODM6RIraNpCSpNBBtVFZfAJO9wfL0tMFEGpfpFzEmyJjuov1Ts/nH
	QbSLFiRMeIk6Ev+AHWg5TCvRO/eMwkAvyFsiWOOM=
X-Gm-Gg: AZFdTZeV9/yVmPhG1tJJiExNKwEsEmHmG+H3hDKtqyi7FyS7s84N5zE9JJ+pbm0hzvP
	e3KHfWBlMsHZIedEyhxdXt7qNc9HT4oJzynPYcdu7mbT1w1ZLNK+dl9RkcOagZcFlFQ34Kmj+Ad
	4a88uga59Pud4lRdCAoJ2LjMuWniBvl6qatgIubnY2wRmmrYBFnYx/5Ff6wutWAzdmF+C8YOn4E
	wn+e6HFY97H6Fgmhm//mXYQHmnarmvZKmMd/BPTcLYop7hg0KiKy8TICG2EFtnBVCKHaTC7eKDj
	wsX+5ez+2p0wygngJe/tiWSma4rE/CkpqExhJDRizVGQ7g4blTMmE09R7ZxuwbdynsCSI124QE+
	fut1d+v6G7fKC5Te+d0xrrzSsSOUL0xVWCTgFNb5kscZi2QKpTgcp386rwQ==
X-Received: by 2002:a05:622a:341:b0:560:82f8:2a64 with SMTP id
 d75a77b69052e-5608f46c43cmr18627521cf.38.1797913424727; Mon, 21 Dec 2026
 20:23:44 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato> <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
 <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org> <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org> <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
 <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org> <CAFQZb6Je8QqJqWJzMLg+tVCZ9xof9MXV5FsAv16y_82XCBQMqg@mail.gmail.com>
 <ayJq1bgU1gglT0aR@shikoro> <8d488613-e3cb-408a-9356-625d390927bd@mailbox.org>
In-Reply-To: <8d488613-e3cb-408a-9356-625d390927bd@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Tue, 22 Dec 2026 11:23:53 +0700
X-Gm-Features: Aa3M54qhxUKjvki2oudfIvylZ-dAuEGVbOI9jM4RU-ex32ufeXQmtf7iLR23Ta0
Message-ID: <CAFQZb6JDokqu3xh7BJQm0p7T+1v2kjqdxAV4Au1zpvhvNYwbVA@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wolfram, Marek,

Thanks for clarifying.

I've now replaced the Bakery lock with a dedicated MFIS hardware
spinlock (lock 63 in my tests), shared by Linux and the R52 EL2
monitor. This worked on Sparrow Hawk.

I've prepared separate RFC series for MFIS and remoteproc. I'll send
the MFIS series first.

Thanks,

Duc Le

On Wed, Dec 16, 2026 at 8:15=E2=80=AFPM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/16/26 11:41 AM, Wolfram Sang wrote:
>
> Hello everyone,
>
> >> Regarding MFIS, the issue is that Linux and the CR cores share the
> >> same write-protection mechanism. A protected register write requires
> >> an authorization write followed by the actual register write.
> >
> > Yes, this is sadly cumbersome. Later MFIS revisions seem to be better.
> >
> >> I'm using the Bakery lock to serialize this sequence across
> >> processors, including the readback before releasing the lock. On the
> >> CR side, the lock is managed by EL2 rather than Zephyr.
> >
> > "the Bakery lock"? Is that one you implemented or is there a hardware
> > based one?
> >
> >> This works in my tests, but I'm not sure how to establish which
> >> firmware components may use the shared write-protection mechanism.
> >>
> >> Wolfram, do you have any thoughts on this?
> >
> > My idea was to define a contract between all components that one HW
> > spinlock is used to serialize the write-protection mechanism. Getting a
> > HW lock requires only a read, so I thought this should work. For U-Boot
> > and Linux, the special lock should be described in DT. For earlier
> > components, well, you just pray they keep the contract :/
>
> Note that on V4H Sparrow Hawk, U-Boot SPL and U-Boot are the first
> components, so that is a non-issue.
>
> > I never had the time to implement something in this direction, though.
> > So, I am very excited to see you working on this!
> >
>
>
> --
> Best regards,
> Marek Vasut
