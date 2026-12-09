Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858269;
	b=KmxtQKKVDSgMiymuUMWf/q2PeC7reWYCKT4FCbLwcQy5Tg/f/uJEIZVatcDZZF50R5zs
	 BCyvZXm1vUV5iAKM2+2HE2/ngk93NNQUgbjgfh5NuF/FJseSxr05HFUKy+NJXEeG5hfLn
	 4GkOA9t8FAmSIjBofakqT5aNiX+yRsCKHN3n7/2eb6iUXXEocILzQgL/r+WspiH7dxpl7
	 kjF19SUDB1rUN7/RALez35feoixiGcgWCPYAfbwFNgyACyTMtx5A/Jfs6cFyf8ebesd0P
	 pjLq2AlnOU9ggETFLt1D5vO8rwh2VuYA6a5WjJDwmmL86bzHU+WjengjQ/ahKif0/vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
	b=d7hcN5GXrj2Qzf1xOTakTeXPCRsha9oaBJWc2OfQkdfFLIKVvOG6rS4UaswQXnXZe2o7
	 WT/eMaQV6h15kyVGFDuCB+JVWtB78Zrc2bQDTAIzu8oCHBz9VKKlNdke5XV90sI5dxP3U
	 VxRBVo9z/58TMHjhulh7L+7QjIc/2UF/QWA63rJbwZ0htMWAwzYCwQ8po4R9/iCtCqtDh
	 k0NDCD+dk/eCJhsLPeoexbezyhPYW6BFzd2IjDI037Rnkhx7bBAVYEAte0/A28rDd2BGb
	 KuMxEVRekSiTfCHgH8y/mCPAA5RDJMhKVK+tWFb4TrjCXxS/z4/6CWmi5oQt0nrpGLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LiOCLzmj;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95E9606A323
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 23:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95E9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LiOCLzmj
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91c6c1e082bso6805006d6.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 15:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796858268; x=1797463068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
        b=LiOCLzmjCbwse0rBPA46Wm487pBqrlMiPknSjoqJkLmUTlATntYIdrfqmqn5+A+TTj
         3V/9fh08W7QOeOsTNVCNE5THMoTNr1ZvtsfK7gKwv1Ii800YdFqYlS/uEzd9im0CEZZ/
         GkXd924jI+EPpPeC0QtlIX4DyKLh0HMxclJikw07jQye5S+pbCnEBm7nHfAh5Q8pfT8Q
         G+kPj6lbxdtKObJgKuMsjwauqPq2ND6H3C0W25KK7lu4UeQkMubt/bwWG4V1Ja2waXsn
         bKOrsxholdr83Vo60+Nl3pJ2dh6N7NALchh0nVs5zbnlgFQZH8ZGPjWYQMpCaM3yDF1h
         gj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858268; x=1797463068;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
        b=TGQ1dDhSfCqnDgxTWDhITA215wYzIsSFQKQPLRXFjD078M2Npj/VT2wzQBbHL5vc3h
         10zlSAhhusfVXlBZBl95qfe9BIG0xh+nRI3kNNfJGSChDnj9k8jXOnk/bIMH0htDKZfv
         1Pp4xzIqBdSi4xoreZKtUWYYzUravYfEIDXBdwJ9S4B2aKPmSoRXzxUSUGAPgBvXwAxr
         7khlOocPO2T2++lixdPL3hxv4OLt4hwHWPcampt4Q2Npx037sjLJT42zkxe9I9KV6Ijg
         Y2SQupZALbhaY010pysPaP1jhM0Jg5yMAjWBSZmVcCTEylaqvi2Tv6MuhpRexcq0++bP
         JUhw==
X-Forwarded-Encrypted: i=1; AL+hErHIehhs7uggIqeD8ijJ3shXU2jR4y0g+kda9tvnUVAhSn4qMRysTtf9TkEgsU35lHS+0YAsT5YcXGQxLJdJes8t3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7DEpUw9VNXvbmgbb/avYF99uTB35XjNbNE1zFCjNp78NC4QCN
	xk9Ar/y5KB+n0Ec5BXXsl07GblH2hn6aBQTodZlLUtFK5/1Uc7svYEbnCXMK7Sy+f5miWgLdRAy
	8fOyjVWSnQA==
