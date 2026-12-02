Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229539;
	b=bbKtT17/YXKE5yLK4Sl99LhVJ4B22reyKS+tq7oKbdvszhmblLPkL/JvXfWohrVyqEwP
	 LoV1FidjlhGn4wx2PDB/8lV9+xln/5DR8+kaAMkfxW4J4pcqGrKexmACeC/EOYnTM7Whh
	 N3lIEN1CL5ZbA1PL7fugs+SN+BLpJuc08MUQIsthksVAmumiWr9S+WI5oYL1JQ8hL1jVv
	 jM1xpZV8/dK4e8+mxxmrVR3kLz7i5+KV+CfSeDJCT44whdEeQ4gTcXi+hbi4+ogjvff7a
	 Dnz0exQeBXpD5JbSfyJmm4yPtQOxxAq9DVC/rAodtHr63YPir5ExdVbO2AbxQokPPLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
	b=bAtr2Zh7CTPfy2ZYBrzX1FcNN45SWbHHYopoTXEojKcMMku98Jqdrm18jo2tSmdgPKBp
	 4lapl96TBEMyGz4u8Dw7GvavEgQ9S2mjWzKdhUuZcvKYMpvxi+hnUadNQsyTYq94DBi2D
	 /t5FcsXNHdlR11wmfnHQkEEi7ONkaQMpbZdTFcIjczOYlYcalpIYFwKc+2UrKNRFXy00J
	 NpWjODr1vip1Y+Z71CK+xt+0mxmlUUj0mDys23JYJnLF7Ts8IHaQ18UaefqtkuHZvZNdu
	 97JYwkllgzG3M1woaB9U5p/7gLrnImWqovj48vaFJZ+l3tavTXT1Ckj57KQm3bRcWgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3YfkJpI;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CA6606A32F
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CA6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3YfkJpI
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so8357277eec.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229538; x=1796834338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
        b=p3YfkJpIW514gbmm08lEtZh/6wEJ0FVC52GPnLd+XauKaqnzMAoxYQMQcVRmi+0oXY
         JSyj8uy9jkynmoANsXwlcFYmCr0NDF+31ko9YVGZ3MPtuncj1uFZth3+spu8aAAWNLTd
         tXxpkAG8MapCWSdO93hgOICecCEh33iNtW7BPT0MpYMYLKwSnzoA8s1Gw+yThuc3rDaN
         VpzweRQBQ5VDzAX0qjMwu911o6uQt0BLi3MLM7MtbbDwwFFCnDF5dLn5DxJq7il9eFZc
         YnOqHLkdRwE3xX45KY8yxm/wew1HTgXe7nwOzFBiUwBS/CjDY4l4sVlju/FK1sW5DiDt
         /S8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229538; x=1796834338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
        b=tBQIjYzjwii3/fn7kbNXc7AlPzgsuk5d2dFsqJag/qQtwuQobAPy8xxc5B9teLYJI4
         l2eCb8G0CEu2SQANAUfaNsA87brYmRYQs+5TRwd6n3678dVoT6btCXLShaKl7xwi1ikk
         VsgKAcAvTgFwPIKXLWtRuPJBHpEF3JJNiUIPmb9FZGE2j2e92DTmefzMWJ9BDTF0KkAl
         C1I3HGhaprHBqKkFYy5CA7F6RmYd5e/AKlA7wrY0x8hICB2H3JZ+86LrEd22cxtnA9Xb
         GBexSf5W0vlVeWI12OSPWPjL4Vz7bmTu6bdnS4K+uUuIjTHBNQVJd2IvQtmTHfKax/PA
         CeRw==
X-Forwarded-Encrypted: i=1; AL+hErFp/3ILD4IvUFrYovkSq7A0czdf2iDPk0oLcwGgGpqNLTtyPTfQIH5MmO5XFAXMnggp08Hb6b5z638U0fJbzpHxjA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8i+CAduB1AIWyroE2LGauzYBiJVqte6PLMMug9gtTVdm1EJp7E
	xbPHvKjNN7Lfy4EfI9ie8Jy8YnTUB8MgumdUeQQ1/yC14849qFADodpo
X-Gm-Gg: AZFdTZeYF3eLjUQEwXpgXufqc5tQIuDqWJXXn5+anuwBh6ho+jFkX789WPf3Ajyj1CS
	0xVNxhBOH5TdT/u6vnbe9xshQrRsnqbs1Db0x3wyXgrp0oC05/jFrNkE/Th8lCDa4cQEjClz8on
	LYZWF4N5Ird4UaIudyuZAKD0DhigBemLcpuoh+vqrOTXiqlwHhXqtdaKUc8mEZCx/buBndBDoel
	SclyYmB/YNoLX5EVpiCsEioNhijELgqgjap+3jJGGfL28sSBl9H21Ot157/YGWGQdWThUSf71HI
	rGtSUCcSh2YVHhxgQHfnvDlHAGIbzFgjK1MKRKw1W4EeRfqEfNVhuJv3kr1CzE6Ni0zHaENf7Hp
	0Al3mmVLb1X9sDUu8fVDOl2Zu2AgYma5fiQ7Aus1gfuN8CqtufcUEiUGY0UNyvtDXawx2FBo6kY
	qJKFNNH10LYj8Uls72Ibuc2ENk1K+nHkxqrgh73fGm90DE/vhB5+E7wCz+IJX2fMgw5XuNQgzIb
	NzC4llv5+r6UmokWDbQB+aTSOi7UiY6Hf/ES8+nB4lDVNUSebi8zzjdVPhvc5Ene20Ati4Rh8np
	RE0its7cCe+K9YbmZi5jwGV356sI6EMCgxzXAfUd+ID5O50IHgv3pkpTXSg1Cl2XGVPyGpaScNf
	i8Xj0saD5aGkN4g==
X-Received: by 2002:a05:7301:c005:b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-386a0c0757fmr38947337eec.20.1796229538019;
        Wed, 02 Dec 2026 08:38:58 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62969704eec.4.2026.12.02.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:38:57 -0800 (PST)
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
Date: Thu,  3 Dec 2026 01:38:31 +0900
Message-Id: <20261202163831.743683-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202162645.GG3157946@ragnatech.se>
References: <20261202162645.GG3157946@ragnatech.se>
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

Thanks for the review.

On 2026-12-02 17:26:45 +0100, Niklas Söderlund wrote:
> Nice catch, but could you move the magic values to defines, maybe
> something like,
>
> #define RISP_IO_PARAMS_HEADER_SIZE 8
> #define RISP_IO_PARAMS_MAX_PAIRS ((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / 8)
>
> And use them here?

Will do in v2. The check then becomes

	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

and I will also update the comment above RISP_IO_PARAMS_BUF_SIZE, which
says 2048 pairs.

One related question, also in the cover letter: risp_core_job_prepare()
in core.c rejects the buffer if

	pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16

which is 1023, i.e. it counts 16 bytes per pair. Should that become
RISP_IO_PARAMS_MAX_PAIRS as well? If so I can add a patch for it to v2.

Thanks,
Hyeonjun
