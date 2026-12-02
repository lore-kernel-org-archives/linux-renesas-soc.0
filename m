Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204382;
	b=42XPtancC20yXJUmVY4pyG92gN9cA7gjWtKm18jxc9mTS6/EkdECjhZ1MBphY9NO1bW4
	 j0fa8s+qeaqx/ucXIkPrJwh32bZTA8wlXP1jjJEIBRcWw+eTmPxGRhVGU2Gs2oWmhQi8k
	 90Y+gXqYDp9S4GHmIlN9iP7EWBi5AnWGs5PjWr4tDcsPVdexPxJRqjW7obwZH3Z8nZOxY
	 oXxIAOXvgjR4RiXnZT87Vq5bOBf+yqRLALzbJO+pd1u8aT5L7z65m+xPZcCsO8c5HCAb+
	 UhOaPJM7L4tvPk9hfSqJsrhunL0DNbhWwgzn9DVG4zMkvgea0j5KJm0Q8VOrhs4lEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204382;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PxS+1oTOqO9KQje9kT7TtMRVh8XZ3FKu4H4Q3q8jvAM=;
	b=k6w8kuVkXjNoDhkEDTE5wsb2JUGG0h6moVAhnjT6tsUowIFSrbLO8BBetTaN8EWP210K
	 qbyYmCYUbcguHeJ04zwDGXs9gL37Tn8MGYDZT9EwtT/CQcBVa2YQRnf4DCC0j2N1cZn1R
	 PEQva5EQTjaEKGxzbITmUn5qnrNh6VHXHFv9lNJoC7HhcYqyB74ecZ0PiMR1U3YCOsCB8
	 c5bUUbfZWD8nvHzIz7jfyg74cp7FeCsSwV577PbDOYCbnPvRvKeEnIW9j+HBw6PVyzDif
	 T/UCVdwYng/zq2ypg5s+NKUi5gnXLCyuZJpqghYXJH2rx6HTI5/wyKLq462vIklOQHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NtZK6ZMI;
	arc=none smtp.remote-ip=95.215.58.172
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5A0606A323
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF5A0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NtZK6ZMI
X-Envelope-To: linux-renesas-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+R/qwMxXkmEN0pLrqG4ZtxfrCxYrS/bqtDFfZRy3mCc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796204379; v=1; x=1796809179;
 b=NtZK6ZMIonUd8Ref/R4ZDsJaQPX3tfnTMKI7dHl81Ab5Zt/16c2RRloWcAucuRrPbVBFpsaP
 8B4Df0wjgNATsfFn+SQ5EV8n1fZBCCjHty3fzxslu6p9Yrh2oPEcypdpStfap3QECkGlzAYRNbA
 mD+GIuBv51Kpm7GT8mExxu9o=
X-Envelope-To: linux-renesas-soc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 45c66824e383a8d6;
	Wed, 02 Dec 2026 09:39:38 +0000
X-Mizu-Trace-ID: 45c66824e383a8d6
X-Migadu-Flow: FLOW_OUT
Message-ID: <229a0f65-ab94-432c-94f6-c95e51d251a0@linux.dev>
Date: Wed, 2 Dec 2026 10:39:34 +0100
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 02/15] net: dsa: tag_rzn1_a5psw: Fix RZ/N1
 tagger module alias
To: Prabhakar <prabhakar.csengg@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 Biju Das <biju.das.jz@bp.renesas.com>,
 Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261202093357.15693-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261202093357.15693-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/2/26 10:33, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> The tagger uses DSA_TAG_PROTO_RZN1_A5PSW, but its module alias
> references DSA_TAG_PROTO_A5PSW, which is not the correct protocol
> identifier. Consequently, the generated alias does not match the
> RZ/N1 tag protocol, preventing automatic module loading.
> 
> Use DSA_TAG_PROTO_RZN1_A5PSW when generating the module alias.
> 
> Fixes: a08d6a6dc820 ("net: dsa: add Renesas RZ/N1 switch tag driver")
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> ---
> Note, Ive not considered this as a fix to net and instead posting it to
> net-next as this issue has been since day one. Other fixes which have
> been lingering from the first revision were also applied to net-next
> see [0].
> [0] https://lore.kernel.org/all/20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
> 
> v6:
>    - New patch
> ---
>   net/dsa/tag_rzn1_a5psw.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
> index aab0ec143c77..957663c7c101 100644
> --- a/net/dsa/tag_rzn1_a5psw.c
> +++ b/net/dsa/tag_rzn1_a5psw.c
> @@ -114,5 +114,5 @@ static const struct dsa_device_ops a5psw_netdev_ops = {
>   
>   MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW switch");
>   MODULE_LICENSE("GPL v2");
> -MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_A5PSW, A5PSW_NAME);
> +MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
>   module_dsa_tag_driver(a5psw_netdev_ops);

LGTM,

Reviewed-by: Clément Léger <clement.leger@linux.dev>

Thanks,

Clément

