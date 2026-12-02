Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229828;
	b=PxvHuTXS4FBFCQ4J4G8Cm1B59h+ZvxrNhp00OrZDbp6o9+f4qGUmiJEmOS5o8BJGz9IN
	 im4iNoEiUWKdceWznbRvVUitr/67iZ5qu3l/giLAkLQ3IwAKFvpyjtM7M0OieEepTuF8g
	 Tjrqr2yLMVNXWVksKWMlb+UTRZeW9cUj6PpDaFQxwWwnqCHeeLmJke9fO24ltwlFlrrwI
	 c+2Ktv4lNbpT3tQBNmpKyUUzjMP0k5Q0COzz+KxvAo+vRWUpgLl+NoDPYVjnxld6XSoL2
	 tf1MOHUVX1XwsXoIGvbH5orKofLkFwkHGHBNV1bfis4oNNbAP2yNPwOvmm6l4YcLFew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IPim/UUNN5eTDuHfR2x7eGmpmRIAoYakMxA1O6te/G0=;
	b=Ibcj5NVRro4Of/LXDj1ELIK5y4qMNwiU/CE2tLOJMpKtw0EhmyjahrXcB7n6y1m2RiSZ
	 jCS69Cqm+daU2ZDCeRDPMe43HX3LnuXKrQU0LFmTjBmZo+RxbosUl+oMwXBtfKzBJZMtL
	 JxMo3J8nkUPYorvokZuKQ806PRusVYbKhSUQd1lBV1gBh83o4dWTS3PFINJ4tFKcWCgX5
	 HGUDc9h+bL49HP/FofQNgLxaG9xcDK9hEkC1Y8bUW2FZYXmeNX5jgFRzsvW2cFuSrQxFK
	 e38RMBfLDYt/FAOXwrkOTAWkP8xzuEv14ZWBO96UPf9+fGrUy7Kvi6dDK85f9IIWxxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NscaM9Vy;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1A6606A32C
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NscaM9Vy
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc751eddf25so8178878a12.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229827; x=1796834627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IPim/UUNN5eTDuHfR2x7eGmpmRIAoYakMxA1O6te/G0=;
        b=NscaM9VyhoJnTVCfkbddtN6WwBLGLs2EEMpsM6N8keExrnHinXMUwZXrW6hRJi5Du5
         4Gf+1mDDOnlqamPJH2hwxucMPziqVsuHAi2tSQlIAehMd2OxlViCqZPgUyNrp3U7Xi6C
         5+7n7D/8s/Bc4iyP7VXLlWtgHHdUQqJF9Z9cy8wniYnB4bm2GY7+KXwysELDyNZUH3N0
         MPy6AGhUbTnP4xVBycfTuwOn94o4lIp5fhTQZYtsiwpki+zUD4y1wRZE3S82Mpk6rZZe
         LdZrqTnbJSDJG21pj8rMB5VZSqymWhssgzSRpwiB1iUOGgAtyvX313mq4pdEnxaSei3q
         9iRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229827; x=1796834627;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPim/UUNN5eTDuHfR2x7eGmpmRIAoYakMxA1O6te/G0=;
        b=FsoxNsuAE1IELy2eBePXKGKzQ2Z+B8W21JcEHvIa8a8mzHKYa0hgf5OJdBZ3wx8s5h
         bOFIP9qt2jks/QTPs2fnD/AWIzjinLCkLDmExeXJ7dY9J+3/ak8ByZtJrqY824bxSsTZ
         GzwOIFQk1otrDkVKHIPdE1wvi4UNVv5W4e2jnPLpwmYiZd2ZhonTYCC9zCY2JqP8BMsC
         cKaq3AteBcn0C+lm93fqos5n+TSMOlCI2NjCgFua4dpcxPVVq/CT6/Y8fjjnoEIc8VKJ
         aRRGufPbRLA5UAisLpQS2oLTAPilET1MwINYPZDElp4pfu06iixdUP/UG9tZxPimknRe
         mz/A==
