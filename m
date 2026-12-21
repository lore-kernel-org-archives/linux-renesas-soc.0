Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850028;
	b=I8kKH+XX1gfbVQ+a24AwjUVgxCdX0VDNm71BCGN0c6QkCqZhNHihAz7GSEoWgayjq7gH
	 Il07JlIy5Htc4JLKTFkIsz5RI1V/R3NpgwW1iOptJtVrICAzt8gK5vZ0bv7VdlaTMKuL2
	 9Bbdmy3aBqSF9edvvwQqdIQhTSArKPAIbdjVnwldNooXcdIIVtEfkQPizYSMZVwURvXn8
	 EUcOSySSwyGnw1U/bzHJVKtaAq2q+1rIoQB58i3oo2uZ1ZvrN9s/Oh/FmMCC/NTGn87q/
	 j6oURzdwmlbnLeXBl3YbiGn+QLi4aD3y1Z1XyGXIxG8O5E/3hEwxFYWVXsWadcdPgJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850028;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v6tLL5ACBoIAQyoTEh2fq6SUfzVowrqNwU5GV3fTYLI=;
	b=B/yvjST6RxguxNfBcXGc0itntnNBJ9nFV1nb2idel0SmLF6HGgbEERHFNKoo/SDIetiu
	 fOgBrtL/rkjLLVtyRwi8fFv+5qkDkkfykFnQjMY6igFEcltyRF1ZzHg4nflIKACiTVb4H
	 M6VgF3LniRF88XCQLqx1E9YjIPwV1WnnQYwhmqH5gEQCT5t5StC11QiY+4VyEfhKVZwUL
	 CFxjO5dr/msBomBq16n+IcEr2A26fa9CHu5Yc6xlblGZ40E5VMb//5WI93Hzupf5FZ3fj
	 1XFsl3XjiQBQzlCbEuBJt1Fsit6F8ot496yMQITD6WrlJXpBAZxU1FoU53DXf+MS37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aplTuSTM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C880D606A31A;
	Mon, 21 Dec 2026 10:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aplTuSTM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9BE1F000DA;
	Mon, 21 Dec 2026 10:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850028;
	bh=v6tLL5ACBoIAQyoTEh2fq6SUfzVowrqNwU5GV3fTYLI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aplTuSTM4fNuXCK3YaZ+xc6XyOxmeeqbV7aSEJdP+AB1y9HHCpY8zCDuhvPNP+4I0
	 ivQjtRXDjfmqjI6qjTeMFhYkVs6eRZ+39xLFy4xjuaJUz1Yr75X1WktyQ+YPSAxlVI
	 R1m0aQraEhCJ75b7ZwPkqPtsn9TYKFJtT69HcosTrX6Dw/M3QUw0S1LvYO2ekIO5Xf
	 eJorTcl54rNvvUyreXw5gKmORaX24ADDnxScF2UQcV1dfFkRCzx3gBTEAglLmzAHC9
	 nzccxXAPp4TXnITZdI2Xbqfv+r57NG29f8WSjuomrxAbCZxf4K4axZCMdCwYyfrIJF
	 yiN6JlIY7fYVg==
Date: Mon, 21 Dec 2026 11:47:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Biju Das <biju.das.au@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, linux-renesas-soc@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Biju Das <biju.das.jz@bp.renesas.com>, Eric Dumazet <edumazet@kernel.org>, devicetree@vger.kernel.org, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Magnus Damm <magnus.damm@gmail.com>
Subject: Re: [PATCH net-next] dt-bindings: net: renesas,rzv2h-gbeth: Document
 RZ/T2N SoC
Message-ID: <20261221-ordinary-malkoha-of-bloom-ac9c33@quoll>
References: <20261210064339.8476-1-biju.das.au@gmail.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210064339.8476-1-biju.das.au@gmail.com>


On Thu, 10 Dec 2026 06:43:26 +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
> 
> Document the Gigabit Ethernet (GBETH) IP found on the Renesas RZ/T2N
> (R9A07G076) SoC. It is based on the Synopsys DesignWare MAC (version
> 5.20) and is the same as the one found on the RZ/T2H (R9A09G077) SoC, so
> use "renesas,r9a09g077-gbeth" as a fallback compatible.
> 
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
>  .../devicetree/bindings/net/renesas,rzv2h-gbeth.yaml         | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




