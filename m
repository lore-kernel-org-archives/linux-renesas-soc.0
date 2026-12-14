Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797240992;
	b=yC1jN4itED4AWUgpGEyJUDPyr8ILvPgYv6fzaxMTi1rtjJc+wbuku4pQ/00W4s2m3Mix
	 x/MFZG3GRLzl+QdcCckfnrFlhuQXKIPp5xBu7DTgx5vtkTGxeX1Anln0jW/MEtywbaIbj
	 DcU3wT5z5NLHke9f1Tx6Bz/bi+ruqv8kz6vvyVV5EpkVw25gsQr9VvNrsoEUMfqfR9M4d
	 QL2ojRMmHcNiSAXgC4WFOUGdNNRhAAc1zVayqYrhYb39AuMjvwlh2vDWJ+WPOtCOjXz+s
	 ywf9ifCXIvulkQLh3lHOETR+4lFLbIUekqtQEYpW6xllZw8bVzBh3JOmIK8j6xvXssw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r2NbT+fXb+JP8t1VtYz4OSPlyvsP99G+xXnMoqMQQV0=;
	b=DqO7eeit/H53G2JzJwjyatNi+2HTUBApKMQ8Hr74AdmQ3vMIYXlDcKepiINMzT+I62PF
	 T6InB2WyFjaXuvgfI8JoMaTD8RIxKHBOFDa/lBwQ2a7xzaA0TrVrg04N0z+JkN0pyEBpR
	 Lq79u6Tu1LlthmcOoff0edGK0jkDeHahVP/ynEZJ3wMMv2dLW0crcDWN60RA7Z+Xkbbti
	 eAiylnmdbg0OnbD3YacLSstf4xyHCqV6JRO91ISopKvr8hkEmthHGOhWKHufb5jZQk6Hz
	 2LVcO5y5CRBmOWSrRW4l/znwdHQN4Wmkly/0eFyykqYHAc0pkvYCTIOrt1S7CaX7NHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NdQ/lTUn";
	arc=fail smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A54606A6B5
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 09:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A54606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdQ/lTUn
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921d1820958so34038816d6.1
        for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 01:36:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797240991; cv=none;
        d=google.com; s=arc-20260327;
        b=hrIQJMIFi3UbX9Khp99kups2/Ii2Ipg5ZreEh4viZYhxFp4v30G7DMiq7/rKAlg5vL
         6cVzJq6aXY12N0LPgyazuCoxO6A3U3N/Jc0PR/Z8MzHYx7VhaD8kcvKGq/RKUsyran7M
         RsMJW7HCvAX2KW5U45dlEX62TYSxyKh2HI/BUTdUUArhvifqJ1Vo3PakIdhRhNFDYBJA
         DdPSbR/yOKPg7EyzW6lEf64053MhTaLWw7+4N7Z4j9/WLKHajEvkoe1e2j3U2n5NJXXO
         YxxXsKd6Ha4AbIBjE/qB47124yWgu4FthVSBMX0LJhAB2PsBXsOfqtH2IxnRAb1Wxws3
         pbDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r2NbT+fXb+JP8t1VtYz4OSPlyvsP99G+xXnMoqMQQV0=;
        fh=wEPHErB44xEB8DAVgnSJ7j5rChPFaCJoInXJyP8j0no=;
        b=aWUEQe5u2JFls0V8pul6LVPGTY0cX3+vgoiGTU6zFb9s2KMGqJIXPZT7XY+9qqEMdc
         uXU0mhb53Lb1Y3nbDwRFTXmHECZLJY3J8wE5hROZrcQp3qr0rJh44UnyZ/a18UIxbc98
         f9Gj/bPRk5bJH8tNcB2ddT950715fRKn1FePwBA95S6pfnpe83/f4CzTohH0pQU/SxP6
         SZTX31o+BhcUKZAcb2HlST58iCFJ1XkQq+OmxkiNsafCosOqYRpNFsQZ7Or1tFiUlIxo
         FHsu5+1yIgvh+MoIgwtFgbZ96NNBYnpO4TQaVTFLEnDTAtfL7wSP/RMMuhSrmfCPjhFa
         YgCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240991; x=1797845791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r2NbT+fXb+JP8t1VtYz4OSPlyvsP99G+xXnMoqMQQV0=;
        b=NdQ/lTUnYDHj1t1jRc+f/DHfG0+bNWvqUPFWwWRvTip/B9DRqsRhM9z8YQTDIUDVu6
         nW1l9CEp8Aj7Atk1qIjwobJBkRrXXQujFpBLUHGU3X+CFLjv/jfbMX02V0i2QfA0jRCv
         dO298NcECWjcfy1+polRYjfjjISxP/rXeFQuAgBPg3WqLVPoNrjxXlpT8glzJLaRVv4q
         qePx84IIIltxHwuelLfSkUrmvFbRyS4BoUHthjA764oKVz6CUBK7nKqiVFLnAQKS2ttT
         J+EGODWg9r91yoeU+BNEI+SvAfUkpYaNKCgBsql8KcGSwo8ttrSSlOrp81wnvbwRpRh0
         CL2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240991; x=1797845791;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2NbT+fXb+JP8t1VtYz4OSPlyvsP99G+xXnMoqMQQV0=;
        b=ILYj25egB97JMR5rOy23GZJ/3EVHnbvkhzZ0xVrhuR41RRv7MNpQqnMP4KBAkDSp7q
         BAau6HJod5FUnhUxpkVe6OiNyK8gqqCI4k+lVCIQjW/L8B8EaeVtsfVkVZmhK3mHChJo
         DVfa9Q/ppQMExG8X8BeyCKvJZ9aGXwCOEVSjSBp3r/FKOwJtcKfRzbCSmKOj9UUCejSI
         tfuPdhv5VrbSS2oUqqRe9LQrFhp0nOEUcRIV3XdaZVxSzshIfp2/9qSc0pIrUZJFOMic
         VAnv8A8k8LgWOA5NmkAr3BwKduVmO2ISrOVGfLPKg/NokOUjoekSQOgktCRpLeVPkQlG
         T2Mw==
