Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798707670;
	b=HnQDlKEbJUfwJDztKkQLsu5NgM7VKRTb605tqA7Se+k74ULzCZpVwc9FDrbW7y3jv8gL
	 WSV3Ywsii//ISKP5bO7vmYZFHrs1GCBzD1wu5+Nm1NtrRTDObyE6QkzwEyRNLark218jF
	 GoPgyqYaOQFEfDwhawMGU0LUfXSxHC5vTuqYxIYqVPuxWnh0DIrPdNBtxzk2rLWnUg7Q1
	 yRpfRXruCbqmyJimFUMPY80vy+vmSbFXFnu9QMzJTcpE1LHSACjdJ1nms6o6jfiNYd8vk
	 CDQ0Wp4tKwfxTwyq0S+7o9+HvGhLvnheQP2cwik99yeM1Rpb+2DnbVYmjTswqZ/yWDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qvwDSt7kETPpKkG3e0A05KuVMJOB1T/Olr+SmDU0caQ=;
	b=XIUfFZVNEPiavk4LkNOhKdwkCGu/Lsp6JePEMHMfNCkYgc/Rz4gIY5mPVtMpWeJgvZxf
	 yEeulxuL9o1oQ/D1j4SWDe9htyZ9Zlaw4myHDZzZw6sLM8vzXRNm4/OuGeDIHaZ8dSzcj
	 pRTVBO3rLYM1WqUEthIzgry/ANuZyWvxirzYolHdWrVN9e9wNQ8vwf1NhM+isEwdYPE/x
	 uM7BxvRLkIxT7ORybM1PtyA1iFINBCgAT/LVbftrlK2PimV8se/N+tzPWky6CPVDXlzy2
	 jpEuqQoxsVbfCJhSk37LxJLGTW258IUob5QwkYOq02pfUtL37AxVApq9QCEtY65UStw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjvNo7Lp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60885606A31F
	for <linux-renesas-soc@vger.kernel.org>; Thu, 31 Dec 2026 09:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60885606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjvNo7Lp
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94b0803169eso861038985a.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 31 Dec 2026 01:01:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798707669; cv=none;
        d=google.com; s=arc-20260327;
        b=i6KMvg97Rrlxilz0zTcGFFDF4mV2pYWyh/xak6de68ZDwuarZHy86hv/98JAK+8ouc
         oXTaPcl9I+7lMiQbiZ9L8u7ESZdNAmwDOgwV8NhBOifbOJThIGpemXVfN9g5x+toiNRJ
         loa7V3afeF+lgly52qWvG4r+plqexWpp+dI1ltf2N8ELhMALsT/nAsmLhfc8Smhc4xyB
         g5HhBEKnOHIAMXDrvPQpzRffauFQisEhYdAwQCW9Jgub3fT0mNbNqthHhW7W07A6lz1e
         kfgaBiFFEQoNndEBhlCZ4ZFZ3rD6TBJlGzY+MCMy6EfA7WSBZbJO+JKq8GvtpOyvFT1W
         3UMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qvwDSt7kETPpKkG3e0A05KuVMJOB1T/Olr+SmDU0caQ=;
        fh=NUidbk/l9mddKIPWRHV4GGBDqbPkbXVdz6gU+JnBUMc=;
        b=gs1SMvKPXc7xUyJopC7seoAlmvk7KkjS0vWjLb+/cYyXgIbvd0DmRwpI+sUOKfl8mO
         p16NWnsFo0e33XbIsQDDdYYqDtNxIb4C/9D9iXFIp7DCaDZ8lcAJz328S+Ig4HR4l4TJ
         DE5YpL3M3y3SxLMm5HoDjol/JThWOkCFlgT70wQBhbaUq/5XYC7c4Z/YQCUjruUyA7My
         /i3phJaa6flEQSmBR8q3gL2pRbSht5JNIb+puUCSeAAX3858fHSA4Vv8gobH/JW4Mz4C
         YUjlddnsWzicGUbU4lo3fJQKabL/9elgkCuaRbUvsfJtBnbJgVV00flgMekmUKaxMs2V
         LkZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798707669; x=1799312469; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qvwDSt7kETPpKkG3e0A05KuVMJOB1T/Olr+SmDU0caQ=;
        b=JjvNo7Lpy3FXuVIoOREZgJkPwveL3a4YhIYOURVTpqOie4XbGFS2R6ccvvl7kH8euO
         P5XPZa4OaGR8K6IXkoe9tc1HzX7od5h+QJCD/kyi6c6o9vH7jT2MnbPbzJPMeqWxp3Fv
         P288AwRl0fdRu+VOWsPxUjABc7NWgJEAD4ZaqwdaO4H84231NDdQl8BBLgbvJ7DM2UCv
         +4WH21V74zorXxZik3QWD5cG06FQtnva4hsDLZrLcg5cj0qc5cff/+mDaTRPeQSlmQsk
         G5CpS0vVsVkcRIMMlckKiYL8dUkYYWb2NkPmhNoX3wGj/uemVBlZY/UiwTgogavFa8nu
         aHAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707669; x=1799312469;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qvwDSt7kETPpKkG3e0A05KuVMJOB1T/Olr+SmDU0caQ=;
        b=UR34fzJ86SoToRjbCepFHV2jf/ybMSwvtf7PAp30r3rx0u06lpBjpJgGG1qjl9Yg7s
         +vzS5IkeJQHZEhu0w+c8DOWsSWNtW7yu/k40J0gN6RknRpAQO+DSyx890VZjnkFgtKKe
         378PKsTsXgv+H2faPFGKMstvcKUuU2aw5wmkhe7c3Xz/m1ct/BXtKmIeSzWHdPRRc5by
         Spd7COPYoD9YYD2fHOl9xZ2E4s6+W31XL0qspeRuZe9snpVtTj5qfOzlFWIIJ5urb4X/
         oW+YKPL7KBbw7m58cfhXRcys4Q35oxFUeFSZ6bBsoBXD7rs1JiD6YMfL/0nLctfUPO/L
         MdmQ==
