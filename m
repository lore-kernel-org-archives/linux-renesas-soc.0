Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782897;
	b=H1OtODau7KMnDC9kAGtERa/0ekQx6seaoWRwr8U5q4mdZV5ZpuUCUUH5tUEw634feTeT
	 irhk+KOAI5xgIHUAX0C4qyRHRktgaN0VCVAYmRVxqCVcL44T2avODa4rcl8Gp9yDVxhSp
	 bAUiKK9CepC5lNZIzdiv/to61A2Jj0dghS5qu1pkkvXQZfNqX8ibC7TgRAmf8yw9H99DP
	 +90oQpO5ZhiSO66AXtlpyBsrUaHp8f3yEqKO4KFo7uBt+/DZHNqhGRJEBJd0Iy/8WsRxc
	 4BEW9Z8kv8fsUj8Ymcj2gWLIXc6rHGreYuz+YlFnU/jhyNd2fEtD0s3aC6YyatSELzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aOnOKHmIwF0QcDcFLWT+4c0l3MaUHYdpZbJeRdzwZww=;
	b=qUeT37/zF7Ztm+OoBB0fztWOCWZCWTZm5qERlAg8cWpattu5S1zcRTgEYC7zUR8R45AF
	 gtz/A9C1S4myRvdDukb1zln8X/9kicIJrSRotpmt9kDbVGhH0UmFu9GzqAXAlgGLJlsfx
	 W/8iJdGzjULonX1M7kFuxdNRNmKATsc6HFSVjlESMwEnZtYu9dy6kEG6Jel1VvFRI5F5l
	 mHS0H4SOJJ6rMDL+rHSzwUuhKstcEA6ceQ6kjGwsLL8PzxL3QT+2vcb08tfNzWyCG/thM
	 Hz1+SJN1YTwEiwdnVef+t6YjYYHWgyXHbAl1h0n96wEv88iYIvKDJ9wFNpEgUQqEAGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Liuo0I7m;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C0B606A338
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 02:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C0B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Liuo0I7m
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so64825485a.1
        for <linux-renesas-soc@vger.kernel.org>; Tue, 08 Dec 2026 18:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796782896; x=1797387696; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOnOKHmIwF0QcDcFLWT+4c0l3MaUHYdpZbJeRdzwZww=;
        b=Liuo0I7ma2QnaGqmxQAjUCY7g7i+K6inMEbe3yF4hV6t4vG8c/8QJ+Gz5dfBgC3rgS
         hudxZ+gCl0ZBDJv4X6GtshSLv38/V1cYo0lQ2QlZ5fUM+xSgnHLXAmbmEGCgePtsBjHi
         HzA4xZh0tXii5OnY4JdcbInBxCfczZzLlajD+ufrpFm2GqpG2MyWjjR/6zbEMScqac3f
         s7t1RI/Jrh/18COEJ6UdS7rBMoeBc6ZMvTtr0Q2SjBmyuK/Kf6b9ripI5HPajnh7Tjs0
         xUMOTDaIgCQLYZcG3vUYzaaEwf4pMfwvMp3KWYc2jxvsA6AR+dcduVc2K8j85DAX2kuC
         a4xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782896; x=1797387696;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOnOKHmIwF0QcDcFLWT+4c0l3MaUHYdpZbJeRdzwZww=;
        b=rkFqVk5M1q+coOY8odJw63AQLqTB6TjwvLFgcHnfG4NU/bSbOcOdzCSFajs3/WDS7+
         Bwmr3TAu5U+tvIjKDYJoc7H/v9S1dOzqHPOQhULtPyJPQEPT9wJcLZx53uGAoSjvzQuU
         Y3PBttFFbLfOmGgr2yj/viltDlEUlQb0eAWgsr0sLhDLjA9BsuHIBs7U5cLriDQtxBG6
         W7fjCM9VoFMelrXZiV0kkcPXE023v6qdJvpXopdYarMhWgQqEMvo3kI8juXusQwPLsNu
         4ODEd0gjA8StOb/YKOuSBqJBhF8LVwwVwsWmw99c2fi4VaYewIqIy522REHOgbCkFGEo
         8C3w==
X-Forwarded-Encrypted: i=1; AL+hErESBNVayjT8cNjt9fY80y6fCvFWJRGRWb54f+5mH+Qo7VklH+Jt6IUfOq1Aw/a2QtOWx04TOtsfuxGSFziRt3zNoQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9PIBe63r/+lH7KuM+ZPCewVGypLJsXjEh99rdsUiFze2szVRep
	JiXD0DVd9ww4NLBVchioY+xIp84NM0wVcZEn8gnR1v/8Bo7VtzYu+F13/gZOtEKlwWA6JWaK1HM
	1JTl2hlcBTg==
X-Received: from qkhb20.prod.google.com ([2002:a05:620a:4f4:b0:93f:6448:7e42])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4483:b0:94a:a39:6fb7
 with SMTP id af79cd13be357-94ac2d4d108mr264340285a.46.1796782896298; Tue, 08
 Dec 2026 18:21:36 -0800 (PST)
Date: Tue, 08 Dec 2026 21:21:35 -0500
In-Reply-To: <c5ecd118-e175-47d1-a885-0ac2690cc2f8@lunn.ch>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at> <c5ecd118-e175-47d1-a885-0ac2690cc2f8@lunn.ch>
Message-ID: <willemb.2391518bd5ad5@google.com>
Subject: Re: [PATCH] net: ravb: Honor the promsicuous mode state on device re-init
From: Willem de Bruijn <willemb@google.com>
To: Andrew Lunn <andrew@lunn.ch>, David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Cc: paul@pbarker.dev, niklas.soderlund@ragnatech.se, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, upstream+netdev@sigma-star.at
Content-Type: text/plain; charset="utf-8"

Andrew Lunn wrote:
> On Mon, Nov 30, 2026 at 08:28:55AM +0100, David Oberhollenzer wrote:
> > When the device is initialized via ravb_emac_init, called from
> > the ndo_open implementation, the ECMR register is initialized
> > with a configuration that has the promiscuous mode bit cleared.
> > 
> > While this may be desireable for the default case, this device
> > (re-)initialization is also performed e.g. when changing the MTU
> > on a running device. An interface that has been set into
> > promiscuous mode (e.g because it has previously been attached to a
> > bridge), now silently drops out of promiscuous mode, but with the
> > IFF_PROMISC flag still set (leaving the bridge to no longer forward
> > frames correctly).
> > 
> > Make sure we honor the state of the IFF_PROMISC flag from the netdev
> > when initializing the ECMR.
> > 
> > Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
> 
> You are missing a Fixes: tag indicating where the problem started.
> 
> https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html
> 
> 	Andrew

Since respinning anyway: also s/promsicuous/promiscuous

