Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204555;
	b=s+5qmuQM4uu4sGgdo2PppZ2dO/nbeVIfyDJRiUSY3xPUDCpLnmPmbBeZxJ/rntXcFSx6
	 0KEZhuVElaJt6KbnLqdEQuwIwH1IAMYrrrLPDA49We/m6nLMBw1EqO4ZQoMRD3/mod4WM
	 6IDzznykmzex7vTT8qdWjJDWVNiHqa9qUUzbVPVSaMQ+lnrL25C04zcXme93X/bYtQzLQ
	 A/EyHXvOLCplbG+Bu9oiXL/1zqlHI1gZ7UUoAPm19tdiyb71Qg2S0pX+ZferbXHfyQmIl
	 SLHEbOUP2GcH/wXdgdjbXtTt+qUyM9EAmxiLzzQEl55/rXIga+7vm+FICUQcmkBVsfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204555;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=V0PTDUoGpHpzUKP8wNR2z2vTK+iNpqsCNB2tX3HOA0Y=;
	b=IMKs74/u6GYXf7CF0EM32G0+Hqs6V9ICGccaJKNIVtOivHDDbdzouwHPc0k3ar2l5IEO
	 zmvQ9Zd6IWKA6soFw9sWkgdv4XG1kQ8hmZ4TEHwXah6ZDBtO+rhBzWmQCNnNoOrQ8vP79
	 zs95W5F/GH25J80I6UgWD0IblJlaPpmMGn1rYiIvHFkoUqGdRDqae0WQeXDInBrbTGJbC
	 8VLu/7F1F7VGDZyGYwffC5iSBuR2GflWY+LLobMaUzD8XBmc4M1YVzewBjasFKUF/bI1s
	 YH2yTI3jz86ZLFYgj9yRQNr8APHrtAu8ViyGAvfPNvGjOLzUmgcFFZqx+3H/d6GudPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gqKafSqv;
	arc=none smtp.remote-ip=95.215.58.225
Received: from mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A98606A32C
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A98606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gqKafSqv
X-Envelope-To: linux-renesas-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jtDQFgrS9zjW2GTkydB8CwUxVF1rRBudpZFBuhgIFmM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796204552; v=1; x=1796809352;
 b=gqKafSqvokDOX7k0qpoeZD+yITkIBEoyR/PeKUMfeJ3774cpmAiBBvM0YLDJjV16nRS4ajoZ
 gvOo37ckIXIsbPv4ZWkvUwVix/Bp5JmqeNp+GYhF51nB6h2g7ibv3Mhg5XAgAoefYV7YzCX7QAI
 M0kX4A7CyAFgHfS542cjp9E4=
X-Envelope-To: linux-renesas-soc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d7797c1663e99bf7;
	Wed, 02 Dec 2026 09:42:32 +0000
X-Mizu-Trace-ID: d7797c1663e99bf7
X-Migadu-Flow: FLOW_OUT
Message-ID: <39436a71-d7ed-4a69-8d07-f244f6c4dc2f@linux.dev>
Date: Wed, 2 Dec 2026 10:42:29 +0100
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
Subject: Re: [PATCH net-next v6 12/15] net: dsa: rzn1-a5psw: Add fixed frame
 length workaround for management port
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
 <20261202093357.15693-13-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261202093357.15693-13-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/2/26 10:33, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> The ETHSW IP used in SoCs such as RZ/T2H and RZ/N2H has a hardware issue
