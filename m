Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796271859;
	b=fQoahd4ViZTuQ/jyZP1XLsX0hLUn7JaL+LBwJS/IBOXNEhxWGkSrtDQJXmRnTYc15jND
	 UqId9JYq90QIOj9e/sIMPfPj1qNN7H5uPqYCiBaKANP6GRQPNOhqXCa2J13Asv4PrAGiy
	 o/aN1WdLk3ZxWuYXo7YN1S6J/Cffq9m1dx5nlzHAuReWDNIy1/zF1lJBH7e8h6bm1KX96
	 1d/yX9XDRQYb8Yt7L6fmY8uibETYEkQmZT2C6uSD/o3iLiODfQFoTrltFpy90g/PGSBhz
	 je/OSGr4M4VgYyRqC3KWRnyh2iIGZd/ylr5EzUsG37XwkXU1GgcIszI0NPS81sL3qIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=uiSblthaD9lF+HKVXSFEkCaFSE0+DBNnbYC6X1T6Tyc=;
	b=3dTGcR6DbfSXvo7gnSomKys/c0X+yS4+AeCbAZqd0CAxIdkFeH5VKsYJo8eaZ0IMppvA
	 l5TqBHCM8XIwcoqCGWs3jmfsY4c3STM2JDSEGrFTNiXOyDkCudF+NRQ8KdjHFcv+quMxr
	 FkZB99GEyxiY4hndllYUE79ZkFewvo2S6x4vSPs82c5xRAP364+ZsfzDZtkg36k3HH0Of
	 mjs55HjWGy4QLXyVL3ckYRWTODK9flvt9INShiz2Fxwbhp61YTo9XMaSB1AfQad5GAHhw
	 0qwgeReM8QsbJ6dx2VYdqHOfSCo21jKRVwEeoJA6MHTvtRGBha1EApP6jWKXcYJuh3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="usK/oKvJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D78606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 04:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D78606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usK/oKvJ
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so119232616d6.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 20:24:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796271858; cv=none;
        d=google.com; s=arc-20260327;
        b=d+YO/Q8GFEq9tVW9CIhVQOq7cfKxLdUPFkUYXJA5NGwJxiXyzUn14/Cn4ox3NsPj7g
         gP8e44ke6GMcr/geZhlT03e3GESwwU3y41OM06/0gaea9uLRd3Vx6a8Lj9df+X8/vo+8
         UcDIM3nNMD952AYY5Rzyi5rH7/RG85SzS9P/81tQZqiTNYK0gi9y1199osyfvfLqpafV
         ARqfnmmYYtTWSSnKyB/chAIvh9lKqlC7kgnPw5P4c50ZeSOAah/b8YeOai7jcEEfGKPK
         YRVyqKBXP0OAVzO7gIJOwq3V9YS5nRrKvzbtTZm800Mb832zAs4qU+elQSpPZDMEqhGf
         sniQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uiSblthaD9lF+HKVXSFEkCaFSE0+DBNnbYC6X1T6Tyc=;
        fh=q/DaZKhba4kg9lUiActKrKRM+82L+xyf60mZnYD3iuE=;
        b=LT6Seg84+Fa24+zk6vCB+0ptE+CooSV+TcaY3Xj+pJXreHMbJ1n9ZnsovuFcwqDES/
         TY3u2YvO4n/gR76CxLMS56HHRd1WGAG2sfEKmV82T10YUHs8qynZpF1XurAmHlOF2hsS
         1fPlX4QSjCYucaWB5t9Hdd4sbLZsxD8qqgYsNLGzw5RotHmQHVcoQI1fC2UZECPjzVAO
         WbaWCMxdGF1PH1Ah4JBp2TGJwd6pAgusvBxDDuM3tnAGi+kc8Qiq1xgr7lCrZlyavJ8z
         hosM4ILK6D+BHaQ4MBk3M335w3s6D6V+RF+SaRYiH9eDy77+gA3amgKuB7BzF9SM/PO7
         yXbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271858; x=1796876658; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uiSblthaD9lF+HKVXSFEkCaFSE0+DBNnbYC6X1T6Tyc=;
        b=usK/oKvJrywdf7A9XpheEz/A+EaFtLeXqYvQ5gvairN9vVtVqNMFvHulJ0axrduD7B
         orm4irERerID/FLNNtMP8XPKgKmQxoouu/vji0eqQPUAPmQljCluDmVkJ3Oco906+jXM
         LjxX9hvbOXHTUByN2HZAYfoZ64pyY0UovtvrT2w/POoDInUpnhvWGl/1SnjH7aWe4n3h
         skxlRZnxLhe3/szBIsD0ttxT677V3zY4Veg8H5vND55p+WcmwXU6+70m3UWrITAUIfOp
         GgobkXSkquU2Y/cEJTQKmiZJZLrxuB/IscuPjKOnDFiQF1YwY2V7tNQepCG3Q8TsQWKR
         H2Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271858; x=1796876658;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uiSblthaD9lF+HKVXSFEkCaFSE0+DBNnbYC6X1T6Tyc=;
        b=GF1bhIUN28igS6LtgJYhPggLCDc7TilVRg+azLaC+VUwEVZ/CJvY/JaPYrStk6atnJ
         x7y6U5Q7T7rq9dDXX+Siom0wV3HBtajhzCnpxWlSudtre2xn1KtJ7dZJZjFjJEqeiqcJ
         oojgvOC5PRXw+xpfdfdFENjje6jzQRePjK3zq1psQHNDRr9xkanUCME/WULqe4fR2hrJ
         /9hRa5u0GrkPb2cWnlEuH9H9sH1oOoMhD8OTE60TyqrimpPs6weepRSMEzAR9QoPLJzv
         NwoSSzs8PShE0dAzVVfjMsozBlV1/flY1+/sgHlgNJ35iEIFuZE3218MRJ+b1oRaL3OW
         kMuQ==
