Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206286;
	b=2esFtarwc7sdrXL3uGXL1vY44eGsWNaYUrPqDTjZWx4e3vG6z/USLBwhorTO7iFSNqSE
	 66g7OZIUZ4Op52FuXkF+SyeoMFwZp5ofK9IUF+eDFrVtVINw6f9dqwqZE2RkTZeqQ+tZ8
	 PWSKfhyKzvJzgpN3UjhBxdlUqyMqILb9sCA7jYaBLmhJCyiezKWSDhhkRey1dUDbgcitf
	 P/MMd/xZukXmM0sJSVVuOXhgecCccTsqN+zNvPXdpnbFHAgS9ugL/TCiL21Y9nxY/KAl+
	 +iCw5bDSuMD2ezllDY5FM8nj8RA83UsfeaQJKgOjOv21lQeFkV5YaBmL54bgJiHB3VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206286;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7JXEhvl9EOWS/DF9Imajvjk/5B9Oh/YsJkJEHEbKkrU=;
	b=HNS4ra244xYnujEF0eE05SqAGsYdu45HFbeQn9LYo+cLSdI8qIoEXFahnCiy4TYRRrTH
	 TTqNvTy6wIDbWCvj+PgGE1OS/Az+q0tcPo9kCwA4gDBe7DRtXkNbyUo6mWCw5gpGIQrKX
	 ch5rIg7q4MZizd8C+2fVDnsAcaLDYp8GBO428fAEqEyZ1iqY2ius5BOEkccTEFC9VgTLD
	 bdwcKl8MytMfmLUlpeXOmJVt0S9X6tLaQeeQ1bfL5LDLzvz+pIi+xOZY/NcNakM5dqj0O
	 fdt0x0S5QgboHO+RV7Nu4OJRS//qu/M9yd4+dzLwnyFTqK+QZyotv4vMZyevMia0UbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=EX+KpBp1;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1AA606A332
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 10:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1AA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=EX+KpBp1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=7JXE
	hvl9EOWS/DF9Imajvjk/5B9Oh/YsJkJEHEbKkrU=; b=EX+KpBp1yPfX99KXc7hj
	HCG4OPUhr6MWTp7PQqLGyJBOCbKMBn+YJYmRw207STiJUU7984eozxeiQPKqNGv2
	m/kO9ShZ8Fb2hGuW76hTljsuAwbWao7N8cHYcJcr2lxuX2e8GLulE/BwlPE+CWsJ
	V5fb6keCKSX6SgjKfDFKMwlOBevcA06Y8QQjFoLGJqm7rRXRyoyz/ISM5d7AfvJL
	SDxBwPrbAUUpvLXs4Q2xui5g1W2hxOEfSLzx6BF7O9AU82jU1dcneymX5teQGCJS
	Cphj2zkPENSULRF2zekAdKuX9db436fPrSRfuZe6yITxKlUi6VhBfsGUi5nHErfV
	cA==
Received: (qmail 698483 invoked from network); 2 Dec 2026 11:11:21 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:11:21 +0100
X-UD-Smtp-Session: l3s3148p1@OXBX3aNhAoMujnvT
Date: Wed, 2 Dec 2026 11:11:21 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v7 05/14] clk: renesas: r8a78000: Add SCMI remapping
 support
Message-ID: <aw_uyZ-BqLPI9QWO@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <59fef401875be3fa436de1e46d51d4a7c93b73c1.1796043912.git.geert+renesas@glider.be>
 <aw_o942HNn1zoBHp@ninjato>
 <05d0d641-a65c-4cc9-b126-12255f61d196@app.fastmail.com>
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
In-Reply-To: <05d0d641-a65c-4cc9-b126-12255f61d196@app.fastmail.com>


> >> +#define MAP_FIXED(id, rate) { id, FIXED_CLK(rate) }
> >> +	MAP_FIXED(R8A78000_CPG_SGASYNCD4_PERW_BUS,	266M),
> >> +	MAP_FIXED(R8A78000_CPG_SGASYNCD8_PERW_BUS,	133M),
> >> +	MAP_FIXED(R8A78000_CPG_SGASYNCD16_PERW_BUS,	66M),
> >> +#undef MAP_FIXED
> >
> > Why the undef? Couldn't we find a better name and keep the macro?
> 
> To prevent using it below.  I wanted to have a clear separation
> between default/fallback clocks that are always fixed rate clocks,
> and the tables for use with SCMI, which can contain both firmware
> IDs and fixed clock IDs.

I see. What about a comment above the macro then saying it is only to be
used for default clocks?

