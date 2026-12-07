Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666621;
	b=cz2l2UFXg9gZnNouq83fNPB+e7iC2qi7W0VKLHcMNxbqWG1TX3JGyq8bijEipNmoKyZ8
	 8zs8vPtFBCCvYXvKwKXM3fThWHgWfUpnd29OVfjC4kwv9W6PHXyGmG1dNUfmCLksgsy0Y
	 MY/g5nOXzVpOSV1M0FtBb9GsThRXBqBlA8pzd6C/zRVpwRL6PlEQAOFqRffj7CSV2Cijq
	 V3o+WIKW1gxASbTgSvIGkN13DqsCcXRsCWewXf7tP+tZuVG5o9laLzcTN4A2bw1ySZ57m
	 dG4erIeG766RE7VXd/MI/cErZmDhSt9C9UKOOEqYogw7+Pm/VYYZA1W147qTbbJZ2kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666621;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ewQxtwtNNjvylc4wzdy1JJQkZhNRHCWPhd7IogfZmJc=;
	b=VRozgTkV7IPaZz9VMJcJhBe65EZKR2PofDMtBXoT/OkgBVCpkYOVk07YcAQbH0MA23xn
	 ZO/oWqIqN82hYVMbd8tXANhYt14nAuBqXpqnpRdGksy0o5XGaEQL5SXRwUWyY9wy3QxQ7
	 JYZKsafX7RlgSP3lNqjCSFC4Nkr3j+8wlHVCqZe7u4JlMBoY+JIH+TLvAuRD7wV7sRZ+w
	 cUXzuFMGeN5TbWn00Dd+Op1ThePN2FxnIEp00cPHnf+Y1AYnQgMEya5LqoNdvZd2iNnyn
	 2luBueTgrdSs0R7qCPF0xommslPXzQa/Y7Ccrg2h5nGFydVCWlJSyBo6olVRc2BTg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahn2luVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0751A606A338;
	Mon,  7 Dec 2026 18:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahn2luVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96BFD1F0093B;
	Mon,  7 Dec 2026 18:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666620;
	bh=ewQxtwtNNjvylc4wzdy1JJQkZhNRHCWPhd7IogfZmJc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ahn2luVnJw7Pbdch++YOvQD17YZertzPKyfw2x5RfvRe6JpKNYLRuxK00v4sx15mn
	 F7uRKwRS0J/8Suz4iLtI7mtqLoA/ZA18CcraOvfRfxwL+T7Ndx+aCczC32rnpTBRXp
	 1GkXSyo4DZGiOYkOxZfpVmRWB336md670ikKiAvmgnnHQLSoX4IrEmcs2PX3vKsydM
	 55H3LEUGxux3iAvA3iqhAEY5Klz/es6yHhSwoycYoqI2QSew6ctc9Qpgx7Dsuh7T7j
	 fFLptXcRODVbKP0vfCZcp7uH8cO7QOpc7+MNo9DCe3G9JsXArIB0nxD728QKUJS+wG
	 jJ6G0gOdNs0+A==
Date: Mon, 7 Dec 2026 12:03:39 -0600
From: Rob Herring <robh@kernel.org>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: soc@lists.linux.dev, Magnus Damm <magnus.damm@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [GIT PULL 2/2] Renesas DTS updates for v7.5 (take two)
Message-ID: <20261207180339.GA1439594-robh@kernel.org>
References: <cover.1796654055.git.geert+renesas@glider.be>
 <cover.1796654059.git.geert+renesas@glider.be>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796654059.git.geert+renesas@glider.be>

On Mon, Dec 07, 2026 at 03:58:32PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> The following changes since commit df85c8ee22391046200bb057c85717eb906e464a:
> 
>   arm64: dts: renesas: rzg3s-smarc: Enable CAN-FD (2026-11-23 11:05:32 +0100)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git tags/renesas-dts-for-v7.5-tag2
> 
> for you to fetch changes up to 5eca4bca6022171c1e985373542996d17df498a6:
> 
>   arm64: dts: renesas: r8a78000: Add GPIO controller nodes (2026-12-03 17:33:12 +0100)
> 
> ----------------------------------------------------------------
> Renesas DTS updates for v7.5 (take two)
> 
>   - Prepare gPTP support for the R-Car V4H SoC,
>   - Add Input Video Control (IVC) and Arm Mali-C55 Image Signal
>     Processor (ISP) support for the RZ/V2H SoC and the RZ/V2H EVK and
>     Kakip boards,
>   - Add thermal (TSU), USB2.0, SD, eMMC, SDHI, and ADV7535 DSI-to-HDMI
>     and ITE6263 LVDS-to-HDMI overlay support for the RZ/G3L SoC and its
>     SMARC development board,
>   - Add ADC support for the RZ/V2H and RZ/N2H SoCs and their EVK boards,
>   - Add GPIO support for the R-Car X5H SoC,
>   - Miscellaneous fixes and improvements.
> 
> Note that this includes DT binding definition updates for the R-Car X5H
> SoC, which are shared by the clock subsystem and DT source files.
> 
> Thanks for pulling!
> 
> ----------------------------------------------------------------
> Biju Das (9):
>       arm64: dts: renesas: r9a08g046: Enable TSU
>       arm64: dts: renesas: r9a08g046: Add USB2.0 host/phy device nodes
>       arm64: dts: renesas: r9a08g046: Add USB2.0 function device nodes
>       arm64: dts: renesas: r9a08g046l48-smarc: Enable USB2.0 support
>       arm64: dts: renesas: r9a08g046l48-smarc: Add overlay for ADV7535 DSI-to-HDMI
>       arm64: dts: renesas: r9a08g046l48-smarc: Add overlay for ITE6263 LVDS-to-HDMI
>       arm64: dts: renesas: r9a08g046: Add SDHI nodes for RZ/G3L SoC and SDHI1 pincontrol on SMARC EVK
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SD/eMMC on SDHI0
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SDHI2
> 
> Daniel Scally (3):
>       arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
>       arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Add ISP and IVC nodes
>       arm64: dts: renesas: r9a09g057h48-kakip: Enable ISP and IVC nodes
> 
> Geert Uytterhoeven (7):
>       dt-bindings: clock: renesas,r8a78000-cpg: Add remaining PERW clocks
>       dt-bindings: clock: renesas,r8a78000-cpg: Add remaining RT clocks
>       dt-bindings: clock: renesas,r8a78000-cpg: Add all PERE clocks
>       dt-bindings: clock: renesas,r8a78000-cpg: Add all HSCN clocks
>       arm64: dts: renesas: r9a09g056: Move wdt1 node
>       arm64: dts: renesas: r9a09g057: Move wdt1 node
>       Merge tag 'renesas-r8a78000-dt-binding-defs-tag4' into renesas-dts-for-v7.5
> 
> Lad Prabhakar (10):
>       arm64: dts: renesas: r9a09g047: Drop GBETH filter properties
>       arm64: dts: renesas: r9a08g046: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g056: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g057: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g077: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g087: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g057: Add ADC node
>       arm64: dts: renesas: r9a09g056: Add ADC nodes
>       arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Enable ADC
>       arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Enable ADC
> 
> Marek Vasut (1):
>       arm64: dts: renesas: r8a78000: Add GPIO controller nodes

This adds warnings:

      1 gpio@c9b00910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c9b00110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c1081110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c1080910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c1080110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0800910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0800110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0401910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0401110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0400910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0400110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property

Please adjust the binding or add "gpio-ranges". Clearly not required if 
working.

Rob