X-Gm-Message-State: APuU4Z/8yro8/q0xwgF2qXmDP7FM+VyQcP1aniEPJLtlV+sKGkJaB0PG
	6NePRFbWxxkYpDCsWZFE0R715Zg+5vmOES1/Jboq/ZNBFjCWXok+VzKwLKA5Rx+fDf9tuUrEiOU
	t4yMC5QWCVTWu/TCiRKDOQRjtISJnA8YRZNwX88M=
X-Gm-Gg: AZFdTZfwx6AHGxYzsL+71Wm1g07+n0oVTOv5sTfPxpERip+agZuikmtUZ7l5Y/OBPSH
	0hxmFPklNgEHITxgWCWlhb5Qbpi+1ryN6QH8c17wilr8uap2OvVQSJkKgWIBIeanzlMsqq6TjZ+
	QK2gJOh3tGlQY1tRhYKuSoKrAnBT2Z6Tr4KDHAquSnhRBifnpB8RZOO4vqeTj3diaJF8FFwrQKr
	5D1N3PLhz1LSfwtf7fSliCRjQ/GYaNnlzTiVMtRBPgb2E0L+8tzbpY66XZWbsw8a/2HO/PbwHbt
	gVETl1P5pjQMgCCowjT4nx+ZNXjemzauJZM9fpjFZ/0fke+cwV3IOih1zIlWWuDS+9rqzBvRwtF
	mxpM6VJoyZMCDmhm1Wx/M6skFSnUE0mTzzN+B
X-Received: by 2002:a05:6214:4a83:b0:921:1336:7615 with SMTP id
 6a1803df08f44-92134bc6c38mr786575636d6.58.1796271858085; Wed, 02 Dec 2026
 20:24:18 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Thu, 3 Dec 2026 11:24:20 +0700
X-Gm-Features: Aa3M54qE-W1dc9s1AXgljBwp3rmvC-qn3zNokrQxryVJT9NGR-Hu7Ue5G0qSP38
Message-ID: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
Subject: R-Car V4H remoteproc and RPMsg support
To: linux-renesas-soc@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com, geert+renesas@glider.be, 
	linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Wolfram, Geert and all,

I've recently been working on IPC between Linux and Zephyr on the
R-Car V4H Sparrow Hawk board.

So far, I have managed to get RPMsg communication working between the
Cortex-A76 and Cortex-R52 (RT0) using MFIS, shared memory and OpenAMP.
I've also run some stress tests, including virtqueue rollover and
backpressure handling, with good results.

Currently, I use U-Boot to start the R52 firmware and Linux to attach to it.

While looking through the mainline Linux source, I noticed that
rcar_rproc.c currently only supports Gen3, while the MFIS driver
already supports V4H.

I'm interested in extending the existing remoteproc driver to support
V4H, starting with attach-mode support and reusing the MFIS mailbox
driver.

Before going further, I'd like to check if anyone is already working
on this or has plans to support it. Also, do you think extending the
existing rcar_rproc.c would be a reasonable approach?

I'd be happy to work on this and contribute it upstream.

Thanks,

Duc Le
