Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893888;
	b=PUP4BCuBEvhAzJ4/YOYOGQGFoBVoGadd9NFEKEU9G7xAslryX4xRzGOdOG9Yj2WoVKls
	 yUCZlZMpxmMtl/paJHiIpvaXck0n/QV3L5hafRjbxUId814191LszCDTXrjDL4OYFfoxg
	 BKKV0xKmvgkya+jwFjvr3KHshH0sp22PZkOqzdqUMq746+m35BqohHfavmMR5kf/wfhMb
	 awBz97pvMbvJAkJaY+gvJKaqDC0nsTs2x4j1V4vexv8xf6mFlUNvtQZSbb0fre8wGVJaZ
	 yhFTqRy3vgy+nglyUe/ZxvpwVIr2d5iqGMO6xsvzqGPxSjylRcSgWbi3xNfFRrF7tQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893888;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dMlkLJV1mhNFFsMOjHNz5BzfMvvOX3i1E+GZCeJEoyo=;
	b=RX1wXsN5BBu/YzZy4Sw7dML9iLlmqX2GruCq2oW4l4KHfdvbPNiuptGW4H2EOjs1bdTW
	 nAOdakoZ0KzIDVG/oCCJ+ptnqhtrY2LnZa7s1zeP7O51STC8TIQ/roizm0FukpBMamMFG
	 8Qz7LK0qW+s0s+posCQBgfyhkciU207tAiGSwupW+lZn0iJEuIORbBaIih5fFMVHKTI1c
	 ufQsn6M+ZLm5Y5x9mQpowP1hx98qQLX0rC8zSfVgY+I3lN3YoCeIfXIeF4fq5yNSdJdVp
	 ouT9PfB5b9Gxugl2E2yQ3HgXp4jH2EQWdCdzid1v1+oE1lP0zRFMrCoc8Bxfr3EJ4KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KRK1hLpS;
	arc=none smtp.remote-ip=91.218.175.84
Received: from mta0.migadu.com (out-84.mta0.migadu.com [91.218.175.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5EF606A31A
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 09:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KRK1hLpS
X-Envelope-To: linux-renesas-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=q1U5gg8hDc4i4r2XolgIcoOVLCfWxakhJp7+K/w8z5c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796893885; v=1; x=1797498685;
 b=KRK1hLpSyIqGMVIMOOEYSKsKWsESvCb/CT8+j3FXxF128O0EusjeQdaHfxXu9brljLu6Z7K7
 vK/e3cpt+6MJee/j8yeWmhhwMaTgrYlG/jOzwp+1+rTulocFbU3hKPmERoty2J1rx+C94zm2k9A
 3fh0sGCIJrq8bTEOIxVzfe98=
X-Envelope-To: linux-renesas-soc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1f4005929033d45e;
	Thu, 10 Dec 2026 09:11:25 +0000
X-Mizu-Trace-ID: 1f4005929033d45e
X-Migadu-Flow: FLOW_OUT
Message-ID: <2fcb37af-732f-4480-9409-5c1a2c9990bc@linux.dev>
Date: Thu, 10 Dec 2026 10:11:20 +0100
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
Subject: Re: [PATCH net-next v2 2/3] net: pcs: rzn1-miic: Add resets to rzn1
 info structure
To: khendry@reliablecontrols.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>
Cc: linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
 <20261209-miic-reset-consumer-v2-2-6fb77b895200@reliablecontrols.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261209-miic-reset-consumer-v2-2-6fb77b895200@reliablecontrols.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/9/26 18:50, Kyle Hendry via B4 Relay wrote:
> From: Kyle Hendry <khendry@reliablecontrols.com>
> 
> Update the rzn1 info structure to include the resets the driver needs to
> deassert. Allow miic_reset_control_init() to succeed on rz/n1 if there
> are no resets in the dtb.
> 
> Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
> ---
>   drivers/net/pcs/pcs-rzn1-miic.c | 20 +++++++++++++++++---
>   1 file changed, 17 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/pcs/pcs-rzn1-miic.c b/drivers/net/pcs/pcs-rzn1-miic.c
> index 682a73cf5a87..af9c6f2a48d8 100644
> --- a/drivers/net/pcs/pcs-rzn1-miic.c
> +++ b/drivers/net/pcs/pcs-rzn1-miic.c
> @@ -128,6 +128,11 @@ static const char * const index_to_string[] = {
>   	"CONV5",
>   };
>   
> +static const char * const rzn1_reset_ids[] = {
> +	"tsrst",
> +	"crst",
> +};
> +
>   static struct modctrl_match rzt2h_modctrl_match_table[] = {
>   	{0x0, {ETHSS_GMAC0_PORT, ETHSS_ETHSW_PORT0, ETHSS_ETHSW_PORT1,
>   	       ETHSS_ETHSW_PORT2, ETHSS_GMAC1_PORT}},
> @@ -226,6 +231,7 @@ enum miic_type {
>    * @sw_mode_mask: Switch mode mask
>    * @reset_ids: Reset names array
>    * @reset_count: Number of entries in the reset_ids array
> + * @reset_required: Whether failure to get resets node is critical
>    * @init_unlock_lock_regs: Flag to indicate if registers need to be unlocked
>    *  before access.
>    * @miic_write: Function pointer to write a value to a MIIC register
> @@ -244,6 +250,7 @@ struct miic_of_data {
>   	u8 sw_mode_mask;
>   	const char * const *reset_ids;
>   	u8 reset_count;
> +	bool reset_required;
>   	bool init_unlock_lock_regs;
>   	void (*miic_write)(struct miic *miic, int offset, u32 value);
>   	enum miic_type type;
> @@ -766,9 +773,12 @@ static int miic_reset_control_init(struct miic *miic)
>   
>   	ret = devm_reset_control_bulk_get_exclusive(dev, of_data->reset_count,
>   						    miic->rsts);
> -	if (ret)
> -		return dev_err_probe(dev, ret,
> -				     "failed to get bulk reset lines\n");
> +	if (ret) {
> +		if (of_data->reset_required)
> +			return dev_err_probe(dev, ret, "failed to get bulk reset lines\n");
> +		else
> +			return 0;

Hi Kyle,

I think this can lead to some errors if reset is optional but reset 
controller wasn't probed yet (ie ret == -EPROBE_DEFER). If so, while 
resets would be provided in the DT the MIIC won't be reset. I think the 
"else" arm should probably check for ret != -EPROBE_DEFER or something 
similar.

Thanks,

Clément

> +	}
 >   >   	ret = reset_control_bulk_deassert(of_data->reset_count, 
miic->rsts);
>   	if (ret)
> @@ -855,6 +865,9 @@ static struct miic_of_data rzn1_miic_of_data = {
>   	.miic_port_start = 1,
>   	.miic_port_last = 5,
>   	.sw_mode_mask = GENMASK(4, 0),
> +	.reset_ids = rzn1_reset_ids,
> +	.reset_count = ARRAY_SIZE(rzn1_reset_ids),
> +	.reset_required = false,
>   	.init_unlock_lock_regs = true,
>   	.miic_write = miic_reg_writel_unlocked,
>   	.type = MIIC_TYPE_RZN1,
> @@ -873,6 +886,7 @@ static struct miic_of_data rzt2h_miic_of_data = {
>   	.sw_mode_mask = GENMASK(2, 0),
>   	.reset_ids = rzt2h_reset_ids,
>   	.reset_count = ARRAY_SIZE(rzt2h_reset_ids),
> +	.reset_required = true,
>   	.miic_write = miic_reg_writel_locked,
>   	.type = MIIC_TYPE_RZT2H,
>   };
> 