X-Received: from qvoi3.prod.google.com ([2002:a0c:f943:0:b0:921:375e:249b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5bca:b0:921:37ed:5c6
 with SMTP id 6a1803df08f44-923d26b951dmr18525956d6.22.1796858267490; Wed, 09
 Dec 2026 15:17:47 -0800 (PST)
Date: Wed, 09 Dec 2026 18:17:46 -0500
In-Reply-To: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
Message-ID: <willemb.2963c41dc0d14@google.com>
Subject: Re: [PATCH net 0/5] net: free per-open allocations and interrupts
From: Willem de Bruijn <willemb@google.com>
To: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Michal Simek <michal.simek@amd.com>, Esben Haabendal <esben@geanix.com>, 
	David Heidelberg <david@ixit.cz>, Jialu Xu <xujialu@vimux.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Byungho An <bh74.an@samsung.com>, 
	"=?UTF-8?B?TmlrbGFzIFPDtmRlcmx1bmQ=?=" <niklas.soderlund@ragnatech.se>
Cc: "=?UTF-8?B?TmlrbGFzIFPDtmRlcmx1bmQ=?=" <niklas.soderlund+renesas@ragnatech.se>, Andrew Lunn <andrew@lunn.ch>, 
	netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, oe-linux-nfc@lists.linux.dev, 
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Arina Kharlamova via B4 Relay wrote:
> These drivers allocate memory or request interrupts with devm in
> ndo_open or in the line discipline open, so every open leaves them
> behind until the device is unbound. In sxgbe every open after the
> first one then fails with -EBUSY.
>=20
> I found this with spec2patch. I model-checked the probe and remove paths
> of the driver with CBMC against formal specifications of the kernel APIs
> it calls. The specifications are checked against the kernel source, and
> some of them are proved in Rocq against a transcription of the kernel
> code. I also checked lock usage separately. With the help of an AI
> coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
>=20
> The other 2014 sxgbe authors' addresses are no longer valid, so they are
> not in Cc.
>=20
> To: Niklas S=C3=B6derlund <niklas.soderlund@ragnatech.se>
>=20
> ---
> Arina Kharlamova (5):
>       net: rtsn: fix irq name leak in rtsn_request_irq()
>       net: sxgbe: free the interrupts in sxgbe_release()
>       net: sxgbe: free the TX ring arrays in free_tx_ring()
>       net: ll_temac: fix rx_skb leak in temac_dma_bd_init()
>       nfc: nfcmrvl: do not use devres for the reset GPIO
>=20
>  drivers/net/ethernet/renesas/rtsn.c             | 13 +++---
>  drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c | 60 +++++++++++++++++--=
------
>  drivers/net/ethernet/xilinx/ll_temac_main.c     |  8 ++--
>  drivers/nfc/nfcmrvl/main.c                      |  9 +++-
>  drivers/nfc/nfcmrvl/uart.c                      | 15 +++----
>  5 files changed, 67 insertions(+), 38 deletions(-)
> ---
> base-commit: c712df600d056cc35ef7621e43c8e12513bae886
> change-id: 20261201-s2p-lpr-net-fffd7804d1b3
>=20
> Best regards,
> -- =20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
>=20

Please address the unanswered Sashiko finding on patch 2/5 (mask DMA
channel interrupts via disable_dma_irq() before stop_tx()/stop_rx() in
sxgbe_release() and clear pending status so TPS does not restart TX DMA
during teardown or on reopen). Because this series bundles four unrelated
drivers across Ethernet and NFC (which has its own subsystem tree) and
targets net past -rc4 with compile-tested-only fixes for non-v7.4 bugs,
please split it by driver/subsystem (rtsn, sxgbe 2+3, ll_temac, and
nfcmrvl to NFC) and repost the networking ones for net-next (adding Cc:
stable+noautosel@kernel.org # untested static-analysis fix where
appropriate, and noting NCIUARTSETDRIVER in patch 5/5's commit message).

pw-bot: cr

