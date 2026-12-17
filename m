Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541163;
	b=QoMjF/9KDZeaMNgvckfAXs7LeiJlkzMJalAoQI/KeMuQTM9IBbiL46EpQLq8xnwJ8jJu
	 4sKk39tSiWX3RPhiG66aEZgHmpLNXpL5FtU1ArhdF44EuLidoi95bY2PR/dggF6RiC/0m
	 vlZD/HNEW2av0dwR5b9N7azt2S4yEooSXuQDjugFGI/RC/a1lQFCRsWwquecuQrK8PGJE
	 2wKETRNonhCe2IoY+iAkw98L0JTdSb4v9PIMhf1ecUCeuR5cwPPsd2G9I0ZfrTrdjOi9X
	 bwrktbMvdgU6bxKZGo2kqcK7LGaFjvDOvitKbtLWE18f7vyCStLnQYRvRdiVoDrnhRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541163;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Lf3wvqGVoibvAGUx8Z9mM+bGjQ1CXRmguJpnj0oEWp8=;
	b=MvearJOabiRalHkhPQm+NwxOUTv0IA7QUZBwK2h4dcG5or4jQR0TZSBgZ26/omGoknv6
	 RyAM0bgEthd3IPEfYAJEmoRtwDiC+HjaQ1P37g2cclem16+ohU3q1RsjGkBpsGYVwySyN
	 QSs31nDbaTBK6yhq0wU+0nchaihPhSxZy5lHb9Zw1sZF6x+MEhtfuBT1EsX+zE58jJYes
	 bkQn5ltmEpt6dKhqBWUhPIYz2HT7AguoC3fI30rQIPdIMgdcjbrSuIQonIsGaZsipc6DX
	 OnOJXSEMg6dn28iAv78/i1F6MZ4ZoN8FkXt8oP/yZQNkYuE6R2TPunyQJ18PifxYSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=IbnQiR1U;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F627606A31D
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 20:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F627606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=IbnQiR1U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=Lf3w
	vqGVoibvAGUx8Z9mM+bGjQ1CXRmguJpnj0oEWp8=; b=IbnQiR1UCRzSYsT7B8qG
	dJ/eUF2osbTM+Beuk1KXzaCX0h8hmumLQ1BhAdAlvM+XZnq7gAf9kM8FjbQJhmaa
	576ytjd94j+WdGuztZ4f5Qz2yB5PU9ed3iSQoWEmxztw+Y/m46+tEUTL9Utxeozw
	YswjMQ7U+BsoJSRq81tNJaw62HRD+iFetJ6abY+5SQTEdx2434auVAHr8/MbN027
	XJGCILSohAmtJ2pFlEYclY/eAyMBJ3qd+uSnnX8BUNcaqE1xVIvhpaJH29c5iPrw
	PuM8/gkjHvtb0GsPWhkC7yQlMzr5yoYzNmbGyK4rMpT8MLdOUhX0t7pDQ+D5Sh8P
	Xw==
Received: (qmail 2225506 invoked from network); 17 Dec 2026 21:59:18 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 17 Dec 2026 21:59:18 +0100
X-UD-Smtp-Session: l3s3148p1@oJItqtpi6psujnuN
Date: Thu, 17 Dec 2026 21:59:17 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Conor Dooley <conor@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H
 support
Message-ID: <ayRNIejV8QXbcm_i@shikoro>
References: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
 <20261216111528.5204-5-wsa+renesas@sang-engineering.com>
 <20261216-stable-armband-4ce0434a3c39@spud>
 <ayQLEmTslNv2t6iR@ninjato>
 <20261217-subpanel-removing-496d67cbf16f@spud>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Tc46MtP68xeSJcKZ"
Content-Disposition: inline
In-Reply-To: <20261217-subpanel-removing-496d67cbf16f@spud>

--Tc46MtP68xeSJcKZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


> > > > +  - if:
> > > > +      properties:
> > > > +        compatible:
> > > > +          contains:
> > > > +            enum:
> > > > +              - renesas,rcar-gen5-wdt
> > > > +    then:
> > > > +      properties:
> > > > +        resets:
> > > > +          minItems: 2
> > > > +        reset-names:
> > > > +          minItems: 2
> > > > +      required:
> > > > +        - reset-names
> > >=20
> > > Same here, "else: properties: resets: maxItems: 1".
> >=20
> > "reset-names", too, I'd think?
>=20
> Yeah.

I forgot my own commit message of this patch:

"It might be that we find out that older SoCs also have two resets
actually, so those are not fixed to one reset max yet."

Reasonable?


--Tc46MtP68xeSJcKZ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmskTSEACgkQFA3kzBSg
KbZ7xRAAr2NLrRuYRx5mvemiqPIN+LtorQsRHhU27+seEEwzjG6ak3CNWBhqrN+J
DnWLvcBf0ldQ+SLbzIkU58nGzAucAsjkWd6RDPdGNs5GsUWwRLn/blnRnZi2+pyI
mMcR4GgWwH3LMA0SrSx48RvWkCh1t0YT4Ch3l9v8+pvgzGkdO+jxrUrk1EGCWbmR
J6vyjGQe/RhP2TmasY9CLAz/cXHAJfQg6kOH7Nol8vSMUTSJVSHje4B6aI4cKJJ6
EYZiA4Wok7OUArmXsP8VjV5HnqEMZOLLXLnq9/M/W8Ggfx6BVUSABb3hKaXyQOoN
0h4ZMxNaQgU7HGdwTh4Zp+Z+J0B3egWzTE2C/oxc7HqhLwEpfdrr0tsDrunKnRag
gi7o5lkEIpG2CKNCe2wdsBIy9PtTK5B3Dta5RBoMn0VHG5MqHFwD058IehdzyWpb
A8+r2Em+cAhFHUcFycxEDkdupzmXX5z3kS8aeG1Tt+sdmVahyDof7l5tFngpihY3
rfiR+oW46rHRVAiN1S+UEv7Zhl0b3K5dSDK/8FdYnuTQtjJhGMLFeOU3OaGxwva0
4npTcola7kR5zgL5wrrtZfD0hCM3N61aMXC+tA4R0fdsDnuf4ER3CAyzCWmMWMCP
d8iD/ZYy8O9TXiwAwyWzPfnQqzU0lsGZHqVVuBedJ+8Z7pCyWg0=
=8cvo
-----END PGP SIGNATURE-----

--Tc46MtP68xeSJcKZ--
