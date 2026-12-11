Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962812;
	b=jgGfwag78DWumkwm+v+77gylaFOWPuiAhwEj/uTSzpHXpd7TBXb/VRqsGCbcBhZE2IDc
	 GE3sDmgadEgtCgwpSnf3VH0ipVpEUoOdwkbx5hmaTGIeZ80n4YQirI/rFh5O+7U7hrg2d
	 mGzpwtHOOI6pLCAjQ9TQ9/5JiUgjmets5u5br7FaNFHDtlH9LUZHLBaVLLNHskaTl/cXV
	 HeR+8IVtJRlGsTTXAWaarNp2eUr+DOhYQGt8PpgsU8BvM6jLhHL8op+4q2UTFGhVF66Ud
	 C1j43jssY/ZvmLmqomB6nER/x+W707SkljqN/JjvqMeatK4ift+DhzwQMyYgSe6CfFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vLeCoR0R1Ys8tSVfTHbu0aZxRhrRJSP9yROHoq+tKLM=;
	b=ixOfVNth/DOg6GE1CR+W95KqXEuh3DQZMDLyvG5q8Bp2CgS9wdqt+ShcnIFEzXRrkpiY
	 8mC1RwjRqvpN4IxXk9ml1iP+1zLZxg0o7PFSAfDdHmDuuN3660Q27IME80Ix39M8wCuRY
	 MdhamQHt5Myd675tAcU9lwfKuzbsS9QIFaku8bbU+gKrYrdVOOmeLA+dQ0grTGnxeFXzF
	 BxcQpJxK/FgjmLDWnjSaBityMt1FwHZK9FSqOgtGHuMLFqJVvNLygmYq/J9g7LW1szBPH
	 vlD+6Z5tAcu5uNIoxVmMr84jkXFSfgY4teCLLdO1n2VmpPgYRfcNT0g2JKSThCfHQoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbkrSzYl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52528606A325;
	Fri, 11 Dec 2026 04:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbkrSzYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2780C1F0092B;
	Fri, 11 Dec 2026 04:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962812;
	bh=vLeCoR0R1Ys8tSVfTHbu0aZxRhrRJSP9yROHoq+tKLM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hbkrSzYlviRTJn6viMmtIyCR0J6Qpygc8BvHVSKElsaBKLk3dX7jCXJZhffPraTff
	 glSry/3vwZr+tttPaYHC3MdNMdQhXu4Tcx9KnixZ4t1nnyrJr6y/v69CgJEGH3OIL0
	 WpiGx1k2m9zJrrFHt8APUDYEl5QkA2cHgh7YO/Yx6mkQrkPI9v17OvRnJfIkbejuU7
	 XcoWHSLUAnVMlZS3fuFnayLAAGQb9gG1CoNwywJgt2AyWBS/tGX4jSU5QDZtdzTCwP
	 olH1MEgIaRUoAx3gNZVZTEbGOQvProkUUstYFUEBsx81JjG24Cg9y4Hn51e9CeB3AD
	 BVOfTUI2lHO1g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CBB03803221;
	Fri, 11 Dec 2026 04:20:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v6 00/15] Add ETHSW support for Renesas RZ/T2H
 and
 RZ/N2H SoCs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696281090.4064330.10664830213933835581.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:10 +0000
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Lad@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	Prabhakar <prabhakar.csengg@gmail.com>
Cc: clement.leger@linux.dev, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 hkallweit1@gmail.com, linux@armlinux.org.uk, willemb@google.com,
 horms@kernel.org, p.zabel@pengutronix.de, geert+renesas@glider.be,
 magnus.damm@gmail.com, linux-renesas-soc@vger.kernel.org,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 prabhakar.csengg+renesas@gmail.com, biju.das.jz@bp.renesas.com,
 fabrizio.castro.jz@renesas.com, prabhakar.mahadev-lad.rj@bp.renesas.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 09:33:41 +0000 you wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> Hi all,
> 
> The RZ/T2H and RZ/N2H SoCs integrate an Ethernet switch derived from the
> RZ/N1 A5PSW, but with a different port topology, additional clock and
> reset resources, and different tag control-data semantics.
> 
> [...]

Here is the summary with links:
  - [net-next,v6,01/15] net: dsa: tag_rzn1_a5psw: Drop redundant ETH_P_DSA_A5PSW definition
    https://git.kernel.org/netdev/net-next/c/90fa9380a06e
  - [net-next,v6,02/15] net: dsa: tag_rzn1_a5psw: Fix RZ/N1 tagger module alias
    https://git.kernel.org/netdev/net-next/c/c866d0cf1c78
  - [net-next,v6,03/15] net: dsa: tag_rzn1_a5psw: Add RZ/T2H ETHSW tag protocol support
    https://git.kernel.org/netdev/net-next/c/96a7c38bfe06
  - [net-next,v6,04/15] net: pcs: rzn1-miic: Select ETHSW port speed through SWCTRL
    https://git.kernel.org/netdev/net-next/c/42b71934c909
  - [net-next,v6,05/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Reject the "ports" node
    https://git.kernel.org/netdev/net-next/c/65071e4420db
  - [net-next,v6,06/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Limit port reg values
    https://git.kernel.org/netdev/net-next/c/640a3d92de31
  - [net-next,v6,07/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Add RZ/T2H and RZ/N2H ETHSW support
    https://git.kernel.org/netdev/net-next/c/6ea725111e91
  - [net-next,v6,08/15] net: dsa: rzn1-a5psw: Add support for optional reset control
    https://git.kernel.org/netdev/net-next/c/d8d984a61d89
  - [net-next,v6,09/15] net: dsa: rzn1-a5psw: Add support for optional timestamp clock
    https://git.kernel.org/netdev/net-next/c/6ce02f366d8a
  - [net-next,v6,10/15] net: dsa: rzn1-a5psw: Make use dev_err_probe()
    https://git.kernel.org/netdev/net-next/c/b78b2fb66c9a
  - [net-next,v6,11/15] net: dsa: rzn1-a5psw: Get switch configuration from OF data
    https://git.kernel.org/netdev/net-next/c/53cc5b8c46ef
  - [net-next,v6,12/15] net: dsa: rzn1-a5psw: Add fixed frame length workaround for management port
    https://git.kernel.org/netdev/net-next/c/1fddf8549b5b
  - [net-next,v6,13/15] net: dsa: rzn1-a5psw: Get register layout from OF data
    https://git.kernel.org/netdev/net-next/c/b8b669f77160
  - [net-next,v6,14/15] net: dsa: rzn1-a5psw: Keep MAC TX enabled on RZ/T2H
    https://git.kernel.org/netdev/net-next/c/537da44e8c18
  - [net-next,v6,15/15] net: dsa: rzn1-a5psw: Add support for RZ/T2H Ethernet switch
    https://git.kernel.org/netdev/net-next/c/a2ea4332063e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


