Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203077;
	b=ijzl+mi4klIs9rJrRKdNPJDdCzX7GFgdu9WZRaBdkAb2HROwKq+KYvS00JDEiruJohio
	 rRHgRxlqYxXqrL+5BofSUmSWsGuFbZM77NAb3t+APFt3Ikw0PxuF+63HEcssDrK7X4Ufs
	 ZC4MzSLwYEbMswkzErbnczXMjuKVhRpCX+Mf+MWvCqp3rhDFW7+cwXWGLcPuUYy2Rm6Vm
	 xQIchC/tMJWHAyx2ne4A2zs+JR5yt+0PaSnmaIcEslanL/L80uMbiYevmlLGp4dx06g6u
	 uBdj8dVfkWHHdyPhNTwpGJOZomxywIZh2wiqjPV5NkqnU8ra/c2hb0OFC9F4OU+ApLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
	b=Y0iELdPuCbW26yTIvdTWGEpiARitOvmv36iE0qHj4FES03jDF+O8zjCk4uVCE2VDG4K5
	 cg5Cv16e0BC3JHc7YIZOIJC8ffvPHAAtX124F8XMLCgRahClyOQMFBkUW3cfNvOSR50ca
	 2+pJCw4yA0op+Jv+AoWY09EOoTJp1KgjH8t3/0Qk8s+SIi1v0qDNK0stBl/Z+myUg936l
	 yUpAn/75G5OVdrXFhNdaLdb2lpIRBmDwog8Cw02uKDoKF9k79fZGwNB66S0EF48H2cgXD
	 wDG/TZIHH6RTLqRR1rcYxf+SiUZ6U6rbcDgmIVR3WX+5+BXkkAroIKCRo0lGvggxYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cem9NVCG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3A2606A31D
	for <linux-renesas-soc@vger.kernel.org>; Sun, 13 Dec 2026 23:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cem9NVCG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so4051115e9.3
        for <linux-renesas-soc@vger.kernel.org>; Sun, 13 Dec 2026 15:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203075; x=1797807875; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=Cem9NVCGLWX03L+JlmMI7yTxuYmMjW1IkQmxaBb0ay4cElGZ86f2g6FBVDEEZaF6TV
         cFtiec+EVnUAIL2KwXtKhaJoNQp0QxakqXtT4FVcGOnOLespljijMnBmoj4Cbj5sjH/L
         OP8Xl3NIDx5Bc90sD+ke6wyv6UXqyROODlnI/mrtHLaPGc11vt19gXJBZ+0zybBQbcDR
         7f8du1rV27hfN1/rZgzWXG5l/hq2UaXcRhYGtEcsRerviuH70bXnA1+k9SkChIBauKoQ
         1KyzxWCgBHsZOhFslo4oZSJ876DSmsyOXLje5Sb4EVFfbg9fJrFtKT3bWIBAVXUWACkw
         D+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203075; x=1797807875;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=yzxv4i+TPgTyZi2zhB2YfuMIKMsXsJ+y1AlIaasbR3sPaLZnGC6E/bALxql3puskK/
         jXiDEDu+YuVe0asHN3lrb9mIpid6PfRqcms6ziyWXNJpDft14cD7KsPC7+mmmiz1nA/f
         /0S0SVHFr5BHeMvkj356u72TNAnVNuUi5lMIdXdYASVWXua+2y4482dH7N5bbSybGW1I
         kgWmkoOD2lJLEOdf/0gqE4vv7laiu+iH0O4jSHFtq++TUT/YbIgjwuPP/6dQvewQU1py
         I/xR8HnonShCOy5Jp2XAScPpJCEjtQKYm+S+rwLUe5vP24Arg9f5C5rxBgH98zag3UxP
         KBmw==
