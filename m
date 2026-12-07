Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655532;
	b=VL/aZ44LBOgUPY7owGvu1jFl7GkESW1WbFQfN6zjUb4PiNbm43gnWF65BDRxD93Un0x/
	 Fdq9ZZA8qkLELGR7sqnNz1h0w2x/4VdgNvGoob5+3QaVledHA0+E3Iw5XoDplEaHOH4VG
	 AidjF5gVOPJdkxhNGNTkPLUawpY+qSBMsMhaWqzvUoh80Brrb6l57t6USjWGVllFyYGZJ
	 LD+pi0wNd0452pOK4ZsiOjJQ8XiC4jgcRwNvwYY+miC+VB7wJaAkhgofArlypUxLT4VQZ
	 PIIA0m0yZV7D1ris2hajLJ3aDblyWULRS89hMTwkHSPrlCGvjtF3WCOJBuxlWPInEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/uJGYGnVo8HXtPT1aQec743BBkYoZIJQlSzwmcizwKw=;
	b=YVAgaXlno83Pm4lkOXLxCwZFE4P2on7cotr0hjXaZC2KaCc6LITrVpvgBoO0bmifVBEJ
	 3l/a9nQHzLfBH6sUoglNO9fLelO3NnzhzteDfj/vlVPM4NcbJQQaPtXtNSwD8mVfOYH+y
	 BczObzm14SxuCD6MQfAgClcXglVhqAUkY5Dpbgh5kw8v3PM1rfK/2VnRQpDz2Easc6qna
	 ck1d7+BwXqpl6iSp/Gk8IFv2D3FBnXbaxOOQadboTK9/u0uJqvC0b0aHGrz2e0liEXut9
	 S5uHjG+xp/kpQL/198HMhotDvrzeCgNqT/AqlTWCdyNzteoKD8j2qCmkURE8v0iDHyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdjJihMn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAD1606A69A;
	Mon,  7 Dec 2026 14:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdjJihMn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA641F00936;
	Mon,  7 Dec 2026 14:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655532;
	bh=/uJGYGnVo8HXtPT1aQec743BBkYoZIJQlSzwmcizwKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UdjJihMnfx0ZoGoRfr3D1HggqqtQV4a9/Re4FytqSPnsmGnwqdtEmNKT3cT+bFwyk
	 MwLDycvxPa7ZkCcbu2+HOEWrgiTPTnjldab6h4GOhtlfHlIN1aMZ/zSwuEnNtmYfO3
	 hBPRr2cM9t6Cj8qK4nhdr3DyAxi5mS3d4p5nmm3vvFs6pJNYfeHAmIJqu/0Z6Ymz/M
	 XdGqsoTUYoeCSQ0vLL4aQjdMzvN7u75KkB5ueQTLVkdsepMqp6tkdlWn95BmEjrdq/
	 LQX1A93d4dALHgzPEYORFVVD9dZgxkIoU7lpDAORFsM5G8Xq7kN/jdbXvWVGw2E6jp
	 Fh8OLYwO5j7Hw==
From: Geert Uytterhoeven <geert@kernel.org>
To: soc@lists.linux.dev
Cc: Magnus Damm <magnus.damm@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [GIT PULL 2/2] Renesas DTS updates for v7.5 (take two)
Date: Mon,  7 Dec 2026 15:58:32 +0100
Message-ID: <cover.1796654059.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796654055.git.geert+renesas@glider.be>
References: <cover.1796654055.git.geert+renesas@glider.be>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Geert Uytterhoeven <geert+renesas@glider.be>