X-Forwarded-Encrypted: i=1; AL+hErHaCHsTj8CSoH+Djy2IpfiBWIFXkKCNnGOa1LHKBQttT4+ata3aQ+6IbEDjMcPVPYVB9fJqVvBcAViVPeUV2YfCOg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8SogWGlY3U/oJsdWn9AlNcgE1aPtMi26iaEnEpt82u4g8BacIT
	4CHb5QLKZibkLZIWv2RWGR7rn1HtBoia08VwfWzR4DB2Wte2BMI0Vges
X-Gm-Gg: AZFdTZffTMqSE5td4MeHXhzuroDW64PzovKwjTYST1VaYjj1CTUDaWy1Lqv/9qRD34s
	R6L8mGKdK2B5+E1FU4L16PEgAPm8/fnjkCSx8ZBisivBh54LN6dFJ/TMUOfHg9oZYNRnfBIh6RQ
	sf+A7jWeBPW4HdWOK4kXk8ZTYVUOXtgY7pvQYUpijTkosQswxn/aAVE3k8UXVMwQjgMjQa6ENpG
	mN4Hwcn6h+rT9uK5Rf4XRV2wR5FUwCCQxPh/fwttQzlymCBfv+g176f14lwB12jmbLKvnjRcCWX
	LVdL97FYT7ImrRziwfMqk+QCBU3AF4BIti11EVqs0FQBKQjspbYXpgVhnMgMbz3XWctaxKgRqOu
	ZHU0NmKIeuRMjyZB/1vmi94oZGdfOoFdA1fKBXqhusECnoCUUC/jy5l12Oukn7ons22VHkNkq09
	Q9DaAE1sdidl9JKFlnU/Hp45S9jli6Ot41lewZ7FP3AUnHVxFABwhhejX7nxzFBrN6sLO40jdal
	meLS2N/s4IxBmGKBmTVLA0tnhi61q+SU0Nebq/N/BmzrYArIzw8tLEo4SqPIqoZQOSx6tis8v++
	h0ck/87aHOWzyNLCQ0q9q0AHnrw4wfBwkdat7oNWBsyhO6OZqLliBtlHmX402Cg4mqR0P7LnCXi
	lp/gvAnGj0unWng==
X-Received: by 2002:a17:90b:3f0e:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b41c905c98mr41922242a91.35.1796229826876;
        Wed, 02 Dec 2026 08:43:46 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm66432919a91.12.2026.12.02.08.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:43:46 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Thu,  3 Dec 2026 01:43:11 +0900
Message-Id: <20261202164311.745594-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202163100.GH3157946@ragnatech.se>
References: <20261202163100.GH3157946@ragnatech.se>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Niklas,

On 2026-12-02 17:31:00 +0100, Niklas Söderlund wrote:
> ... This check while also setting the new overflow flag will return
> -ENOMEM ...
[...]
> ... Which will be propagated and returned here ...

I do not think it is propagated. The block handlers ignore the return
value of the write callback and return 0, e.g. rppx1_ccor_fill_params():

	write(priv, mod->base + CCOR_COEFF_REG(0), 0x1000);
	[...]
	return 0;

None of the write() calls in the rppx1_*.c handlers is checked, so
rppx1_params() returns 0 after the buffer is full. In the userspace
model, with only patch 1/2 applied, 700 header-only CCOR_POST blocks
give 2047 pairs written and rppx1_params() == 0.

> I don't like adding a flag for this, and it's not needed...

Understood. Would you prefer one of these instead?

 a) No flag, keep counting in the callback and check the count
    afterwards:

	if (desc->count++ >= RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

    and in risp_io_params_buffer_prepare():

	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

 b) Make the rppx1 block handlers check and return the result of
    write(). That is the proper fix but touches about 170 call sites
    in rppx1.

 c) Drop patch 2/2 and leave it as is.

Thanks,
Hyeonjun
