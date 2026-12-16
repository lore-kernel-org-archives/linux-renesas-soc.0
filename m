Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416105;
	b=bcdsQRyJ7AtMVMQYgQTYY91WKER6KyAi6zj14i5y1t7VT+Y//zkwpHsFFK9pcgCgCmMD
	 QO0NBeg+41TzZTFT18KDDCF6jVCfzuojE8Uv0Xa2XGWuznntuCLfJIO8SH7+pox0ZAGgZ
	 wErWCXwwufXRN8mDAtcMHRCz8QLAT8BPVrTckSOBBbqzww0CgXF3vsFe6cXfm3hR8ZmNm
	 LuEfFoL0laWtvZjoc/nzw8YrMdftUnqDCgQ3EMMBMb6uAO/bdx4SZrWRB9sqno0xKnHQ9
	 1ZFqi6xc4KNQhC7R/XcFf9iOetx5mZvJsA3/WrRz2xaEFgpzG6ISYeCHJkJjeLZemsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416105;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=19G5dF2V8LDQ/54Gy1I4WHIi8SeIiyRNR9hwDyDWX2Q=;
	b=mWfe85oqgzTJE7vwvr2zM4MFgWaKqcFAocXo5Id4ggx1wy2inbHfdlJ9JF8qbgw1qy2F
	 hiCwp2hYptQiCZZDW2ZxkQf/VIy+rTC8wHEqcuyE9vjaexYCvzetTjozbnIlN0uTqQWsr
	 AcKi0QbiydRC+VbGgjcUzcLdiHHCMX+0NxI5kpO4uFFAhDmCBE3y48pBHLRwgXEfiqEX8
	 kmOr+jtqMSWcCrISaRIF62Wax/+1A0HXJj6or5hTxSWlkIMV2R3P7KmO82vOpkePNhPBF
	 lVundxvThjlWYqQPYW7r3R4WtqqgQxQv5KMZM9897IG5ar6rJbwpkQ4JYVeA1Kz1gbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=xrqzv+wX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Eovgwj3I;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5C1606A33D
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 10:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5C1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=xrqzv+wX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Eovgwj3I
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id DBAA41D0014D
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 05:15:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 05:15:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797416102;
	 x=1797502502; bh=19G5dF2V8LDQ/54Gy1I4WHIi8SeIiyRNR9hwDyDWX2Q=; b=
	xrqzv+wXT59dpu8uiuRw/Qp8vIIuCseCgSVG9MMblagsfP1lk+7/QDNYeKdl7nTy
	1k0y7PxEktg7fGO+GgUhjxkHkkVXMVtLNrEj7oSE3/+9oCRbTVptMyD0nXyGP/5N
	gneYlRUdcpp4hj8Ne5Ya3mkX75NflBrsn2/qcWwBrd1nnu0u7IsCHR4RgsvTR5V5
	dupZ6cJ6HEFG3REEasK2pfJiJIKk2oHXjOyIkarPaVWU9CofZo685ILq4is50ZCG
	0OYXlmgijm4LsB0iepvhMT9xY2ygoX6MHIf6E2GQHaNagZMV/xQii2dlWE9HqItc
	MGpjQUAFCLHADVr0Q5vQyw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797416102; x=
	1797502502; bh=19G5dF2V8LDQ/54Gy1I4WHIi8SeIiyRNR9hwDyDWX2Q=; b=E
	ovgwj3Ia+TDjJ7xyevZ0tOZUPAO+tBwFCRJjaNmJGCg596f3aIgD10k+7RcqDReY
	5bb4ii8J5UhwrH5VX2etWTgllLxtbEqvk1DCTFn948S4PWjyBqUrFjBkRknS10gc
	290Kz7cWSbwQnTdxCQcdu41Gxvu5I5H8BprkHq/6/njraBSdoxhw2fCkNmjK6X4F
	HkD6P3zNeG3mDTUNzLKmcxVGSt6JpKEBL+DP2VtYWl2wdQJ+9GNecMIPzQcVENuL
	efIDcnSbxfmWnwKaLCTMuMKn70Qcz4vcsTWtvaxCdSzw8LlFoBOeuPOeUDVnenrj
	MfE1H/Dhw58hlXjG3KyrA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797416102; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmQrcmVuZXNhc0ByYWduYXRlY2guc2U+;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:p1cDy4buy70ACXs9GLEilShDaMMZPCKjSq9eYHPydT1cBqL
	hFtUYW1ZxPm2BFbULhuDDiuuH0IpPGl5B+DPDsw4Q3TIk6lE5g9JeYQEcd6j7Ens
	e0BT9ncBvHhCQ+DU7mHQl4z7NPt1bAr/PgRYEkl0PCd31/tdZIR68vSFKct/gNWY
	Gv4iverm0H+Kx+Eks98ey+vj8sqDtHj2XNaI/UEXGiFuKwcb7v5eQTErVhY7fIJj
	71ZxCZAfjv0hex6+6y+6r56wZCMM1wIhzZTuWiQJwxsVxOhIbum+czlolT1BLP8J
	vltfp3TF015JSCpP+ifV8VLXP9H/+oUIWfXcOBw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lEN23DdD61jZSgcLd4e+TCWcfjBmCeFJjPV+Ljneivw=:V32UPQze8XQdXFBsLz5938CIBREX1ND4lOvg6wQbP0U=;
