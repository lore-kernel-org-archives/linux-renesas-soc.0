Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577680;
	b=CE1B9QjT443ghyst2rB009xVpn+8VNB43XC4e7eREzJe1ZoAJJ8XuuXRK0oinWHwzwQj
	 Me2pl16dqtEQczjC62Vj+IBqnP9t3rYAWtvYmG7vskYdzSMPeJd5shypRtW8DB/goZXvt
	 uyk4Xoc7b00e9h8oBsqUDTLib1oNIS92gPcU2pcteQBR6qOoPjO15j4yy678DtJ1qvNoD
	 uInqAiz5nOCeTDT1rDvIpJeycVvysF/PyXvEa1BCrDHzB7+2YU79wCgQtzCDJgJux1JaR
	 jcuw8OuHWHkSPO8oEr2iECa1fZ++uHZdw6eJeeHq8LaWiNtWeN0TEnwnsteeH6kH0Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577680;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MdMLbdvM6XOx/M6XIROy4HMXxlM9hyVGVoJfINOdMq4=;
	b=lQTx1QVVegrzgCvNwnhUD7ZOLNYXUJAleaiYYW4HmWqhT7Q0xW4rBS2/EjXnsX7sXcFB
	 Q3Vdgp9TgzBDhxb32aMA4fAMHD0cFP9EH/WZ/WomhudAT7PzktzBN/h4DQ47eNV7piyWN
	 IEH26Dgp77mFFJX9hQOIhtsga9zumfus1EsBywOXitZg2dgsT0bmqvR0PORNPbwwOGUa3
	 vUuJjVVi4DJHoRVhMraomRL/wkYAER1JpgDUqJXnv6VSW7P2UIAmvvUFKlJj1xTrpk1Ss
	 244wwornTZ205S/iBHVeWOHeidq2RnmAnyFopYyBBvs21h3ICRU6d57o3Wzsykkf0Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En9GuVY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD850606A32D;
	Fri, 18 Dec 2026 07:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En9GuVY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87931F000DA;
	Fri, 18 Dec 2026 07:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577680;
	bh=MdMLbdvM6XOx/M6XIROy4HMXxlM9hyVGVoJfINOdMq4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=En9GuVY6r1uxJSj1MK4NLXvBn7h/WStE2wW2zlfR7wZlL2+dFnLSLdwvc2Fky3TuQ
	 gzVHzfKBF+AT2TLUy0Cdzk+58GyB93hewXptBzU0vmKmN38guocDUo/X6LlVphoI83
	 9EEq2ETw7mgwnINSXuErcAY4kIpxvGljEzPtARoR/HtUGH0LNv60G5p50npyLKZmua
	 OAyqZMxCDjS4zQhnPD1K/DOc1i9ZG4KZHgwgR1TGzrGmT5AKJzxKgurc/Fa9rIwX2U
	 r67eL8TrGrk60QPbceXcEu2Wah+apDbWsrguCaBnCyuUTPcBgIp2Gq4asMahl9dTRU
	 ZaHH++SxtYaIg==
Date: Fri, 18 Dec 2026 08:07:57 +0100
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
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: pcs:
 renesas,rzn1-miic: Document rzn1 resets
Message-ID: <20261218-unbreakable-harrier-from-wonderland-fbb807@quoll>
References: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
 <20261209-miic-reset-consumer-v2-1-6fb77b895200@reliablecontrols.com>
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
In-Reply-To: <20261209-miic-reset-consumer-v2-1-6fb77b895200@reliablecontrols.com>

On Wed, Dec 09, 2026 at 09:50:28AM -0800, Kyle Hendry wrote:
> The rz/n1 miic has 2 optional resets that are similar to the ones on the
> rz/t2h. The first one resets a different component on the rz/n1, and the
> second resets the mii converter the same as the rz/t2h.
> 
> Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
> ---
>  Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml b/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> index f9d39114e667..06cedcc37202 100644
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

That's the same entry - rst.

Entire patch looks pointless.

Best regards,
Krzysztof