X-Forwarded-Encrypted: i=1; AL+hErGguvvRNeSkUG8mQ2lJf9QmUxRc7WfwQGdMqgjBcPGQm7NzvwkhfSW+cKJmKz6Hs64xtXnuHcSrB+sX7A8nNT/R7w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+QWX3uEK4DyGjb1DoZ/CDZqf2W/orgyeE7KJu+kX0HQ73wN6GO
	Rp3vSBtsvh5mCEbknShAA2y4ueJjdAEryN1cJNBaVZhatqa9m2YgveDs
X-Gm-Gg: AZFdTZdEc8jfH+o42SQB6bW5jvxVqbFf1zPcLZTKdQno7cUi/nNILQ3BrZa4b+p8BKb
	XQsRaPlrVr/ufySe3liMI7gPUpQzvMeWWui9NkjhQCUHQakVpWKsIgHR3oWVWSUGXWWVsBgSA/B
	1qxKro4ckS4l6xCuw4OEH+v4JlMiVrxz1YJp4VeBsf/hPK5S/fxUDAclXXJ56yYm5Z6pcjLIikK
	ojQSKGUcBvDPlxBiZRv0BYskNrOHJ+2AUeyA9+mCKkKSHp8K9Zkj5eJQTfMQirMTfd/em94ihVj
	KD2+1LhltwZDtxTZJJlSvKHPmpYK7bZzOAMzEE6mTtt3XS8V8R/nA5qa7qGP9GlrifY8MXfk9ty
	ZISQSoAKzgeFNZr396BE7Wh1HKrEZbDjCg0WxpG3RwX7wyt7wqRo4Y6osF26regcuEbAF6TUsgp
	/h/qAXeYBM7r/MGpfLjK1za/RJDFV6pZt9/U7d4H6JBbg7D1e/LrGmcKRATWqWcyOIxAs1V7rHJ
	3XJzNO/sqx1Ygqy4kOmEgLTEe6EJFIdXqRbMjsOs0DZVtzXUX9lUiaW1p/WKu6vBH6c1PbM7fzk
	JfJkl1fGTVO+dgEI/aiNb5XqEGYtyPKfCYDI7KB2JGdmZL+xd0tQ5YtYWwrPDeZ8V9havfw=
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr87882735e9.16.1797203075264;
        Sun, 13 Dec 2026 15:04:35 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:de41:3df6:1bb3:e360? ([2001:8a0:c4c6:f00:de41:3df6:1bb3:e360])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm264575385e9.1.2026.12.13.15.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:04:34 -0800 (PST)
Message-ID: <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
Subject: Re: [PATCH v6 0/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Vitor Soares <ivitro@gmail.com>
To: Sam Agazaryan <samagazaryan@google.com>, Alexandre Belloni
	 <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Andy Shevchenko
 <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Wolfram Sang	 <wsa+renesas@sang-engineering.com>, Meagan Lloyd	
 <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
 Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares
 <vitor.soares@toradex.com>, Oleksandr Shulzhenko	
 <oleksandr.shulzhenko.viktorovych@intel.com>, Bart Van Assche	
 <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, Jorge
 Marques	 <jorge.marques@analog.com>, =?UTF-8?Q?Przemys=C5=82aw?= Gaj
 <pgaj@cadence.com>,  Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston	
 <matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, Jonathan
 Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,  Randy
 Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, 	netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Date: Sun, 13 Dec 2026 23:04:32 +0000
In-Reply-To: <20261208002704.2542659-1-samagazaryan@google.com>
References: <20261208002704.2542659-1-samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sam,

Thanks for picking this up and carrying it this far.

On Tue, 2026-12-08 at 00:27 +0000, Sam Agazaryan wrote:
> Note to Vitor: the original i3ctransfer commit in i3c-tools has no
> Signed-off-by. If you're OK with it, could you reply with your
> Signed-off-by or Acked-by for patch 4?
>=20

Sure, for patch 4:

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>

On patch 2: v6 is a rework of what I posted in 2020 (new binding model,
new UAPI, most of the code), and I have not reviewed this version. I
think it should go out under your authorship (From:). Keeping my
Co-developed-by and Signed-off-by is fine with me.

Best regards,
Vitor Soares