X-ME-Sender: <xms:pWQiaw_kleOmq90u608Pi7tfLOhTkEDAS71yeZgV4AC8pgrBMZNFWQ>
    <xme:pWQiaw1mivzvuNVwu37TT0d5FP3SnbV0F_bHDeADNMgoRHE9AznpDYJq-xpU5z9z5
    26lOPs9bOwnPjA5acZlHw18RhqYmO7AtL3IQxw3zh4qLTRRCdXNzlAr>
X-ME-Received: <xmr:pWQia1gvMgJPv9TISW7uV80S6jrNRJnpIgB0IgF-2lqoGel8hpYx09bOXFZok5vUMONxBFPovW3_l9CDEAWpDsVg36RfPi4>
X-ME-Proxy-Cause: dmFkZTEVBEqp0feOOTCf/oUaHwkDC8zStJLnDd2YJsk3RuuosuS+1L3hXLI6y6Ka7qaI1z
    ftuq8QVp1FpQupbd8OXxkvmokKQf+3IJtq0FKeCDjubLIvYvc5I3PuAqv2M9Egt/qxGAAH
    xTaQwNKSuv38456pMz3SwLMn9ExDEr7tkvR0JIuG21xTDJt310uSTvJDV++kTtWvnxJrKx
    AVi7/vqo/U9jwM81OxmAhyruLOUOG5pMfDmrC3DQ42tAHyvijmzlb13+bLAlFEFHVbyzQB
    aP88j0k1+OrkD2+PvWsec/SbZ8ldLHOJtF5nDuNvb9C1lTuAJQ6cnZPuQI2JCKBeRTPaaW
    6WU3b1whdtmPsGZTohyevwtdccps5CtLQlQs/zrZ92ZK8kLJb1RkQuY1nNFbagfmmaATH0
    gHyzdJn0FB23c2BlEJmlvK7XPUNlAmVwi6Zftt8ncRmFo7McmwFGDrk7mm5WX8+HJSmx5p
    hHbVFDCTCOPs4QRVlTtQx0MLPZOTFzcFSIC4JJ0oz7PPV6v9Mbz5sUEfmmKMZD38A6glm+
    dEILYyw8y0/z0EJ9lYNHG6ZD6FrxZdKqtFlj4DorFMATOV+rdKNprCYlwEsGghzvRwSS1r
    bSu+zNIEOiwjpjfMafAu9Fq+OOVGySQLor45XvoqqYZQNZ0/J18UFOkIibVg
