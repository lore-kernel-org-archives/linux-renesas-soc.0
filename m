Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539791;
	b=BpTFWgp+grZgrpam/ZSL7it3WoolKhO81o2rZqwTY0zZ96FRv+uxd3hjPWXayVS+N5cz
	 LBAjPvubX3qVcPwNVRFu8+jS9UK/Tgb3IF25o7TdaYfIikt1fmOUT4+qzFlGZ7O3NUUeX
	 08VU409COLP2gbk8tyycjBJfRjMQ5uKlXVIVikrux02f6yMiSWPBNDMCYO0Jz09UqH5d2
	 FVwdJi/609ZG8gmKPtR0MqH3bfCSIBRBLu9SzOtZu/INE2k1tujYWWt5FmRj05aj+biyQ
	 sLamJivyrcSaxd7ulLwwz6yDgPoVh1k8s6S3HmhQZYbtX+/SDFRl09W8wL6Bp7bsKwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539791;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=5tcBKwRf0w2B78OoAk0d0KtYr6FpS3P9JV7D+KJCz10=;
	b=0PmPPWA4a7iCDv3f/GTowPfmV+860PTmuwH+YmLXi9Bu/ukhP6bXaNptpc8jOQd4EMPz
	 UPVCduzAiq72bTwifgTQFB4jaFVAG78yUZQ9TYfEMm2UVxhGVnIx96JFpGRaeXqhEnSvw
	 C3Q9mfPDeCb8Ys6vckl9OrCiVw++Tgjo+8iK4MtlAtYT0uA9Les/cttyDVQC+aAntuBeC
	 hPUIrYgZbf3Fd5trPC854i+90z9ejW5Gb0LlhhXHbbSGfGXeuAV05zeXccCrFQahS3cEJ
	 oW9yqS6Z9ZkNUmm+LeLeCveQE3kF3yVhtU+17ro9r2/cocKOhxAf4l5x0Dg5wwoSuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=uG5vrldd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=24KpJkm9;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A872606A681
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 20:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A872606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=uG5vrldd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=24KpJkm9
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 7DD871D0012B
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 15:36:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 15:36:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797539788;
	 x=1797626188; bh=5tcBKwRf0w2B78OoAk0d0KtYr6FpS3P9JV7D+KJCz10=; b=
	uG5vrlddZf9YVYfla7gIo/ANwOmhW90vhB//vscW5uuO/puk+yu/QIvhbWtkmqrR
	1klayxMYeDdQdM0X5nm1G0TurOLLoMzjFLUHQPv7va1H+jCvbJ5QXt7G/osUDsH5
	Af1fj1Gewa1cVPrWfmZazheiNO0RL1ayc01rqlRPl5iK1Gf2XIFlDsy8UjSrczVj
	NgDk/XeGzwasOt+hEu1JH0PI428xFo7ztt6U5tX21JuNz1+plV/cxWYseQ5c/nkK
	zbNHPYNOBjYoqkFmIcqB02A4GzWrO/d2Ebm19AEGjSIKHLDq+qLxFgorgrwqX4aF
	kG+nXLtXIoIzMFMioxFKOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797539788; x=
	1797626188; bh=5tcBKwRf0w2B78OoAk0d0KtYr6FpS3P9JV7D+KJCz10=; b=2
	4KpJkm9WxA+RLLYv6W9xo2R1Y5ZzSdF0JsdbtOrvCPT8Q9LQ99Nj4YHo61Mdm2zc
	ZuZ4TwuXuB04ktgQKTU+vu11XkDmihzB1jX/JthsCgcgCDKrhda6H5ipmAnw/48p
	eCMuTgAGjDVkqV0zSGgBrsJifqG/UJEyrwduqat5jY+zb4qD1WAUcGIG/smIgMEM
	aGiW++qOHsrEuoXJ21vT7m9vlxZlT/TYzVqnwE7jbL56jVd0vqri/bHKl+/KK3Xf
	mlgeKFZdOVyKwn9Q/rmynQxdHKKnVO+jW5KE1qzDu1H1PXkQInKHFppRFMGgbw8A
	Q3LN5l3z4hWrrCQB086Ug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797539788; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:EssUMJ3e/5v7MyEHux+J8o/gDxPZ9ozzao93pbtD7uy63Pe
	E6Tu+XIIZbxf+Xf3/PQiSmIdjlWJ106SdtYp+PgzvU1+op4pNrri5Siod+POiCMY
	WqJAde7N7LbffoRfrt3QEMq9jOs1eCMGBHDsLA6zMF/lQOZuYQkJ1bDugZlVIHNI
	Cqls6q1Jcs7A89HQS3fVUMlanIIPJlRX0JSykfDT+jTrIzZJqcn+KBixKjhdw3AL
	2eMUlJo3Znrmzm4AyiVIhS9wyRiqm60HvvFLTSe2mimkMTWN0NxxNBG+W383Oblk
	QhbFFDIKZj3GzQ10Ca+kDEK+OCa6aSzR66jVu2w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m/es5kxOtB25pkOJuHvAlDjDqNs9HLGtRqu2r0Jldxs=:ueVsEWUBBQtrvZ2tlabxaRo9pHpgp6B5tqlyWKeJawI=;
