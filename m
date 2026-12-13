Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191643;
	b=BxyfSuLpu8XoenynU/Kt0rcaFfWbJdsvuS5qQ067Qa7pWhS1zPYciQoVjDnMltY1IvCR
	 0qIbhaZQOSeOyqD8cVwqG5X/d61B8wW1rtbM0eQ4S8SQ9E+VAzxbp6j3TeAR0VInMHUCI
	 nEG0ryW8yf8KnrF6Mnzj9UPPTaE1+TRlRUSrfX1FPYNy9cN9GiJPM2K7PIzHu4rRLR4b9
	 eaOQdjGomHz5Nm717nqVVmsQNGtBF0oEpaw7GU9UQ7V7h0i7bXidYy6WFRK2XWE/oTP7g
	 8U2gQJJq4FoSFtsIwq6GC+f0e/hRXEUkJwfAJKUKHVYUUys30T1d8LnQW9m1V5474mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191643;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Mc7HT0pV/Sd6Blp1BHmmekgiz72wPyAnRI4AdZ+meoQ=;
	b=PLyt29c9gfvoW26y+I1FAbUhwdlk+QUHBZBuDav3/uNEPx+4yXYaNLl+fgpYk2OC2LIk
	 eWH4kkSe7WCVc2sFkXkg0eVr0nxYKWSDQefwZd92TyLwmAlB84Fe1eYYBF2sVzJJtI+k3
	 jajM/qDcuNwZDsOavcAmAIBYlVjxmzqmDdZSQNgQ8PJbZlnsgRfRQbtjUqsbUY0kEenEs
	 zWnwQVJ0pofE5ZBST1Jmv6vrBs/026QFcOpGJ89XWn4sCf6Dp3B90xWwPVqUZuwbHsP/3
	 ENf3JSCHDee8NVIf/CqLPRYWRwJYEkgbLnAVTJKlr2oJkoEbGie3gf5lSlPRUczR4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9GXLdYq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4301A606A33A;
	Sun, 13 Dec 2026 19:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9GXLdYq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3FC41F01562;
	Sun, 13 Dec 2026 19:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191642;
	bh=Mc7HT0pV/Sd6Blp1BHmmekgiz72wPyAnRI4AdZ+meoQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D9GXLdYqa/zQ4cJXqH1aJY6TX78huFqKr4ICU3V7DCDD5CvpiAbTOzTCh59PzCUxI
	 deVWbiF1WxxX1kkt/bAQCagFSUk7Ks9xNk4Ee4fpkGsssm/oPkh4KRu/R20b4PwaDR
	 a/s1Gi2TC1zFca0ckFmunEgCxHCI1CkXd+uEfKbYSxlFS63Rif8KfHGeRnMWYQlDLC
	 RhrFyjpSqkhT+jXARRN4nn+gT99ZLlNReMOZkeEdMSxNWSeMfBcWvNOrmjgyBZXaZW
	 ZWhCxMsai5xEKBhPoZkdNlwrK53jGmVBEGLOc0JskQO5qykE1rAp+D6DEHX6VRuArL
	 p2JpqgPd4Dmhg==
Subject: Re: [PATCH net-next v2 3/3] ARM: dts: renesas: r9a06g032: Add resets
 to mii converter
From: netdev-bot+sashiko@kernel.org
To: khendry@reliablecontrols.com
Cc: clement.leger@linux.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, geert+renesas@glider.be,
 magnus.damm@gmail.com, prabhakar.mahadev-lad.rj@bp.renesas.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org
Date: Sun, 13 Dec 2026 19:54:01 +0000
Message-ID: <179719164142.3136.10427998994828174875@kernel.org>
In-Reply-To: <20261209-miic-reset-consumer-v2-3-6fb77b895200@reliablecontrols.com>
References: <20261209-miic-reset-consumer-v2-3-6fb77b895200@reliablecontrols.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new `resets` property in the `eth_miic` node of
  arch/arm/boot/dts/renesas/r9a06g032.dtsi (lines 465-467) uses…
- [Medium] net: pcs: rzn1-miic: miic_reset_control_init() swallows reset
  get errors
- [Low] dt-bindings: net: pcs: unconstrained per-compatible reset-names
  in rzn1-miic

--

ARM: dts: renesas: r9a06g032: Add resets to mii converter

This commit adds resets and reset-names properties to the eth_miic node
in r9a06g032.dtsi. The two reset lines point at the sysctrl node.

