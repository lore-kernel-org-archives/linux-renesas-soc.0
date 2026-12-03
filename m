Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300019;
	b=SxPTm6GJ1CHtB2RpMvnjqX/dM5hQgQqoMw5Va1AyFidXMsuYI5NPC5kXoQs7bQLOZyJn
	 P2X/Au2qEMHU/1FFGL6sb76AeeCIrWNQ6hozQOlMrD1dBhy6PEoeySpT6rWhLMSFOsO8w
	 7rNbWzwhK+IZW5AYhujCNV9mL3iqdwV4ui5kFHg8ZBs6mD/LnhGMR86aN4qMVO3wOdGcN
	 5uocfX/XVWAdgZj4pMQluETRBlZtDB+kEdXjVtU35miJkcRGLZgrP1ry7NKYpkB9lutkn
	 piaru1H8wazBTJs75WOxrsnGYeAekpDecvCz6W4z7HaiLZZPZ2R/Cq4FP3tdGKyDJNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300019;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ajzHNE2APO5UqPcPfiGHZZP7gPHYRH78AQh9PefCK8U=;
	b=gsRMG2EHl4EhzD/CCoa7TMZDy3KTJ1KG9N3MXO6t3IilgkSLH4LAZYKAaW/M98ncoPq4
	 JMFdv8S0Cs7T9rIZc2YajG5BTKqNbBBpVRtMSlXlMX0BNLmOANw9+z3MSx7bRqOQypJCP
	 5slXeqcnj11G0A6DCCnIc0AKPrer1ximwl37D5pouTrgtomeXrYRqTJz+2bf0mV08vun/
	 sk27EqeXcChaeF5aYJkIbLjUs0SSFGeX/8uxyMzUnkQNi7vBiicbDb8m2rI0i5MDwQg/k
	 xg8lxXYjLWj8BEps9C4+nPtBUdB9gdJBTuqE+HYebQewST6yGc5zTvAGW3+jETI2ARA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=kzsFeVWS;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4236B606BCED
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 12:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4236B606BCED
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=kzsFeVWS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=ajzH
	NE2APO5UqPcPfiGHZZP7gPHYRH78AQh9PefCK8U=; b=kzsFeVWSHjB2/rxTjRRI
	kXSaoUHLRqlKFg3PSZgcl14+z/06nLsIkK5D2GETQhJjZE1xvHpcDJ9+y7vPF1Kv
	DxEyrE8oqw1WwhV88nxRmemF5h6uEnE8e9Nurfg5guV8swzsKGcqq6gg/EOROWxp
	TCGhE0t0f0JEL7lXPqRVEbUe6nlmkbDvELfUB+y/gGAVP0kn5ipkflqTm2tzPXbc
	gcj7s0HEMqIfD0q5snxuDdy/wW8z5X0wju4r+x0UeIP7wKijZyKWr6AAIip4T38S
	DpOG2mzd58QtNGhnveyMxMOA7g3IRAxndXT0BCnZhcblCKkl8VC5IB4nhP1DtaFj
	Mw==
Received: (qmail 273731 invoked from network); 3 Dec 2026 13:13:33 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 3 Dec 2026 13:13:33 +0100
X-UD-Smtp-Session: l3s3148p1@U6QwsLlhO4ZUhszu
Date: Thu, 3 Dec 2026 13:13:31 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-i3c@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: i3c: renesas,i3c: add R-Car Gen5 support
Message-ID: <axFc6yjgw9IR9ehe@shikoro>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
 <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
 <aw84UZfBtDJ1j15E@lizhi-Precision-Tower-5810>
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
In-Reply-To: <aw84UZfBtDJ1j15E@lizhi-Precision-Tower-5810>


> > +      - items:
> > +          - enum:
> > +              - renesas,r8a78000-i3c # R-Car X5H
> > +          - const: renesas,rcar-gen5-i3c
> 
> not sure why need this fallback? if new soc coming, should fallback to
> renesas,r8a78000-i3c

We tried this ages ago and concluded that family-compatibles match our
chips best. See, e.g.:

Documentation/devicetree/bindings/i2c/renesas,rcar-i2c.yaml
Documentation/devicetree/bindings/mmc/renesas,sdhi.yaml
Documentation/devicetree/bindings/spi/renesas,sh-msiof.yaml

I could list many more...

