Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998710;
	b=JjV9T/nbfnWHcMX24ddjS2b+voBBBU2fQqLmnftZgSs6gcaboHADWwbOfvQJAXfBFfEo
	 B/4uS3a+FkNpZeu1XCn5jdRq44Uv+AolBupq2MTjjVJ+fgvxFbkzNzEZJpK9fNyioHI23
	 06wyt2ZWOpS40mgncQAi0Vp39q8hl460WN6gepn3tvYFvMJYie5n6o1GODXe1i/0Eo/lo
	 vBI4P0izXieajoNEeq4QDfF6a+OyLHFQEIbiBlwmsySxNBAmyPjEjiJnmHdcuxhpdaEXf
	 eoA5ZR6ax/r7R+RLpQlDf0sver1ASvS6xzQjBjdZqiCUzbzQNiQ79PxS5GdHtBX/VXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998710;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5IRRzxVELD0OZt+Y7sseODFp29tKxlIeNgmVzIqjr+E=;
	b=k8g89+z7DB7scRY/bjlBjSrk/ENJKfh0PkCLGDXGf3/1+Tm/6xwtz7S6kqsFrBy78pL8
	 hvR5Y+WSizbS+KZ7LDqOyTm22xf6JXDWbNyjcC5RjNLBdGJt2UTAovDEIH6czfeERPhHT
	 XCCD7DeVz4U48Bp2sGR7O4sGnAzcdtdtXMmO927lI3eJ0ExrVYL8kVpfis4biI1LmVzH5
	 FvbWtu8rgFTV4pgB9WN1iDPf7nbSJhjOad78stEtKkVuV7xLgcr84RdNjFEm4nUQ7aYpC
	 6EnErGYMWpOHp6xBS+6XQMzQrlFR/awZKV9KPCtdqEUqIjiFFcek5b2n8hBjdGv9GyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=kdFUWUon;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D195606A68F
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 14:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D195606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=kdFUWUon
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=5IRR
	zxVELD0OZt+Y7sseODFp29tKxlIeNgmVzIqjr+E=; b=kdFUWUonDVZfvjdGQ8ly
	hyJZ+egG02gKxn1MyguCxJZKixmLFF40SgnemKQYGJlVvTDQB1x5a+kRQe2MfE5E
	PYbZlJlgIgVXKwcXtrjE2CNxQ2kL6oJeZjjxwrfxij/9/aV4tUstU3vn8o+EzHXa
	clsfixY0QwSvK81Q9O4sebl4u0BVATut/Yln7ENnS+pZuUZFDGtiGOud6r2qfUjJ
	Lh9+eGkcJ/6Nam+HwY0HXt/IDpFt5MD5ixvqseQ2TXOrd7H6FQgX9tHUTnbS9Typ
	XK63gciW0Fkn/uA4URC8C7BRVy92LRr6VgIUk5V5X7zkLvzEClRyoxE8sVRSYrJO
	ow==
Received: (qmail 1439023 invoked from network); 11 Dec 2026 15:18:26 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 15:18:26 +0100
X-UD-Smtp-Session: l3s3148p1@bAuOXVxiaJ0ujnvP
Date: Fri, 11 Dec 2026 15:18:26 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: sh_mobile: initialize the controller state before
 requesting IRQs
Message-ID: <axwGMgrK1bEFohC0@shikoro>
References: <20261211132841.1383274-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211132841.1383274-1-yuanfuxie@stu.pku.edu.cn>

On Fri, Dec 11, 2026 at 09:28:40PM +0800, Yuanfu Xie wrote:
> sh_mobile_i2c_probe() requests the managed IRQ handlers before it
> initializes the transfer wait queue and the spinlock, and before it masks
> the controller's interrupt sources. The interrupt line is enabled as soon
> as devm_request_irq() returns, so an interrupt that is already asserted
> (a level left enabled by the bootloader or by a previous bind;
> sh_mobile_xfer() never clears ICIC) runs sh_mobile_i2c_isr() with
> pd->msg == NULL and pd->wait/pd->lock still zero. The handler has no
> state guard and dereferences pd->msg->flags, which oopses.
> 
> A short trace from the instrumented run:
> 
>  BUG: KASAN: null-ptr-deref in sh_mobile_i2c_isr+0xa2/0x8c0 [i2c_sh_mobile]
>  Read of size 2 at addr 0000000000000002 by task repro/83
>  Call Trace:
>   <IRQ>
>   sh_mobile_i2c_isr+0xa2/0x8c0 [i2c_sh_mobile]
>   __handle_irq_event_percpu
>   handle_irq_event
>   handle_simple_irq
>   irq_sim_handle_irq
>   irq_work_single
>   irq_work_run
>   sysvec_irq_work
>   </IRQ>
> 
> Initialize the lock and the wait queue, clear the interrupt enables in
> ICIC while the clocks are on, and only then request the IRQs.
> 
> Fixes: 7fe8a9993337 ("i2c: sh_mobile: devm conversion, irq setup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Please check the Sashiko comments:

https://sashiko.dev/#/patchset/20261211132841.1383274-1-yuanfuxie%40stu.pku.edu.cn

