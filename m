Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582122;
	b=NnBJjshmcFXf4CRXTt3+N/mBHM/4JHMj7fgtAUXlPHEvCyKzQFMiDa8lCkCbPI4DCSUr
	 OCqSrN6ttUFmE4ZVr7JMFrSTP+cnGO8Ex+HR6Azeip97EBpMYiY4i5x46jxnxK5yYut6r
	 odEuOw8k8NyEojrxkcAbW5BhEFFxGEl93a2AJ5a97pmrLYCAoE3r2y7ssJ9x65HPNtyf3
	 englDmkB3ddwIwGV0LjaiKeYOcj0MbdgzcwixuQ1c4cBKQQZXXnIaYx1JAIjybbmeamnl
	 rRGmj2fDg1Q1hlyYSrb1K//pB3zqGJ4+R6p1s+3+R3Fgm/6HwUDkIuI3PeORAo28irA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582122;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PzWKE/nii6YxCOgfULWc0wVWMPsKAGBwbPJWTjUKDy8=;
	b=bJ1dw2U3dCMO8+NvwWU5etXuUm9CjuAI8c9ZEZSV47yoW2uVbTobn7sx6F4Yw+DJcGRl
	 ICpl2ckvWLBLwrNXEY2gi52oiXV18U4WRXvEe6F7nCP9nrL7kU/hxiDCAVN5cpK/ognyI
	 ffvkQumzzRbnZ26DPhXoowc7pAY9vwhYE/AzkLGJZXtGOANgfl1WG29Ns7Vdov76BCKzX
	 gsmRcRY5ClvE4fzIBVzkuoKB9St/DfoL5Tz0LJ/Wu5gdR5nVu0KxTu+LJUBcvLtWb4twV
	 zX9Bs0ljkuAh4I8GvRyc8+DjWVSp+qCXcHeJ/d1kxyBN2ZKoOrsrk+Y5fuOrgwl+oqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=cwR9QpIS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mmAfqpRZ;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C00606A32D
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 08:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C00606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=cwR9QpIS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mmAfqpRZ
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 3EE29EC0257
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 03:21:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 03:21:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797582116;
	 x=1797668516; bh=PzWKE/nii6YxCOgfULWc0wVWMPsKAGBwbPJWTjUKDy8=; b=
	cwR9QpISP9HhlM0qbJQ93WCSSH7Bu1q28M+U+vphDAqf4LOdpf9eo2iEfLSvVEKF
	THSaYNjig/28z2QeKD25ZyhppElr2TkJn4Bu4QvFG7UKQLdXhM+L4oSWo86NdsN2
	wEwtgt2SoEs9S8sAJ5SGuPZsAA7Ul3rFxb77+5ei2LO43wjpVqxsskQW5rQPEl8z
	r03jH8RJdUnixxla7VC1uLUhpQmVQinrTLYiKU4p6H/G5IpcQZ5+IWMt+QF8RHUR
	7XceTrCy7DkZax7MqhzXBWYNHdRW4U3C9m+5l2SDtFoQb3gQ7AKZQsOEJxZD0i7A
	lw0KEBT88KVxDzWEt+YGRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582116; x=
	1797668516; bh=PzWKE/nii6YxCOgfULWc0wVWMPsKAGBwbPJWTjUKDy8=; b=m
	mAfqpRZy/R8z6OhzD+P2tUYkr2HqVyjFkMzY117qzbLI0a8EMTGLcaAVW2qvv9XP
	v68hOWKT3CiTcd0FP49BXegII+Up1SVWTMS6jajdwhDVtArLjBvnwjb81S7gyhyD
	6/K1GPZ8iH8rnJoEkWOz3rE4Xci07l8/gsfCC2YkEq0J94n3zh7BIuHBsmVc6aAN
	Bid3x9wy08kfkW6QZeFLbWZ/jt0Td5pWqn0a9OCnOPGk7CqVqXNsUBAdY50R3xlX
	mVnIziWqkmToKDFJ6oNfVUd+pqkQunhhG/tkPz0uLUVsOOAdoBWYXBVrKeGedrg4
	IckWLAu4wNdVIIslzjtkQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582116; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:Hk0qNP3aW63DpnsT33U9xewGZAef5tdPXd7IUroUf+t6pIi
	50l/V6c7nuxshgMkHx3+gihvG8oaIqW/j8RPZqCsJqlheklexjzzWkH1LbljZMd4
	S9ps2qUi2+xAHSlYLo4rE83uKP17BwBcmst7D2WuZJTjzlZIa1b+GyIMUqiKKY+z
	8GkfSRyXDyB3/tj40gqUOOZQdBZK1nXeCPzUci0/Y/Wu5kfEvEapCNkDbWv61ULB
	uiR9aH1e0xa9yXf8IduYENu24TUAFFFZs+UqCD9bf6X2d4fdFuYy7qAWFf/0bwoU
	82VyQfAthNMAhzYe4OE0gF5s3eF1FG97N7+W5Nw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pxNdzvdVgmEpoOT+1duDogxIY9s7jByKBHIbaB0Jh8Y=:wl0HRxrcvko0l7GRrEJK5/L7pfgPYaUx4JbbDdAhy8I=;
