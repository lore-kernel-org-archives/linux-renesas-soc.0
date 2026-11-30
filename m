Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062208;
	b=Xxh0DVqH+/nc7AX6pMi4ZKUgLJi6k6Ra4NaVjXyd9rNDNVcy5faJbbfPnGzA+Myj2LRn
	 TyJBZb9f5I+gcsJpfsjWvArchdHFGJRO6uhOxj8asUCmr4ImyBy+xF3vobtgZ7LRq4BB4
	 xAQvDK50AwY2AGrE8/LgpHVrusOKUJnZCKAhelB0h34OGQIU1actRbHUXrlojE1qEKdMW
	 Qq5tbFi03uOBRPWVBRJSekaz0gIG5SCIbdPslSMNMIoP2JcbesLyoUIYjQhzhkUcbHRKA
	 790JOr2ArT1LtlU123tyCDTnP3mG4/AEj154UGbUx9CPXoOHTamXNkov1H/XdhTcIrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=w46lpDuZAuHLXSm8UsowN1bbicGuaACCS4e+OntYzLM=;
	b=Z2PbMpN+XTnknkWu1xKrXs4mg73WlyxKwE6qBy8Zm0bCx0DlGo63dBXRriDrUHv4nIUT
	 ad2baa9WFhiugeody41cW+aM9dqaAzHo/NSUyLb4FE3O8ck7TqrOz/h++7umvv2FW2a4t
	 iiT/rN/pgId9o8Q+4n0cwxqVwbb9W7NLb3pFHYFBn7JyFXGGOvIiA0vDIUrsIyMuR1J3U
	 M01Bbj3wSMsfwX7NjUsem7cAth3YUNg+VP4lQk6ED1l3bI4+LsoSqodMhg32nu/ewp/sR
	 9IcRx3yeFaI+lIyX53rOPNqxEb7G73esSsR/CGf2p9xvoGH5w1ELrl9+qzMij3XHBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am1ij16d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43098606A327;
	Mon, 30 Nov 2026 18:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am1ij16d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401FA1F000C1;
	Mon, 30 Nov 2026 18:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796062207;
	bh=w46lpDuZAuHLXSm8UsowN1bbicGuaACCS4e+OntYzLM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=am1ij16dpNaD6LqheMfDZz82I3WwMUHYR4K1Du/mgkwqqdClIkeajyY6Qe/ZiZFaj
	 6EzD9u8q1vebAo2zzn87icIVRULOA+jUjtHbbDO9pasodxVUGZbDgEk9wGGp0eZI4h
	 Op4KkKDj5XItzClB3posbyCKQ4j9kMBbivXVcg5ASKrrIDRDwJ7o9DkEwTloShSoUV
	 vdGmHmlFcWnFeRjHUsiR5arY4Fm6xYpf5Ra1ASY/ioYCYxut5V/vfxREtHxC73JN3W
	 cNWFd2M9tYLTf1GWz1cMOcO1rWihSCpwOS6gSp4JbL7/cbOPTIIAvGEidbgo6CEl/+
	 JcNSukgSW8xIA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3480139E8A66;
	Mon, 30 Nov 2026 18:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net v6 0/4] net: dsa: Fix various issues in rzn1-a5psw
 driver
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179606220600.3472487.13330786178557653764.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 18:10:06 +0000
References: <20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: 
 <20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: clement.leger@linux.dev, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 geert+renesas@glider.be, f.fainelli@gmail.com, ralph.siemsen@linaro.org,
 linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org,
 prabhakar.csengg+renesas@gmail.com, biju.das.jz@bp.renesas.com,
 fabrizio.castro.jz@renesas.com, prabhakar.mahadev-lad.rj@bp.renesas.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 23 Nov 2026 13:08:48 +0000 you wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> Hi all,
> 
> This series fixes several issues in the RZ/N1 Advanced 5-port Switch
> driver, including the LK_LEARNCOUNT write mode encoding, VLANTransmitted
> counter offset, MDIO clock divider calculation, and ensures the driver
> data is set in the probe function.
> 
> [...]

Here is the summary with links:
  - [net,v6,1/4] net: dsa: rzn1-a5psw: Fix LK_LEARNCOUNT write mode encoding
    https://git.kernel.org/netdev/net-next/c/1c5dd3b4ece4
  - [net,v6,2/4] net: dsa: rzn1-a5psw: Fix VLANTransmitted counter offset
    https://git.kernel.org/netdev/net-next/c/15507cfe0dd0
  - [net,v6,3/4] net: dsa: rzn1-a5psw: Fix MDIO clock divider calculation
    https://git.kernel.org/netdev/net-next/c/24590745aa4a
  - [net,v6,4/4] net: dsa: rzn1-a5psw: Set driver data in probe
    https://git.kernel.org/netdev/net-next/c/808d316d157b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


