Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979649;
	b=4Ehvk3E9tFv1MunIsMtY96jzZwy2QmZWJfjSdnu+XwqjvmsaufW3TA0zF6sGbBDWaZud
	 BOat1ZNMwxfFu9gfj6S8Xt6yr4R0IqWHRvlxEaTEVD+WIqjHhfmyCNgW6Mxt3Te7y+AcC
	 U3mLzQ+9iEGy8s74WdOIK2C0pgfnzXY5c77PKdZgOFFOAvFi+mI8R3dRmcSgK5+Uf/2Rs
	 /3nu6a6VUfbH1QqbJTGFKJjoOlkoLVMQpPojaIowYanyOlRwQJ/ozclx1UNJaZIIpWs5D
	 A7ceXAAJVMIGt63vKWwbkhhm2avHvix+tjvYVXrsfTMgC++Ty66qzXfDk8rAH/7GQNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979649;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lE9v8Gej2gQtf9J8m6tShMavHaseHAjmP2zPrmAerk0=;
	b=5T8G/1MSDwek2Qpmx0QRwYutuuH7FLkJ8mFZxe8S3TETGMoR9cq5SajsP7CdxVZDxj9X
	 oWQzp+0kf+VpCHEzDajbVUH7nSo1koXTQHug0iDtuhczoMqMmO2IOg6NzE8ZxzEWvW1dT
	 GhyahnTjIxPnq4xnQ6USngROyHAS8BwqQhLZ7b9qcZzzXeBj5RhOnVwHVrPfcdlU6LkrH
	 3JQhUqFve+Yf+Ke7m1c/g9lM8Vm+/lTzgE69KjuBi9nKuw4v82c5nJJMEMdN5jWIoBrxL
	 T5rPs/LnqtEpotoZuIGkC6C3ru3ZN9x4C1ZvUTvXPz7S5KO+iclpLrn/U+HKEEgfWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=J4nDLtyQ;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C49606A333
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 22:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C49606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=J4nDLtyQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=lE9v
	8Gej2gQtf9J8m6tShMavHaseHAjmP2zPrmAerk0=; b=J4nDLtyQ+Rc/mCFGtj2s
	GlucHXN7+scA7YNb0O6YLoGrJFKVRM88mjkGWFKAaZuWrWKPvqiPNDIof7WuFUrk
	paz2ehsgKvxAUM9zdkFAtFqaaEpQ1z2AKfjSf8SI/eTcyjWD4jlbjxc6ugsUZBka
	G1RxberrP95PTXvOr5rb+tN9NBnkO5pllS1gjlIy2GqVBGxnFEISFXfH+oTkuiyO
	EZx6++qOpsJyGKBnjCPGJG9BHKgywmWi1QPiGBfiCPYh/fVOsH5zhxmr595McI+A
	FiiIDCsJycYLPXREbesRS7b5u7dMC+z2bfhW2moQhNksIIQ3/E1y8r4NDdYeIimw
	zw==
Received: (qmail 2222963 invoked from network); 22 Dec 2026 23:47:25 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 22 Dec 2026 23:47:25 +0100
X-UD-Smtp-Session: l3s3148p1@5nkRwkBjIuwujnvT
Date: Tue, 22 Dec 2026 23:47:25 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v7 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L
 SCC_HS400MODE1 TMPOUT values
Message-ID: <ayr9-JEWxMDzZED6@shikoro>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
 <20261217-sdhi_hs400-v7-1-16833f932065@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="Cvk8fVG0qEGv48n2"
Content-Disposition: inline
In-Reply-To: <20261217-sdhi_hs400-v7-1-16833f932065@bp.renesas.com>

--Cvk8fVG0qEGv48n2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 06:39:36PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> Replace the magic values 0x0 and 0x1 written to
> SH_MOBILE_SDHI_SCC_TMPPORT2 in renesas_sdhi_set_hw_adjustment_delay()
> with named macros RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V and
> RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V, making it clear that the value
> selects the TMPOUT setting according to the signal voltage.
>=20
> No functional change.
>=20
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Tested with a Salvator-XS board (R-Car M3N) and its HS400-enabled eMMC:

Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


--Cvk8fVG0qEGv48n2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsq/fgACgkQFA3kzBSg
KbZwXw/8DL/e67/tSFOGql07VXqlmZqtO3VjZsTSy4tt/FQC5jNqKTKxUBkl4HrV
+PWrnmlPXz5C150urt5KPIC3HN+RuGDHQxdiDUjYxf8aDxTMs4BS9tpoi4VXlQJA
Wa6eRLJlgsjG9ZnA13UxEn6qyjaFum/x7yX2UJocPx7Km4W0B/KkS2bya9i+No1k
Ca+yGOPdh7kPDN7gZaZZjeiC5m319j0W+kY4YJwvvbfx9vceZ2wgo1oodNDnwECT
4/TpVKFVjF0qIaRLwzElfNeXCFJHd4JeQhcWlv4XiG3CovNYBJsoTcTwYEz08eyw
jtLW2EKQ4WEDM2AJEeBvi8tqDrAW6SIR/BpxUspqSeQd/g32hqvVrCTUo8Ngmsm6
9oTfe8mtNORRgwYC6MUXkJ2bB6HKo5RAUAgOlpWLqvD2I14uZ0YMyY26RZ90qGtR
I6lgYNoHx3hAq5SmJwcx43FvAJK6BxHqg7WcFHYzVAYHQeVz/3OQeGtxPHqywb7T
M0fPHQp0Kv3qUtyqA08ZrziNMc308uH37bYjJwp4jhKwjdyxSyDi9Jl1MHmWQ+Ys
mjV6PuVUX2m+HN4+Fmqf/9+lUwilugd/aENs6uxtN8mH+90hAu9ftupAfOdqbqR6
WIpVMEazfXQIGidexuORVDEnMEPBRghgctbbvIRzJp6T6ojPzJQ=
=u09m
-----END PGP SIGNATURE-----

--Cvk8fVG0qEGv48n2--
