Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928309;
	b=PvBTJorwVfpTEUtIfoOTgkIS/Zusq9v9Zcx6zvSLnKJuR5vjMmfaUEZT1qrhWxqdm7pb
	 Aw/dh7R/J7VLw+gonTUnSavU7bjRJzaY4rDOTt4idraEAi1M5Dg/SMwqrBOAloz8Fqtpy
	 sjtdFqONc3u6E5CAVrKeuQV6qvDRMdKuFz12lt6MfS+aNAzODYYEGsFwWOVaE01605ykx
	 t3d0pIa4kBwn04qMHby6ZWYFBI/pGM8llDo/77F9meZJrf/ddqpuFAhL0GWLQSYqaVX5G
	 CtsM3sJa8k1ayV58a9GLJa9oiiR1mo8cdWsbAEVXNYrUkLqRfxtKT8kBGL6l9NZl1ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928309;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=pSrbSo6eQhSp9aSSYwNmiS+Te6UFca8gybiqFvBHO6s=;
	b=GTS26hNcGwPZDAVtLHmeHU5ANCkAMqePhY3RDOffYwdQjYE93axU1k9cddAl+Xv93Jy4
	 6ebdpRWlzTxz7rJicRdpnsewavP4dimISudrfU7QIZL9jip523MPfXlmiiNnyN5DemS6s
	 EnvyN8Fl/XcG9dxc3IY2EVZpHVi9b1J/gKZdrz1g+BqrrGS8mnaKH1QCU3h5ygsEKNz/c
	 I5nyuHR49lxrexEfuFnwWNF1Jfc7JoWbYUVi6zFPl9Q3Sg+wGKwBgCPvi6zdzOd6hZJIz
	 2bSL32SXpPxZfKos9CM5HNlQmoVd2USJjnWRaPX+AALgxmkh/6N1u3yhs3boyZ/+SdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=HHxjp3h0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O0NZbTJg;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340B4606A333
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340B4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=HHxjp3h0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O0NZbTJg
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 4561C138026B
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 03:31:48 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 03:31:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797928304;
	 x=1797931904; bh=pSrbSo6eQhSp9aSSYwNmiS+Te6UFca8gybiqFvBHO6s=; b=
	HHxjp3h01rbOqBTfmxnk4AOVMkPVtJGYblpoAmJADZJyvANxaJa3+K4AAEY8qnxI
	MFaSeM6RSP6L91MtjDV5WO3r/Zg1ODvDon7NNkeh5AO9Z4gBVM9ecz1wzd8fCeza
	K8E7P6cpUdMNSwDtIv2rMFHAvhBQSvvk5MbxYq/G2aSF7S0pERA4xnKFFSK0Kg/b
	06nTp4lmNeOquobhl/iy9yA4cjWoThVOtxBq99NAPxxFtI3Y4WJp4eT+0Jio1d3E
	RWI3Uq82kbnFdT8IhLdjAAwAFx0GIbT0wetADdfTlTCat4GfU3e2qVX0UflDmLWG
	L9euzEajD00/Td4jJ1rfhA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797928304; x=
	1797931904; bh=pSrbSo6eQhSp9aSSYwNmiS+Te6UFca8gybiqFvBHO6s=; b=O
	0NZbTJgTBIJ1OXfLDEBdoSO5OxcTuhXSlEaVsa2xb7fq5bIzzP7qAK9JDxYPfI9P
	MBzi9k6oe6xgvvYH1L1zHDdHtMw+e9BON15UYpTLQy2B7KLNAuaeto+u8U2qoz7L
	n81o+DusyOKeXXZtwQ+96ndRheLzr1/9wBMVbDcYzsKWYlrIdDDVbvt0oYgKKmDe
	r9I2FAF6G11MnI/xSMWu90k+CMiYnn1WXZjEVi3A7Y/BO92KakTkKER1zE18TLPW
	Qcjs9c3xhTuPmR5GA01x0ywsvRv+lDt67BTLULlWvkX7HsgqhT0sqC1Y8cXtAYsq
	LwUlIjfwPotMTG1c1ttrA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797928304; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:SXLWo3P5LEPTsJr1ktTZkhFaVjgJUhQIIGwGwDtjEsXXhbh
	1UmU73L4jO8ZdP7mS9AjfA6VM/Ll92imNXFE6GjeLydSjsB1I+oE445q2BddZuCy
	CsW636VHwNCk+lb9mcj9RUy83A3rHtr5BaKM44gAU0XhcKsuWpXDOovKCphtrOav
	aO5ArMrh2QylXaY1VldgO2ucDVnpf3LFOtY5Bx+OZh1fsD45Z7gHZLdkmAQPa3Jr
	pizW+pGfUNoCTby0y9MFmQQcwO33REySiVH/e/snmNNRhGPv3GkMNZ4CIWU97lQM
	t91PsG+X/4IIG5iSFFf/Y8p7IByfeioxMM1mKtA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:De3dDbIcJNuZxlf2e5S/4TQntgedzFvHYARJ35NARXc=:h7jVGpj94KiZWZaWSps95ui2MimZPod1n/c66uZ0MPo=;
