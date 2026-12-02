Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230366;
	b=ocE8//NwMSxrVi/5QdRzssm9j7nc5y/lwZ5Ct2JLW6r3ffNK/1sQWxQXEpkiW2Gl1XCA
	 HtcuLj1M7bluF+VEcsxI9jGd2cet3A717i9Yw+m0BAWoxxmCIzA7uHCmBUTj/0V//5+bF
	 YuLK+NUZfhuDaAiV5dhXqgfKLPYQljjNMmeKeoyYEuFr9WWe20CEjXyQcOjJOXiBKjxi9
	 xyLuzwaVQv8o06HHeE6fYbtYZMkjvBGNAnbgkkPw6FgzdVg03U8SWwsckIf2Mx1AoT8xz
	 JI1qEz+0DnQmJbsOvmpYifAyJY6xFhykEBFYTVpUYW+4V/nXg+gF3OWz/2YR1Jv09FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mkigvwMNmDAxbzOMkw3ca5j0X8AbqU7bGPfwm0dRi0k=;
	b=2Ru2SLnjEaoEQSZw/aABWZ6n886s/I5FxHJ1td8eJvzj1T13GyLLhIGpQHTD8QVq9m7e
	 HpGtGhiw18VbRMZ9up3ewgjmRit3cshQCM8h3RdjW6ZVus9t+d3/0q8iFXoS50va91nmm
	 QFav+tapwU3s8iWLlofNL4c8gre2j6iVOb2CIM4WzcprcEo/emJiMwltoUSuaxgGPLecM
	 f5+pjbhs7EZqTkAZeGzhEB3eyJ9fSO7Y2AZ8XbFZ0/KwhTgErAA1QBinwwNGTx12tjDBf
	 EKVA+Ta5XV5AM4H4jcme+UFXSI9EPJhbkPdh5u/ystTT/y8rWs6IYnhSxHkBCyUpALQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r0N/86jD";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC81606A327
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC81606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0N/86jD
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f066274caeso67795495ad.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230365; x=1796835165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mkigvwMNmDAxbzOMkw3ca5j0X8AbqU7bGPfwm0dRi0k=;
        b=r0N/86jD17AaDYKJzRY8ptOGKOk9UKC3VOTdkScisjboTQ4HRcwTExX8xPQChQS/iZ
         ZdEOQfEkvmGPr48qTPeuWpQGSNer8QUBuij4WqkEO14vf8RkxjVwMgSEqVXKWW+2XalP
         EKDlEU+n63oLvTLM05AIcWLgWD9QPz1XL+uP9vDDPuGkfHjELOH2CkQZV9dR+bk9C4Cq
         2obJA87Hj80BDYDqtXPh/Th7abzQ5QxS4Dn5JEOeOfx67kwR/2Mo2nWFIfJmAsWqtSxx
         VZ3VuZTynRdP++oYr1EjY7ZOEQ93kHMQNX8N77lkmVHMe39PS62gNvtVM45wcmAHPtrJ
         xrAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230365; x=1796835165;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mkigvwMNmDAxbzOMkw3ca5j0X8AbqU7bGPfwm0dRi0k=;
        b=E1Yu3XsfW3N9RV7VJ6bSBAbr8s47guBijOGZyi+JDQSr/DDkBqEcHLkJyHNrXSs8Ux
         00PuxxamHz81tVvZV53jvYRZFjeovxpupODl02FZbfVQd5yFZIJZoDbOcD9Qo2naqZVH
         7U/lKL+YXNPeu/p5snAU9qfo3Z8ofFG6q84HlYObTfYB/cDpQURTEtV4i7PR+GabRW+M
         2cKmBRAvf2zBLMg43pLvngE8xQaaV0Vi+K5Y0C0NzpZ5apSEhvTlAqSm3kve2ye7fO64
         DXIKf5SrkyRpLXiynhY2HqAOLKgFSC9mTKO6bXHe32YcRHE/CIbXOINFHBP8HDT1qMMB
         Lsqw==
X-Forwarded-Encrypted: i=1; AL+hErFSxz29nkzZo9w2dPmrC6wHEkmpZe4gxfR61rhUoPvJfxGclVK3MTUWAyGt6OSLcI355EIWGbxvT6jYT5ot8RVRmA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/wnv01fU6UZz6r4vE0cSt/ElDzforsQSy1vjRq2RA/YmA9pQE+
	LnDflgMcyE4GqgmpJhgjgjPUfviPcSu1E6XXpL2T9crThBFuM2awFltR
X-Gm-Gg: AZFdTZdRVCC2lnoWIfZvehqtGpUJx3YpR1S3Im3hPmkqHxddVCtMgL6D8JDKWbsvO6y
	FPc8uadQJd0vAIAPKYLQGa0S3iJbmDwBET3g5l2IXYvTBYqvsItWjUWpk1qO6nFlYDgZmef986J
	+YvvEI1lUftMi3Jm75561EJv1eDrsmvZdTfszfhtBlbCkMeavFl9RCgETP0W+jPZNI03oXAl9h5
	t8xEKLuLEHBV2C/9Fj+qStCDoZOCyWRufua0IA3zv4Po0iTcYZqDVtSHmL/7NH7vl6fjWzb2U8k
	HbuxYiCI3k8qFkMR2KFrIUqxKMJRw87wg+hCAlzjoFabjWhks1SkZogsmjs7cuwM4mmCHTkesax
	Ea0C6DMBKEmagrW35B+4ujFhN+5ezfDBU6flZ2nk1okQenk1dXH2UcEFTzISVDJ+yMjeX65bIt2
	fJf1AjEfo0ymCCqkPlbFNjHCu0XCOwADOPAFn1GPiUSlWatMxnwcslaRwSFIotnLf7yMee3DxhW
	gsz5/pcGguV55UtaNYpPsY2PKzjGoLNtXZiXOzOHVqkD+zO3yDwkR1rD069qUDJWXCuJTlR86so
	CY2lWJfrh5Ar7IxCAQVyNtOSHFO/1zOTQNIzkJmc3E2ZVChUiP8ShoTO91Zg19NTwGqDnM8Vg6o
	0eHDTRglgVGYwRQ==
X-Received: by 2002:a17:90b:35c3:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b41c946374mr37607060a91.36.1796230365388;
        Wed, 02 Dec 2026 08:52:45 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm48091051a91.5.2026.12.02.08.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:52:44 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Thu,  3 Dec 2026 01:52:05 +0900
Message-Id: <20261202165205.749426-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202164342.GI3157946@ragnatech.se>
References: <20261202164342.GI3157946@ragnatech.se>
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

On 2026-12-02 17:43:42 +0100, Niklas Söderlund wrote:
> d00h this should have been / 16, not / 8. Maybe add a define for that
> too, RISP_IO_PARAMS_PAIR_SIZE and use that ;-)

Sure, I will add RISP_IO_PARAMS_PAIR_SIZE, and a patch that makes
risp_core_job_prepare() use RISP_IO_PARAMS_MAX_PAIRS.

One thing I would like to double check with you, since you know the
hardware and I only have the code to go by. I may well be misreading
it, but a pair looks like 8 bytes to me: risp_conf_dma_prepare() stores
two u32 per pair, and vsp1_vspx.c transfers "pairs * 2 + 2" 32-bit
words. The check in risp_core_job_prepare() is the only place I found
that counts 16.

Either value fixes the overflow, 16 just gives 1023 pairs instead of
2047, so I am happy to go with whichever you prefer.

Thanks for the quick replies,
Hyeonjun
