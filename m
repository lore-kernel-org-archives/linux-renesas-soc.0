Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191641;
	b=aZ5S0RUyuSMXw3pofItVJ+vaDr/rhKKvBWa/5xQJBP5ZLE5n8VZBn3R6GC6ygJvtJ2Vy
	 MrWVYONvXcJGYSCfqC7GiJChW8gyU4+rspP2Oj0vVUpG1iQzBWCuGkyhaPPOlDhXproJC
	 eWfpjYVyb9dORhEZSSmAL+6ONdt48e82U5duv3IFJ6vXTqON9r8A9detCPjcFG71In5kW
	 T8AkMTcf5j/XSAn1bs47IBLyCLb+bNCJAOer2XsbOLtzcY4bBRI3ENwqy+CGsljPsiYdr
	 DbxPeMd2YHm9xTVBx3IUELs5E0RlW6MGd7aJZhwKSRLretS3Folp8lvuA8BQojIUYPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191641;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Vea/O6nLwtoEcTZkhmYgHTksNKy+SVzm47mLZElM840=;
	b=Vvwe17cjEqNKCxEJ95c5ETHTEPSZ/NhMl9mdE8njbqoJy95+z0gdvhIXDvaFrOi61RhL
	 /un5bODoLYOLNGCkOjCN3plYm8s6m1T9Lyj2adD6C7B0ST899KwzwaijwrRHVKP/uaLyO
	 L4p+5iVoeRaksTsU0ooM26VhA9J5CVkQRE8kjtBPJxhEtw2qIaG5gvJJWl4kUCKWCx3FA
	 JgyRPZN699ICDA1a7CBZlGEjKPfEFFUrKz5z9o1ZpoBrOx5XBWttyUvAEHGGXFMStYZI7
	 k5wYRrCfIrox2KyVRJ3obsh+T0By9QyQvm5/zjOPl2tUSX/YNSMSXsHtNckQLm38TRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2e+F2FV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C485606A32F;
	Sun, 13 Dec 2026 19:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2e+F2FV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5054B1F01563;
	Sun, 13 Dec 2026 19:54:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191641;
	bh=Vea/O6nLwtoEcTZkhmYgHTksNKy+SVzm47mLZElM840=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g2e+F2FVbKYxCmO+UDcO6W9fcAvxVduKMrNwnWDnHpJWLUiPTAtR1FE3a8FxNNxvx
	 GSDkh/Yh5vgQG+q0blC5OLQA5EIEssIfH/AaCipmigepdR65x73ua0AK+TaCXlZ6qG
	 6l/A6Tdwg2sla7PRUnNSV1ATY1abhWavGD2lLLwNLyLiR9NBlQQxX9L/dMp2s6MqGI
	 OzTB3Vg0pdeasIwcGCPwuQPjyWzHF3S3oOQt9248X22EnA3s1Vdvn4dWI8RzemMP4V
	 KnZL6fXEGP6KuwCDA0N0kgFlkhF83LpZ5nL1hqA77taBEqfKeyG1o+iHmXPoNk8U1z
	 mruFvoQVbGfnA==
Subject: Re: [PATCH net-next v2 2/3] net: pcs: rzn1-miic: Add resets to rzn1
 info structure
From: netdev-bot+sashiko@kernel.org
To: khendry@reliablecontrols.com
Cc: clement.leger@linux.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, geert+renesas@glider.be,
 magnus.damm@gmail.com, prabhakar.mahadev-lad.rj@bp.renesas.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org
Date: Sun, 13 Dec 2026 19:53:59 +0000
Message-ID: <179719163969.3136.780332928996777684@kernel.org>
In-Reply-To: <20261209-miic-reset-consumer-v2-2-6fb77b895200@reliablecontrols.com>
References: <20261209-miic-reset-consumer-v2-2-6fb77b895200@reliablecontrols.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In miic_reset_control_init() (drivers/net/pcs/pcs-
  rzn1-miic.c:774-781), RZ/N1 sets reset_required = false, and the code…
- [Medium] Nothing in the tree provides the RZ/N1 resets ('tsrst',
  'crst') that the driver now requests: - R9A06G032_RST_TS and…
- [Medium] In the binding, the first reset-names entry is `enum: [rst,
  tsrst]` at the top level.
- [Low] The companion binding commit "dt-bindings: net: pcs:
  renesas,rzn1-miic: Document rzn1 resets" says the first RZ/N1 reset…

--

net: pcs: rzn1-miic: Add resets to rzn1 info structure

This patch adds "tsrst" and "crst" reset names to the RZ/N1 MIIC of_data. It
also adds a reset_required flag to struct miic_of_data. When the flag is
false, miic_reset_control_init() returns success if the bulk reset get
fails. RZ/T2H keeps its current behaviour with reset_required = true.

> diff --git a/drivers/net/pcs/pcs-rzn1-miic.c b/drivers/net/pcs/pcs-rzn1-miic.c
> index 682a73cf5a87d..af9c6f2a48d84 100644
> --- a/drivers/net/pcs/pcs-rzn1-miic.c
> +++ b/drivers/net/pcs/pcs-rzn1-miic.c
> @@ -128,6 +128,11 @@ static const char * const index_to_string[] = {
>  	"CONV5",
>  };
>  
> +static const char * const rzn1_reset_ids[] = {
> +	"tsrst",
> +	"crst",
> +};

[Severity: Medium]
The binding update in this series makes the first reset-names entry
enum: [rst, tsrst] at the top level. Neither the renesas,rzn1-miic then
branch nor the RZ/T2H else branch narrows it.

