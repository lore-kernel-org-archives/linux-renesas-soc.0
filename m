Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371040;
	b=eQCOVe6feO3YOtn+41O+veFtMSeETleLda21W3iWis74Tf1wo7crcUbMbW8LKH3gNLd+
	 a7zOHxkLKU4zKiayq2Ky8bxMibE1jxL2HQxxC1hGAxvMJKFz01+S4oD+ijOVWr4BVS0q+
	 JhBQpAwt5VX+nLsD46VeYCuywTPYpMMCcTxPXdmpFJlgsFogsdduj0pPWr9w6GwCte3pQ
	 dOXhoaStv1Gu8RIdU4nVfguNVo+3SzyaHodvDzVwJaG8QErcKRLwIOtGaR76/mKxMNk4v
	 17fMHIsBw3voDW5s3XI4GcFI5iXCbdco3RxfO7Kjj+Yn8Zs0vholWoT6Qx5m1mwyGgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371040;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bE3IUl6cNEXhoB+ZZIXwDH7xh15dDTaKCuRZyJu9FfI=;
	b=zdWUrmwOJ78gnefzcx+lW9V9yUKVW9rW+qCSMtAuN4Dpsl8SVbOAhzt5Cw0RyJM1aA+e
	 L26thi2rgoQyS+uXpKs40PO/RNTJsWL60H2AS1kYTS7hTgEhvkKNSRt5BOVHkTlv/O9a4
	 xdPGqlmIlvQXFZ8vlGjIoJ2xh/DevJ5x+G5BGKrfA21c582ErUTBX43veExLxqC6+TK+B
	 syhiomW6uhmCwVLZ5mlJTgYVKMkewTvJKTEdzFFlE4LpnVWhMN1fQAI0n9xRe5hTaCVGQ
	 8NQso9oHoAbG+S28KtmGQWyDaJHmJJrcH/HE/0zZe3v5Oh2XfIXbhzq8dl/0O4Qq+Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="Gg/XthlR";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A0A606A31D
	for <linux-renesas-soc@vger.kernel.org>; Tue, 15 Dec 2026 21:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Gg/XthlR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=bE3I
	Ul6cNEXhoB+ZZIXwDH7xh15dDTaKCuRZyJu9FfI=; b=Gg/XthlRVSglJOz8XMVw
	f1Sr1EUm6TZXggtOe4qWDhlzRdZmRW0XK8VRoKp1ZreZ9/81lpwM1XgJJ1+FqUec
	Ib1UsSfV+CQJgx39taW6etyDNdNMA6/9G8lNbNEy0Pm4T/Ak+nA4zwzn9V+2czT3
	Gvdo4lXZ4ejkAyLEkoeIoXzTz/feLTIkWYnvXe8ju8cvh3tu+ALJ24c8HE0GKq8X
	mBAUdGXNHCEf2sn8vMqMFBFZM/bOkw7xUrLroKOKbYe31uIizmgOrKN7fVBWPvnK
	YKc7dhgnHmEcho0ZrMXUbtk+kkVCThzgn2g7DnfobmfHCP4vf/Bca7jI+X52WCZU
	/w==
Received: (qmail 781012 invoked from network); 15 Dec 2026 22:43:56 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:43:56 +0100
X-UD-Smtp-Session: l3s3148p1@T+sqDrNicqgujnuH
Date: Tue, 15 Dec 2026 22:43:56 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i2c: rcar: release DMA channels in probe cleanup
Message-ID: <ayG0nBw49Jjx7hh5@shikoro>
References: <rc-vc182-v2-20261209-20f566d68802@gmail.com>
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
In-Reply-To: <rc-vc182-v2-20261209-20f566d68802@gmail.com>

On Thu, Dec 10, 2026 at 01:55:38AM +0800, Yige Jiang wrote:
> The out_del_device path in rcar_i2c_probe() cannot leak DMA channels
> today. Only a Host Notify setup failure reaches that label. The driver
> disables Host Notify on Gen3 and later controllers, and earlier
> controllers do not support DMA.
> 
> As Wolfram Sang suggested, call rcar_i2c_release_dma() after deleting
> the adapter. The call does nothing on the current path. If a future
> caller reaches out_del_device with DMA channels allocated, the same
> cleanup will release them.
> 
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Applied to my for-andi branch, thanks!