X-Forwarded-Encrypted: i=1; AL+hErFi1PzCdYr8q7yWxiOpvf+BZ/sBoSMkugBMOxae2jS6x4p1bbA12okvkeJVtFvvwVIO3vtqSIwGSsd/PpL7KxEWMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0zNY+LDHjsw90QVs+OIbXYy9o8tZY6EH8fsG3yMpS0kN4gdb4
	FbJ2vqYMKp0uyU0lroex6xT+qr7FvoyIhfaDFKl8OXHbRABOhQhRptxzJaHHrptAsjMLC2yJn8N
	PlLacUTBDvAT47U72ndMrcwdLFlftLxA=
X-Gm-Gg: AZFdTZfIyHg5xYCWpVIgagTC0woU7wnU1pCJ2bih3stSl0Vazq0hYBMVEv0J2XqZmEk
	OxC53M9wnVyAAm9ircesroW6dgFQDRT3W6EDm1Y7xIEKO67E1PAhZOA9LJ0E7FtW/BwXZx3YY0X
	Hko2fKlPdYN/MjjZh2lXpW+rReOYkBqybZZcR9dZ4Mx9CAHuqCqf6YtmoTCBlHmJg9XeODvV/GC
	5kuIPbju7Znes00iEYydqo2aUnR3MmH/xg8YqsU+MZWyfKI8sReFG0tLFfqK5AGfZIDPYdV0+x5
	Bi+toAgr5gJE1sdSikWeU9gypKrSXzT8MY5WpQvM91fEnVDBkBfwZqp96yo2ttapiGQOOpgwVUt
	VJ1r4fi8yCfrJaM7IrGFqCn6dGH6FNMdyb7DcJ+zbulPI53JUoGzjuOTtCw==
X-Received: by 2002:a05:6214:5344:b0:923:f09c:8230 with SMTP id
 6a1803df08f44-923f40e9459mr129515126d6.6.1797240991408; Mon, 14 Dec 2026
 01:36:31 -0800 (PST)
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
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org>
In-Reply-To: <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Mon, 14 Dec 2026 16:36:38 +0700
X-Gm-Features: Aa3M54quJX7TJ7iK5R9hb-Zp_KeNklgiZIrus-uoaG2pViDmwbGumFbhuPocDLI
Message-ID: <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marek,

Thanks for the suggestion!

I tried this approach on Sparrow Hawk and it works. The EL2 monitor
uses its own physical timer interrupt to handle requests from Linux
independently of Zephyr.

I tested this with Zephyr hanging with interrupts disabled and with a
kernel panic. In both cases, Linux was able to park and restart Zephyr
through EL2 and restore RPMsg communication without resetting the CR
core.

What I'm still struggling with is the ownership of DDR and MFIS.

For DDR, I'm considering static memory allocation through
reserved-memory in DT, with the corresponding reservations respected
by the platform firmware.

For MFIS, I'm using a shared-memory Bakery lock between Linux and the
R52 EL2 monitors to serialize protected register writes. This works in
my tests, but it assumes that all users of the common write-protection
mechanism participate in the same locking protocol or are otherwise
excluded.

Do you think this is a reasonable approach for V4H, or would you
suggest handling resource ownership differently?

Thanks,
Duc Le

On Sun, Dec 13, 2026 at 1:10=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/10/26 9:43 AM, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c wrote:
>
> Hello Duc Le,
>
> > Thanks for confirming.
> >
> > The mechanism relies on a small resident monitor running at EL2 on the
> > CR52, rather than stopping or resetting the core at the hardware
> > level.
> >
> > The sequence in my current prototype is as follows:
> >
> > 1. Linux sends a cooperative stop request to the running Zephyr firmwar=
e.
> >
> > 2. Zephyr quiesces its RPMsg/MFIS communication, performs the
> > necessary cache maintenance, and enters the EL2 monitor through an HVC
> > instruction.
> >
> > 3. The monitor acknowledges that the application has been parked and
> > waits for a new start request from Linux.
> >
> > 4. Once Linux has confirmed that the application is parked, it can
> > replace the Zephyr ELF image in the reserved firmware memory.
> >
> > 5. Linux requests the monitor to start the new firmware from its entry =
point.
> >
> > 6. The EL2 monitor remains resident throughout this process, and the
> > CR52 core itself is never stopped or reset.
> >
> > I have tested this mechanism on Sparrow Hawk, including 100 firmware
> > replacement cycles per CR52 core (CR52_0, CR52_1 and CR52_2), with
> > RPMsg communication re-established after each replacement.
> >
> > One limitation is that this mechanism requires cooperation from the
> > running firmware. If the firmware hangs and cannot enter the monitor,
> > Linux cannot force it into the parked state.
> >
> > This has been tested using a separate prototype on the BSP kernel,
> > rather than the mainline remoteproc driver.
> >
> > I'd be interested to hear your thoughts on this approach.
> This sounds nice, I have but one question. Would it be possible for the
> EL2 hypervisor to directly handle the request from Linux instead, so
> zephyr is not involved ? In case zephyr crashed, the EL2 hypervisor
> could still tear zephyr down in case it received such a request from
> Linux. What do you think ?
>
> --
> Best regards,
> Marek Vasut
