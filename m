Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512797;
	b=fBfAjOIWgAC09eLpANSdxOQJR+sqjd6Dk+yS4PHrVJEFY81bNo1mde0Obh9VJhV98tmp
	 Fk6DQZVy7iZfLDxiYu5296j4Oz8IztgFE7YACPdC/2kxWCDi5i1PKKs2DSPo6mhnPxP3O
	 TTG7aJq5ECaPuBAVZf9jbr3WYbeMCak62vqLLyhOh1yoCwD5ntyRe/iQmDQ02c/GldfER
	 C+evAUxmentShHfeNMyPxfI9oD9FLo3h8qZh8q0Eim/+iuvMtX0EJbh1pldtOPcWZ9eXX
	 L043FAjLAbuyTsExTMx2HdV2nL8ezO7B2rP1rjAOJ29B+CocJXWDzsnaQC7Ta6eWQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512797;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xm0ieyDMhzDwGTuQ9Egb6f8nBwuaz3xv45nOz/+8skk=;
	b=dT2aU6ZffAQ7Q71d/n5wW4uJCKFPY/sfFEictt5ShufQa89hMxsWTZvRAX9vJe8wnqsJ
	 TQksWDkHo7GD7q/G5HGi0PeDzNrCjJQlp03GB8xXPd9XBqfQPHwJh1qTgV7hK+c86Cxf1
	 DSfm3x6SG80sbnSUW6HFqzbt7/yZ44ZyS0fjlD7+5TyQFrPZ6TPmYpwLWmYseL7SfxyYP
	 gETcx6NA/3ERWfn5d/EOsmg7dzlOPe+pZOl150BdHvjIUyg9eZFMy6WD7cx2GJ8OrqePJ
	 bewD1I3jSwOujkpKg0+NjJ+UluEzzoLiCq4SBrxF6fl00hcf180H25pL/NqjZU6kTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=hlWlmhgH;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DD1606A329
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 13:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DD1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=hlWlmhgH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=xm0i
	eyDMhzDwGTuQ9Egb6f8nBwuaz3xv45nOz/+8skk=; b=hlWlmhgHwxAuZjh2UD7I
	JDYUQXTuk/G7A/HZPZ1zUTmAODHtA+c+lQifhKsZnMqHsIlBJuTWZ0bdjMtZYWV3
	LcSlNNS+WvuPmtYgk+LbA6XLq3PuN/kxFX53MFCWLarXO5XzRcQ9t2Y2LCYECQfK
	j4RXkWfvhyIkIJEtZp1QmnHgqTGxQ4BgC0MLOubOHGWzMfzpFBR1KGfz7UIbROYk
	tDzFuo/QLLCJqh9MfNeUPvZ72q1BO7taB5y6zVjmTuHYbxTYf+L6LAhFoWKxzyaG
	5+J2pwYBawsGjfeLchNTYj7Q1kuw6ZuG2/u5qczGkg6HE1Jnqn3oLx8ktGJ+ejC+
	AQ==
Received: (qmail 2042357 invoked from network); 17 Dec 2026 14:06:31 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 17 Dec 2026 14:06:31 +0100
X-UD-Smtp-Session: l3s3148p1@fYxgD9Riyq8ujnuN
Date: Thu, 17 Dec 2026 14:06:30 +0100
From: wsa+renesas <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: "biju.das.au" <biju.das.au@gmail.com>,
	"sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: Re: [PATCH v6 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
Message-ID: <ayPeUt6w3HJqk28b@shikoro>
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
 <20261214-sdhi_hs400-v6-3-03c8ec67199b@bp.renesas.com>
 <sashiko-outbox-269267@kernel.org>
 <CADT+UeAB_p5uaj9fTC1DFJycGEavNpF+K7pPviNDEoAqRBBwgQ@mail.gmail.com>
 <TYYPR01MB6603E25C4B6FD13D2B5E7A0A865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="PHyuARV/40h7ehON"
Content-Disposition: inline
In-Reply-To: <TYYPR01MB6603E25C4B6FD13D2B5E7A0A865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>

--PHyuARV/40h7ehON
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Biju,

> I have found a way to trigger the issue using debugfs.
>=20
> Also confirms the bug: HS200 retuning ran at 25 MHz instead of 150 MHz.
> That's even lower than the 50 MHz the sashiko review predicted.

Really thanks for the heads up. I wanted to review this series today.
Will wait for v7 now.

Happy hacking,

   Wolfram


--PHyuARV/40h7ehON
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsj3lIACgkQFA3kzBSg
Kbb3/w//QPlovQg9Z3qVh/XvDV1cwuE8Q883wUgLY9xdFevh+ucCw/5rNNS5MZd8
eN9R3xC32XiC8iWoJ1PQS/bG/kRMdiOwVt+j2j4c3/1TRBgLkIcfYtql934G0L7t
u56SgEmEjtH8oAMSL1e80PZnjLeC9tfI0VXdGGN1krpHsm3mK5yi6Epq1dfB0TLp
Hf0+TQm3gUJ8tlvwr1dYylt0JQ9KZZ0Ei7PWML7k6Qm6RQTb0iXbFT6GOX48ENGI
UpvaydPzbPAAEGWaNC23rEljciCUXDeKPWP7eXAROhbVx2mkk3GYM62WsLrSF0PP
5GgYUSap3PmwbCxygj4ivqxBY7UwBaiUgFWIqUoFYtGa6BhD7xbha2x1U0n4obC6
qmuT6EO5MT1J6lfQNBxGXdbog+47pMN8svvAtDuoiYxEbl2PLoEkjRSw6H9ZVwCp
cXUFoSxdjEKuvX+yLliASe98wc46nztEajWFKHzbED4Z6aHh3+F2OoOPn4gV0UZ2
VxIG8IGcyS4qw3/vIHOjtbbn0OYlXoZDOnpux2b2j71riYQaW6zs9C9XhS1cP73t
0nbK39NctbNmf643kWwRtiUlSCFRo/Eo4GfEmczJDe7hVg8pbIC3Ai3Rw11xB0tm
4ldH8fUdjdHjCualR/Y0nak+teHvM9CwP1sIbIuzBk8QCGohR00=
=EhDh
-----END PGP SIGNATURE-----

--PHyuARV/40h7ehON--
