Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655249;
	b=IlFL9Vwp3D2Ce6GeP5q921nDf8Z/+uWxKgtSMxoWzli8ragWEtVoKQZt7y9uCDOQY3IN
	 kiOpUmand5TK6Hi3vcfSMB9VpjMX0WkwLjpPdP72h4r+UG+kYIPZEsMljMM7x3KgoKlJK
	 zW/uD7EQYvXph0GQrU3kqc2VcRXKMn9oCzIJjRf9fDzd+8E7A9TYZmvJOcKQ15u50PZoE
	 qSQgalY0GGHHcfJyAH9ILqfMCi+Yjls9WjP2vkqL6lR5j5JnXvOw5WcPbqGvk2CnwE/hp
	 /Kdk3ZMvLVJb+eCXjHWYOLH0BgGuYn3fM8aBdMMMOyg1vR4CMCe+harlHTsBSQwTNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MGbkEmV8Me2tWRIjdZhiKKA5t6DT3kXCDuJkjTzul6I=;
	b=wSYkKp1/qR6BlIHYzY5l+YTLcu2sMfa41lGfb4q6b8Hgg/Z4TLTZkzhBy0YS8ttdxenv
	 ouO45PvAJW04rIMXo4Gwiw5Blv7n17E/JoHXTDOVtsJ8AOYAZQISqh0V17NYCu9/l0Nq/
	 96rZNd7bYYiyIucQ0DBNDgxqhUJQw2nceJJo70CVWYP75ZnyvbWyULgltzyNncsF8OS9y
	 M95z3vPZy3vGO9JK7JJI8ZRB7hWWLs6tcKogsiswet3yflZtBCsYxYB8C6RIwa4nylrHG
	 RkQBNBNg9sHYdfDkxrQoBSbV3V0XDnHaZJM/rkliMECmMzhGuZm/8k64qciFGt8nSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV8Nv5oL;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD87606A33A
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 14:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD87606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV8Nv5oL
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1473549a12.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 06:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655248; x=1797260048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGbkEmV8Me2tWRIjdZhiKKA5t6DT3kXCDuJkjTzul6I=;
        b=NV8Nv5oLDKxaODRKzm8yO5yXkPXE5NHr/LvUmBj49bL7UplrFI74TPn7Bc2HkOo8Zj
         d/xdM7I+bqtMYWUeCeuZMXS0Prsuw06D9z7f0U9cUeV/YD1yjK2SdpRR/bA/J+N4PisL
         reIa/68Q2nnDPcmD7M+2tE00lmvZf6a2l6V5uZcpin5YE5Tlsp9KWQa08g3WU3/VjW/A
         5LwccxiwvLtnQEBc6rx/g2wxqNi+kogIzdzV+nBWDNRtnCgLBALWoO8KIaMNHQTP27av
         J2lG+GYVroQxEUUwHq3PXH+pHpjyvHJHKo6GooNIDfrg08xDJv1b4WFRuM+r7g17dY3C
         Ziwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655248; x=1797260048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MGbkEmV8Me2tWRIjdZhiKKA5t6DT3kXCDuJkjTzul6I=;
        b=xmAMG27xxLS8/KIX65ZUf8y20QNeuBJUqkLFssoJJ0lSicyiujJYfDZa47YUnETyNR
         mWMpr/Dst6vZr6dm+ztTZsrZY9pvm+c6q8e06iSMZ84AYGt73I++IKRlFWbAelNzFsvy
         irgCO30k6T/+8JPUTnznhUB4nJE596Z40j44IAvL6Agf+Ts56X6LtIC3nSuwCeLG7/ai
         9HIUY+XuG5eHI184pW5nsXFwVrRnPbm3MF08t6J47igk0oO6tgFe9PCCEkBJ8ockG2XY
         ejI0r+9Hmlq4kLp0/9CmO5y69oNyvyDs9d01s9gZQH8Rf4UKCsXa2j3vKGeiv85bBRlG
         TOaw==
