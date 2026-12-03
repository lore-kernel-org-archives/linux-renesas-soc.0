Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316608;
	b=4VkyJLa4Vb226GLchynSCvO2BX2iMXJirYXBRRNyMlE7eZBTAXIUt2ErpMRAw0B+ApBV
	 h2sDHoVXgIFg4EYqpvt1EUTiAyjdJ0x9EZ5Ic48tSeyL2+yhWXhlsqQx8qeyDwcDA2DHL
	 CmokgJIzoTyRJDI1uXHtfm8Ze1XmfwqtGqRe3Vr08tljR8PX5wV3VdnZcTB0cZte31hYo
	 uUR80Ck6y8LNDSnJjEZh0IrXXEvsX5kXrv9zVuIs+idfX6PANpadVMu3e0Esz4vh7FnGs
	 tkHj1HCMnjYGXvv1/SsEPGI8GsPLuwIvLwgWbKbDiP43MdBvutEvilnYicvKMrDtenw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=uc5aOA/ayVpleKIkXWXs3sf24AWjhuPTC5dxdPP1CWE=;
	b=SEPTPuCu82Dqzl2yI0nnbcMYap2xAUCEvm7bTjQpv9S9oGyTqkBo+fqTbHDQ+zPw+zh5
	 CzDqBdW7GwAGxGFsCUiZaHmwJI2kNXIMdXb0s4T16zpn2+yD1iF2fJRW4iD0KnoWHc5X3
	 OmXF0cw2ky4kxSdHYgGqQK/BiFRVUFF5qgj6tC1pQoS9NF+L/jzdnlBrbPZXI7Wrg9raW
	 pMppFtTPGoZppj8vePs9vXY+OBmw50K7k4xKJ9hyIpxX+zSJHWdvaLQH9GRRDNmlSnded
	 FTZ63W5xNBda66PHZncMRuW+/yGfcvnLGBxlll6+RPCxGWxubJBXsMxNlbJvpKXYLTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqK2QSr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F391606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 16:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqK2QSr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36DF31F00893
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 16:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316608;
	bh=uc5aOA/ayVpleKIkXWXs3sf24AWjhuPTC5dxdPP1CWE=;
	h=Subject:From:Date:To;
	b=GqK2QSr2f8jtD1gCZMnv2jI0Gg3/1iVtANFCQIyUmt90yezfspa/HrOXTHoMcDr0A
	 zuOQVPdzCqrxo4whTFQVxCvknTlooS43R+4ADBsilWqYTl8pe/gjMB7TCR+H+4KZlm
	 VmgpcmtYFOK6WHavef8V+B+wB7CdbFEa9Cinaku4/+1QMgGLu2aLdBK0/iZzNgTmIj
	 E7LP8vD35vv3Hf9QmPxMI3K1in9DWb0Iujbe5yVBcasJRaSZbRpqyTvL+HBkf1e3bV
	 3mAXFTD/odCWbP9+O29jG3N1ESpImYwvPUuIG4TkzA/IoO8/NvgvyZIdOed8nFyOeJ
	 C7M8SSgKszG7g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1EEDE3805D97
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 16:50:08 +0000 (UTC)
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
 <179631660682.61870.5296613559731717033.git-patchwork-summary@kernel.org>
Date: Thu, 03 Dec 2026 16:50:06 +0000
To: linux-renesas-soc@vger.kernel.org

Hello:

The following patches were marked "mainlined", because they were applied to
geert/renesas-devel.git (master):

Series: Enable RZ/G3L SDHI
  Submitter: Biju Das <biju.das.au@gmail.com>
  Committer: Geert Uytterhoeven <geert+renesas@glider.be>
  Patchwork: https://patchwork.kernel.org/series/1221108/
  Lore link: https://lore.kernel.org/r/20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com
    Patches: [v3,1/3] arm64: dts: renesas: r9a08g046: Add SDHI nodes for RZ/G3L SoC and SDHI1 pincontrol on SMARC EVK
             [v3,2/3] arm64: dts: renesas: rzg3l-smarc-som: Enable SD/eMMC on SDHI0
             [v3,3/3] arm64: dts: renesas: rzg3l-smarc-som: Enable SDHI2

Series: Add ADC support for RZ/V2H(P) and RZ/V2N SoCs
  Submitter: Lad, Prabhakar <prabhakar.csengg@gmail.com>
  Committer: Geert Uytterhoeven <geert+renesas@glider.be>
  Patchwork: https://patchwork.kernel.org/series/1176128/
  Lore link: https://lore.kernel.org/r/20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com
    Patches: [1/4] arm64: dts: renesas: r9a09g057: Add ADC node
             [2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
             [3/4] arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Enable ADC
             [4/4] arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Enable ADC

Series: Add ADC power sequencing support for RZ/V2H(P) and RZ/V2N SoCs
  Submitter: Lad, Prabhakar <prabhakar.csengg@gmail.com>
  Committer: Geert Uytterhoeven <geert+renesas@glider.be>
  Patchwork: https://patchwork.kernel.org/series/1182573/
  Lore link: https://lore.kernel.org/r/20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com
    Patches: [v2,1/5] soc: renesas: rz-sysc: Make power sequencer auxiliary device name SoC specific
             [v2,2/5] soc: renesas: r9a09g05[67]-sys: Instantiate power sequencer auxiliary device
             [v2,5/5] soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY for RZ/V2H and RZ/V2N

Series: Add support for DU, LVDS and DSI on the Renesas RZ/G3L SoC
  Submitter: Biju Das <biju.das.au@gmail.com>
  Patchwork: https://patchwork.kernel.org/series/1177562/
  Lore link: https://lore.kernel.org/r/20261001094041.135697-1-biju.das.jz@bp.renesas.com
    Patches: [v5,1/9] drm: renesas: rzg2l_mipi_dsi: Add dphyctrl0_init_val to hw_info
             [v5,8/9] arm64: dts: renesas: Add DSI overlay for RZ/G3L SMARC EVK with ADV7535
             [v5,9/9] arm64: dts: renesas: Add LVDS overlay for RZ/G3L SMARC EVK with ITE6263

Series: renesas: r8a78000: Add GPIO, PWM, and CAN-FD platform support
  Submitter: Geert Uytterhoeven <geert@kernel.org>
  Committer: Geert Uytterhoeven <geert+renesas@glider.be>
  Patchwork: https://patchwork.kernel.org/series/1229608/
  Lore link: https://lore.kernel.org/r/cover.1796221861.git.geert+renesas@glider.be
    Patches: [v2,01/10] dt-bindings: clock: renesas,r8a78000-cpg: Add remaining PERW clocks
             [v2,02/10] dt-bindings: clock: renesas,r8a78000-cpg: Add remaining RT clocks
             [v2,03/10] dt-bindings: clock: renesas,r8a78000-cpg: Add all PERE clocks
             [v2,04/10] dt-bindings: clock: renesas,r8a78000-cpg: Add all HSCN clocks
             [v2,05/10] arm64: dts: renesas: r8a78000: Add GPIO controller nodes

Series: arm64: dts: renesas: r9a09g05[67]: Move wdt1 nodes
  Submitter: Geert Uytterhoeven <geert@kernel.org>
  Committer: Geert Uytterhoeven <geert+renesas@glider.be>
  Patchwork: https://patchwork.kernel.org/series/1230378/
  Lore link: https://lore.kernel.org/r/cover.1796288797.git.geert+renesas@glider.be
    Patches: [1/2] arm64: dts: renesas: r9a09g056: Move wdt1 node
             [2/2] arm64: dts: renesas: r9a09g057: Move wdt1 node


Total patches: 20

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