X-ME-Proxy: <xmx:pWQiawa3cU0hH30Md9zZux1bPqp0Mtg8fnOt2MhRRsPZBhNa3-I2yw>
    <xmx:pWQiaxVzUo4jqrBRLVT8llskQbQtRIK-rVAAQu8-SeKvfBKF6WqMtw>
    <xmx:pWQia4F9SV-omR7guia0SqnmUhoUlYVpcmMVW-85yEIw593FrpuPxw>
    <xmx:pWQia7Zg4sJMH6I19Ct3ijlOcs_QJF22URzD6SHYGqqqAGR6U7g0GQ>
    <xmx:pmQiax71MHkXkhvQXpi8J8kETvzouRtU9jcj-HynqzrY26J6N3HdkrBh>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 05:15:00 -0500 (EST)
Date: Wed, 16 Dec 2026 11:14:59 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	=?utf-8?Q?Barnab=C3=A1s_P=C5=91cze?= <barnabas.pocze+renesas@ideasonboard.com>,
	Yusuke Goda <yusuke.goda.sx@renesas.com>,
	Yuya Hamamachi <yuya.hamamachi.sx@renesas.com>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/4] media: rcar-isp: ispcore: Update image data flush
 settings
Message-ID: <20261216101459.GB970860@ragnatech.se>
References: <20261114-v4l2-add-nv12-v2-0-a3f5ecfd48d6@ragnatech.se>
 <20261114-v4l2-add-nv12-v2-2-a3f5ecfd48d6@ragnatech.se>
 <avrtuJWtbEdnoQqu@zed>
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
In-Reply-To: <avrtuJWtbEdnoQqu@zed>

Hi Jacopo,

Thanks for your comments.