X-ME-Sender: <xms:I-0ka8XLfJ1BVTDqoWD9pzctfx2awO9dpe0NkVErTZ5EOTHGfhTCpw>
    <xme:I-0kazKhhQ-9qFGTM4iJSqC9vJ6z8xKhc3pbk9jW8bWUxjfILY7usbYy-30TR14D0
    qnSpHJE0Pqp3awn-JosJMU57VRetwDhDd2STI3xeb8digyohWy-aHt6>
X-ME-Received: <xmr:I-0ka0Bj7icaAVN-RJOcQtNDxYTPSeDoRFRu0VXrI3Td-gzPXZR_2dSfp-Z04jco5TyadzCEtsL68KfYd-5KoYGEM2XrBWQ>
X-ME-Proxy-Cause: dmFkZTGoXfD2ylWntqcz8v19CGtY5Y6EO14OXrfYBgSgWsNThFFtAskGwOzs5X1YRFJinr
    uP4ZlhkS7UmzChSNyCooMtK0MQQ9tYyCeczaC5Rxcf7JpVFKttqgF3UXDGe5yL+zCIJnvv
    cpIEYpSu7JcSB05VKLZdiiEDFsPyyUbLvP98hNivq62nmrocMadJ1iLVv9YjTh6yFTxDsC
    epf16UEmiQjG0WVVNc3+yAI3tAiKd+glhLdXZVDnbyyh2Y53HyOuF6gZn/X2kfmfi6OArO
    y1Jt5GLwGIuq4gQaoa9sEVjWWWnnPPhlAboTBDOaKFZPlRTCoS4+ooocN45SPAE/UheON6
    jB7nM8xYXv509xa6UY1RWQ+Qe+0BaSl/aoFS3KQgL9WswCLC4xaq5FopTouu5EjWo5kgH2
    FuKmRUqF2srblNavStnV6YIwhFy8UrB0Xtbu4p9RQOPqJM9nCs4ZGRs1W/I/4f1LynPVzc
    KtrN+2YGk/8cYIJNx+uy+KwRHo1iFahUaRULJsFjrjYoIgooh4iZfpR4rWIJ4ULQdsAZLR
    Xn9pkHj/FNyS47txcEenrZ3RVRbdVPcs+kua+bzv40O9jlqCCM+cAQ5QeWVLpghIfz98RS
    R+9VKMcnp9+mpaT5mTZ6RWp6p2HrbvC7Lvh2t/nOL0egq9Me0FeRSvxFIHZw
X-ME-Proxy: <xmx:I-0ka7d3ODoMmiEAKOZVxNjHWv3_YSyADJ1BRBwWD7u4JMWpP4EOvQ>
    <xmx:I-0ka72SzRX_1JYBiNLAsjtwxAoJoeybFM9s0o7SDkt8u9qsCphnjw>
    <xmx:I-0ka6j-Ojh4cTLf2B6Ez1GF_HNy4HOcf0mMKQQsgzv0FCuLRK-BIQ>
    <xmx:I-0ka8lZ0C1pXU-5cqgUtcpff8Ch4ukhYvBRGcVQOAXj_6UBQfmTUA>
    <xmx:JO0ka-WCi8AN-EGXi6Z7dmnkyzmos8Xa3oLySCxHlnwnyeIq_4jqCFJR>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:21:55 -0500 (EST)
