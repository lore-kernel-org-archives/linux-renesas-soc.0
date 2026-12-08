Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746087;
	b=qy/dObZKyR0Znwbpcecq6/iNeFW9qAxYnY6GO9LY3AoFmQiHDgXTj8WqdEbjMxl8E/2r
	 2fmbdBw5qM5kFCmBrv4oOtoK2UwpEGZ35fKi/iGnkzHWg/RVca98pvax5lRArWJoH7K5j
	 BjyiLKOuZZiZMmbu43xa1OWGgM9A9BuEVOUbC+mebDD/vTYHC0bsnGQTBj3OKWMsfjvbc
	 C3R5kPdrLKXYjcmRFK5LZhZs4ndpwCTgH303Wfqi8hHLhkVjbfTjkl9OhRTjN/kURgOrI
	 vceVFOUmwl0sUtFiUsWnDnwNqlexiEhchoFkA/VRZT1lhPvIwAWRuIJWChsJyAuJwRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746087;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ld7MNrKpOrLrmJLP/kxMOWdKW8KvnmskR9l2z2QAxsI=;
	b=dTTWdfb6kYRfDuJ+XqNtkxMH0PDtZJ5cxcIL3vPhoH3Ep34sGpFxK02P4SjHLp40nx0w
	 T4UPpOl3OhMzPcAZYwpFjZywBOcica2vLW32gl1Wal9MWotprNZeVfPMZysNG2kKgqtGv
	 nHa3GPCKin64/GFKD5QIPtAtPD13j44VZYPpN1jOdjzi7y270fL4gTp2Bodb8kdA3nL8e
	 zSwH8gJ0jKdoizqtQOGUFw/3TmsiGaPSxfh0Uxp2LlDfiHF6AAeMj8gndkCSc9ZxXg0I3
	 IQeGDvED3uwtUJVSvWCAc4XuRMKjn3Sed/icEiHlWnhR/QDS1wxRpzd26ylD+xNfSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXCR3AwO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CCE606A31D;
	Tue,  8 Dec 2026 16:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXCR3AwO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C3E1F0092B;
	Tue,  8 Dec 2026 16:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746087;
	bh=ld7MNrKpOrLrmJLP/kxMOWdKW8KvnmskR9l2z2QAxsI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iXCR3AwOzEt79XXJCHubvwowg7oZaPvhkRvizYwNzCy9e+gvZ+Py7l2KEjUf/WzS6
	 V6L7/jV8iJNw0i5wWMbZg2y7jsM6HHotwM/SWVmemBnCycbylwPILm2/FhIVBCq05Y
	 7luiOPOX+CEQxaBA6o1FT5dJKLX/bhM4Zk9KEf4B4zFUbPMu7YBwp5rgmNHky70t/Z
	 XkPz3HAZ2nVGv0rVN++NCr5R0Hp4hZ8gyZa4ZASF4ctADF1xWm9VD6R42kD10Y2QNG
	 gGJFh/ufhVEmmSXItE7ui/6+QjZpQiloJ+gQWydHzm7bnV0MWU7VyF0+/OIExOOZic
	 nAuWeXBGv1E+g==
Date: Tue, 8 Dec 2026 10:08:04 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	devicetree@vger.kernel.org, Frank Li <Frank.Li@nxp.com>,
	linux-renesas-soc@vger.kernel.org, linux-i3c@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Subject: Re: [PATCH 1/2] dt-bindings: i3c: renesas,i3c: add R-Car Gen5 support
Message-ID: <179674608448.437614.3692127689926540307.robh@kernel.org>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
 <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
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
In-Reply-To: <20261201095257.4446-5-wsa+renesas@sang-engineering.com>


On Tue, 01 Dec 2026 10:52:58 +0100, Wolfram Sang wrote:
> X5H is the first member of the R-Car Gen5 family. The biggest change is
> that only one interrupt is used instead of many. Also, only one reset is
> needed.
> 
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> ---
> 
> Passed 'dt_binding_check' and 'dtbs_check' for all users of this I3C
> controller here.
> 
>  .../devicetree/bindings/i3c/renesas,i3c.yaml  | 108 ++++++++++++------
>  1 file changed, 70 insertions(+), 38 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

