Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987991;
	b=sCLyIpjXdDpTpkqVb0n/fT8w4yHcVbuhGGKHPtr66E5G1fp5KvtQxTUz32mXkB4EAK9d
	 qsv5IIIVM3xBf13alm22eBokmVq89+O95rOiyXS3Xa3r34/YY3m4U8UxKOHrBtbGkx5IY
	 W5Gz/Hk+YFYYagzkfY2Cd9jNCxf2jzb73ASRXZCiX23AF5VGOuY7NGyBnEjyhI+txHVcR
	 SwA1fQGBUwmU7JlGOeO1w7Kyuqz/cNYqzWKMbO/Cv2GAEoBmlY912ErKgy2atIZW6tngc
	 6RWft6fFiiZV8Q9te+YWkOaDQU+Pty0Pi0nrugCd3oiatmusbYyfxZkMz+k5Jm8zpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987991;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=N8uPD/YKYCEIqF6u1eDFV7nAtc9X17VsxmZgGpuWKmM=;
	b=FtNNL9QeVKvIRVXmnU+/hLv5y+7SDTeEvWUtXKejOU8EFf8Xn5V3E47s2PHq+o7TcstI
	 A8i2543p6CL6aG+Y5/Qp0PHCLr8IHYVgJu0Xq9cShw7n4223LrIK6UagI3C9Yd8YI2gzs
	 90tk2mjHPZ45B+ioaekS7OZZ/Oly8XajVtCnBS9FZsNgBKPWCu6liw7VQLi/0mJnP2COq
	 TN7s3h1lo8kfJE9Y1mY21VmrlBIAKHnOzJZkepvSObsf9uiosJ1i1bIdBxTlTGTPQltLj
	 wH6Y37evaastb+3KTp836XbTkQYvvBQ72DabtdFJgdP7mt+9tjn1op4fJV/+ixyyz5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=KRmrc2DP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YtioaEK6;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B876606A31A
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 11:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B876606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=KRmrc2DP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YtioaEK6
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 83FF4138059E
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 06:19:50 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 06:19:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796987983;
	 x=1796991583; bh=N8uPD/YKYCEIqF6u1eDFV7nAtc9X17VsxmZgGpuWKmM=; b=
	KRmrc2DPfRyEDTjI73EylHCxyzBGlsCx1FRBMFAKdbygn3Dh08cRYRx4aPKisiRr
	D/iwHZGLao+1OECqDmYtT/vRzrtb+7pGGxr1oxHIjcmbXFO/I11v1/ckAOUB9yDH
	TgahC6gLdlHH7QLw/B7jKcOMQmaPSMCb4WElNQEIS1tmk62SYdc3VQ47iGX+UK1r
	ig/LuJakFDt/L7tN2kCqDkcEr/uSVFhn4oRp7GZoUUwTvzUhIq7jd4d5tG8YasbC
	LEheCTz//lG5Srby6AP0hPi8xzJc9BNYyMlMtdJ9EWgoDyDXrOUFasBAFmIjXAtv
	30hVmPvFp02DgkvcXOBLBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796987983; x=
	1796991583; bh=N8uPD/YKYCEIqF6u1eDFV7nAtc9X17VsxmZgGpuWKmM=; b=Y
	tioaEK6TW7/eSb80y+CPc0VCTKFXb/1SuDo/kFHLwYM8uzm102e34iOUYPGOGT6K
	USpRzuYfZ0V9V1AxsuJWiW3JAakQjD8s2OMkPZ9ECYgZOd0ia4p2+Ul38eZrCREH
	M/iAXWhgTFrjXFXm2zIvD24dKSNAQI+uHZRDTbxn+Hw7SDgk0b3inVI0DgaOJRGz
	6nXWV89rhDQhfeazMTvYOItdz2SMnIWXWRHK3gvExb/RaXlJd2SmQCnkvBHLIOX2
	OnTTM8GzObEpvxRrYK69n3z+EKN6u+xO3gPUrTCuCEY/iUEKVQQbKdVFaMnmQMY6
	TpDdAPFjV7sUBIGO2nuyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796987983; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:Kc0FatSz0xgZ0BB9QWNGNwHRXDzzPCDveHQAxiFmdVVDKp1
	Kvc4+TMWWBqGVKtMOKJijWreVIVzv0wyLYDH+YuQeyfJO/hEEChbnDjb+DW71EKv
	V74mymrmu/ysNKKQkgGwluzYVwnNnS/TMcglOmbPB/UfuJlPvvPkYn8vD5vwkr4M
	ifsYyBfeO6gXU6TkQSgAL25RLm1pSqtPeGMouqCBB/2HhE2NIs6FrxIWPwp1/PlY
	tYAR5ltJX8DVno5SMfLd97wgqBlhWkxvCwE1XjIGZTXIL8ESNlZpQS8qV5uZblSj
	LiZLoJU3e7cBwxnCDOV1hkce7WR1rorjdNiJhGQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3URyx/Fm+xBQA9urto07ItINHWjHobzVBIOQZk+ydwM=:GOrKdIYZd3wOfSWBSohPthQpHm9giLw2EcatKzKLMwA=;
