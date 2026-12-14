Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265486;
	b=ulmx7qrWXBZshtgV/MJxTZcxzcrrICXIoB2RWiFIz9zK3DWPw7yFjQ2A1MA0hnGFBZzq
	 rhKFkRtWpz4F2oEB+wb3lx7c3ynlz8+JLuu9jWxNz5RPR7A0EDkHO7P+TGnZ7xinhLcSm
	 BleqYyBu0kdzTQ9d/6SztJroPWIXlD4j2aLYaIM772GUMVkIUEHJYuNvPb1JNlZ//o+P0
	 BFjrdzpK726sxpO/hen36ic6Kxo509ltUq/SY3kz23Zh0L5SaT3qkp09Z6NEGU0w+DJIM
	 WLpiZ2UH6sb6vA1r9U6FVmYWXfu86CydovWoQxqAT2zDlg8ZTe02pI2llF5soenZSoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=XnzYVky5PT4Y90XGtjZ6DuKSzd6CBVLU7OwLFtKB7pg=;
	b=pwCqfcBZZxM+S5IpOq04Kfd+vkE1K5NEygyIn33bIPmzHEzHEBgDGRIyJ9TS/IQg7zGu
	 t8bIIFhTkWHrF5eB2Q3LRagSPIdO+rx4FjZT3si3i5NGl7aXn4og/dAGSKM6F/baS33mK
	 L+7ohJ90v+pAZt414Eli2J0fPX9LGGQtN7OgDkVETt79UZGvS438TutpyH03hTNPUSYTw
	 rTfHi2gpHVtPailFbBsDpsDdOVYxrwy2iqeXsLL4UYDflhsf/g9+sixX/B6MbPJ47KZeB
	 RPeijou7F1EEZbAclu/D4SX12nvQZuwrKCDsNvdNXJmsnlAYJOMxwoalM7hq82MqIrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=gbERWd5V;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1gST0szk;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B223606A329
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 16:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B223606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=gbERWd5V;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1gST0szk
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 75E6F13802D9
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 11:24:45 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 11:24:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797265481;
	 x=1797269081; bh=XnzYVky5PT4Y90XGtjZ6DuKSzd6CBVLU7OwLFtKB7pg=; b=
	gbERWd5VYbwHupxc8v44x7AQCfHLEr0PYeXgLCk990wqE7Lrb0idTY6i4/cCWNbl
	H5UE8XY6lbLK0ShuNjjAGkcOA3cE+YORC0pgcjBdN+0eby4vTCzhTxXVE4zOSDFa
	n4e7PknEFPM2Yur8LlhH7WhIaSNyGyhoD0lut1BGnzznjPgB16CYAAq86lKcMYee
	6jbNzndTFVGRFBFOccKAqUyxJuN2NxnYiJ0J2W1IEtOVj1ZyA5DaN6wrfFza7D+C
	8q28ha0jBzP+fJ0ox72O+IwrO4H+uURpm4xJjMJ3odnT8IpemJS2Ts6SmCrj7TxJ
	VEkPA3dMR/188sGvrrL+VA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797265481; x=
	1797269081; bh=XnzYVky5PT4Y90XGtjZ6DuKSzd6CBVLU7OwLFtKB7pg=; b=1
	gST0szk09qVLR50evYmA+9T+6//EORU9T9m12y17y9P71ejdmYq33sil7M85QENK
	covRXAGnUN2J4EZ5CMADIxlx2VAsxt3IpaxGmInwfdP2xSveqghUbvM1josKrLut
	1esSS0qia20dyKiET0Vl/9wuceXrbtqPbib1kMAPknk5sPx4HPbw28WY0CRF3tlS
	+NmYJB365+IFz2fKp+ocyTzKO2Hgr0/OKOKmVBWr8TGdoKNtv6laXbJOQQ0OKYg7
	zGtkw66m6GHOm5qFsuU+PmeTYc96hfwN+NDdZzXzTm8tGB81gLRumsPHKqFICqCE
	Km2krjTd+oOzlCkorCYOw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797265481; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:khLTF25bwvUf7/fBJw32aPjcYwQl5wJ/991hzYHozNAZW7h
	9oVJLGR06GvngQFK3ktA4xaZOuXoScRNMdypLUFaGEdP6Ccx25ArP9e3u84elPbO
	o058rHdCuIu3c/MZ4hBMJapqBPOtn2d3n8hn5eqEVXmgYNBXcoo+6WrJj9XOOFRt
	Za442MrQazDQknwFmzHytrNj2eSwnxgthBvxw6Ng5YGjuNPQt05tABD0UiZjK+9w
	GaOEmErm9D2GnkzRAn4G9nIrdO+9+mfgxurqu8U2mMzuqSuV5vqmC7A++iks3URR
	MRFFFD4cve1XKRscBatnGtcov8ZfDR6A4D6GalQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XWv4CZ5TFVu0CGi11UDt2B1YmfPXtzrWu35ZJrQiC8E=:7RRbPW0gImKVLTscyogz65epSWmCD7uBQQ8EytQkSK4=;
X-ME-Sender: <xms:Rhgga7_kwq0-NNBEgFZpsmRU8DbE8e-PHrw9w27jz3P4lw5m0V8FEg>
    <xme:RhggayjTIXOCGex6_MtXFGqAsSONnWPA-szIfv1SzkZUzk_colghaImgfmgNWPeYs
    ilRG8CbvGIpxstjjCOUUW6XKqh9BpiBWbMA-oppoC3t03djZyHWH5ED1w>