> diff --git a/arch/arm/boot/dts/renesas/r9a06g032.dtsi b/arch/arm/boot/dts/renesas/r9a06g032.dtsi
> index 8645bab7ee239..ff8aa411d0df8 100644
> --- a/arch/arm/boot/dts/renesas/r9a06g032.dtsi
> +++ b/arch/arm/boot/dts/renesas/r9a06g032.dtsi
> @@ -462,6 +462,9 @@ eth_miic: eth-miic@44030000 {
>  				 <&sysctrl R9A06G032_CLK_RMII_REF>,
>  				 <&sysctrl R9A06G032_HCLK_SWITCH_RG>;
>  			clock-names = "mii_ref", "rgmii_ref", "rmii_ref", "hclk";
> +			resets = <&sysctrl R9A06G032_RST_TS>,
> +				 <&sysctrl R9A06G032_RST_MIIC>;
> +			reset-names = "tsrst", "crst";

[Severity: Low]
This dtsi uses reset-names = "tsrst", "crst", which matches
rzn1_reset_ids in pcs-rzn1-miic.c. The binding change earlier in this
series ("dt-bindings: net: pcs: renesas,rzn1-miic: Document rzn1
resets") broadened the top level reset-names to:

  reset-names:
    items:
      - enum: [rst, tsrst]
      - const: crst

but neither the then branch for renesas,rzn1-miic nor the else branch
for renesas,r9a09g077-miic and renesas,r9a09g087-miic narrows it per
compatible.

As a result dtbs_check would accept reset-names = "rst", "crst" on
RZ/N1, where the driver looks up "tsrst". With reset_required = false
miic_reset_control_init() would then silently skip the deassert.
It also loosens the existing RZ/T2H and RZ/N2H schema, which would
now accept "tsrst", "crst" even though rzt2h_reset_ids expects "rst",
so those boards would fail to probe with -ENOENT.

Could the allOf branches pin down the first item, with const: tsrst
for renesas,rzn1-miic and const: rst for the RZ/T2H and RZ/N2H
compatibles?

[Severity: Medium]
With the resets now described in the dtsi, the error handling in
miic_reset_control_init() becomes reachable on RZ/N1. Because
rzn1_miic_of_data sets reset_required = false, every error from
devm_reset_control_bulk_get_exclusive() is turned into a return 0.

That covers more than the old-DTB-without-resets case it seems to be
meant for. -EPROBE_DEFER, -ENOMEM from devres_alloc() in
__devm_reset_control_bulk_get(), -EBUSY, -ENODEV and -EINVAL are all
dropped as well. When that happens, reset_control_bulk_deassert() and
devm_add_action_or_reset() are skipped, and miic_probe() goes on to
call miic_init_hw() and publish the PCS with platform_set_drvdata()
while R9A06G032_RST_TS and R9A06G032_RST_MIIC are still asserted,
and nothing is logged.

The -EPROBE_DEFER case is not only theoretical either:
r9a06g032_clocks_probe() only does a dev_warn() when
devm_reset_controller_register() fails, and still registers the PM
domain through r9a06g032_add_clk_domain(). eth_miic then gets past
dev_pm_domain_attach() and hits -EPROBE_DEFER in
__fwnode_reset_control_get(), which is then ignored.

The error swallowing was added earlier in the series by "net: pcs:
rzn1-miic: Add resets to rzn1 info structure", but this dtsi change is
what makes it reachable.

Would it be better to use
devm_reset_control_bulk_get_optional_exclusive() when reset_required
is false, and to return dev_err_probe() on any non-zero error? Absent
reset lines would then be NULL, which reset_control_bulk_deassert()
and reset_control_bulk_assert() already ignore, so older DTBs
without resets would keep probing.

[Severity: High]
Where are R9A06G032_RST_TS and R9A06G032_RST_MIIC defined?

The dtsi only includes arm-gic.h and dt-bindings/clock/r9a06g032-sysctrl.h.
That header only has clock IDs and ends like this:

include/dt-bindings/clock/r9a06g032-sysctrl.h:
    #define R9A06G032_CLK_UART7		153

    #endif /* __DT_BINDINGS_R9A06G032_SYSCTRL_H__ */

With no definitions, the bare identifiers stay inside the < > cells and
dtc fails with a syntax error. The node being status = "disabled" does
not prevent this.

That would break the build of r9a06g032-rzn1d400-db.dtb, which includes
this dtsi. The binding example added earlier in this series ("dt-bindings:
net: pcs: renesas,rzn1-miic: Document rzn1 resets") uses the same macros,
so it looks like dt_binding_check would also fail.

Defining the macros wouldn't be enough on its own, because sysctrl is not
a reset provider today. The node has no #reset-cells:

    sysctrl: system-controller@4000c000 {
        compatible = "renesas,r9a06g032-sysctrl";
        reg = <0x4000c000 0x1000>;
        #clock-cells = <1>;
        #power-domain-cells = <0>;

The renesas,r9a06g032-sysctrl.yaml binding has
additionalProperties: false and does not describe #reset-cells. Also,
drivers/clk/renesas/r9a06g032-clocks.c does not register a
reset_controller_dev.

Even if only #reset-cells were added, wouldn't the reset lookup return
-EPROBE_DEFER forever, since no reset provider ever registers?

At runtime this would also fail silently. The RZ/N1 of_data in
pcs-rzn1-miic.c sets reset_required = false, so miic_reset_control_init()
drops every lookup error:

drivers/net/pcs/pcs-rzn1-miic.c:miic_reset_control_init() {
    ...
	ret = devm_reset_control_bulk_get_exclusive(dev, of_data->reset_count,
						    miic->rsts);
	if (ret) {
		if (of_data->reset_required)
			return dev_err_probe(dev, ret, "failed to get bulk reset lines\n");
		else
			return 0;
	}
    ...
}

In that case the TS and MIIC resets would never be deasserted, and
nothing would be logged.

The commit message says:

    Add references to the resets in the system driver that the miic uses

Does this depend on a series that is not in the tree yet? That series
would need reset IDs in a dt-bindings header, a reset controller in the
sysctrl driver, #reset-cells on the sysctrl node and a sysctrl binding
update. It would have to be applied before this patch so bisection keeps
working.

>  			power-domains = <&sysctrl>;
>  			status = "disabled";

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-miic-reset-consumer-v2-0-6fb77b895200%40reliablecontrols.com
