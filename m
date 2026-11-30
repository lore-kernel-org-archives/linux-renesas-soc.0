Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004713;
	b=N/O1ZVHtU4bRk+Ams7jdETrk/zRdIwKA9xL5ibGU/9pG64Waetd//UvUX+pGMBXLiTmF
	 pKMWPE0Hwq71cCqvfmtaLVy8HMqFeNw7qabVVA0k9hAOXiZ/iRlVLvVUdnl8NezBIFnVk
	 Z77SntvsHZwfDHQy2acCQPxN2Ir0cj5Mlb6LExQq0sh0H6MBlw+14Z8KUHsGUZK7g+V5k
	 RIB9lJDIk3X0wKU5Z7p+Kp7xafTeP5HxivVWXKl30VOaaQ2eSiLfo+UYIiHB7hQIFO8YV
	 K4RJirrOXvB+Se94CkHmFjt1izucj9zI/hQUGK/MjAfNRsFC7UqE60qy9ainmcupITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0IOE/kzMN16ikQTITsKzUkAF5MCGLr8ScjPW7El3Wtk=;
	b=aoYBVane+mYfek7yKevUyiE2L8pQ5J22P7SgBDJZwBb1Ass2BDicoNk42H79RSmbCb4p
	 aIor5KsN2qx7c8QPGmvvQyxJlCJ/I6FlIOFWCP9+zxhboq59+Jq+h1aPuojhHYuJT52+G
	 FnHXxnTeNzX9kVtIvP6b+R1O/lK4vky42Utk5kAChO10QDpusy1plQEmEQegCCY3SCEiR
	 +7yM1aPwTQviz1EPx9UL2gDa4VSOrdaoAvqwun51a0pfiV2P5kUQxEE/4vIX2CBctiDnM
	 H9Mjl7bxP5FpjrDSKtjDZ/B7d37L/Qzla184OIlc2JFCycGRYIvQVd0I7Fce5QWpjrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHdxhMkD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27A0606A68E
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHdxhMkD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087FC1F0092F;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=0IOE/kzMN16ikQTITsKzUkAF5MCGLr8ScjPW7El3Wtk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RHdxhMkDOuQtDzZb7VhBnwKc/gPlfFIQ3/pw4mlDSkGkU+YLjx0nuzo6omXWHN67k
	 YIMnDLvNgPWHj7SymjIchJPIy8F1umEtFKDxRxeiXTPx0hroGMMXitoxjh+i9Xknrj
	 /dugyiD/NMnIihejx75VAEL2D6C6N876jZ2xLwMhRvF8P3HXeLq2XCI/9ef/Q9foAP
	 jM4bihRuecoLlHjvdZmNE80x0YhD1eNGF+IE4TpFCnsl0bc9ZSeM1yL/dkutLVO0TT
	 a7WE1jdniTf/9J2wnGEE2ctLcp8D33NorXNjcqZ3PBpITUUtOx64twfRLoJcxwcIh8
	 GH5Sh27cgNUlw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	linux-phy@lists.infradead.org, Manivannan Sadhasivam <mani@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] phy: renesas: rcar-gen2: Propagate clock enable errors
Message-ID: <20261130-illegal-woodlouse-of-piety-ffc636@quoll>
References: <179598033817.2.15012984859573277634.pattern-ext-090.11@gmail.com>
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
In-Reply-To: <179598033817.2.15012984859573277634.pattern-ext-090.11@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> On R8A7790 Lager, xHCI bring-up initializes the R-Car Gen2 USB PHY.
> If the USBHS clock has no existing enable reference, the CPG/MSSR
> provider can time out waiting for the gate to report enabled.
> 
> rcar_gen2_phy_init() ignores the clock error and accesses the PHY mux.
> If those accesses complete, the PHY core records a successful init and
> a later exit can disable and unprepare a reference it never acquired.
> 
> Check clk_prepare_enable() before accessing the mux. On failure, release
> the channel reservation with WRITE_ONCE() so init can be retried, and
> return the original error. The clock helper unwinds its own references.
> 
> Static call-path review, an ARM shmobile
> object build, git diff --check, and checkpatch passed. No runtime or
> hardware reproduction was performed.
> 
> Fixes: 1233f59f745b ("phy: Renesas R-Car Gen2 PHY driver")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/phy/renesas/phy-rcar-gen2.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof




