Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228810;
	b=0zbpp9Wi56qFcRzGlkdtwrDBGQyPAraDKomKMANNFwG5Q+KoIQwLD/n0ym+IOi1zLjkm
	 X/liPAZhbF9tsWbDpLXwUSdXx7TYx7C8mEcRRdY3cMpi3Cl/xa2rAq2FSY6Hr3ek9iAhA
	 8SsMHgmZU9VZWEiS+CCSWH9xoIsjT4P+Bx3y1WF0fbqno0WHusNo/rDZer0FAiLhqii0g
	 sD09FtYob7GisfvE7kJAVk7UIBy4zOWsFpzv6NPZTupmze3jJmnJsKXQG6eiuJGb3/Xdv
	 co4dEInQcxu8dI55mQbrwvek5jgB3CqXHFhNLAtfVdr+NkzkpyKLyGm5x0J8Vcd4qwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228810;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=t0cNTknrKNv96Jj4EwRigBBfGg/qe7MfrU8c+PwTD+k=;
	b=Q4AXqkTID2APwQJS4EmDmhxzqP6tHrrJ9uyVhpjqfuKUS0d9kZ0NRjIJ6ygV3EbTtbBX
	 ACj3oGJ4tdag3KvlOwHxbOKWJHU0zfAswg7hVUzRbgiD2d+7uGH9oSD3BUdvJo/MVPi/Q
	 qwIXgyPC6ZvGJHs1x7+00etb3qzT4RKG5FJ3I0WHhxEeURskGoeoXaohBw1o3vUONVVyt
	 rLzLrdz2wo0QC6Fy9j/46S9DxalOv25s4FyG+AVuVm4m5fT6SYcv6waDSPMrRgnOB3783
	 0d5Fsm0y5woqANNaYqO/l04MWbi1kmzzhFe7G48Uhb123XBGQRnTTmO5b1klKzUAFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b="smc3Kh/H";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H02mGqse;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286C1606A323
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286C1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=smc3Kh/H;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H02mGqse
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 68AABEC1486
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 11:26:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 11:26:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796228808;
	 x=1796315208; bh=t0cNTknrKNv96Jj4EwRigBBfGg/qe7MfrU8c+PwTD+k=; b=
	smc3Kh/HglGao1s+xCj/gXVJXy62BbpNtKgMBRqylS8WTPeGIO4G32nGGKuiYU5z
	Htlt0//y4JX8rJMgbQhGhLje3OClUx8He63tb6WN5BHRX3CzqDePEjUtTyHKiUK9
	LYJWxorpSI+a7ubK3SSk5E6v+bfAaT6CnsNtmFKVAxfcyQaBIrqqDkVgRRzT66Up
	mEF2az7OPX0QKHMjaQcngSpl80oUrXBdRibvNTV+5xvyNO4YFQeVLKeieMC+1qcd
	bBSwzKYsLUpgJrvTedB2D0B3TWoEsz59H42md46+BwFpK0rrbJz3hlSuWA0lv4Gs
	OCII9XPm1AU9B+HsJ8n4tw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796228808; x=
	1796315208; bh=t0cNTknrKNv96Jj4EwRigBBfGg/qe7MfrU8c+PwTD+k=; b=H
	02mGqse5ZipE+zVSLk2SZam7aLS+8rHgrwnjz6jgobn2yDjMjOA+NPeiLh3dC071
	/q5AZmskkD1gGD+avUS+wAMUT34yzNwj7SqEU8ptt3x4/HQufj3iWG1JthLsrcCN
	62EI6a9f4Hp1V6tKLYGCncsCfJtz+wxUXwrew1dFF0x+0pRFxNhRq8BoDDYewh/g
	tNSTZy4kR5NN4xO6zbgjq8hjpeBcCgJAZU8JgufMBMXd7LkYVny+NZAFbzyDbUSx
	jJwQFJ54/wj8wpco3ug99Thy48bOokKKQHbXCvgG7qCubIwx/JQx25t7o0IKkfCe
	Ruz7fkB1GototmkL74Q2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796228808; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:u2hDnaorYfwXOCUyf0ZJeSdvlkTOFEiLuYmamIQdbOppvSb
	Me0mV8cK/VTNKQQjMJ07ABIAi053LsAVfz8p8ezay2dFjBQrBfsvFa5Lq7WzmS0d
	uh5ZDACVeFVYUNQl0hUcFqfMiXLfITT5WsbgsByqGqcKLIUllvSJFkynpB75+jUn
	i/iCZn2u5Vg5CvRZREbJJivkJIlKMqOxVBr/tohTbnEUBSeeUN/gRsqO1cLBiS+0
	hjyauoZH/zzhstEY3Nor8lLE8VGB9EI3u5oZ/Qdx66eW+w73oKP+UdrLV1F+NdLQ
	71Ga4HJdGtfEUfr8051xlNEJ7a4m/RYw3HmavwA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:orAFODBVW3Wh4I1dcFAj5Bfj7kbTi4viVSyi4ztKVck=:ieQz5W9WS+WXOpt70FxSN10rQf6At4dALAJAWFzeLM8=;
