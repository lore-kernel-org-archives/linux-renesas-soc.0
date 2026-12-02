Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249282;
	b=DgJEbkcdXumWj4nE9/dGPW1MV4ub9OL/p/hZ2eYIfDDPdm2MQW1X76VFaGbz3lNtbvwS
	 1tyoyx4twKXVFbY4NGPm3s6wVbL7kyL/g/zsjfoeOpaEvh+ZcGYbhf/ehDvMmLXL1ICtt
	 D/TEQ14bRWeymSgITw1BK2aYFRAbrVgwd4gi1TJG1b0ta1vIwZeMgL+wItNmJoGqG8zUM
	 M8bB/PRGkfPe4TMJQ1A7eBbgui6biIPnG/HedDx9UeMtIHO3Q6UWWW+ZOVwZsKm+XDHQB
	 SfH8bD/8Mu+s7ou99lCWwPPhBmyFMUnz0B8fPm6Eqz+4TXbamrYx+E+2QdAC2jLD02A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249282;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=TK7qGYEVNB7/iGUF8lnHXw5mY4GVOuzdAJimJz2f9Xk=;
	b=dRvVS7HLXK2smoq+nWs2CrU8gQNHbKHyou2Aqe4CcXaxeRvbJJ9P7+UbFxcSwh9PCk19
	 FzcF3eTl+b6vB7Lv6Ch8Gb2emTBnki4L5jSwdL3gzdZ4wou63HcWIRLz6PvmOX73Eov0e
	 gMO0HzQ/C5NmBefYUGzroZNSMUw4MBOLbtdqsV9NB8Bm+Qqpz88niMMueqziVumJx4oEQ
	 xiwBxhGyujdz/oN08kWXKwz3RUV7VvAoMfbPlnUhVFyCoSSFOe/eBhpyJSnUVWnOFVFGN
	 toUNdo3xDpsZUX/62i1wlLK+mKc02vDtKXyfHExpRg05NoGNFji7Uc6ALbnmd4gEJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VAr8JcdR;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A68A606A322
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 22:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A68A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VAr8JcdR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5B177C01339;
	Wed,  2 Dec 2026 22:08:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 258FF6075F;
	Wed,  2 Dec 2026 22:08:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3D61A11EA1DFA;
	Wed, 02 Dec 2026 23:07:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249275; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=TK7qGYEVNB7/iGUF8lnHXw5mY4GVOuzdAJimJz2f9Xk=;
	b=VAr8JcdRKaJFMKctkeZ/alIlzIuCcoWHXsX+rcTFU0Cu64VS5llXlyWL+7sYIVhpz1rQRM
	v5TgZknLVsfIlESUPFBDcGREd9FEM+NM1tmONIk7xeKabhbIz6AVNdKhQwxM0g2yL2uSFV
	19shO7BIFY3pFTSp5I460hDTkWi090rZfwMDndntRzXQk6R3+b4NcCyaWsUNH2QHShE5Y0
	xerdY7StOFr6M1YzQE0LR8THGnFGbEBRW5SDczM5bj8SOMDD3o/58BHczKsYKCQKpd3MGz
	9aWQoIHch2L1PtcDOdx/SO3zsb8iiosLYvUHa/9Y15C6Vzx0MDauvdpfsqvoAA==
Date: Wed, 2 Dec 2026 23:07:54 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: linux-renesas-soc@vger.kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-i3c@lists.infradead.org
Subject: Re: [PATCH] MAINTAINERS: add renesas-soc list for the Renesas I3C
 driver
Message-ID: <179624926393.689030.12836112419577786980.b4-ty@b4>
References: <20261125105037.29830-3-wsa+renesas@sang-engineering.com>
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
In-Reply-To: <20261125105037.29830-3-wsa+renesas@sang-engineering.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 25 Nov 2026 11:49:53 +0100, Wolfram Sang wrote:
> To make them show up in our patchwork instance.

Applied, thanks!

[1/1] MAINTAINERS: add renesas-soc list for the Renesas I3C driver
      https://git.kernel.org/i3c/c/e7e67a740646

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
