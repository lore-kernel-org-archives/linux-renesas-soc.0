Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979932;
	b=l5sAu+bPMIBHtFVsUCbQdEOb8SRxhqfTISwfwtficg9l8xnH7qW3mVHyfDGmHoNKryqh
	 OmT1TvyUezWx3fuzh2baIXhzndDadyU6Mkwsh5O1AG32txfn7psDx5YgNj4gcJGGkzz/O
	 wBu2d2MCyEwAoy/LDPpaNnXkgoQJv5WgUrsft1gBTV0Y4gtrnPlKfUXvKjk6jxAHDsG+a
	 ULttQTc4udLB2xO/6qWplOmtKLnoUbeMDWyvjNCv4ntQFWaec5OY2CIRjiipzgVRE76kC
	 Sxlh1ZcBOWb5uWN7gzhV6Y7GpzgtYLPXnVxhvAp6khK9Ojqr6Z+G288Eq/DwE/lXI0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979932;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ATCqEqG82k2H+hWTDO3hQ3bmvVu30J4TQVJCMdUn8ts=;
	b=N/XRLCzsAeGFtqYeLXS+JlRoFVnJ/zyQ3DDsMtkEI/w1rvFhPRo7I98ECpadnvW/3ZB1
	 DlgVC+ROXKyqYA30meHZTxTXRzAVcW9yUrvVX+yrOPSdD4CgVlyFRVmVbAWiMXfo4G2gv
	 GH+ZGYQpvm1voBNjS0WA0jca6iMAI1j1IXPFTl7uU+hjqYP6aQtHhP5FuckWAsv/g9U+4
	 35KxA+rQOnCmi9nJK0Gdatt08AA65crf0q+M9UZPb2vYsN4FdAcjd640Mx0Xcm2ww0Shx
	 +zMBw8K5XqiCJG2Vu9NKC7q/qbDMh1rXR2tCioMPXuM8JhbyLO2GXOInXwMbC0gOO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=lplHLEdH;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9279606A31A
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 22:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9279606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=lplHLEdH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=ATCq
	EqG82k2H+hWTDO3hQ3bmvVu30J4TQVJCMdUn8ts=; b=lplHLEdHBeT/emWaIAFg
	vobMYoUv7esVpSHZwmGUXqyXdCvLJRUyj8NU2SmFQrMCjIpq0HHD4buk6D+T2Bqx
	6Ua7l47B2wZJEN25/6g+jO/hfEvz97rz55A3qr3GIdyTmANCfWh84zmmmgv9xRpZ
	XSi83i9I2sLP/wQRE3uBtlgMnu7xOXmoR54BTh095eBL19Q8vUB8YKSq+lk8os75
	yFlp2nb/W/bgYaZ9kYbOe5bBs4NngGfpIvh6g19GHn8ufjP8ftp2bYlUZXUIBMhT
	WbmErPyW7+l3qcxDw+q4x/YgjrP8T6MK7RzDZrsU6qsNJfeisED+rSYwcWzLlnFB
	jA==
Received: (qmail 2223887 invoked from network); 22 Dec 2026 23:52:08 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 22 Dec 2026 23:52:08 +0100
X-UD-Smtp-Session: l3s3148p1@4SDw0kBj/LIujnvT
Date: Tue, 22 Dec 2026 23:52:08 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH] arm64: dts: renesas: rzg3l-smarc-som: Enable HS400
Message-ID: <ayr_GCiTfRhSO9dm@shikoro>
References: <20261222161035.378936-1-biju.das.au@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Pz4+cr/Vp/F+S8NX"
Content-Disposition: inline
In-Reply-To: <20261222161035.378936-1-biju.das.au@gmail.com>

--Pz4+cr/Vp/F+S8NX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 04:10:33PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> The eMMC on the RZ/G3L SMARC SoM is connected with an 8-bit data bus
> and uses 1.8V I/O. Add mmc-hs400-1_8v to enable HS400 mode on SDHI0.
>=20
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


--Pz4+cr/Vp/F+S8NX
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsq/xgACgkQFA3kzBSg
KbbyNhAApk0AbSg4soJgRaF2TO3D+SCibIEwy/LpjlkArAkwccPJZX1xTxGcvDCv
ty59yYRJuqIhbAdVB3ndePM1s/XPiEFZoPQ/2nG+PfkMRwMl8AUYpnTNNDYu5v40
qNkoxzxwqpwGUnQBPLHLkBpGoWLFFIzLi0s5A+WPU6HdL0NbCjpFkjjbX5pKVYJJ
uDzL9hEGsyZIcKSq7DUmCXsTbp5npAHAVB3PgUnemPae1JCTgJNcMdJ2IU3d/QsQ
tCcdioEQ/PA0Ci3JyCkL6n+0QX3z7UZyQXSd/Ldoc1ReHVkuGGInijPSsXLy9pGC
puUqd03CC6ktL7Uij+CoMqLxwEMvc05m51mJfMSuKFq5XO5fkzc56ZU/cjJogCNC
1v8hqjV55ITcMfatnavj0O+GOiF/9AouKuHSgLRi/swFTAuyoLp2Eru1ftgQvYNl
k0w/4jaGU0Bd/DadWY1hknrCXV/Y/DdRYRwpCQGp9oLfuJsQ9874drUQzZx49gAQ
sO9s6RtJxjVaYNZOHl/UigZFi2yiAditKlr3l6TBQlROzBFaCvd0FoSjTGlKrfyL
DyLakJyTCPvWgdHxX21pHiDLtjP1nNLsAihNcVRl6xAHzMbQ8thjqdfgCj253mFg
KO5wPLUsXOueR6qQ4QqHQSCszyg//vB3PnHExFMq0VkyiU+YeOQ=
=Gh8V
-----END PGP SIGNATURE-----

--Pz4+cr/Vp/F+S8NX--