X-ME-Sender: <xms:bTUqa9afhxkYXenkBJDI7P2JJ41mduJL_4rbb84mtaPVi54-8HcNvQ>
    <xme:bTUqa_MlMIHuAWIvueTAjpu1AFMnuIsKbch75Ev-3vbNOxuv8zyvezfXM87q858-P
    xdYLU8pK0cq3AMSAg2rTVV8Kw0GFMHX4et8_wXGOWry3xsEqH8sKQ>
X-ME-Proxy-Cause: dmFkZTEv96a+6Cj6lyhq9Sh/LMjh7ss2Hd44FsdB0Qn/sPb7r7Bc7cbc1N2DX+bcAA4yKE
    mli4nfcSUdkikzjUCc8dzt90NVop0YyuBH4GjpBPkH2jMj19Xr0ZwYjK/yKzN16ctW/5zD
    eQjXw3IwXfAn5tQVY61SPviLhBq7AEAohzrfbtmUdnBrqVHYNPUyt0lHfy3vj42zYcgAn5
    PSroqIPgmplgG3d6IiUmQCFex8gAnaLpZHS/EaMJnkLksdYsa6UE+AiQctL1aqLr/Pqe9z
    NT28PUd0MCsqkirLP+lWslM4uFsu/Pr40DOYdkSXC5kUz+6K3/j1x2aXQlI1WCkA0G/Cmd
    GiZwKJmvY0f3+aGdFVRxyHUpcSnHfR38DIfSNcMCp3tS/OyS05NngBpIJ1xugpBgIhv/eU
    XOE2dqlmCIEcW3qIH8eGUQmjChfzsLndcm9B2TgEmS0DZcGdE8eksIySIX/AoiyitY4JDI
    nWNyunAo22LqpyGtBe4jbvxlxu1IHMzmSeleVIGkhqeU0v2XgAylGXIAkhycbIafwu/1I4
    2Dp/VW1WRL4AqK327di7AZPCPIXl9QdWcQ++hR3+qyP2EQTvNBGBIS4/T5isFFQDBGm7qj
    7wt34OCVhNwaCBYyhse1G0JOmoebmW6siedDmVvtq1flWNI/yrmlxMN/VN8A
X-ME-Proxy: <xmx:bzUqa3SV5P3St5R9uivU3MwfwGMpFR8wDuPVdmof5m-GjucW-Zte3Q>
    <xmx:bzUqa5dIOWY5hatTQE14nWCQ_liqkPLvHCzybGsdWlhUlOxqgZreTg>
    <xmx:bzUqa7BmhCIQvYeMRKHLkHOXXyrkY6g_XsTdYAG_eSi2lRCTOup-Jg>
    <xmx:bzUqa7k4L0OuhTdfCgZeEx-_HFtZl6mEU3CnJbh5H5kLPeC7rKVCeQ>
    <xmx:cDUqa5Zus08K_B2fHi8BgLfX7Oh4SDFx2kDQXpAk3KWb3CLwyEy9O4NX>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A1F68F8009C; Tue, 22 Dec 2026 03:31:41 -0500 (EST)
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
X-ThreadId: ABPH70BfA6gN
Date: Tue, 22 Dec 2026 09:31:21 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Russell King" <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-renesas-soc@vger.kernel.org
Message-Id: <e7d18835-3006-4125-b5ce-54a454984e62@app.fastmail.com>
In-Reply-To: <20261220153856.26124-2-davemadmaxxx@gmail.com>
References: <20261220153856.26124-1-davemadmaxxx@gmail.com>
 <20261220153856.26124-2-davemadmaxxx@gmail.com>
Subject: Re: [PATCH 2/2] ARM: shmobile: sh73a0: check ioremap() return values in
 smp_prepare_cpus
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi David,

On Sun, Dec 20, 2026, at 16:38, David Maximiliano Hermitte wrote:
> In sh73a0_smp_prepare_cpus(), neither ioremap(AP_BASE, ...) nor
> ioremap(SYSC_BASE, ...) is checked for NULL before writel() accesses
> both mappings.
>
> Check both return values, unmap ap if the second mapping fails, release
> the requested boot memory region, and return early on failure.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

Thanks for your patch!

> --- a/arch/arm/mach-shmobile/smp-sh73a0.c
> +++ b/arch/arm/mach-shmobile/smp-sh73a0.c
> @@ -53,7 +53,16 @@ static void __init sh73a0_smp_prepare_cpus(unsigned 
> int max_cpus)
> 
>  	/* Map the reset vector (in headsmp.S) */
>  	ap = ioremap(AP_BASE, PAGE_SIZE);
> +	if (WARN_ON(!ap)) {

Please do not use WARN_ON().

> +		release_mem_region(0, SZ_4K);
> +		return;
> +	}
>  	sysc = ioremap(SYSC_BASE, PAGE_SIZE);
> +	if (WARN_ON(!sysc)) {
> +		iounmap(ap);
> +		release_mem_region(0, SZ_4K);
> +		return;
> +	}
>  	writel(0, ap + APARMBAREA);      /* 4k */
>  	writel(__pa(shmobile_boot_vector), sysc + SBAR);
>  	iounmap(sysc);

How does this improve the code?
If any of these ioremap() calls fail, the system is dead anyway, as
it ran out of memory.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
