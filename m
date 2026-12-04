Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372611;
	b=m+ks2XEQ2TPrKbVzmsEC0mF2XLgSudxI7znnwB47mEJMQxX5i/QxWcF2fqAvb/h5Y+wy
	 h5nVXXw6XXiIiaLkUXWMGlHGVfqwHlNR2UgI6Uchp531dYo2065A38gF+8NsPquEosDU0
	 JIKlRvQ2BFO0TXIdUx+3rGzY8K3/UI7u1ZQtW6lKJpF4EC+rLPHgb9xQ3xtGfyz7Gnc9m
	 46MmLeN2rJjrQPzJGvyeiEJx5zb6qUAzrtF2gBgCi/0uEPwbg6Nh2+hzgMW8yksa4Fdw3
	 rovJ3LK13ajKzWP0h4qkp5q6xZxfMK28ZhRN8pRVZG7evFxnyKuSGnlHePC98H2CtTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372611;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zO60znW8h7qJJn94oZHxOcbAfw6im9McBWBXwE0WsIs=;
	b=l1z5GzpmZhSeGISzkn++LIbXwww68pCQ/kYvFpUGTZsGy2sH9p/SBNQSLz/b0JDd8bxS
	 iN/8oH2oYrku61DXUhjR12IOCkQnhbS6H5VvAKpnWEWZjcPjftn71X64AdoTkgvZCbE27
	 BFTEoXZzVYqZ6ET98AnGUwsIoGNa96mlcD+RELiI/MOICIsmsBfC2Mmq1p7x8ahOp4rle
	 KTPCTzrApSTq6XmGG7S4ndsJwrUBCN7Ih5Uov5Bc7hWKRHGAT661QmXDdVndy4LySmzVN
	 OUmb2RwowQBPZAXrhOfCbF2MFs1/ziqjFol0ZC+DYduJcs2AdBorGoAdaSQX7Hh6wbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=AgHdRuho;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FEE606A322
	for <linux-renesas-soc@vger.kernel.org>; Fri,  4 Dec 2026 08:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FEE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=AgHdRuho
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=zO60
	znW8h7qJJn94oZHxOcbAfw6im9McBWBXwE0WsIs=; b=AgHdRuho1UpIHR3Fji+1
	hFzBZYcVFGcmV0nZn3RnKHixLT+cPa7aCtRtjVJk8EBYyT6KF5JibsDLh+e86DDP
	2jJVjb3lk797MImZVjAQRhuh4/HgINMhOGdXRSmfLb7CrLNCvsGKjh8YSc2JMXWF
	kwwkkIaiIfpBjpP+wAmNsw0QYAzhApHGqoQlvaq+iXIXO2/q2HBS33QdnW5N9Gnm
	SHtsHv5qF3EGfrxbaG8q1/YMV1F26uXwpaDYZo2JJrSqxptQ+UTLxBaDouIUTDt4
	D9fCMayUZvJnORgUnxoST1jLsbaxCXPUY4UdaKWwtSKuPNsSZhTAwZxW4TQSQpmq
	HQ==
Received: (qmail 623964 invoked from network); 4 Dec 2026 09:23:28 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 4 Dec 2026 09:23:28 +0100
X-UD-Smtp-Session: l3s3148p1@6gwvl8phjrEujnsU
Date: Fri, 4 Dec 2026 09:23:27 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Kyle Hendry <khendry@reliablecontrols.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: clock: r9a06g032-sysctrl: Document
 reset cells
Message-ID: <axJ4ewZd1rhpSSiZ@shikoro>
References: <20261126-rzn1-miic-resets-v4-0-4f73af81d779@reliablecontrols.com>
 <20261126-rzn1-miic-resets-v4-1-4f73af81d779@reliablecontrols.com>
 <20261202-elite-silver-coucal-ca87c7@quoll>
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
	protocol="application/pgp-signature"; boundary="NLiagRSh4MLhva8T"
Content-Disposition: inline
In-Reply-To: <20261202-elite-silver-coucal-ca87c7@quoll>

--NLiagRSh4MLhva8T
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


> > @@ -56,6 +59,7 @@ required:
> >    - clocks
> >    - clock-names
> >    - '#clock-cells'
> > +  - '#reset-cells'
>=20
> That's ABI break without explanation/mentioning in commit msg.

Ouch, yes. Darn, I mixed this up when reviewing another series at the
same time. Sorry! :(

I guess our best option is to leave #reset-cells optional and change the
driver to only apply the reset-controller if that property is present?


--NLiagRSh4MLhva8T
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsSeHsACgkQFA3kzBSg
KbbJ4Q/+LtRXbzuBNBO/GEobD3wz7HKycc0kZt+zVlgxiFMaVFgKvGFboZtTkMw2
uVYu1k2Cs+YUazD6Iv5ILJ8+bqZ3v5mpyCt2iT+nsj9xFW6oIh4orXoQjo4BROis
qIgs7UXMVOcZu0vU87eJvBqf+d2shqO7bK+LgnaSxfxPSgrhjnf/iuXCADJ3QYVW
X+qI81kjUAd02II9gt5C0A6iGkNgv3xCgU8nKh0zKycV0BUBqxwxA0iCKkE8trnz
oxKftb0Bx+c5v3SYm5m66q8zJ+WhHdpICldsWrBXaWg0qwRaLJc6Azzjk6q4TJTm
1NYufmWGFBwscZRc4YR1HXCxiu7SV3b7eDqT6u40hjDkhLswncXwmgNoBZbkm9Yx
FqpAIgX3q/6Y5H8+8PqecMp+hLK6qHCDQhn/rauoQpzquGgRZLovZa/Dqgmng9q9
spkEPNGOQovUHUcJdSfMfnOQVCg+PKqemMuu5+cgunaVLMFOOl2F/Fexi0SB9dpz
iFdIhKT+moc/EFWrelsdvFpuc+z+8rjSulZ4lhxw22e79YOZC0Ex2SxTlm52mzWx
uJvXlB+Ldh639jseUvcAeietfh6gHV5mkxAMjNhymKniub8T+ZNlhTSg3Rz/BwrM
JYdKa8eqSYRShzBNxAzHTdlM69mSM1kOxgfpmpMWtXpFPMeNiyQ=
=GN6r
-----END PGP SIGNATURE-----

--NLiagRSh4MLhva8T--