X-ME-Proxy-Cause: dmFkZTGH4aB5c3PkzYHsqUuOkrkoYrXk3mOBXJKpz58D5RVEfbWcABl4y4T/lLAXeg862N
    1mVzSGcOi/c0zEpT45o9BvyOYzmfiS0tKlwi/5nUecDBKWetd8DYbCe38vFLumMd1vUyOS
    Kz+Kq3OzEOjqHbUDjE3qzjSQXbGc+XxGKUvKoP7PFVzqLiT6uZjGtMac3KxZenr44aTR7v
    tKSf+6y28HZWHYzRu+4giqwg2sWbiv8c6vpJqX1DJM9FVDuxQ82RYHPSOY1ebrAscnGI+3
    OBpU3WITFq/ehRuWUsZ0cnEcZpndogk6xweE4sbCt5hPs1Il0b3urqZc8sXup2d+O1grDg
    PjBHbg7h1uInNW1aFzqBpLVPm7bDrzgNSD7k8OsEKShpme5bD7msQVmpMALjSUgb6FMHJL
    FdaeGnJ88wQlw8nZTIXPgEmu3pBJKxdfN/dJv0pDkn1eGCCxJ6A+WlgPqHPQSlpKG4aCP6
    ZTF/j06VteOypCncBSDYBSO+JFs+tT0Lq5upyevb2fZsl+QxwEYU0Uoij4GxJGDnK7oGzY
    dDhHr1SLJDxPxOf8HC0mxWl1WpfYHZ/P13aX9/S0YRuFpmSfqQlfzqDJDAgql4fjqih+gR
    mwhkBOuit0aEgo3yGylMKiHZljjRaUGDehBR8B2O4Isjtr0D9U8zBUtY2HFQ
X-ME-Proxy: <xmx:SBgga4Aoyz7XnDscXp9eeSNQkgoqBLDzeRrLyXBTmVMQKAhLIgoGdw>
    <xmx:SBgga3YTASCuaB1dmmTqmL55tj8G28x2_FJL5ublfHYpkkrvUvhAEw>
    <xmx:SBgga7UCRuoor_gj5sH1h0MtyT9sRwTivyZR9yI3Q0GOhYF8Jakj7g>
    <xmx:SBgga-P0mZz_7ppZzVqLJBBbuPU-ujEalDoYUdG40oH7W3aVhcu18Q>
    <xmx:SRggawGxHgJJPX-YtZKVCcWivYgUTZUTk29yIlqMTSDq0P89Ih9bNOnl>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2E707F8009E; Mon, 14 Dec 2026 11:24:38 -0500 (EST)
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
X-ThreadId: AnsKvlhXXIaR
Date: Mon, 14 Dec 2026 17:24:16 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Ovidiu Panait" <ovidiu.panait.rb@renesas.com>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Ulf Hansson" <ulfh@kernel.org>, ai.kyuse.uw@renesas.com,
 horms+renesas@verge.net.au,
 "Yoshihiro Shimoda" <yoshihiro.shimoda.uh@renesas.com>
Message-Id: <85545ede-0bb8-46f1-b08f-29e73dc0bde7@app.fastmail.com>
In-Reply-To: <20261125110049.3640-1-ovidiu.panait.rb@renesas.com>
References: <20261125110049.3640-1-ovidiu.panait.rb@renesas.com>
Subject: Re: [PATCH] mmc: tmio: Scale the request timeout with size
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Ovidiu,

On Wed, Nov 25, 2026, at 12:00, Ovidiu Panait wrote:
> Currently, the driver aborts every request that has not completed within
> 5 seconds. However, the host accepts requests of almost 4 GiB, so big
> requests can take longer than that.
>
> For example, on RZ/V2N, a 512 MiB write to an SD card, issued with io_uring
> (and no swiotlb bouncing) takes more than 5 seconds and is aborted:
>
>   renesas_sdhi_internal_dmac 15c10000.mmc: timeout waiting for hardware 
> interrupt (CMD25)
>
> Also, on RZ/G2L family and RZ/G3S boards, 16 MiB writes to the on-board
> eMMC (Micron G1M15M) may sometimes take up to 6 seconds and are aborted
> too. According to the eMMC CSD values in the datasheet, writing one block
> might take up to 6.4 seconds, so the transfer is within the spec.
>
> This timeout was added in commit 6ff56e0d8e02 ("mmc: tmio_mmc: handle
> missing HW interrupts") to catch lost interrupts and it was raised once
> already, from 2 s to 5 s, in commit 0df9d2eae5e1 ("mmc: tmio: Fix timeout
> value for command request"), but no fixed value can fit all request sizes.
>
> To fix this, grow the timeout with the amount of data instead, by 1 ms
> per KiB. That corresponds to a minimum rate of about 1 MiB/s.
>
> Fixes: 2a68ea7896e3 ("mmc: renesas-sdhi: add support for R-Car Gen3 SDHI DMAC")
> Signed-off-by: Ovidiu Panait <ovidiu.panait.rb@renesas.com>

Thanks for your patch!

> --- a/drivers/mmc/host/tmio_mmc_core.c
> +++ b/drivers/mmc/host/tmio_mmc_core.c
> @@ -134,6 +134,16 @@ static int tmio_mmc_next_sg(struct tmio_mmc_host *host)
> 
>  #define CMDREQ_TIMEOUT	5000
> 
> +static unsigned long tmio_mmc_req_timeout(struct mmc_request *mrq)
> +{
> +	unsigned int ms = CMDREQ_TIMEOUT;
> +
> +	if (mrq->data)
> +		ms += mrq->data->blocks * mrq->data->blksz / SZ_1K;

Can the quotient be zero (mrq->data->blksz < SZ_1K)?
Can the multiplication overflow?

> +
> +	return msecs_to_jiffies(ms);
> +}

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