On 2026-11-16 13:21:24 +0100, Jacopo Mondi wrote:
> 
> On Sat, Nov 14, 2026 at 08:55:17PM +0100, Niklas Söderlund wrote:
> > Later versions of the datasheet have an updated chapter on how the image
> 
> I'm looking at revision R19UH0259EJ0040 Rev.0.40
> Are we on the same page ?
> 
> > out flush settings depends on proper stride settings. Update the bytes
> > per line calculation and flush out settings to match the datasheet
> > clarification.
> >
> > Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
> > ---
> > * Changes since v1
> > - Fix spelling of capture.
> > ---
> >  drivers/media/platform/renesas/rcar-isp/core-io.c | 32 +++++++++++++++++++----
> >  drivers/media/platform/renesas/rcar-isp/core.c    |  2 +-
> >  2 files changed, 28 insertions(+), 6 deletions(-)
> >
> > diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> > index cc538e984aa1..1c63194f6455 100644
> > --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> > +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> > @@ -727,12 +727,34 @@ static const struct v4l2_pix_format_mplane risp_io_capture_default_format = {
> >  	.num_planes = 1,
> >  	.plane_fmt = {
> >  		[0] = {
> > -			.bytesperline = ALIGN(1920 * 4, 256),
> > -			.sizeimage = ALIGN(1920 * 4, 256) * 1080,
> > +			.bytesperline = 15872, /* See risp_io_capture_bytesperline() */
> 
> not looking into the calculations yet, I just wonder if this value
> can't be calculated (by calling risp_io_capture_bytesperline())
> instead of hard-coded ?
> 
> > +			.sizeimage = 15872 * 1080,
> >  		},
> >  	},
> >  };
> >
> > +static unsigned int risp_io_capture_bytesperline(unsigned int width, unsigned int bpp)
> > +{
> > +	/*
> > +	 * The datasheet specifies strict alignment and padding rules to be able
> > +	 * to flush out all the pixels. Each line must be 256 byte aligned and
> 
> Interestingly I read:
> 
> "When using flush out setting"
> 
> do you know if flush out has to be used unconditionally ?
> 
> > +	 * at the end of the frame at least one extra line of space must be
> > +	 * available.
> > +	 *
> > +	 * As we can't extend the buffer with one extra line we need to work
> > +	 * with stride setting to satisfy both constraints. Fortunately the
> > +	 * datasheet gives us a calculation for this.
> > +	 *
> > +	 *   FLUSH[pixels] = ALIGN(WIDTH[pixels], 256)
> > +	 *
> > +	 *   PADDING[bytes] = ALIGN(BPP[bytes] * WIDTH[pixels], 256) - BPP[bytes] * WIDTH[pixels] + BPP[bytes] * FLUSH[pixels]
> > +	 */
> > +	unsigned int data = bpp * width;
> > +	unsigned int padding = ALIGN(data, 256) - data + bpp * ALIGN(width, 256);
> 
> isn't this the additional space for a whole line where flush data
> end up being written to ?
> 
> Assume 'data' is already 256-aligned, then we can remove
> `ALIGN(data, 256) - data` from the calculation of padding.
> 
> What's left is
> 
>         padding = bpp * ALIGN(width, 256)
> 
> which is a full line length in bytes aligned to 256 pixels
> 
> > +
> > +	return ALIGN(data + padding, 256);
> 
> Then here you add to the line length in bytes (`data`) the padding
> (which is a full line itself).
> 
> As I presume this works when tested, where did I get lost ?
> 
> ... a few minutes later ...
> 
> And now I've read Barnabas' comment on v1. We're here basically
> doubling the line length then ?
> 
> I think the comment here is a bit mis-leading as I thought the idea
> was to add to each line stride enough space to accommodate an additional
> line at the end of the full frame.
> 
> And to get back to your reply to Barnabas in v1, I'm not sure I
> understand why the additional padding lines (if unconditionally
> needed) can't be added to sizeimage ?

I had to extend the stride handeling in raw2rgbpnm [1] and create a new 
tool to cut out each plane so I could verify it in my CI tests. But yes, 
you are correct, it is enough to add two padding lines unconditionally 
to sizeimage.

It also works in the next patch for NV12! Thanks for pushing this, it 
made things so much simpler.

1. 20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se

> 
> > +}
> > +
> >  static void risp_io_capture_try_format(struct rcar_isp_core_io *io,
> >  				       struct v4l2_pix_format_mplane *pix)
> >  {
> > @@ -749,16 +771,16 @@ static void risp_io_capture_try_format(struct rcar_isp_core_io *io,
> >  	case V4L2_PIX_FMT_NV16M:
> >  		pix->quantization = V4L2_QUANTIZATION_LIM_RANGE;
> >  		pix->num_planes = 2;
> > -		pix->plane_fmt[0].bytesperline = ALIGN(pix->width, 256);
> > +		pix->plane_fmt[0].bytesperline = risp_io_capture_bytesperline(pix->width, 1);
> >  		pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * pix->height;
> > -		pix->plane_fmt[1].bytesperline = ALIGN(pix->width, 256);
> > +		pix->plane_fmt[1].bytesperline = pix->plane_fmt[0].bytesperline;
> >  		pix->plane_fmt[1].sizeimage = pix->plane_fmt[1].bytesperline * pix->height;
> >  		break;
> >  	default:
> >  		pix->pixelformat = V4L2_PIX_FMT_XBGR32;
> >  		pix->quantization = V4L2_QUANTIZATION_FULL_RANGE;
> >  		pix->num_planes = 1;
> > -		pix->plane_fmt[0].bytesperline = ALIGN(pix->width * 4, 256);
> > +		pix->plane_fmt[0].bytesperline = risp_io_capture_bytesperline(pix->width, 4);
> >  		pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * pix->height;
> >  		break;
> >  	}
> > diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
> > index 586a5adbedfa..8908496c734e 100644
> > --- a/drivers/media/platform/renesas/rcar-isp/core.c
> > +++ b/drivers/media/platform/renesas/rcar-isp/core.c
> > @@ -398,7 +398,7 @@ static int risp_core_config_output(struct rcar_isp_core *core,
> >
> >  	/* Set image out flush EOF. */
> >  	risp_core_write(core, ISPCORE_DMA_IMAGE_FLUSH_OUT_REG(index),
> > -			pix->plane_fmt[0].bytesperline <<
> > +			ALIGN(pix->width, 256) <<
> >  			ISPCORE_DMA_IMAGE_FLUSH_OUT_PADDING_PIXEL_EOF_SHIFT);
> >
> >  	/* Enable DMA and set burst length. */
> >
> > --
> > 2.55.0
> >
> >

-- 
Kind Regards,
Niklas Söderlund
