Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118008;
	b=vMYZcgYawzIDIL/30e+yhlOmnb1RyVPheaUKpSv9TQlrfvlmUHF31Jp68/cq0V6cx3RB
	 tHrVGy5TNIPesHgTkhY+6p3K7RuSL0k10U0cIB+CuBfq0gzcm3MW1v4tUfbvcG0L/N7BX
	 IrXjBJ6VaB4QL/golmp/Fdvw5DHCKqefnX11gSoGE9EslMrNQMy3BoA9asTzi04V/Mqnr
	 UCWrttAaWbQ7Sngwblg1SoWenEePvQqxvEvBVUsgc6ldkcm/w6X0fjEWjsTuPZCdTdToX
	 t7LYykI1cNKFcgk0TQ+NBMO8tCJ6pOJ5UhNrm3P6BVl6V2ZAMyXzlTFHvsuqQ89kMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=S4EyDM9hO2gqIiH69mdtR7vWYSc0ezlwbIq8n3zmrYM=;
	b=YfSsxNar9InweQmSB32gcSeHG+PKl1csofnumORSRnLgQ/z7ac4CZ0S9htKcUZYyyRSQ
	 IFKgVRfacD+g8ahZ8FWNvvMH0lJV1ok0FQMxgdesiQO27/LpM7KXcVd8n7wnga7yuL+aa
	 OENVc+sx6/HGNhHA00Vzjqx4pa7qjTUchVV2rZC8m4hq2WyX5amsUj8LoOiad13S1v2+M
	 K6nCOn7XgDgAaJTwFeXe+5WshffNVPA/xEy6VRShNZ3HQlBVVbbCXVaQIouOXxGH8iIxk
	 kLlYPoltn+W5YMR0ykdDfY3q432nYn1Ey1jI6wvFzGP57bfKi8oqHZAbb0HiO11/0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3GZWNzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404BD606A31A
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 09:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3GZWNzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D944A1F000C1
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 09:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118007;
	bh=S4EyDM9hO2gqIiH69mdtR7vWYSc0ezlwbIq8n3zmrYM=;
	h=Subject:From:Date:To;
	b=V3GZWNzwK1ty6NYKuN1TDzdwAwsvCKft0BM8y7nQz+OMCEWimx/Dmz+XG5LRa7Z6l
	 qbOyJpLbFxUeTDvGDQ9sMeEFTWQ25WLeGkYFi4mCxz4v2GXQN1+w2+uiDDosc+Nx/X
	 Tk/XHelDFyyX39UMczGGWnSDnRSRZYPXZCaP8yBcO6LYLVsZFzxMEJXwObc2FyKpF/
	 RDKG44vaP+XElliAyNqphWA2fMdU1Z5hHmtc55Vl6XoWuMgCKgdRyib0NESjxqY0X9
	 nUG0BmoWB3TbVQ9Rn/3AaVo+wB56PsLaSfV9yvxS6Cbq6v9wg+WHLFyMesUJSOICY0
	 jo8uN4/QXaekQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B0F7238068C0
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 09:40:07 +0000 (UTC)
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
 <179611800619.145491.10782481616853794554.git-patchwork-summary@kernel.org>
Date: Tue, 01 Dec 2026 09:40:06 +0000
To: linux-renesas-soc@vger.kernel.org

Hello:

The following patches were marked "mainlined", because they were applied to
geert/renesas-devel.git (master):

Series: arm64: dts: renesas: Drop GBETH filter properties
  Submitter: Prabhakar <prabhakar.csengg@gmail.com>
  Committer: Geert Uytterhoeven <geert+renesas@glider.be>
  Patchwork: https://patchwork.kernel.org/series/1226684/
  Lore link: https://lore.kernel.org/r/20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com
    Patches: [v2,1/6] arm64: dts: renesas: r9a09g047: Drop GBETH filter properties
             [v2,2/6] arm64: dts: renesas: r9a08g046: Drop GBETH filter properties
             [v2,3/6] arm64: dts: renesas: r9a09g056: Drop GBETH filter properties
             [v2,4/6] arm64: dts: renesas: r9a09g057: Drop GBETH filter properties
             [v2,5/6] arm64: dts: renesas: r9a09g077: Drop GBETH filter properties
             [v2,6/6] arm64: dts: renesas: r9a09g087: Drop GBETH filter properties

Patch: [PATCH/LOCAL] arm64: renesas: defconfig: Enable MICROSEMI PHY config
  Submitter: Prabhakar <prabhakar.csengg@gmail.com>
  Committer: Geert Uytterhoeven <geert+renesas@glider.be>
  Patchwork: https://patchwork.kernel.org/series/1223775/
  Lore link: https://lore.kernel.org/r/20261126215839.2473086-1-prabhakar.mahadev-lad.rj@bp.renesas.com

Series: Enable USB2.0 and TSU on RZ/G3L SMARC EVK
  Submitter: Biju Das <biju.das.au@gmail.com>
  Committer: Geert Uytterhoeven <geert+renesas@glider.be>
  Patchwork: https://patchwork.kernel.org/series/1225661/
  Lore link: https://lore.kernel.org/r/20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com
    Patches: [v10,1/4] arm64: dts: renesas: r9a08g046: Enable TSU
             [v10,2/4] arm64: dts: renesas: r9a08g046: Add USB2.0 host/phy device nodes
             [v10,3/4] arm64: dts: renesas: r9a08g046: Add USB2.0 function device nodes
             [v10,4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable USB2.0 support

Series: Add ISP and IVC to r9a09g057 boards
  Submitter: Dan Scally <dan.scally@ideasonboard.com>
  Patchwork: https://patchwork.kernel.org/series/1010060/
  Lore link: https://lore.kernel.org/r/20251010-kakip_dts-v1-0-64f798ad43c9@ideasonboard.com
    Patches: [1/3] arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
             [2/3] arm64: dts: renesas: r9a09g057h48-kakip: Add ISP and IVC nodes

Series: arm64: dts: renesas: Enable ISP and IVC on RZ/V2H EVK
  Submitter: Linus Walleij <linusw@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1203113/
  Lore link: https://lore.kernel.org/r/20261105-mali-c55-renesas-dts-v6-0-7dff41bf7107@kernel.org
    Patches: [v6,1/6] dt-bindings: media: renesas,r9a09g057-ivc: Describe additional interrupts
             [v6,4/6] arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
             [v6,5/6] arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Add ISP and IVC nodes


Total patches: 16

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


