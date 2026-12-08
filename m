Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729128;
	b=YpIXLZ1PdJkrK2Dg5oAAsUvhhKL0y/XoRIf2vuptitPk387f6Ca2mqQ5jX6MUhgOxrLv
	 KOfoq4he0QLO1BkmJ3MtnEbMyXIZ61h8I4GqiYZCDM3yVZa5RdEd9EFc8OfPF0GyNT839
	 jGmTcd+vaud3pMLpEr0ZmvAHlHctMNl5zIvG7lZY7QlD5ntPALINNHuDsUVdZhODQ9i7j
	 aD3qAc+8yYL5kpM/Api2XRujv89HpW/2zUToEQlmyzC/lXP7qUiWPXNLvjr4GeKdDeB1b
	 cCP+HmZWP7DhGZlY39C9fRAaSg2LvHOM+V43yc0+TsXNPJNaRdZE7cTIXT+CMovV8aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729128;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lunCEiaZ6dbxMqnCHjsdxAeLNPXU5MzaXHFcRMF92HY=;
	b=N/O6bZP00rpdkGBZ6cjDDsIG+NYr8Dcq6+tvkrNYxFEW+gFiNC/UaMX4mqhFtHYeElBT
	 1priCXb7bkKIVVBK7cB8vlmnvCuTe8hYmjRB/XG2vndjnhd8TIBmU3eKGDXcc+n8LfSsv
	 RvN0Sdl5K5fKdO60YEco3DM7+U8TJfJvaNLn5Sf2ruwpIkuGTkKQfJcS5vYoxsxfHF6Ph
	 gQVZc9F6wto4M4PRcewH3N617B04jUop0M1fymib2niS5uiCyYcz/jtfmZktPYJoaPtZX
	 Ft7dCGvZX8Ai65ttmW6Ly3a9omDzWkXtXdxBa+V8sQWHufZTh0um/kp72lmocrDWsMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BsRYXBlM;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5457606A33C
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 11:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5457606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BsRYXBlM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=lunC
	EiaZ6dbxMqnCHjsdxAeLNPXU5MzaXHFcRMF92HY=; b=BsRYXBlMaj3KS1Cpi3SG
	0SSmdrcl1AXN9M9x4BX7t7ygLCn21bKcQ76A8N7LjDrj6Ud8Lm9xYtCDRaMUeu48
	AjRqsU9l0Rf9WHRUfUnQZvXKIBPVkQMJn0F8YJnylXFcf5X0rHc13C4JGZQAOKaF
	giXNY3tfUJFCjRg14D6Eut2bH9tY9Q+7ztplZTUfptvmk1PC7w6x4ddop+K4kQfa
	VzRpXWPgAEpeCHiIZtHlAGuLWODD5tCu6MSE0ODRBO7Mux8x00mP/B7cx0L6kp61
	TYMpDAdz8k/3V5DXDsLjl1qtDa3HQ5RwrQIVq2irDxMEZcM6lRFMw25qEG+IkMKO
	Ig==
Received: (qmail 2282270 invoked from network); 8 Dec 2026 12:25:24 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 12:25:24 +0100
X-UD-Smtp-Session: l3s3148p1@+0k3mR1iTOEujnsb
Date: Tue, 8 Dec 2026 12:25:24 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Koichiro Den <den@valinux.co.jp>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Shawn Lin <Shawn.lin@rock-chips.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>,
	Niklas Cassel <cassel@kernel.org>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Serge Semin <fancer.lancer@gmail.com>, linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 00/17] PCI: rcar-gen4: Recover from link down and
 route Root Port interrupts
Message-ID: <axfpJCkd6CaN_fKd@shikoro>
References: <20261127031145.2521228-1-den@valinux.co.jp>
 <axazKhC9lYV5VUeI@z790sl>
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
	protocol="application/pgp-signature"; boundary="sLPwbqWZVg9R8JK+"
Content-Disposition: inline
In-Reply-To: <axazKhC9lYV5VUeI@z790sl>

--sLPwbqWZVg9R8JK+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> I'll rebase this series onto pci/next, which also has 2fcb7513361b,
> and send v7 in a few days if no objections.

Please do. The earlier, the better, I'd think (still hoping for 7.5).


--sLPwbqWZVg9R8JK+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsX6SQACgkQFA3kzBSg
KbZ8Lw/+Lgniq7oeH4QawQEd4PLLa5fkUNI/JD6F76jh/T0lh7qYov5rdTNV82I9
RZaKoMU3B5/Y6rZmoNMGIIehdv8v83aJytW9TXK6aHP0tyO9FECm/5YIO5DS3aN8
3+/jOdcLzepCbUHDW/cakZYWmO4dFmbGBlNuj4EFbquHu8rGbyLC1QGE1LdOUNzM
0UvoB241SK6A30BLH320gCDMXlu1XU3l46kuHg/eblaWwS+0M0t1W4lZLowNBRGQ
CO1nXPPw6vxQVKC060mWepjUe6KOpdVyh8uCWIzLYqiWyFcZg7vE3sytVO4w2MLV
cqyHsDycQDBij4UZQFaQ6NCrAcR0hPhNk1eoZ3dduh+tQnu0wakKIYOEjlWyHfHT
HuCUwbq3TgTXXIpLrIo7XkvPc3lYw13PNnVWeklzbNj+0avV7/iw5jCx8zE1q7OQ
soBwU7Uf6+v6gbwhW9A3ZRPoEjra3jnvgn4bpEzHD96IF05xZ8QVUkThPW1TQS4j
Vv3unccQfBYzI8cfLkC0ohvcd+mSsb6zqZaOXgDYL4O8UK7hovpJIj9kJ5s9UUAC
SDYYg5aTwJyJFUVtHQzOWsWryP9o6DY6hcI9S/67aoD0zqAW06Ask+Zq1JaTERYi
LouUa0B7Xld74hXt96w3ULX5AiHm2cT9+M62jl2KwNmnob52IZE=
=Ubb6
-----END PGP SIGNATURE-----

--sLPwbqWZVg9R8JK+--
