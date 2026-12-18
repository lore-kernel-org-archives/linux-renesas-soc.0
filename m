Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583656;
	b=d6e/zTtVF3OXFQ726gpAim/3Uugf0z82OvNvcBGKsVlBtyvUZfkI0fVR7nDLZhl7qOnq
	 pZh/SYYts+K/QRan0aGV5zSs/tWZxy504Ss9l1/pNYgz8bh4iWOACXS9XiuipMTlku6tI
	 1P6/aYkPAgC+ZX5XnjYxjsbUKzU1yxXn9OSyUq5rGVnPvJwuJfiQbA7t+koklZL8fy4Y4
	 8t1nrXvMkAJ874F/pi8RXSEsawIiL2pboc1veaIgrRw5XiqoNcyONsuPfcWZ2XyoQB7Kc
	 40jHOId39w9JNQL0YVsutVxvXLAdUkyKT4nmOddZticqSWZuFf85a0ackcMzl8Yy8FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583656;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aBolIUOgYhGbwms81VG1MzDjkc8r3bjERW+YjHD53dE=;
	b=mIM6woPP2B9476nEiHbl6fYh1PK7BFTX6MhAGPMWWsO3lb8UveO3iLdY2E2HaZ6jfuIj
	 qt7zilzNDoQZbabFzdYZKMG7iB7WCAxPMHtNYBF07dtYP9PTV8jgRjqCSn2V8p0S2Of0L
	 UFt8NggeQbbNt54bXq+yqi+rZcxZJN/SHPy1tPLsRuLyiiMjGY/EuJ2OfEosz2HXQxQCS
	 3Ngjb9uWPTlrW6vBqgvAZvINdh3pFV0iYOrN3LflJ7K6NJ1xU30MVOW6fVTo8HLoW4/Mh
	 b4Gl+hYUbEZnXGtHCW3dFojz/caWMSm5Cevp4GLOOeD7IB9F/C2vfLHLhVR73gn01vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=B2CP5xMB;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F109606A333
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 08:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F109606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=B2CP5xMB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=aBol
	IUOgYhGbwms81VG1MzDjkc8r3bjERW+YjHD53dE=; b=B2CP5xMBWDWZD+6kdTkg
	0v0wGsHjbDGCg57WM3DA3zJy2/xWZ2SbeWwNPloVnu/OT1vAqLOS0Kac2KD76uSy
	QJVwVGdiCcp9dDIZP3hcovfmzXZQdnTOOZQhUKS5XHh30hwpyTmsgK0oAvi9Ecg8
	0Bq4ZkHWaW8V9aWMnXL0IIiY88zvmE1VA7Ccz1pnICOtMGQvrupk6Ddv32JULCil
	DCHgcT3pkwGf+vUmLYN5fZfmWhQL/zIeJuN/WBkmH5AQPXeytdh+xsDDUGLRMRcc
	qTBgyg9xduyPdnaQwd7pVOX3dReiDuuWPUljQ7O4xNVSfcSVa7O21D8oTMxuB4Tj
	Ng==
Received: (qmail 222554 invoked from network); 18 Dec 2026 09:47:33 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:47:33 +0100
X-UD-Smtp-Session: l3s3148p1@3UQhj+RiZrwujnuQ
Date: Fri, 18 Dec 2026 09:47:33 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car
 X5H support
Message-ID: <ayTzJTmTDQTcIoQw@shikoro>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
 <20261217114329.21153-5-wsa+renesas@sang-engineering.com>
 <ea8122cb-f094-485d-a3fd-bc1f23baf626@app.fastmail.com>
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
In-Reply-To: <ea8122cb-f094-485d-a3fd-bc1f23baf626@app.fastmail.com>


> > Changes since v1:
> > * added tag (Thanks Krzysztof)
> 
> Seems you lost mentioning:
> * add else-branch to enforce old settings for Gen3/4

This is my numbering fu**up. The change you mentioned was from v1 to v2.
But this is v3, and its only update here from v2 is the additional tag.

