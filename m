Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032206;
	b=wnxFmkoNwMrQKi6tc0qE1HwLqE0K/PzatxOY/IYcsHNOMQpFUUZ2rljqyD/4+QGQQV++
	 Vk8o/1W7rMkVAokhKxA3jKmPdVu3WX28hoU3lAoCEXV428qWv94DNJBx0I32cgrUotnRr
	 3gXDrC6LhC9EqfT/S/y9kz5MuGGfDIenbGIwAZlOrg7w3cN4l3Qho2XD4IcpKU8TMLwEV
	 cI363K51e+IieIIlzsETsdKFQzy1fTQhzR85LxEXfBp/oTLX3webrmt3yIm75QwXo56Tf
	 rxekpbZ2GRbkoSzTSZey5Li2OMzYM324ipl4H2JH9uUrRnIxZGu/qs13u2w3TI3uy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=KCrb4ImduaxtS/8kfjCFXZePSdsZhp+kYDviLhaaf9U=;
	b=Ist0Svh0Zz4yA+Ztt1dWwP5jjCKqniE6q++007GXlCW4/ZPitujPXSbUlT7ArmYQgkQT
	 /KRjY89h8g0zruAxAWR0hPXmYS3dCP2ACj4bW+8KF+BRqh7OXfPSbbWBh35+unjCXsSCG
	 H1rtmZnq0xbnTK0FN/AK9EIJzHZvCar7knOAzBSLtKqmtuwx1MjBLZ0vAbe7vAk+qxksX
	 xhdHlbEe1CLGdwhWVpmQV5Rn01qamTkR/KSCYCu6gFtNL3L4Dj2eUmDUVALAvWaAsihjG
	 7rpXSElMx+ht+bWR5vF9I/jH7NPz2SYMVNHEBQ6+vVYa+dHdaP+4+wU/i1vlkzUuyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnsxjxuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED0E606A338
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 09:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnsxjxuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D689D1F00A1B
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 09:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796032205;
	bh=KCrb4ImduaxtS/8kfjCFXZePSdsZhp+kYDviLhaaf9U=;
	h=Subject:From:Date:To;
	b=DnsxjxuZZ6t/3j3puhW7m6yo66SD+ri6zwAF8Ot6tMLSO+yglXV7H04shQBA1DRXL
	 o+v5pzWWuXv1eLi1iIGHv+HwLCx/pEfRi6wIrnYv0q1ZsEm8ewLYZUeqzayPPvwkxK
	 AFveYxMo+uTGUlY5teLwPx4Nn8mIN8jON4tLKk25STe78w/40YusXv3W/P2eGJ2c4x
	 oEy31dVFg44OTycQLJfEBVEQ7jqb7s2pDtgEuWq4h+QPQDlyG1dKRqxf8j/3bezbTj
	 RhC9k3sMxERKJ6BGia8+8tykevnPRQX6xtGmwjjR2vbf7xvVpfmMqVDQIynLmSlzSI
	 fCLPX9YI5ABUg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B0F4739D5FF7
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 09:50:05 +0000 (UTC)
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
Subject: Patchwork summary for: linux-renesas-soc
From: patchwork-bot+linux-renesas-soc@kernel.org
Message-Id: 
 <179603220416.3181732.13142150563304258278.git-patchwork-summary@kernel.org>
Date: Mon, 30 Nov 2026 09:50:04 +0000
To: linux-renesas-soc@vger.kernel.org

Hello:

The following patches were marked "mainlined", because they were applied to
geert/renesas-devel.git (master):

Patch: soc: renesas: rz-sysc: Remove SYS_I3C_CFG register
  Submitter: Diogo Ivo <diogo.ivo.sx@renesas.com>
  Committer: Geert Uytterhoeven <geert+renesas@glider.be>
  Patchwork: https://patchwork.kernel.org/series/1196503/
  Lore link: https://lore.kernel.org/r/20261029-divo-ssgrlpcsrc-2966-i3c-anf-v1-1-a5d2ff9b1367@renesas.com

Series: ptp: Add driver for R-Car Gen4
  Submitter: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
  Patchwork: https://patchwork.kernel.org/series/1206965/
  Lore link: https://lore.kernel.org/r/20261110080727.2377040-1-niklas.soderlund+renesas@ragnatech.se
    Patches: [net-next,v8,1/3] dt-bindings: ptp: renesas,rcar-gen4-gptp: Add R-Car Gen4
             [net-next,v8,3/3] arm64: dts: renesas: r8a779g0: Add gPTP node


Total patches: 3

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