X-Forwarded-Encrypted: i=1; AL+hErG+IWLYfmAWhpiqaXMyk5WJhVtLdkxNleCNk1r1z5razd9jRZDEfQ/N+qNISfiI/L0AMDjy7fpCNK6z0oDpVNx07A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfL4+PrQxGDNWbPfnh9CRQv2iGztcbqqxT5eXun1N7FOxbxg9N
	jhmyNJahP4YAbOvqslN6E36MAByAtiLJ/eGdVYtbekH97xjj0uR6WW5OXxQdGq0+kZyD6LXQRMU
	2k5jyvA50qKlI/pWMJvxQIG+PJiNlF8c=
X-Gm-Gg: AZFdTZf3Sh91AkBp65DH793eT8ku9s/AwpArbpaznbfSgouWscmeNAyFavSQ11a6cFn
	ugaE+sFzVjyxyuo4YHFRE+W/UCD/lvxyPL1sGcgx/LZOMYIq8LPoeZskzG2vglDr7fF39427J0v
	YEHeSL56mv7QSfveyfW1+2MRNWF3DyA4+JQg+ux1WhE2LPvH28KuGWyOKxLUN2qYkoejqDq1ZV8
	0EO1qm/KjarbiupoA1G0PqShpXLMSA7zFMJvJXkswyDLMz85J3vK49UNG19kBJIYH8pQLNASXex
	mqoU99sqV48/OLZ2HM3uD58Qpv5d4JQugB6JcenBpULotYs2WlpXI+AMeKZe93bbvOcxcMYVvWz
	5KBWIkMU6OiG92v2cHDyEMWH0VnrVKDIjojbWmSmy8QuM73NwX5WZSweBc0f9
X-Received: by 2002:a05:620a:f03:b0:954:1230:ead9 with SMTP id
 af79cd13be357-9562b268451mr5359464885a.19.1798707669237; Thu, 31 Dec 2026
 01:01:09 -0800 (PST)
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
 <CAFQZb6JDokqu3xh7BJQm0p7T+1v2kjqdxAV4Au1zpvhvNYwbVA@mail.gmail.com> <04b1f2c5-0088-49d2-a443-6536d50fcc1d@mailbox.org>
In-Reply-To: <04b1f2c5-0088-49d2-a443-6536d50fcc1d@mailbox.org>
From: Duc Viet Le <levietduc0712@gmail.com>
Date: Thu, 31 Dec 2026 16:01:09 +0700
X-Gm-Features: Aa3M54pRnJ6yLom7fuauLpSOCa1ytRJwDEjl4kneaXs8S_fTsnnAZRa9ks-pdLA
Message-ID: <CAFQZb6JpCbG+qBQgStoR9y8BiApDvVHWK7BfPD4WTreeY6xpcA@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

I've posted the RFC for MFIS write protection as a separate series:

https://lore.kernel.org/all/20261231084155.39401-1-levietduc0712@gmail.com/

Thanks for the feedback, and happy New Year!

Best regards,

Duc Le

On Wed, Dec 23, 2026 at 2:59=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/22/26 5:23 AM, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c wrote:
> > Hi Wolfram, Marek,
>
> Hello Duc Le,
>
> > Thanks for clarifying.
> >
> > I've now replaced the Bakery lock with a dedicated MFIS hardware
> > spinlock (lock 63 in my tests), shared by Linux and the R52 EL2
> > monitor. This worked on Sparrow Hawk.
> >
> > I've prepared separate RFC series for MFIS and remoteproc. I'll send
> > the MFIS series first.
>
> This is really nice, thank you !
>
> --
> Best regards,
> Marek Vasut