The following changes since commit df85c8ee22391046200bb057c85717eb906e464a:

  arm64: dts: renesas: rzg3s-smarc: Enable CAN-FD (2026-11-23 11:05:32 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git tags/renesas-dts-for-v7.5-tag2

for you to fetch changes up to 5eca4bca6022171c1e985373542996d17df498a6:

  arm64: dts: renesas: r8a78000: Add GPIO controller nodes (2026-12-03 17:33:12 +0100)

----------------------------------------------------------------
Renesas DTS updates for v7.5 (take two)

  - Prepare gPTP support for the R-Car V4H SoC,
  - Add Input Video Control (IVC) and Arm Mali-C55 Image Signal
    Processor (ISP) support for the RZ/V2H SoC and the RZ/V2H EVK and
    Kakip boards,
  - Add thermal (TSU), USB2.0, SD, eMMC, SDHI, and ADV7535 DSI-to-HDMI
    and ITE6263 LVDS-to-HDMI overlay support for the RZ/G3L SoC and its
    SMARC development board,
  - Add ADC support for the RZ/V2H and RZ/N2H SoCs and their EVK boards,
  - Add GPIO support for the R-Car X5H SoC,
  - Miscellaneous fixes and improvements.

Note that this includes DT binding definition updates for the R-Car X5H
SoC, which are shared by the clock subsystem and DT source files.

Thanks for pulling!

----------------------------------------------------------------
Biju Das (9):
      arm64: dts: renesas: r9a08g046: Enable TSU
      arm64: dts: renesas: r9a08g046: Add USB2.0 host/phy device nodes
      arm64: dts: renesas: r9a08g046: Add USB2.0 function device nodes
      arm64: dts: renesas: r9a08g046l48-smarc: Enable USB2.0 support
      arm64: dts: renesas: r9a08g046l48-smarc: Add overlay for ADV7535 DSI-to-HDMI
      arm64: dts: renesas: r9a08g046l48-smarc: Add overlay for ITE6263 LVDS-to-HDMI
      arm64: dts: renesas: r9a08g046: Add SDHI nodes for RZ/G3L SoC and SDHI1 pincontrol on SMARC EVK
      arm64: dts: renesas: rzg3l-smarc-som: Enable SD/eMMC on SDHI0
      arm64: dts: renesas: rzg3l-smarc-som: Enable SDHI2

Daniel Scally (3):
      arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
      arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Add ISP and IVC nodes
      arm64: dts: renesas: r9a09g057h48-kakip: Enable ISP and IVC nodes

Geert Uytterhoeven (7):
      dt-bindings: clock: renesas,r8a78000-cpg: Add remaining PERW clocks
      dt-bindings: clock: renesas,r8a78000-cpg: Add remaining RT clocks
      dt-bindings: clock: renesas,r8a78000-cpg: Add all PERE clocks
      dt-bindings: clock: renesas,r8a78000-cpg: Add all HSCN clocks
      arm64: dts: renesas: r9a09g056: Move wdt1 node
      arm64: dts: renesas: r9a09g057: Move wdt1 node
      Merge tag 'renesas-r8a78000-dt-binding-defs-tag4' into renesas-dts-for-v7.5

Lad Prabhakar (10):
      arm64: dts: renesas: r9a09g047: Drop GBETH filter properties
      arm64: dts: renesas: r9a08g046: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g056: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g057: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g077: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g087: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g057: Add ADC node
      arm64: dts: renesas: r9a09g056: Add ADC nodes
      arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Enable ADC
      arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Enable ADC

Marek Vasut (1):
      arm64: dts: renesas: r8a78000: Add GPIO controller nodes

Niklas Söderlund (1):
      arm64: dts: renesas: r8a779g0: Add gPTP node

 arch/arm64/boot/dts/renesas/Makefile               |   6 +
 arch/arm64/boot/dts/renesas/r8a779g0.dtsi          |   9 +
 arch/arm64/boot/dts/renesas/r8a78000.dtsi          | 155 ++++++++++
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         | 270 ++++++++++++++++-
 .../renesas/r9a08g046l48-smarc-dsi-adv7535.dtso    | 138 +++++++++
 .../renesas/r9a08g046l48-smarc-lvds-ite6263.dtso   |  86 ++++++
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 151 ++++++++--
 arch/arm64/boot/dts/renesas/r9a09g047.dtsi         |   4 -
 arch/arm64/boot/dts/renesas/r9a09g056.dtsi         | 160 +++++++++-
 .../boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts    |  12 +
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi         | 113 +++++++-
 .../boot/dts/renesas/r9a09g057h44-rzv2h-evk.dts    |  12 +
 arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dts |   8 +
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi         |   6 -
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi         |   6 -
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   | 231 +++++++++++++++
 include/dt-bindings/clock/renesas,r8a78000-cpg.h   | 322 +++++++++++++++++++++
 17 files changed, 1622 insertions(+), 67 deletions(-)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-lvds-ite6263.dtso