X-ME-Sender: <xms:y0cka9dECn6U_sUTxadM2OPYPVOMvg8i5jrl1-jIgEFMmi0QWNHIMg>
    <xme:y0cka3FMUcM2UwUiPhyxPVfXoerWFvY4vxxjPAsH0QlV2CqMNEiKsGMctaks3a0fR
    1qdcMoCTScWRPFt_jIPho3S1R6a421maoGTfH08s_TQQ0WFwxEiz-EX>
X-ME-Received: <xmr:y0ckazgtQnpkhyYRPlDKQlCz03efjv3I9Cv48JsvjsAZwY8ok-R2u2qlUllZyx2PL64Kaa8mhapsCaZ-To8r3drYd7ti3RE>
X-ME-Proxy-Cause: dmFkZTENBDKBMnrn700oYJC6WlDsQ99Qq76YG9fsaCCaEBkna4soE2LOaDMC40Xa9Nuhd5
    lLK2ucw/iTxwzYpCobSICrZ9zBXyPFbMFQAVxDDqdZpmXJMIh/pLiFQHaVL/AMquQe/Lyi
    lNgQj4OU0sZieAi2Y4WwCvrFmpT/lc53PEJjXMh50wtYWX/tBb+HdJYlb9rxdSIBiKIhZr
    foYzBeXpc6pNvw31xdxDWvu6yAB3bbALsrddkp1b/Q0xutSuD7z+snYYrqXjs+yQDGZulJ
    Zy6fq8NyTqncpJiyaoZMtGFmAaIwYjcpCfbXR+pDNcZo6IUsHm8yAe29eUKfcjAhUPuXoH
    dPVVW5UlWLRXsMydDdLghVHNexnbVzPPdzMWthNTPuQLssBRzzYcCMKJAhzhkruiWGvbA1
    YHMxJp53nnV6hLJFaiw/1sQaP8I6j6zqUkylRc4kYXN2BgmKG3vSZodUbKZPJ23vVpC7HW
    nTldJg6nKNlcIvfcf1FnsSPWPQYI1uu16BqXAPtt227sjkJ+gaRXCfax3w/0AFHPuzJU+f
    KVVSSLYEsw7aqzOPkmqo5lD1MP8s4Iy1QNN7epcdwScFHoOoOdlzSAvTofAl6l1OfdyR57
    Dlc1nF9MOMgk9UCGslQrZ7HRs1H2alQpNCq3vjdKjg0pdsHuEOUkzVtpnRzg
X-ME-Proxy: <xmx:y0cka737nn_RoaKoxKqZ2almFHDupAH2HA1i3_tm31NiA33MvPu5-A>
    <xmx:y0cka-c2au3ayaRQDqwvsD13rekXuRK5Fvh-PcR3XYwTvA41Ee1Esw>
    <xmx:y0cka5wnL6UWN0nvdpmvOK9M0_t3sXWJs5isHf7LzwqA9web_goj7w>
    <xmx:y0cka-ybBMXXPnNMwUWudVb8iKWnAG4j53MPdQWgwZxDOI28ZiFLJw>
    <xmx:zEcka7AG31-6GlzXYUWVDuMN28nia3vfoTWcX-y0KcjU7HwJqP1gcQEC>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 15:36:26 -0500 (EST)
Date: Thu, 17 Dec 2026 21:36:24 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Cc: paul@pbarker.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, upstream+netdev@sigma-star.at
Subject: Re: [PATCH v2] net: ravb: Honor the promiscuous mode state on device
 re-init
