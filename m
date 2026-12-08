Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767458;
	b=iJWoOssz4xaz/UOVW+ejsBs4P7XxlLjJgxa4a6b3L8NQN6eCv1W0CVmHbKmYtUIBTzTR
	 iJ6OcPK+KPZGVqQO35FQg6aR8CHWArwBT23BS8yauqUNrQ4bqrXCDcCKjeBMJZmwAMCXi
	 sdJbKbXGZE2lgmbOpXdB67nVJyeHbdgn3Z+qsvRCwcBpzTUZw3vbqcZ9FFW9UjhmJTXTe
	 ECE6XQjkfsnc0wpaoJWulyGa+uzMmkR2XdLYC7E2kXk07iz4NzLBDFL3Mv0X+YDIxExzu
	 8O09gHLPjaiUu9JVuiRYKrvhd1Kq3T60kI2i4oQBXEDMAxpIJezPcyVJMYPr7RY4PaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767458;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=h+vLhMGgvb0d9LelFQIa9FS1tQfZQZ9+Z6iBxKLsItE=;
	b=rkBsHQCHHSbQiqg2mXtx/im+yHyVbXs1LPx/C5or8RKZv2Gy2GvtqT+jzb05tXBvP/nC
	 2GfpSFINZPU5Pt96gxQ+Q/2YwqXs4JZSVTF92feD81BOcpAE9k4+a0r1u3C6d6vhz1mkX
	 O9oBX28DcxU1oiH5NVPADGP5WzdD4rdkrSJltKV+F0bRkBb2tzMm3X2injo6rfTW2g0JL
	 Gsq8tvoMoZQUmU1a10oKfzvs+IbgznyXs6lrrgvvmvQjRRiM7kSXEDwr66/VGamXV4RO8
	 CUp/E1LJBEqWyAa9udU82k5mbTogVWACynZcAh0IaAW5dC6H5IKgnVO7MGota7Suaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=EL9tPxjO;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FB3606A32D
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 22:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=EL9tPxjO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=h+vL
	hMGgvb0d9LelFQIa9FS1tQfZQZ9+Z6iBxKLsItE=; b=EL9tPxjObIypCYpEweAW
	CroVeNByfIf9an2fV1v4TvFdObpZLkpsxoMrmRy3nHdTIXhZmyNEPZvYO7CYr+gV
	M0r5bKhJtU3RoaaDigTYcggMwhhKHPtamgsJ74IfYIXJuYqbj2SufTPNrJti1Im0
	KQLqFjRAj2SaWTtfwSKvdpV0YKdCQdKOYlqfxEqbN0gdaD8Y/Gx5g2wzEzxRcvWP
	+/DCcYfNbo3iql3hKenGKchB2mYNX96+6Qo0JLee6cFcr57I0hA1qXRRIhIGCoMq
	74IpxheFaUa8MgKB4CObS3aRBR5kgzIU1EBcJXip7BO0FqmePMvnPoiErtmp0Xz0
	aA==
Received: (qmail 18991 invoked from network); 8 Dec 2026 23:04:14 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 23:04:14 +0100
X-UD-Smtp-Session: l3s3148p1@+uTfhSZiPoUujnsb
Date: Tue, 8 Dec 2026 23:04:14 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: shyckless@gmail.com
Cc: andi.shyti@kernel.org, linux-i2c@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: sh_mobile: Disable runtime PM on probe failure
Message-ID: <axh-2d24SASK_8fi@shikoro>
References: <20261207-sh-mobile-i2c-v1-1-3095369181f3@gmail.com>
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
	protocol="application/pgp-signature"; boundary="vl56lTzWy9q5dPbs"
Content-Disposition: inline
In-Reply-To: <20261207-sh-mobile-i2c-v1-1-3095369181f3@gmail.com>

--vl56lTzWy9q5dPbs
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 03:46:53PM +0000, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
>=20
> sh_mobile_i2c_probe() calls pm_runtime_enable() before the hardware
> setup and before i2c_add_numbered_adapter(). Both can fail, for example
> the setup returns -EINVAL when the timing can't be met. These error paths
> return without pm_runtime_disable(). This leaves runtime PM enabled
> after the failed probe. If the device is probed again,
> pm_runtime_enable() warns that it is unbalanced.
>=20
> Call pm_runtime_disable() on both error paths, as remove() does.
>=20
> Found with a static analysis tool and checked by hand.
>=20
> Fixes: f1a3b994f9df ("i2c: Runtime PM for SuperH Mobile I2C")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Applied to my for-andi-fixes branch, thanks!


--vl56lTzWy9q5dPbs
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsYftkACgkQFA3kzBSg
KbYctQ/+LbwroLX4bwq/T3p5DlNXqWcMMsl3zc2C40QHG+adJhBMieB1uzaA2tXa
YuCSCJDdHKe519TDHP4TNV6rjK6KqTVDfX/6vhDh7v9AX9sObQiZ0AQz22h1pry9
4rDBrSGV/xPTv30uGCP7VQdmWEz9X4hUAR1RQODA1I2egCPOpCuURv1hapY9rfIs
8CZBO4F5+vJFRQjJ3gcBk8UiUhOQYzJxGZB/pj3lALFxykftGS+bveJGj3exUJMp
dcv6l7cQSW94ZylD7xHNJYhQXbJbTFl6NUIPmZDg/vYHNbLA51vbWt5X2TQkjabj
IgZkrYtScq6jE9qWrWC5UiBqacLZAh6HiArk20HAIRSFj7FZWN+mllPd/2/XKYVQ
1F4L3jlZb6pT85rfYOLj+RL9m/D1/da7YrpBnt2q5CbfV1OVoDAexUuMXQ0tEbbi
FYHmm/K3iNXVpBAo8fc1KKh3s/45UsKM7O+G8RFO1VlhLNLnqXA+I4iPvRY1dsir
i3CJwgY0Th2dl2n3pEHtXR9MiAVQj5bRree/KTFRI9150vkXykzSLO3Vh38Grqjw
7GXSL2MHNPcP/EHi5wCtp5od3WrEo/jp6EnVxBIKvPHPhw+8A0fefGYci3BXB0tC
WnoDG+x85AicgvlBhW9Dj0QGX4uIZ2Tf2l8xUvILFXEs7syFf/k=
=lnt3
-----END PGP SIGNATURE-----

--vl56lTzWy9q5dPbs--
