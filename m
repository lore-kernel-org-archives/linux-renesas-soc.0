Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191640;
	b=R4MWVln2yzptYnmyK6q7DxPicYUOud8jhaK04gPp2O17OIr1dRNApVLK9hOjnnkdLmsB
	 eD0I3E6xgW/R/lrShdumto4/k9GqhBg10QFFwB20wiLZlHZhY6HCiVjWjArridI6BuPh4
	 bnyN8gVAFIVhqbimATKi1t1N1rOEMooGbAinXlysQ1bfy5Wz6IMkhJsgdy8Ds1yTnta9o
	 Y7mCt2OblMNdlQZgdPhjf9VNdosQBE5+ObEPKf/fZ4aKHIg+Cc/wDRNr1B1MgSKy6hULr
	 d38VtYpQU7c82NXYz7pDEyVPANE4qtJxy5xzVViPnp25Dd1rC1K8eoSSR207b79DnjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191640;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KRMqu4kzq57Wsafm8o88GGJ9Rgj40XCotfEz1falnnU=;
	b=IRbf18l51qHE1tOJ9rn3AZsA5hQTgi2fRhN1ih9KAYBgWXUO/S7KVLKwwYFWQb1mHg20
	 Ho0Q14PySSLPHlG2UQBI/waIZY7fmdtrxt+GNvMLuKLcWSzocifZWowZLzIqhN+2o/uNc
	 f0ktKOxc6xWhZ1ORUgQL9Sn7UGWTjgqsJ9rQ0+253JfvDulH2Bc6xiS/743sCk70u/AZf
	 0fS+CXhTr5AxXf79rk1AeYynu80/FkcRu0LC8ywIkdDmEeTz52hGub5v8Y3S74sC7ojdH
	 GHzaDkR/URyF4HnGtKN7w5e2ZYBByAraXg2wr/tSW5pC1xrKNoYVBaSTdQWCtcWYz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qj5mxB0/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0A7606A31D;
	Sun, 13 Dec 2026 19:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj5mxB0/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E371F00936;
	Sun, 13 Dec 2026 19:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191639;
	bh=KRMqu4kzq57Wsafm8o88GGJ9Rgj40XCotfEz1falnnU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Qj5mxB0/PSoW/mUmA1+CKewnfNlwzklGcRsdKXtUYQoIEBj21dtWzPuzRa3tshyM9
	 CmTop8kAdy3/y9sfIAlmiE7tJvk4uLFgT+f15vGF52edcsoOmAtFwsIlWdsdwMUe/C
	 jhWapftBZrre6GMVNYo2+Z1J545lHEnSwukT5Giqwb7X7xurgeRoiDeOBiFhx3IQyw
	 kE1g1Eurxz2xvArFgHjwL+Nr0m6rE/inYf361WNTuSl7JYJ7/dBO2B7J+HjJSAKU4P
	 bxaQohy/XyviGnuvWbdBizM0wFE/VeP+3ZeHDpONRImG8IXl+Ch8H3haoMS9CVHvOq
	 Yx0rMlTmvWIZg==
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: pcs: renesas,rzn1-miic:
 Document rzn1 resets
From: netdev-bot+sashiko@kernel.org
To: khendry@reliablecontrols.com
Cc: clement.leger@linux.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, geert+renesas@glider.be,
 magnus.damm@gmail.com, prabhakar.mahadev-lad.rj@bp.renesas.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org
Date: Sun, 13 Dec 2026 19:53:58 +0000
Message-ID: <179719163800.3136.7743069790568878746@kernel.org>
In-Reply-To: <20261209-miic-reset-consumer-v2-1-6fb77b895200@reliablecontrols.com>
References: <20261209-miic-reset-consumer-v2-1-6fb77b895200@reliablecontrols.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new RZ/N1 example in
  Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml uses…
- [Medium] The patch changes reset-names item 0 from `const: rst` to
  `enum: [rst, tsrst]` at the top level of renesas,rzn1-miic.yaml, and…

--

dt-bindings: net: pcs: renesas,rzn1-miic: Document rzn1 resets

This patch documents two optional resets for the RZ/N1 MIIC. It widens the
first reset-names entry to accept either rst or tsrst. It also removes the
resets: false and reset-names: false restriction from the RZ/N1 branch and
adds resets to the example node.

> diff --git a/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml b/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> index f9d39114e6672..06cedcc372027 100644
> --- a/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> +++ b/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> @@ -52,12 +52,12 @@ properties:
>  
>    resets:
>      items:
> -      - description: Converter register reset
> +      - description: Converter register or timestamp selector reset
>        - description: Converter reset
>  
>    reset-names:
>      items:
> -      - const: rst
> +      - enum: [rst, tsrst]
>        - const: crst

[Severity: Medium]
Should reset-names be constrained per compatible? This enum sits at the top
level and nothing in allOf narrows it, so both names are accepted for every
SoC.

After this patch the rzn1 then branch no longer mentions resets. The else
branch for renesas,r9a09g077-miic and renesas,r9a09g087-miic only lists
resets and reset-names under required.

That means an RZ/T2H or RZ/N2H DT with reset-names = "tsrst", "crst" passes
dt_binding_check, but the driver only knows "rst":

drivers/net/pcs/pcs-rzn1-miic.c:
static const char * const rzt2h_reset_ids[] = {
	"rst",
	"crst",
};

The lookup then fails in miic_reset_control_init():

	ret = devm_reset_control_bulk_get_exclusive(dev, of_data->reset_count,
						    miic->rsts);
	if (ret) {
		if (of_data->reset_required)
			return dev_err_probe(dev, ret, "failed to get bulk reset lines\n");
		else
			return 0;
	}

RZ/T2H has reset_required = true at the end of the series, so probe aborts.

The reverse case also validates: an RZ/N1 DT that uses "rst". The later
patch "net: pcs: rzn1-miic: Add resets to rzn1 info structure" sets
rzn1_reset_ids = {"tsrst", "crst"} and reset_required = false. With that
driver, the bulk get fails and miic_reset_control_init() returns 0.
Wouldn't that leave crst asserted without any message?

The combined description "Converter register or timestamp selector reset"
also covers different hardware on each SoC. Could each branch get its own
items list instead, tsrst/crst for rzn1 and rst/crst for the else branch,
each with its own description?

[ ... ]

> @@ -229,6 +227,9 @@ examples:
>                <&sysctrl R9A06G032_CLK_RMII_REF>,
>                <&sysctrl R9A06G032_HCLK_SWITCH_RG>;
>        clock-names = "mii_ref", "rgmii_ref", "rmii_ref", "hclk";
> +      resets = <&sysctrl R9A06G032_RST_TS>,
> +               <&sysctrl R9A06G032_RST_MIIC>;
> +      reset-names = "tsrst", "crst";

[Severity: Medium]
Where are R9A06G032_RST_TS and R9A06G032_RST_MIIC defined? The example only
includes dt-bindings/net/pcs-rzn1-miic.h and
dt-bindings/clock/r9a06g032-sysctrl.h. The second header only has
R9A06G032_CLK_* and R9A06G032_HCLK_* IDs.

cpp leaves undefined names as bare identifiers. Won't dtc fail to parse the
example, so that dt_binding_check fails for this schema?

Is sysctrl a reset provider at all?

renesas,r9a06g032-sysctrl.yaml only defines #clock-cells,
#power-domain-cells, #address-cells and #size-cells, and it sets
additionalProperties: false, so it can't have #reset-cells. The sysctrl node
in r9a06g032.dtsi has no #reset-cells either. Also,
drivers/clk/renesas/r9a06g032-clocks.c doesn't register a reset controller.

On this SoC the clock gates handle the module resets. For example,
HCLK_SWITCH_RG (the MIIC hclk) owns reset bit RB(0x188, 1):

drivers/clk/renesas/r9a06g032-clocks.c:
	D_MODULE(HCLK_SWITCH_RG, "hclk_switch_rg", CLK_REF_SYNC_D4, RB(0x188, 0),
		 RB(0x188, 1), RB(0x188, 2), RB(0x00, 0),
	...

r9a06g032_clk_gate_set() then de-asserts that bit:

	/* De-assert reset */
	clk_rdesc_set(clocks, g->reset, 1);

A new reset provider would have to sort out which driver owns these bits.

The later patch "ARM: dts: renesas: r9a06g032: Add resets to mii converter"
adds the same R9A06G032_RST_TS and R9A06G032_RST_MIIC references to
r9a06g032.dtsi. No patch in the series adds any of the following:

  - the reset ID header
  - #reset-cells in the sysctrl binding or node
  - reset controller support in the clock driver

The commit message doesn't name a prerequisite series. Is a dependency
missing here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-miic-reset-consumer-v2-0-6fb77b895200%40reliablecontrols.com