Message-ID: <20261217203624.GE1104229@ragnatech.se>
References: <20261214082240.24812-1-david.oberhollenzer@sigma-star.at>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214082240.24812-1-david.oberhollenzer@sigma-star.at>

Hi David,

Thanks for your continued work.

On 2026-12-14 09:22:40 +0100, David Oberhollenzer wrote:
> When the device is initialized via ravb_emac_init, called from
> the ndo_open implementation, the ECMR register is initialized
> with a configuration that has the promiscuous mode bit cleared.
> 
> While this may be desirable for the default case, this device
> (re-)initialization is also performed e.g. when changing the MTU
> or ring params on a running device. An interface that has been set
> into promiscuous mode (e.g because it has been attached to a bridge),
> now silently drops out of promiscuous mode, but with the IFF_PROMISC
> flag still set (leaving the bridge no longer forwarding frames
> correctly).
> 
> For ravb_resume(), this has already been fixed by calling
> ravb_set_rx_mode() after ravb_open().
> 
> By moving that rx-mode call into ravb_emac_init() instead, we can
> also fix the configuration change cases.
> 
> This was tested on a proprietary board with a Renesas R9A07G044L2 SoC.

nit: You tested suspend/resume use-case too?

> 
> Fixes: 3d6b24a2ada3 ("ravb: Update ravb_emac_init_gbeth()")
> Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
> ---
> Changes in v2:
>  - Move the ravb_set_rx_mode() call into ravb_emac_init() instead
>    of fixing all register init variants
>  - Document where this was discovered/tested
>  - Add a Fixes tag
>  - Fix typo in the subject
> 
> ---
>  drivers/net/ethernet/renesas/ravb_main.c | 27 ++++++++++++------------
>  1 file changed, 14 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
> index 641ad4054df4..bad456fcc8d0 100644
> --- a/drivers/net/ethernet/renesas/ravb_main.c
> +++ b/drivers/net/ethernet/renesas/ravb_main.c
> @@ -597,6 +597,18 @@ static void ravb_emac_init_rcar_gen4(struct net_device *ndev)
>  	ravb_emac_init_rcar(ndev);
>  }
>  
> +/* Update promiscuous bit */

I would either drop this comment, or move it ...

> +static void ravb_set_rx_mode(struct net_device *ndev)
> +{
> +	struct ravb_private *priv = netdev_priv(ndev);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&priv->lock, flags);

... here. That way it's in the right spot if more bits are needed in the 
future.

> +	ravb_modify(ndev, ECMR, ECMR_PRM,
> +		    ndev->flags & IFF_PROMISC ? ECMR_PRM : 0);
> +	spin_unlock_irqrestore(&priv->lock, flags);
> +}
> +
>  /* E-MAC init function */
>  static void ravb_emac_init(struct net_device *ndev)
>  {
> @@ -604,6 +616,8 @@ static void ravb_emac_init(struct net_device *ndev)
>  	const struct ravb_hw_info *info = priv->info;
>  
>  	info->emac_init(ndev);
> +
> +	ravb_set_rx_mode(ndev);
>  }
>  
>  static int ravb_dmac_init_gbeth(struct net_device *ndev)
> @@ -2322,18 +2336,6 @@ static struct net_device_stats *ravb_get_stats(struct net_device *ndev)
>  	return nstats;
>  }
>  
> -/* Update promiscuous bit */
> -static void ravb_set_rx_mode(struct net_device *ndev)
> -{
> -	struct ravb_private *priv = netdev_priv(ndev);
> -	unsigned long flags;
> -
> -	spin_lock_irqsave(&priv->lock, flags);
> -	ravb_modify(ndev, ECMR, ECMR_PRM,
> -		    ndev->flags & IFF_PROMISC ? ECMR_PRM : 0);
> -	spin_unlock_irqrestore(&priv->lock, flags);
> -}
> -
>  /* Device close function for Ethernet AVB */
>  static int ravb_close(struct net_device *ndev)
>  {
> @@ -3278,7 +3280,6 @@ static int ravb_resume(struct device *dev)
>  	if (ret < 0)
>  		goto out_rpm_put;
>  
> -	ravb_set_rx_mode(ndev);
>  	netif_device_attach(ndev);
>  
>  	return 0;
> -- 
> 2.51.0
> 

-- 
Kind Regards,
Niklas Söderlund
