Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976687;
	b=HjDtoKBakfLu+5H9iuPGfiLx/2O8wTyOKxgnogYRDq2X8zv7qAgUtGOXs3FKfFsiF3yS
	 vV9kFw7gaCJe6YEYws6lssVAvvPeSMcqG2WmzLT+p3MkKtLgEkQx7aeZ1hjOLCME2+pOq
	 lZmXZ/XNJAvoLj8Lg3dSwnhUmQq7EJVbX8x/O85z4FHdyM917eQrK95iM/DZ0umZ16Rjw
	 8wE4Jsr+0oBSmzMclfRKRMGssIii4LhpuflagnKFBaBV7LRf8C96fNQfzlQGjklaV64V5
	 +MXKX5g3LLkxbcQSbeOPk2CQ6qUCVUGD28BrFoutsWVjLdUbT1rW1hVCU/fJ3RMU1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976687;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hpLXUuQgbGmgcOhPr7STh+esKCgOsryt2aXGV2VDVBs=;
	b=Nrju3F1NLKre+zIvWa/xLkCbtqY1DNBiPVymb7vCdZgL26g0OIB5n3kTbpt3skUrdEuI
	 j2VsxMDdRSW1Ir50Z6KY0GnLbt9WabnSrKcJHzoiKG7RQX/KBO7KbN6En09QbikHFRmsy
	 +k8NmPiitve6XMPR98PjzEJKNsPhlgOAA7RsMW8CcrANTL4nqFaAIkn+7kK6VE9qjA4sE
	 wj2ddNKSNT2WHrEEipBAl6pcHdpN7tz14aH6Hp/H0r1rtkDpwISy+5oqqWsWWhtdB7r5+
	 4YJ6nOJU7UxjKp4aJgU4/CloJqpJsPdNWrDONEej4h+TtPxtzIvdDa9sgSxAsdhGUuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BAvmA69j;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E46606A334
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 21:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E46606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BAvmA69j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=hpLX
	UuQgbGmgcOhPr7STh+esKCgOsryt2aXGV2VDVBs=; b=BAvmA69jglPXOgdpe0wi
	Cn4JpIaLQ7hpeyrnH6PgFPs5kBMKwfNr5QM+OblBZoMd8UG8JjQAIkfyNH2wMuKq
	7ndDyJjjGwPXrYcgdtUN1L6Mv1pGU27dvGLHhAbFdX2Tf+bqLkHrS1pXk3s1jnQu
	cYCcdEWtOM714Thoy6h6YBaGAXL1NNKKkcRrbICdvmW5qo4cU5yAXfIaCJN7zYn6
	m5crXPudZfcn4rA8dVJmUHo4HuWVpGcW+PntOlnZs8K8JGOUN/eoEkXJXhFg4fVi
	sGR+qMhpVMp/G7mlRtxlXm10LwjipEp78+xEBGSeMFje1fxDZUDon4B2gaiVLVb9
	fA==
Received: (qmail 2212367 invoked from network); 22 Dec 2026 22:58:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 22 Dec 2026 22:58:01 +0100
X-UD-Smtp-Session: l3s3148p1@Xp1gEUBj4I0ujnvT
Date: Tue, 22 Dec 2026 22:58:00 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v7 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L
 SCC_HS400MODE1 TMPOUT values
Message-ID: <ayryY0PJs60bpsId@shikoro>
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
	protocol="application/pgp-signature"; boundary="3tHfgetHQ18OComo"
Content-Disposition: inline
In-Reply-To: <20261217-sdhi_hs400-v7-1-16833f932065@bp.renesas.com>

--3tHfgetHQ18OComo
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

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


--3tHfgetHQ18OComo
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsq8mMACgkQFA3kzBSg
KbbONQ//ctkKqu+svI7RR9o+anopLlELuGyToT5MPJ6bzTLLjZw+ML090bV/kb/s
MXX48pLWUX+pfqmfkOKkdmgST1i/zkiK6DlLlwczShytqr3GJwb67/ht+3I7qo7W
o4XtCmpSmQWH6wTgeJjLlPy+Xw2RD3w0Iq+ce0KmEJUmMHwi6RWqYeuZrCkTAOOD
3QmxMJE/HLM+cmpitTvp3TSqV6PBm/34Y0c69ZD0Rymt8Lwjg0id0ksNqcrVUdDC
Lj2MMhQAydDVQi46VE6TaRHuafz1PgLPEuDxIlYQVv7gNypJTpHgoMejKKR3SaNv
Whqhc8QPQ6IRnPUQbTkoKk0QGyT1MlArQpYe845UAWXpR65RumPdLgSeedvJiBdB
KwsCdNeCiQ2QhfRLDTuayaE/cDUU833jXOGuJ1jCBwu/wR6VN+vVuIdGfysadT+j
m1nsSafVURWXGD+XhCb2inCsMncOuqoDHszrXu9y0Vz3S6h3RLqpfI9laML6w0ds
2gbI5GcoV1xh7sPfyAV0LhFVXxnfeBQqG11tvlD9YG6y05hv3CK7J20RXJ7OA9d7
FY+xD58sXzOXj+G0KEBKDmBZykBQmhArQwfPOBdD4OdLT5jpAT2Cxq+jHoeJi+db
zNDf7bN8J/NX1o0DhleE+2mAHiGbqioLVmPoyCrKqiAdHMoMtSM=
=pu9B
-----END PGP SIGNATURE-----

--3tHfgetHQ18OComo--
