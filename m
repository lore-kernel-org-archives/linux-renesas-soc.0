Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231106;
	b=YCpQtSQWEGGrT5SYAxuniApPa4767H6Z6uqrmACaJOmiXLR3ZVNLIfaW/X2ukVSaCaRH
	 AX2BlqLnDchtZhoQSByjzkJtzWF5lnEP5CVGwSqwiOfP0zDWAYZaPdnOaZg6qBoal9N2u
	 AuEG0+QglL/sIOfDuxSf7DL6m9U9VerEKjKBcjWGGGlvPGInyp0neVJOapqK0ZiA2yP3U
	 jPAfPnTMumSq63LFbg3w2hNgSibRv9/GZ+jYmcQPI97K+z4B/5VCbPeW4OIVOLCNykFlV
	 w7x3ZMOGUFkkyw5Io8vxVHbNHMmk2CDM+PKMgSQeIjyi9s7iG8TMnm328E7JJRd+yEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
	b=CrI/Mm93dkids5RrtV1J9Tu7vHikLOlw2+tJJXvPhB0VB83eau5ZDvp5csAKbvEKU9W5
	 RCxWgEunyiJw8Q1+6XUpnneGpqekWxE4cv5tznI+lqC9+WrikbSg5iQmZw3pCl9dBdJQx
	 iFf052JmFbNl+S17O4uGnTgPK4TIW/OAJ1CUyFzC11QsfKY8BHyXNHh8xkXVeg2DvGHeD
	 9pUiddSGCSfQ+YHRFEBAfvsNnrhal2gop1M2QKQTVFiF1vMZpiX03vA3k/NwQQ4xOC1A8
	 9XpjhPhL8aT+Nhz4SaSdZagqGwWFoLRLzFf++daZULRqxXDhMvEa05WX8qLHBAcw/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8o83j2m;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF39606A32A
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 17:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF39606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8o83j2m
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f07a960666so103861775ad.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 09:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231105; x=1796835905; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
        b=u8o83j2m6SHp3dfaF0ZI0UTSTS2Nshaa5pj9f9UTUUmly7QV/l4QPyulhyfqvCbrY/
         5msjz4YVdlHFUF0ITjldKes+OxRJGFGxnlToPk1G9JlLVYemmIpsCXq5wp4UEHhuj6HH
         MUd6s/yg+T1eczvunm4MjVuGhySGdRtFH06XudS3eN99KeEi0bp/DqB1kmrLOGhAPaE1
         E4JB1FeuxLIHfLgjsrQe7RRfWq/q/zwjfD2voG+Z3aOnyvM3dM6bKZRiPWBdqgBsn79p
         1JvjQQ8txMPIJLSsyjlIH66DYm/lcB1qKh6wihWyqa5jEpMZbgPjrwl4wQPsy67RXFbm
         6usg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231105; x=1796835905;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
        b=KOeF9fNIv+BULqw9bkxCRCrfh4ohHy/2cbOg/PtT+XHAyV2b3JwV3R4r/8Cb2Bolj8
         WpLUkwxURp9/LzbVYNJvTuVcrGH7MkXF7PCvi+L4+xUHoGa2o1u8JuBHohWtAWa6Jr2S
         O+uhMvzVMXbSUvvubSud++aAzS1wD6Exzh84m0zhpm5WEHfAuyZWRTBcPVJFxZTGa2O5
         PB0SMtk1EQpNakQ/SPJzzF17xjgdn8kwPvszy3aeUeWUAr1HAaj88KOwF+PtpvozpaaK
         SPfimC9K9yR244IxFY4qVhA4BVz6ohT7rGRIS/WB5LuNP09ykvLy644A5OLkSJHERMMO
         eZag==
X-Forwarded-Encrypted: i=1; AL+hErHMl15PhXepXNc61H1PG8yrjaH3hNDReZMpoFBQQq0VMeuimg32ZfhWsYRELul754LYxo1uc/WfjjlJSedeCvzS6A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9dJZ6Z7CxWAIeYKtdDrHWUAudbFT2k86ufvxPMOvxKHrQbXJPU
	8xrG4ZQCBodX+JCVle24XJjs3YhMFLw5ZWDWvViXr6doBGcFZdyAktdfTWzIwg==
X-Gm-Gg: AZFdTZfMQPqpPyAiCzNZzqNgQfbbZYf6C8mEwvzjJfoDYMKOgr36KIA5JqBvfpPFbJo
	WOBigohecRtZurFPT6KBQPSurxGpiYtvp9QSQil7wrir0o2zzV9AsfDRW6M0YvpvJ2IGLWg3qJi
	Ji8AsFWghyapkSAFQ9rXfmN8qwi3RmfOKdtxqsmc7EZmpSx3MUwkEMGYpdQHq1NlcOwurNHLauF
	GVPl+B90Y9EPsysgw2lI354WmZ83OFgv1HOpHYjWud4B6R+tiDUuzONk15Ed4EarJ/dfGlaRKEl
	VKFveS2t077OGmn5YfeUtRzJyFCSZtP7V0k72vw+rKOz834xw2WZpv7ki1x2r8Uq4yKPsq23yzB
	QsiMhemFyIoiKqKoXkz/LEdx7yEoloHmlU5Xleyof3RubH/LTdWKFeIIUYAw7RDeQCwnU4XS2s5
	JzUvQAuktQttrXHiMk9ZhxtkD1jIp9JQOrg/dfh45iIrSaszqY8k4Z323rL9cAWN+dPCf0W049g
	6z4TS39PzL4J5aExhji80BvCibIs5ChMnbe9At5AvfKNVH4rFFc0S5lLt6RrOXiL4pcsoxSKLNR
	IL8q7Hje0vjPQ62OKzkCqS8n5MKfnQCnv8tfSTJiDNUhL/tqUylmRUseFYryJGqB8NU6t2pI3Tl
	ZHT9qoGBo4FY5zQ==
X-Received: by 2002:a17:90b:2651:b0:3b4:fa58:73d4 with SMTP id 98e67ed59e1d1-3b4fa5874e6mr18807675a91.50.1796231105133;
        Wed, 02 Dec 2026 09:05:05 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78641bdsm37248a91.9.2026.12.02.09.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:05:03 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: rppx1: Validate and process a copy of the parameters buffer
Date: Thu,  3 Dec 2026 02:04:42 +0900
Message-Id: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202165731.GK3157946@ragnatech.se>
References: <20261202165731.GK3157946@ragnatech.se>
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

On 2026-12-02 17:57:31 +0100, Niklas Söderlund wrote:
> Can't you base your work on Dan's series and list it as a dependency?

Yes, I can do that. I will rework this as a series on top of Dan's
that moves the copy into the v4l2-isp helpers and converts the four
drivers, and drop this patch in favour of it.

I have exams for the next two weeks, so I can only start on it after
that. I can only compile test rkisp1, mali-c55 and c3-isp, so I will
ask for testing on those in the cover letter.

Thanks,
Hyeonjun
