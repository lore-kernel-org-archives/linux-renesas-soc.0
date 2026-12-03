Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298606;
	b=PxnCBxl/L062BIYjp4FaQunTe+KFYY2XorlRVNI2mG4oIu4y4FnFVokSdQNG9ikwPrdo
	 HbVu/oHfbZg0Ug/bRjYBhK4MUyWUqYeTOnt/DLvcCQUcw+mul/4u7rvjYQu2hiYti15rz
	 ir41WvkmBav1M2C0cREXVF41qVb7P3iKjpYAwf0FE6H2QRKHBMMU2KNQFlsEzZ/3mRiVs
	 BUkgVVmCC+XkKfhIpwMzXsL5yEDp3EdN3kkkG+b3x3cvA/VA+1bwqtKlpkLq4FZC8M6YO
	 wxalo30QRQ6nij8QVlLO3RdvPlkXNOCxItAxSgNJTyMeBuHAxIRsmDRwOiq1avT3WRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QTfNW6PVuM1n9dVFgUH2FMIbbFnEoTyRoR6vHVRoB4c=;
	b=LdOH5D/EE8hqdIVvw9s3vltUPBf4ANlRY3XGVG+FwSqg0HU96iIXYPmDDsQMaK4oWK9U
	 wl/DnUq24xRAoanPGfsCHBcJxZ2bRB7o/vYOKUQXMJsfg0cX/fWMBgZUHZllDfr3K3125
	 EeSeZWiAWQxa07b8wmpwVow2qIlI70Tp7a2fSspNduNgsWVSRrz6gR9nv6ImmAGEc0vG2
	 zhHYAm90zqUfZLS9SkBZJ7XlcfxGzje/DGpJs5NUMGrNdER59X4U3Hj3R5InX2Yjl6yHI
	 ZEWKH5fsG2wsgAgZ/CsWS/Br/9X70V5Bpykj5JwwtHnxfiQ5CLy9KCxw8BiZhP2PtGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNeXubAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A418D606A322;
	Thu,  3 Dec 2026 11:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNeXubAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE231F000C1;
	Thu,  3 Dec 2026 11:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298606;
	bh=QTfNW6PVuM1n9dVFgUH2FMIbbFnEoTyRoR6vHVRoB4c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iNeXubAVrf+5Uwm4ADZAj9ew4jwrKdhE+24DQD2glFLJBI3YQpbBq0YYuSuoM4ewz
	 qXah4mdgeoVZQv52SKyxApD9NvWO1HqeCZeyzbM2HResA+oWBWDIvUYOnJiKLSd/a/
	 FIG+wkIs7isK42WlNY2sE9nh+MgE3TvuvEBB+pyHCuNzMqJMUg8ROHUxdYAqdFAH4M
	 n6AlrnWlXxmh5+Eap/oR2nVMXlMDzKPzReKTGf0x2kp/Zpo4khuaHBddcDrMC6MMQs
	 Py6Vcb5jZEB5Sapv5maIO5JCQ1tFrqrBBd0/gMibSDOUgXkvGy78WMNBXF9+W9udPd
	 uQZItz0cRX3Qw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7186238068C0;
	Thu,  3 Dec 2026 11:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: stmmac: Advertise TX checksum offload only
 when
 supported
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179629860525.2558949.16644116840572287577.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 11:50:05 +0000
References: <20261124132802.2003605-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: 
 <20261124132802.2003605-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Lad@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	Prabhakar <prabhakar.csengg@gmail.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, vinschen@redhat.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-renesas-soc@vger.kernel.org,
 prabhakar.csengg+renesas@gmail.com, biju.das.jz@bp.renesas.com,
 fabrizio.castro.jz@renesas.com, prabhakar.mahadev-lad.rj@bp.renesas.com

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 13:28:02 +0000 you wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> stmmac unconditionally adds IPv4 and IPv6 TX checksum offload to
> hw_features and copies the resulting features to vlan_features. When
> tx_coe is false, for example in threshold DMA mode on hardware with a
> capability register, stmmac_fix_features() removes the flags from the
> active features at registration, but vlan_features retains them.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: stmmac: Advertise TX checksum offload only when supported
    https://git.kernel.org/netdev/net/c/1c7d06746474

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