X-ME-Sender: <xms:Sdwba7267PRSXtMXQCt0MTvyWeaJC4EcmBn0ZO_IJ96ZdDHcTxcAjw>
    <xme:Sdwba04kXOAWe-8rjcKyWviiccUxabkMrrdUlHbBBjnwE-_GtBXqj8ck-Z5wcENvk
    6PDvsCO9Y4VILkzrK595Ss6lo5_OE5X-_1j78krzP0nypt-4TypoiM>
X-ME-Proxy-Cause: dmFkZTEJ6yC24f/8MxAyYmebrdb9v1Lb2fMvn9z87Y7ZUJUcmeUmXa34n8LGy2F82HiI72
    muUmD2kcIiMlviShilv1buWv7B5fHdVA0TDte/B/Kds4cDF8o6jMs9gvaMJcX0M18agqRR
    2Uhp3j9OsbHgbphAmu9rjmRuUnXjNoe0gky1SZswnV0gVG4DagBZ2a2UyvavGIfTuwivdW
    nj4KiLnoRAeGjRXkSPunbaYXBxkSYZgXVTgr1ZrAfF2G/GDzp6uc6pxsrOPi4YdoHC/OYZ
    ARo/hcjVLQyPjBMj54gdC/kkXFPzdiPJqDNHJLOUazB5no10e4B8PxgPpl/G2DU3+hldHK
    xCFNOQTRpKzgFIMl2GeCQyyWgoMv8u+cHuGGD/pCK8qDpHnJK5avBTPz02Bm5ZOvvrgxQr
    mJbS3ID1EGZJBr4goaZBTa0eo/Lvqn+2I72oHMvxJtN9f8Zr/azFBSWMc6fWEhXCUv8+Yn
    C3UNz/lK0OUIiYEypaGpNX/wF6vUDGZQPE+P2kHAJMojJ/nwmbUbsnJeueu7WO3CQbPUx2
    O/hM8rzPcOjbxnXwTDlnQDmR3mTjnNmzGmjH/E5kS0gJZamX5AnOQwjYA3yKeABaLBO/fz
    kRg4tfX2C9P+nPpHBuwe6zkCkQbeiEXI8NDwXLU7prziADQuspGjpJeTNJtg
X-ME-Proxy: <xmx:TNwba0vI5309vuZvdNHYPJPipb0q9PWvd9nOThW4l1hOfVoNBCzPsg>
    <xmx:TNwba5B5Wd9lYNOvui6VGKoexqp_jj5dcDdKdnjs4n7d-H47MkK89A>
    <xmx:TNwba_Ysu4cKUFDGNbCpWlzq7r6nmwu9KlW__bViNySdYMEKYEnHkA>
    <xmx:TNwbaz-Ikm9B8jQ8m3xSYAoINTx9apSC722iFvDJbkls8YFLBt0-pA>
    <xmx:Ttwba3nuNaJ7RW_Wgpv35IxEwu0VAAVBBgVEqSrasD8wMaE8h8qtybVC>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C14FDF8009C; Fri, 11 Dec 2026 06:19:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AndEOdM4mT_B
Date: Fri, 11 Dec 2026 12:19:17 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-edac@vger.kernel.org, devicetree@vger.kernel.org,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 "Miquel Raynal" <miquel.raynal@bootlin.com>,
 "Herve Codina" <herve.codina@bootlin.com>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Borislav Petkov" <bp@alien8.de>, "Tony Luck" <tony.luck@intel.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>
Message-Id: <a0f80496-1d07-4e4a-b3a5-d850335fdb08@app.fastmail.com>
In-Reply-To: <20261211-paul-v7-3-rc1-edac-v10-3-675d2252772a@bootlin.com>
References: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
 <20261211-paul-v7-3-rc1-edac-v10-3-675d2252772a@bootlin.com>
Subject: Re: [PATCH v10 3/3] ARM: dts: renesas: r9a06g032: add EDAC node
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 10:38, Paul Louvel wrote:
> Add EDAC node to the SoC base device tree file.
>
> Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel pending acceptance of the bindings.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
