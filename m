Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973207;
	b=vZeoXEq3plzT4lyWuCNIcV+iuGZCIShfDTAdp/9h6D3QjcTwiUbhAWzUAAJm+AICva6P
	 LtDaq710QU1Yk4adRTUcSREoGpPZRo6VCl5RjnphOQI31JD2e5jTVAtINqOQD+dEB0iSF
	 BkNQJOizJWzKXOTJaxtQdCL67y0aZvsXGJOCFNoUPCYjSharu7fM+rCjxMbBMuXkVgSHR
	 ipIwuFxS721T5fb1Qewt2CHNG4Qp7paOSzJJUWIS8+/DVyumgJ/STUJW9k4r8HDCs521a
	 S1kxqVlj801vd5PiaFvGrptfAtYICyOuG+IA0zP1p4guQQTyTwmJq71sGmUyz1BScWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=P0iJHH6/KsOIC7qVRcG6sLcwf58WwW6lh8klcDyQvP8=;
	b=DRTOowOIfdimFWrf1KUXyCm4oA2Gn1RA1I+nSG8E/YQsYr2D0fnyyD+L2L9uELDV+S+l
	 dmoYZZU1QIw19dVELh5E1hBVgUCqG5XUEhi0DJZ4l558AazFFBjTj40mCrDrmOyMpSTpb
	 sZyMdS50UNgewTjRZ5cQS5oYDgMO/QsBVhPyW1Ws43V/Ng7J60t6ojcSWjvOVD+Q2KxSc
	 HO3cEBGevd3ZiM4updPpztBn/hADsQIq7WJB+cxVFFk9M1VGRwpBT7Zrm+RU5MXwg/Z1x
	 j6IbFjgYQi4HEaIVMYc7bgjXDLvgc7HBcQ2pWaoGBEfReWLmDQdnAgtFEJTeTUK/YKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSzReCNE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ACC606A33B;
	Tue, 22 Dec 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSzReCNE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C35C1F000D9;
	Tue, 22 Dec 2026 21:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973207;
	bh=P0iJHH6/KsOIC7qVRcG6sLcwf58WwW6lh8klcDyQvP8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YSzReCNE7fskC4QX1D6XsYEpPZoaQ0+iBLmcneUvXtGCUvBzlGfBdyRvp2zC3Q4lu
	 IAT7RQLV2s3qVFUbh4/ydEHGRmUONYRZcCsuO+zfiu0v8clbeSO2EVQK7QLIC+GG74
	 1BwXWlccNm+poEVMVvD3WDi//xALc6Aqq1vPt/YoE4g8mF3ZSoaiff50eTBllMxGZd
	 hImiuRwaXlqhIJb/CyutGLKdHGqnGa5qsdZNJNw/Kx5jfDly+UXEBwttVNIUEcr5rJ
	 z0KiCJaD0sSzbtwWKwDQKQcMok4r7EYZyp0VfPrvu4dPm7Rj9i9CjWTH/EkIQ08BU8
	 IIHKkJb/Oi11Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAFF3808236;
	Tue, 22 Dec 2026 21:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next] dt-bindings: net: renesas,rzv2h-gbeth: Document
 RZ/T2N SoC
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797320627.1264422.14641858051869140230.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:00:06 +0000
References: <20261210064339.8476-1-biju.das.au@gmail.com>
In-Reply-To: <20261210064339.8476-1-biju.das.au@gmail.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: prabhakar.mahadev-lad.rj@bp.renesas.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 geert+renesas@glider.be, magnus.damm@gmail.com, biju.das.jz@bp.renesas.com,
 netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 devicetree@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 06:43:26 +0000 you wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
> 
> Document the Gigabit Ethernet (GBETH) IP found on the Renesas RZ/T2N
> (R9A07G076) SoC. It is based on the Synopsys DesignWare MAC (version
> 5.20) and is the same as the one found on the RZ/T2H (R9A09G077) SoC, so
> use "renesas,r9a09g077-gbeth" as a fallback compatible.
> 
> [...]

Here is the summary with links:
  - [net-next] dt-bindings: net: renesas,rzv2h-gbeth: Document RZ/T2N SoC
    https://git.kernel.org/netdev/net/c/c011199abd66

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


