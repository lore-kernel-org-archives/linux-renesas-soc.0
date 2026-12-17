Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534684;
	b=SNPKZmg9V3r4WMt3g/d7DB6lMWScMSvbeJGMC/H66f76MH+iU4asgFJG/m3nSu4pGO4b
	 X/TpuLUUiAtpOqimcKwJi1XMM9Mqm4XNXAFIKI/WcDxCv/N0tmI5IqPwbLcLu4D+JR+Qa
	 rbaoFse71rMwXdlL6DTbqVz0ULQLSN7ci5e4xP8P3WkIUmos31tL4A9jDjl7NY21oh2Pz
	 x4PsbT+RCdc7VPWf7d66ZOid/qbZ1ov1rbevO2M9eTEInDo0MkVpwQ2mkmQw2weTHVyn5
	 Txn2XkX2VGB3l9hWU9t2XNPBSrV8pwm4d6xPIhE7An7N6yvn53oc06jS3CroyH7kovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
	b=EKm6p4s9oHfV9KrmKNsmxakTQUNBlTIblezz2O9F3opWfzGLYg1/plp5cYXPcy7+npLL
	 AXgmy/BozPElA4GIv4tXOlQs/PWwSgstEoDJQWuuChTLHP8feASjG8AmIEOUoaHm85HkX
	 SLO52DEms0jCbq1W69OFDD8+LvdoBwRZpi4qL+qNs84ekWZjKhPV7ftodLE7WdDSFvsU7
	 3qJ4kowEq7YVPv5HvOTWkKnl67fbhrXB2Xmr1v+ZzU8OPB7JFdqnoC1wrA+OVMR7wwyeF
	 P1l8QO/nBjs2Q2kAiaq/M0bkPTeLAVMbDv1aQYD7dKe45DuA+ko951IBmeSs4WBNdhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjs4tzAp;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACDF606A31D
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 19:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ACDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjs4tzAp
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso524308b3a.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 11:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534683; x=1798139483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
        b=kjs4tzApO8vFe+R/UB8U0q27y03LnXr/w79hWvTDFWDdPgV5+gMzOTNviyt0A87k/K
         UyRghsJq9b3FS81DVJMbDEZLddJD3SZf+Fmk3sA4HRDaYf7PC4kj4tFsvYv2zGGgbN5k
         kE7Q/6BqkFUiG16FASPKONVApX5tS+oeT+CN6Ah0pJUk+8Q2OH95tEAJ2GuS3P+T18Us
         qZDVxD5HJKMUXyCIn1hS40QJyBTf5p6b+ThBjIiNh8mbb1XN6sF/CUlIuT1maobbYNvR
         0+OJofs2s38OKU8URHPHSmYVyV6qiOnh6KPn/aUJMr5nyqXTHGuHQCL40/YRRw5o+VVE
         6XYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534683; x=1798139483;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
        b=ZT4L1m3uouFGtNF7xh+M0z1vAP3WZ3eM9XSq5p/BFlZnvUL6zDygd5Fq/b2FM4JXGy
         sH8IaBp1IgUMahC2Gqrp/GzHc5s7SU8hG4wBO8k8uhV0N7GMUG0CqMyU2+SWkdGUx5up
         Ce643NJcvyXov6nsrbt10dp1rJSlfqFjEuy/ME21iw7D/LdpRYZvw+4zBYNNpDMBEJtF
         33y8EnBcb5T3aMcZnTlAKrcopWcyKnrPajBCXVUu74T+Pu0OfiNU2M7OTxK269zQMD4f
         ib5hmVind+svwSgeC/1vrlieJVFSfdq9CJG4h7eRgN0RM37h1NPSfayCWTcKevkbuIIn
         IyEw==
X-Forwarded-Encrypted: i=1; AL+hErG/f8iURF6ZxAHQGNSjz4BElmZt/Miuzao86Y1DY9laDH6rgdrdiNoh1lu9awgmU2axjfSyK01fY+K3DZImp6hgow==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIk3lp/cH5roTuOiym2ttTrYkYtqzy+rBc6zEnJ2bAlceoISx6
	24VlualYzok97wJXCRXtr5WUWtNIkxOng/vaex4yjKQX40QSXZEGfDkd
X-Gm-Gg: AZFdTZe9WPcsKfmU4ZY25NW3Yy0+Pj/pem4fhrgu4BJprWs3qZ5xPzvY/xrKEFj6uQx
	9s4cmXP0O2/mPXnt6Rc6H+0OEU10ioUuBGtUm2og/A7LN704J4YA+jXKMSGBRN2wp0GGqGHHhwc
	Td/4ODKGKmM9EmryZl6S3QDSWuVU7sw7hzDl0OfA1ZcZb/KrKWfec7ntfXA9MelJLJdQQnp/Bo9
	JpGPBIyFZkGiWke5ZbXRxXsGRldfwHJJ2N6eaWgH+KvgmoAzANQ4rUuOuvAbbqkfZO0FHzLZ1pV
	SwulAG9C2Sz/Fga2a93efORgRdwBZy5L4/Zt1qAEV97aatPpQXERU1RdiO120+g/CJ7loYNmnah
	ys4HypaYPrwynQ0YXmgJWUdo0l3h79QwjjQKerSOoWG4aB/1sQSjrozJS0VTGbSCc/GsMvKYF6M
	YcCCEopM2WH6cjW7oK3Re6bTfwVf2n6Eaj8p+D1c7rZROKYkFxtYlfxJL7djR8dwwIcipOffRsH
	s3zw0Fx+JlgCnLM3OKMxSTywettXDf7y2q9335Tv4vFVxypECeUP2cgbYj8X5aUXZHs9Zskyd6X
	Jl6nCdFLBnosQj3hAGXi4wbwIId7lBjL76GOK/Zl+HD8GcJ+8ZqnA1chml+R39tO3OBk6IutDWo
	NDPxORIVivbDj+XQlG1FiBxKf19sL
X-Received: by 2002:a05:6a00:4fc8:b0:8e4:dc51:fbe6 with SMTP id d2e1a72fcca58-8f210636f51mr2305261b3a.37.1797534683315;
        Thu, 17 Dec 2026 11:11:23 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm9143442b3a.10.2026.12.17.11.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:22 -0800 (PST)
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
Date: Fri, 18 Dec 2026 04:10:56 +0900
Message-Id: <20261217191056.3522347-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202170606.GL3157946@ragnatech.se>
References: <20261202170606.GL3157946@ragnatech.se>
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

Sorry for the slow reply.

On 2026-12-02 18:06:06 +0100, Niklas Söderlund wrote:
> If we can't think of something smarter I think this. Or do option (a)
> and switch the writer callback to void to make it clear the return value
> is not used.

I'll go with option (a) and make the write() callback return void.

v2 will be three patches:

1/3 account for the header in the bounds check, with named constants
2/3 use the same constants in core.c (a pair is 8 bytes)
3/3 keep counting in the writer once the buffer is full, fail
    risp_io_params_buffer_prepare() with -ENOMEM if the count is above
    the maximum, and change rppx1_reg_write to return void

I don't have a board. 3/3 is build tested and checked with a userspace
model of the writer and prepare path only, and I'll say so in the
patch.

If you think of something smarter for the handlers, I'm happy to rework
3/3.

Thanks,
Hyeonjun