X-ME-Sender: <xms:yEYQa2go9VfgOGjhRNA_xIjvk9uJKq6i8wRA-s0DgfwPE_oiKZPSOw>
    <xme:yEYQa5mEQ1jalmpLQ4cYq-BfaJYvgxezmotUgUi5XX7REKx3ivEy4FxP8ghj-WKTj
    y40jzD-pJdwz2dl_4tOvCyoWoG7Qf18UPIurwLYgiQw-Qx574OOuoCf>
X-ME-Received: <xmr:yEYQaxvACrDeVXmbZx8GlRnIcPRIDk9FtLmwZVOwfI-Nch9N2LOBPy5hlmFRrlSl1iPScIUEquYFb5-mGmLJ_MPWJOzxh78>
X-ME-Proxy-Cause: dmFkZTGw/XewOeUkQeAJnXerRBTRFvNKu3gs08OF8omX2P4OzN/0wL0widKVoh8YTN86RQ
    VAv0C1XwkYpA4dqsG0yhIKSeE/132Xi7kK2fyZMgrm6yL698cUjw/EDYTdL/ZVICyNo91x
    VPI19loR34nvRosYFj5upJEslm6F+hGvMsdXBvzUxmtHDJroNzKNec0uJF1go3I8V7xeyq
    aFykd4iQRe4v2LQRDxp5uL52VLr7JGWOuy9p9CX1YbL4a2kqnkcx3rrTsiJXaXTJnhuAZx
    ynn8rBQhzprUwkDbpHb3VJBxopBHvj6Ys1vcrx70O/W7u85mOaFs4BVi7XCrlfGq5ssThH
    /v+JoUq2bC9Pon+igYZrgWiA4Kt71s4cxfdHrllJmOPR29lAkt5i9CLuDLfEvBH2tmrQIr
    ICvokuhFZTlVHZcfxu2kEqanyJ7YJAPntMjWn9MKIzZVc9MtrsmS2Pb4te8wnfiNcUQ3V1
    W3CMnDsdozFZsxAVvR2Dz4MtFxWsXp4aREeAN1BAV8fF9K4g8shXxgieqVJVV3EAqjv5vG
    zmv7NE/fa0pRl/fQCpaeZSATLj7fYoghf4EaDBmjiqhts0YMxUqshhiIU1fOGA/fLV/mjd
    EnaKqYtx52Ya7DnNhgdia08yIcgaO/MUHSh5/FCCrdsav2QM7SJ47GTC6m5w
X-ME-Proxy: <xmx:yEYQa_bCnC3ecP64JsZE4wPuBBMX3P5VBXajaX9YQWvwevTueJcFTw>
    <xmx:yEYQa5A2MNNmXAaQ9AKP9X_2vC3g09if_vtFVLn5rIqmldgbeiCZ-A>
    <xmx:yEYQa39R7nqL8EsLiRV6Ax0yRIygzpdwLBqGfNUhTNB-mxHvpdtB-w>
    <xmx:yEYQa1TJy4BmzOjiVo-76eXpLHmCxgG6nvzKLFP3TSzLJo9XI5_KCA>
    <xmx:yEYQa2ipMEFtu4o2RosBnWB1pFcQGg2Wj-ty1bX6FLB9MV7GgQ7BlrCv>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:26:47 -0500 (EST)
Date: Wed, 2 Dec 2026 17:26:45 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: rcar-isp: Account for the header in the
 ConfigDMA bounds check
Message-ID: <20261202162645.GG3157946@ragnatech.se>
References: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
 <20261202151718.694973-2-hyeonjunhong330@gmail.com>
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
In-Reply-To: <20261202151718.694973-2-hyeonjunhong330@gmail.com>

Hi Hyeonjun,

Thanks for your work.

On 2026-12-03 00:17:17 +0900, Hyeonjun Hong wrote:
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
> Include the header in the check.
> 
> Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> ---
>  drivers/media/platform/renesas/rcar-isp/core-io.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> index b60b91f43d42..5c6018491160 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> @@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
>  {
>  	struct risp_conf_dma_write_desc *desc = priv;
>  
> -	/* Bounds check, 8 bytes = address (4)+ value (4). */
> -	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
> +	/* Bounds check, 8 bytes header + 8 bytes = address (4) + value (4). */
> +	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)

Nice catch, but could you move the magic values to defines, maybe 
something like,

#define RISP_IO_PARAMS_HEADER_SIZE 8
#define RISP_IO_PARAMS_MAX_PAIRS ((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / 8)

And use them here? I really should have added RISP_IO_PARAMS_MAX_PAIRS 
myself when writing this...

>  		return -ENOMEM;
>  
>  	(*desc->buf++) = desc->base | offset;
> -- 
> 2.34.1
> 

-- 
Kind Regards,
Niklas Söderlund
