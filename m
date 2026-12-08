Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766342;
	b=YRfQ2PkS6AkyUkwCFcJhmftcpuUN4vJxSCTblE/XGbWS0j9Gp1S21htyKiqpL524hbWr
	 2QyJnCFXT7pbNk/BORoiz4aiUUBIHL91eFlMNQ4tEQqMsvZhmwHPtQE4UBMNAXDDuzQyi
	 CNce8iSP3DMrJCQLDhau6a4ZCIT/2T3x/EWZPzk/4oxeQSOLfkWFRg3Jsq7k6BD5UfNHK
	 5KUqSKb3+zt1ugBIKu3wnPhTw3ojl5BpEN40x5PikUyx7oq/RnXyA0Ac0WFxH/GpO8fJl
	 v97A9nviGAHePg3LjXGDUFMIj1otoT67tTK1wOuB7Sv+qGqa3T3zNeBUUTmSL+rjalQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766342;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6qwKsTRPniCdNbBp3vaJ0ps//KjEiUOnAH6GlEKrFBc=;
	b=BfDgRr06KszoO+1eANYzNVxKvuQleB3KRP8cKW6Wl04Wt9aqQAr4Yir4YSl/d4esPkm9
	 jJy6EGpa27J5sQ+nVKfw4Clgx7KRa9zxD6iEQ5IFZsJh1rl7QPo1jSJenqHiSsT6GHQ/w
	 8kmMAPIvCnUjVHsyDY3TNuxryMW7G1VEnnIUFJNFsh3zkbCw7Ay7/0AGgpxV7fcAtVENU
	 4BZqsTZRNzmialKdpKp2lUkMzWTwIjF1rDJG0+HDXa5mffNyF/tTqT8YthvKeiOcguvcn
	 BmgPrfmzV1i/uR2PUw1dBZajTfd9swTH/GXyuw9N3H2dwhwVvfMjPSpmaYvok9WRkJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=SBaicoOh;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B27606A32F
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 21:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=SBaicoOh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=6qwK
	sTRPniCdNbBp3vaJ0ps//KjEiUOnAH6GlEKrFBc=; b=SBaicoOh5rcu9b/VZ46T
	cZTw1CNGVXqN9BYbRDLAFvkjYdfv7gzUCDoUkD+aNpipd8N65Nys+9nf/cF7B6Ph
	yTgKHXiNPjxKn6yXpz8f8eiU5oUpjDuaVY0zBUlZtOrLonzwFg0OLTQ5WYxv9lmV
	i5iyc/PEmnxEQGyNSqRYwxa1WYGbNi8XEnIwfnrlqxXtwtSKLKda0B6ypdDQx05s
	5SXThnRbpEFLLmbQ6XZRcC4whCVYPMVbBrayTKxwdo9E1F6y0tyqk0KsvLhTaGCF
	ev0ngMXi9VuNd6hQxt18v6UeRWhVsyvSHrwqjmQ5iElheeXdKMX0icPmHtJmS7Wy
	bA==
Received: (qmail 14382 invoked from network); 8 Dec 2026 22:45:39 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 22:45:39 +0100
X-UD-Smtp-Session: l3s3148p1@Mq5oQyZiBIwujnsb
Date: Tue, 8 Dec 2026 22:45:39 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Cc: chris.brandt@renesas.com, andi.shyti@kernel.org,
	claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org,
	andriy.shevchenko@intel.com, geert+renesas@glider.be,
	fabrizio.castro.jz@renesas.com, linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH v2 2/2] i2c: riic: Wait for bus free after bus recovery
Message-ID: <axh6g4VxN0RX11I1@shikoro>
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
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
	protocol="application/pgp-signature"; boundary="9Lg29uMVv64Q+Hbc"
Content-Disposition: inline
In-Reply-To: <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>

--9Lg29uMVv64Q+Hbc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:20:16PM +0000, Ramesh Shanmugasundaram wrote:
> riic_bus_barrier() returns as soon as i2c_recover_bus() succeeds, and
> riic_xfer() then sets ICCR2.ST right away. The recovery ends with a
> STOP condition, but the controller clears ICCR2.BBSY only after the bus
> free time has passed since that STOP. The hardware manual says ST must
> be set only when BBSY is 0, otherwise arbitration may be lost.
>=20
> This is what happens after a recovery from a slave holding SDA low. ST
> is set while BBSY is still 1, the controller loses arbitration
> (ICSR2.AL set), drops the start request and BBSY stays set even though
> the bus is idle. As the arbitration lost interrupt is not enabled, the
> transfer just times out with -ETIMEDOUT. Every following transfer sees
> BBSY set, runs the recovery again and hits the same problem, so the bus
> stays unusable until the controller is reset.
>=20
> Move the BBSY poll into a helper, riic_wait_bus_free(), and use it both
> before the transfer and after a successful recovery. Return -EBUSY if
> the bus does not become free, as described in
> Documentation/i2c/fault-codes.rst.
>=20
> Fixes: ba9e1b525478 ("i2c: riic: Implement bus recovery")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesa=
s.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Applied to my for-andi-fixes branch, thanks!

> +		/*
> +		 * BBSY is still set, so the bus is in use. Report -EBUSY
> +		 * rather than -ETIMEDOUT, see i2c/fault-codes.rst.
> +		 */

As per discussion, dropped this comment.

> +		return -EBUSY;
> +
> +	return 0;

And turned the above into a ternary operator.


--9Lg29uMVv64Q+Hbc
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsYeoMACgkQFA3kzBSg
KbZhDQ/+JRFePtPwoRLhl7won9dYPaCekeCXhsRuyZhLWmppvns0F4v38W0CsQ54
fnCHw294qAqYGWrXBE0r2tmLOVzC/4LOPTUvRFGexJKbzynOMPO0ffPDDzBFQzrU
R54cmOK4fyzRCMRK9QwNjFqKGF8Z6EUvsfTaMcrVwJQ3FWIeLj4/dGH7h7QchXAv
/uRTCyIdK17IMAarw65Vq9Qr/N2SbdqBFUpTiSVo5VD5zU/E3JNljAaF6taEbKJG
4B9IBD0NsqD2fmRUjIwzSQUu37Fq6G9Nq2MYXyTUaMFul4NAd+IyQx75CdTbr9vd
9nJyBQmLnyOUf+eviK7q5XJwp8K/6jvnjBdNdGQH4Sc6KFqNFXWMzO4RMjJTSwDu
tin4rAE7Zy29KGWiVJ2SL1OQTE7COV8alpm9dFMgHlGjanzKfMc8rxbUQMrh7FcV
0C7Etj8mJ9kaIF3n/J4/6/7hrWFtfjBjZ8uUMdDdkW2WnhwNnHLvyMAcqrTs4HYQ
MPFp5t405kMnGYsi9HNGn5OluaN76+SY/mMx+G8ZG6XPfWAtS5e9IXC7Cl7QApMk
mbCa2iSiZkfaNnx7EAhD2GvagteyvWdJQMeXuqK16Q2wlUOC3M4yObHJ3OMF0Y3v
9QiSFrnys+YPEyESG3PfQbjPdjcudAPkRJt2TSEn7Rd6MAmEYho=
=TpRe
-----END PGP SIGNATURE-----

--9Lg29uMVv64Q+Hbc--