> where the internal mgmt_tag_vld signal is asserted as a level instead of
> a single-cycle pulse. This causes the frame length counter on the
> management (CPU) port to over-increment, so valid frames are falsely
> detected as oversized and dropped.
> 
> The recommended workaround is to program the maximum frame length
> register (FRM_LENGTH) of the management port with a fixed, large value.
> 
> Add a management_port_fixed_frame_len member to struct a5psw_of_data to
> hold the SoC-specific value. When it is set, program A5PSW_FRM_LENGTH
> for the CPU port with this value in a5psw_setup(), and skip updating
> FRM_LENGTH for the CPU port in a5psw_port_change_mtu() so that MTU
> changes do not override the workaround.
> 
> No functional change for existing SoCs, which leave the value unset.
> 
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> ---
> v6:
>    - No change
> v5: https://lore.kernel.org/all/20261120002549.1908299-18-prabhakar.mahadev-lad.rj@bp.renesas.com/
>    - No change
> v4: https://lore.kernel.org/all/20261104182105.1102555-13-prabhakar.mahadev-lad.rj@bp.renesas.com/
>    - No change
> v3: https://lore.kernel.org/all/20261014131906.990077-12-prabhakar.mahadev-lad.rj@bp.renesas.com/
>    - Marked of_data as const pointer to avoid build warning
> v2: https://lore.kernel.org/all/20261001154326.754314-11-prabhakar.mahadev-lad.rj@bp.renesas.com/
>    - Added info about the IP issue and the workaround.
>    - Updated commit message
> v1: https://lore.kernel.org/all/20251121113553.2955854-10-prabhakar.mahadev-lad.rj@bp.renesas.com/
> ---
>   drivers/net/dsa/rzn1_a5psw.c | 17 ++++++++++++++++-
>   drivers/net/dsa/rzn1_a5psw.h |  3 +++
>   2 files changed, 19 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
> index a768b0545e02..05753538c5ed 100644
> --- a/drivers/net/dsa/rzn1_a5psw.c
> +++ b/drivers/net/dsa/rzn1_a5psw.c
> @@ -217,6 +217,10 @@ static int a5psw_port_enable(struct dsa_switch *ds, int port,
>   static int a5psw_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
>   {
>   	struct a5psw *a5psw = ds->priv;
> +	const struct a5psw_of_data *of_data = a5psw->of_data;
> +
> +	if (dsa_is_cpu_port(ds, port) && of_data->management_port_fixed_frame_len)
> +		return 0;
>   
>   	new_mtu += ETH_HLEN + A5PSW_EXTRA_MTU_LEN + ETH_FCS_LEN;
>   	a5psw_reg_writel(a5psw, A5PSW_FRM_LENGTH(port), new_mtu);
> @@ -993,8 +997,19 @@ static int a5psw_setup(struct dsa_switch *ds)
>   		if (dsa_port_is_unused(dp))
>   			continue;
>   
> -		/* Enable egress flooding and learning for CPU port */
>   		if (dsa_port_is_cpu(dp)) {
> +			/*
> +			 * Workaround for ETHSW IP issue, mgmt_tag_vld is asserted as a level
> +			 * instead of a single-cycle pulse, causing the frame length counter
> +			 * to over-increment and trigger false oversize frame drops.
> +			 * The recommended workaround is to set the maximum frame
> +			 * length on the management port.
> +			 */
> +			if (a5psw->of_data->management_port_fixed_frame_len)
> +				a5psw_reg_writel(a5psw, A5PSW_FRM_LENGTH(port),
> +						 a5psw->of_data->management_port_fixed_frame_len);
> +
> +			/* Enable egress flooding and learning for CPU port */
>   			a5psw_flooding_set_resolution(a5psw, port, true);
>   			a5psw_port_learning_set(a5psw, port, true);
>   		}
> diff --git a/drivers/net/dsa/rzn1_a5psw.h b/drivers/net/dsa/rzn1_a5psw.h
> index 58690f5f3887..942931cbc402 100644
> --- a/drivers/net/dsa/rzn1_a5psw.h
> +++ b/drivers/net/dsa/rzn1_a5psw.h
> @@ -237,12 +237,15 @@ union lk_data {
>    * @npcs: Number of PCS connected to the switch
>    * @cpu_port: CPU port number
>    * @tag_proto: DSA tag protocol used by the switch
> + * @management_port_fixed_frame_len: Fixed frame length for the management
> + *   port to account for the HW issue.
>    */
>   struct a5psw_of_data {
>   	unsigned int nports;
>   	unsigned int npcs;
>   	unsigned int cpu_port;
>   	enum dsa_tag_protocol tag_proto;
> +	unsigned int management_port_fixed_frame_len;
>   };
>   
>   /**

LGTM,

Reviewed-by: Clément Léger <clement.leger@linux.dev>

Thanks,

Clément
