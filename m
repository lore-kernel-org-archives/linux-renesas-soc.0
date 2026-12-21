Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845406;
	b=QowbcmOj5Fok4DPlGa6i6/hOEuWqZL3ZmKKUiPMfzodxnzXmPUWVXD7/I6eKn5LiGXLa
	 dquxldrqcG9RBTw0MvHBn+pZyXSC00Sm7l2YtePLiFVu0hzAptmC1xKagx8nzzNsHv1tV
	 Ur96VJLN4vpdo2fQIQbWf1pnaUSUg1ZaRCB5jaydEpL7MM08+l4rvDgErvQD3lJZe2Psz
	 1bkGAksefmpx+EtVCXlERfVA7UTXcsoX67/PfLSSgxEFbCuK/eITWyGgrNCnOZXKwiP+6
	 CUVD/QSwgdEOXriMGq9MIue8CwdGQ68fNtuhjApDNAdxViYWh7AuOtDPiCzOtX25ufQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=nXWLyi2DMa8DxVNJpSOcYlTc9BFhx8cEeWbPwzrB1rU=;
	b=llQPtaozoDCMKH4Kqw0wYloFvwAGZ59HRPdo1gEWKKlGtvgFLuNT9+RP2Qk6L2lx4Pfg
	 201h5CfIK4KBHSQXroOw2SKK8YZsHgxd3Uis9N/O+5ViQCePpiFxe8jX/nxmK2K/jYFct
	 3Cb8hLORc/lyGYSHSBOXpGXWFmrsb8AxSYoX0VaXOnEtIr7rYUfQt0g50LWdeBijuu1I2
	 FBXOqBoPE+XrtJdU+Q8RXaarNWC5JJLZH5/oapea8LmBwffU432Sj4jswzhxpJYvE8f/S
	 I59yLkNbmxt2GCbXVtTTgFsZ8fBzpmaZ1imX8e2/T2j4FyJSW8RpR5akbfsIA326MRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOoR4xKo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A40606A332
	for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 09:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOoR4xKo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8761F000DB
	for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 09:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845406;
	bh=nXWLyi2DMa8DxVNJpSOcYlTc9BFhx8cEeWbPwzrB1rU=;
	h=Subject:From:Date:To;
	b=mOoR4xKoZGhiSMxOfYb/PDNZ6MGdWDh5S1knoq6FA0A18F4ITf5gzy52IVmfTyq8k
	 rVjgwhOXLj3p/+Z8eD7N4IDMKiyxLx9pBF+WqECcANaEToBEgBU/h0ieotvOMuYQv6
	 ygHxpFNzoGa++knk7NSjvZEVT065g8wLllU09AbIum2KgeWB2b6ouXPuxOENNuAo3O
	 Bq3Pf2pf+Hzb+zyrn/FfEIHz6ROYs+Ayr8Eu8vB47yt3CgHPrHjoML/wQJk6ExiInr
	 yoSzr+NkKnXTpzidCJzmxebfc+0BMppugEmrzOCTO9+GplPe4tXVpmuTOIDgH7XlHY
	 +VjX4t5Ftqayw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EC2F63AAA0FB
	for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 09:30:05 +0000 (UTC)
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
 <179784540457.3712132.17300794848077345761.git-patchwork-summary@kernel.org>
Date: Mon, 21 Dec 2026 09:30:04 +0000
To: linux-renesas-soc@vger.kernel.org

Hello:

The following patches were marked "mainlined", because they were applied to
geert/renesas-devel.git (master):

Series: i3c: renesas: Add RZ/G3L support
  Submitter: Diogo Ivo <diogo.ivo.sx@renesas.com>
  Patchwork: https://patchwork.kernel.org/series/1236911/
  Lore link: https://lore.kernel.org/r/20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com
    Patches: [v4,1/6] i3c: renesas: Fix zero I2C SCL rate on pure I3C buses
             [v4,6/6] arm64: dts: renesas: r9a08g046: Add I3C support


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


