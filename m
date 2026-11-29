Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946476;
	b=X4EIbXzndB9BPwVqQEldX5m5+8FNvL35j6Zesokj3xg6c6enlxw/DcFe8Zcokqe5PSaE
	 Jvqq1VD85k4RfiiNeMR6Oa0lP1e2QfCISQQYGznMC089piFt5qGa4luVcvOGyhctA2gUY
	 IXb2dlqKNEv8fkJ5v4PDmngIH6xomPoHqLZvqaPq/0ABY71l9D1NdkR4Xx4aAHgHkR17D
	 r+B3dSvK77MCQoQTQ4TMR2D33ZDKqaDnqczU0WS2oE55Q+S/rHRLYZLTeGpfwtTTwzvgZ
	 Kn4giNUQKiDQn4Av/K9YvII4H+mM4VfsV97bPM3Cf3IDzASEjEX+7vKWXsNVqlW5k9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946476;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HmGOdzz/mCfVXtjlQIdYe4tB2/t8nWZnG0DNc7VjfqM=;
	b=GVa8yhJDVdRYXAsdFIiZ7hNAZl19X7yjhXYj/APp2g8CLoUm8G+9pST26qbXbHM9blOq
	 n0wlTzziLupeeHa0K6HYt3x3EQzVfo4BP8SgTSgv+aRg++sxDwQZjVQ9HZfdmfRAjbsST
	 EY2Ui+H2XG7dZK0Uyr505MiGgAuJ4lTdqFqO+6NdUTtgb1wcQfWKHzHeEUv279BsYYBBd
	 BoPrq9DY49Ci9xF5z+M71kgVqz4jjTtqCVxBpCF7Ctz620NJlZdUycxReMylO9C8KYBQn
	 cS3eLHG6f2PwfXPRRgNwV2t94sE3hnzl62fg/DsCWg6Yz7EUSCGIltEqImDVWOwb8bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CqLU/sFx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3262C606A31C;
	Sun, 29 Nov 2026 10:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqLU/sFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB4C61F00896;
	Sun, 29 Nov 2026 10:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946475;
	bh=HmGOdzz/mCfVXtjlQIdYe4tB2/t8nWZnG0DNc7VjfqM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CqLU/sFxx/BxrdXleDIMABVeqB1baF7CoqGQgWYNzg+dZtTqu/zxB6TrcONesubRn
	 19dF/PLMGMENki4lTMrseyYUruW9WDDFuc/9YKzRFN3wg28JDry5zx+Xl/rNzLABsl
	 Pv0fzm9FmsvW3hAbfMDbqRpRCazllYS1lUMg3RhHY3BKIBeHKZXNWcmvf6IMR0qfh7
	 4Wb3+7qGzpjpNQlEdFVlouaPVc1RQcUTKL7h5RzlkVoGXmR4mxLknpVY+ARgSL/yQa
	 d6ac2qyzQTNJ4prO9G/A1oqDAzbwypTkzF1zmYQbFKafQFGEiDjSPlhz4/6Lmo6adP
	 slxOkUmteKNZg==
Date: Sun, 29 Nov 2026 11:01:12 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kyle Hendry <khendry@reliablecontrols.com>
Cc: =?utf-8?B?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH net-next 1/3] dt-bindings: net: pcs: renesas,rzn1-miic:
 Document rzn1 resets
Message-ID: <20261129-sociable-holistic-cobra-feb4b6@quoll>
References: <20261127-miic-reset-consumer-v1-0-3cab78b94e23@reliablecontrols.com>
 <20261127-miic-reset-consumer-v1-1-3cab78b94e23@reliablecontrols.com>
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
In-Reply-To: <20261127-miic-reset-consumer-v1-1-3cab78b94e23@reliablecontrols.com>

On Fri, Nov 27, 2026 at 10:14:25AM -0800, Kyle Hendry wrote:
> On the rzn1, there are two resets for the miic. Add documentation for them.

There are two already documented.

> 
> Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
> ---
>  .../bindings/net/pcs/renesas,rzn1-miic.yaml        | 36 +++++++++++++++-------
>  1 file changed, 25 insertions(+), 11 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml b/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> index f9d39114e667..5ad1f993e8bd 100644
> --- a/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> +++ b/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> @@ -51,14 +51,12 @@ properties:
>        - const: hclk
>  
>    resets:
> -    items:
> -      - description: Converter register reset
> -      - description: Converter reset
> +    minItems: 2
> +    maxItems: 2

I don't undetstand what you are trying to achieve and commit msg does
not help.

>  
>    reset-names:
> -    items:
> -      - const: rst
> -      - const: crst
> +    minItems: 2
> +    maxItems: 2
>  
>    renesas,miic-switch-portin:
>      description: MII Switch PORTIN configuration. This value should use one of
> @@ -109,8 +107,14 @@ allOf:
>        properties:
>          renesas,miic-switch-portin:
>            enum: [1, 2]
> -        resets: false
> -        reset-names: false
> +        resets:
> +          items:
> +            - description: Timestamp selector reset
> +            - description: Converter reset
> +        reset-names:
> +          items:
> +            - const: rst_ts
> +            - const: rst_miic

No, you do not get prefixes. Do you see any prefix in existing code? No.
You do not get special rules.

Best regards,
Krzysztof