The driver, though, looks up one fixed name per SoC: "tsrst" here and "rst"
in rzt2h_reset_ids.

Can the schema then accept DTs that the driver cannot use?

  - An RZ/N1 DT with reset-names = "rst", "crst" passes dt_binding_check.
    The "tsrst" lookup returns -ENOENT, reset_required = false swallows it,
    and neither reset is deasserted.

  - An RZ/T2H/N2H DT with "tsrst", "crst" also passes, but probe fails with
    "failed to get bulk reset lines".

Could the per-variant name be constrained in the if/then blocks instead?
That would be const: tsrst for renesas,rzn1-miic and const: rst in the else
branch.

[Severity: Low]
The binding commit "dt-bindings: net: pcs: renesas,rzn1-miic: Document rzn1
resets" says the first RZ/N1 reset "resets a different component on the
rz/n1" (the timestamp selector). Should the MII converter driver own that
line exclusively?

With tsrst in rzn1_reset_ids, miic_reset_control_init() deasserts it and
registers miic_reset_control_bulk_assert() as a devm action. On MIIC unbind,
or on any probe failure after the deassert, this runs:

miic_reset_control_bulk_assert()
    reset_control_bulk_assert(miic->of_data->reset_count, miic->rsts);

That asserts tsrst along with crst. Could this put the timestamp selector
back into reset while something outside the MIIC is using it?

If another driver ever requests that line, the exclusive get would return
-EBUSY. RZ/N1 swallows that error, so crst would be skipped too.

The tree doesn't show whether anything else depends on the timestamp
selector, so this may be fine depending on the hardware. Would a shared
reset, or ownership by the block the reset belongs to, be a better fit?

[ ... ]

> @@ -766,9 +773,12 @@ static int miic_reset_control_init(struct miic *miic)
>  
>  	ret = devm_reset_control_bulk_get_exclusive(dev, of_data->reset_count,
>  						    miic->rsts);
> -	if (ret)
> -		return dev_err_probe(dev, ret,
> -				     "failed to get bulk reset lines\n");
> +	if (ret) {
> +		if (of_data->reset_required)
> +			return dev_err_probe(dev, ret, "failed to get bulk reset lines\n");
> +		else
> +			return 0;
> +	}

[Severity: High]
With reset_required = false for RZ/N1, does this turn every error from
devm_reset_control_bulk_get_exclusive() into silent success?

The commit message says the goal is to succeed "if there are no resets in
the dtb". The new kernel-doc says "Whether failure to get resets node is
critical". This branch, however, also swallows:

  - -EPROBE_DEFER from __fwnode_reset_control_get() when the reset
    controller isn't registered yet
  - -EINVAL from a bad specifier or a provider without #reset-cells
  - -ENOMEM
  - -EBUSY from an exclusive conflict with another consumer
  - -ENOENT when only one of the two names is missing.
    __reset_control_bulk_get() puts back the controls it already got, so
    the reset that is present stays asserted.

In the -EPROBE_DEFER case, probe succeeds, so the driver core never
re-probes once the provider appears. miic_probe() then continues:

miic_probe()
    miic_reset_control_init()   <- returns 0, nothing deasserted
    ...
    miic_init_hw()              <- programs MODCTRL/CONVCTRL/switch mode

Could the converter still be held in reset (crst) when miic_init_hw() runs?

Would devm_reset_control_bulk_get_optional_exclusive() fit better here?

It returns NULL entries for absent resets, and the bulk deassert/assert
helpers accept those. It still propagates -EPROBE_DEFER and real errors.
The reset_required flag would then be unnecessary.

>  
>  	ret = reset_control_bulk_deassert(of_data->reset_count, miic->rsts);
>  	if (ret)
> @@ -855,6 +865,9 @@ static struct miic_of_data rzn1_miic_of_data = {
>  	.miic_port_start = 1,
>  	.miic_port_last = 5,
>  	.sw_mode_mask = GENMASK(4, 0),
> +	.reset_ids = rzn1_reset_ids,
> +	.reset_count = ARRAY_SIZE(rzn1_reset_ids),
> +	.reset_required = false,

[Severity: Medium]
Is there anything in the tree that provides the "tsrst" and "crst" resets
for RZ/N1?

  - R9A06G032_RST_TS and R9A06G032_RST_MIIC are not defined in
    include/dt-bindings/clock/r9a06g032-sysctrl.h or any other header.
  - The sysctrl binding (renesas,r9a06g032-sysctrl.yaml) and the sysctrl
    node in r9a06g032.dtsi have no #reset-cells.
  - r9a06g032_clocks_probe() in drivers/clk/renesas/r9a06g032-clocks.c
    does not register a reset_controller_dev.

Later in the series, "ARM: dts: renesas: r9a06g032: Add resets to mii
converter" adds this to eth_miic:

	resets = <&sysctrl R9A06G032_RST_TS>,
		 <&sysctrl R9A06G032_RST_MIIC>;

With those macros undefined, won't every r9a06g032 board DTB fail to build?
The example in renesas,rzn1-miic.yaml uses the same macros, so
dt_binding_check would fail as well.

Even with the macros defined, the lookup would fail because sysctrl has no
#reset-cells and registers no rcdev. miic_reset_control_init() would then
report success.

The commit message says these are resets "the driver needs to deassert".
Can the driver ever deassert them in this tree?

If this depends on a separate sysctrl reset controller series, could the
commit message reference it?

>  	.init_unlock_lock_regs = true,
>  	.miic_write = miic_reg_writel_unlocked,
>  	.type = MIIC_TYPE_RZN1,

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-miic-reset-consumer-v2-0-6fb77b895200%40reliablecontrols.com