X-Forwarded-Encrypted: i=1; AL+hErFgu4KWnzKzjz4TGkBtsraPKrl56wuuTJPbkoZ2e0UmkKPM3Nd7xwH9WkdZ5dYgYpfN/DVUXQug8p/GRJpM0+T6LA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2o4q0D5iwkQKg+XEy+6J3gLzCBdz4qF4GbSL+Gjszdwu9API6
	I1nJeRghKiDVoJIdfrCOz4xT5Jnu3frRIO9j+5FJpcKu/iJC08UHQpi9+QCnCDof/aE=
X-Gm-Gg: AZFdTZfV6QPOJewskK/dv4vRWGF7icaIOPSoc373jNIbH5eIxHG8hVgbZQaV4D8/KDW
	tdvxCyIBydaY/5t/DN8OlF+RnS9IOa3TzTGozxpr9e1rR9S9h0ZWATR58pJfVtrMqBLa/ejy8NF
	XJjcJucWlO2I0cPeH59G7Wt75BFc/HtvAQisLbqqUVNvjkGfhp31e5J+jSzNe2LKpTijHOk4dNi
	SQaytThx3E9fRTA3UL81/EXg4LrFj92NdsEk8rLaXpjbpMmKYfVJSC7Cf0xTNVLHZCA2IJOedUl
	l7bJNYTPyR1MUAfRvYn2324q/Vgj6YyNIkdalXXmX93ruwmofz23PBiDRfQ9c7MF+vzAYJ3nDnK
	OH2WzEdPEJAm4e7mFye3egF72zRmsut6BvXdooJ+gG/Rww92ZmaNAngTi+2WW+hnVLYPr51Z3Mm
	l13H4QyMfTFm/kx1yvu8RB2++EjKrYLxeQ8w1wN7bifZQ+xgXettJ+NYZBhSc5IOdk/pgtisA5e
	/7MJUFRloY+P48J09jbTonbzROJsikDhmvkwvbbr3X0v/0wiX4InH8S9Yem78yGvvHeXdCVAreA
	JKFQ3SRCyGtQsKE=
X-Received: by 2002:a17:90b:4a8b:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3b5e054f18cmr9454526a91.1.1796655248140;
        Mon, 07 Dec 2026 06:54:08 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm17191353a91.11.2026.12.07.06.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:54:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Biju Das <biju.das.jz@bp.renesas.com>,
	Jacopo Mondi <jacopo@jmondi.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: renesas: ceu: fix IRQ use-after-free in ceu_probe() and ceu_remove()
Date: Mon,  7 Dec 2026 22:53:48 +0800
Message-ID: <20261207145348.3562640-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <TYYPR01MB6603F6A201A4A5311F26A77986572@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <TYYPR01MB6603F6A201A4A5311F26A77986572@TYYPR01MB6603.jpnprd01.prod.outlook.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Biju,

On Mon, 7 Dec 2026 09:19:24 +0000, Biju Das wrote:
> The issue you reported is on probe failure. Is it possible to trigger
> an IRQ in probe() unless the bootloader is configured for enabling ceu.
>
> Is it possible for you detect this in probe() bootloader is configured
> for enabling ceu and adjust the code accordingly?

You're right that on a normal cold boot, CEU won't raise an IRQ during
ceu_probe() unless the bootloader left it enabled (or a spurious IRQ
occurs).

Checking CEU registers in ceu_probe() doesn't look safe here because the
CEU clock/power domain isn't enabled during probe (ceu_runtime_resume()
also dereferences ceudev->sd, which is NULL until ceu_notify_complete()),
and I don't have CEU hardware to test register access in probe.

The underlying bug is the lifetime mismatch between devm_request_irq()
and manually freed ceudev, which also affects ceu_remove() regardless of
the bootloader: video_unregister_device() can free ceudev via
ceu_vdev_release() before devres_release_all() frees the IRQ. Using
request_irq()/free_irq() fixes both paths without touching hardware in
probe.

Also, moving request_irq() after "ceudev->irq_mask = ceu_data->irq_mask;"
(right before v4l2_async_nf_register()) would avoid requesting the IRQ on
most probe error paths and ensure irq_mask is initialized first. Would
you prefer a v2 with that?

Regards,
Yuansheng