Date: Fri, 18 Dec 2026 09:21:53 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] media: rcar-isp: Account for the header in the
 ConfigDMA bounds check
Message-ID: <20261218082153.GF1104229@ragnatech.se>
References: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
 <20261218004914.72493-2-hyeonjunhong330@gmail.com>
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
In-Reply-To: <20261218004914.72493-2-hyeonjunhong330@gmail.com>

Hi Hyeonjun,

Thanks for your work.

On 2026-12-18 09:49:12 +0900, Hyeonjun Hong wrote:
> risp_io_params_buffer_prepare() fills the ConfigDMA buffer with
> address/value pairs starting 8 bytes into the buffer, the first 8 bytes
> being reserved for the header. The bounds check in
> risp_conf_dma_prepare() compares the size of the pairs alone against
> RISP_IO_PARAMS_BUF_SIZE, so it accepts one pair more than fits and the
> last accepted pair is written to bytes 16384..16391 of the 16384 byte
> buffer.
> 
> The number of pairs is controlled by the parameters buffer queued by
> userspace. v4l2_isp_params_validate_buffer() accepts repeated blocks of
> the same type and a header-only block still results in register writes.
> For example 171 header-only RPPX1_PARAMS_BLOCK_TYPE_CCOR_POST blocks
> with V4L2_ISP_PARAMS_FL_BLOCK_DISABLE set (1368 bytes of block data)
> produce more than the 2047 pairs that fit.
> 
> Add defines for the header size and for the number of pairs that fit
> after it, and use the latter in the check. Also correct the comment
> that says the buffer holds 2048 pairs.
> 
> Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> ---
>  drivers/media/platform/renesas/rcar-isp/core-io.c   |  4 ++--
>  drivers/media/platform/renesas/rcar-isp/risp-core.h | 12 ++++++++++--
>  2 files changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> index b60b91f43d42..db741d27b844 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> @@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
>  {
>  	struct risp_conf_dma_write_desc *desc = priv;
>  
> -	/* Bounds check, 8 bytes = address (4)+ value (4). */
> -	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
> +	/* Bounds check, the pairs follow the header in the buffer. */

I would drop the second part of the comment and just say,

    /* Bounds check */

The extra comment before this change was needed as the "magic" values 
really should have been defines.

> +	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
>  		return -ENOMEM;
>  
>  	(*desc->buf++) = desc->base | offset;
> diff --git a/drivers/media/platform/renesas/rcar-isp/risp-core.h b/drivers/media/platform/renesas/rcar-isp/risp-core.h
> index 627a762d6b19..5f9364297393 100644
> --- a/drivers/media/platform/renesas/rcar-isp/risp-core.h
> +++ b/drivers/media/platform/renesas/rcar-isp/risp-core.h
> @@ -23,8 +23,16 @@
>  #include <media/rppx1.h>
>  #include <media/vsp1.h>
>  
> -/* Max 2048 address + value pairs in one VSPX buffer, increase if needed. */
> -#define RISP_IO_PARAMS_BUF_SIZE	16384
> +/*
> + * One VSPX buffer holds an 8 byte header followed by address + value pairs
> + * of 8 bytes each, max 2047 pairs. Increase the buffer size if needed.
> + */
> +#define RISP_IO_PARAMS_BUF_SIZE		16384
> +#define RISP_IO_PARAMS_HEADER_SIZE	8
> +#define RISP_IO_PARAMS_PAIR_SIZE	8
> +#define RISP_IO_PARAMS_MAX_PAIRS \
> +	((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / \
> +	 RISP_IO_PARAMS_PAIR_SIZE)
>  
>  struct rcar_isp_core;
>  
> -- 
> 2.34.1
> 
> 

-- 
Kind Regards,
Niklas Söderlund
