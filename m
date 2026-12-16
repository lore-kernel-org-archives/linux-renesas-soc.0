Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418708;
	b=uYTspcSmLjeYERsF3G9EcIQHIxps51ZqF+/sHHt9RyqoGcfsmmjkx3Y8E8EiC8fU+ISa
	 huiDGu7eLUl6n1vfsBSN2zAnnzNfaY8Njnov5FBuIJRy6mMpos07bYhY0H7u02YChyZOQ
	 Hj/X6/yMk2Zjhzaefn6PJtek5vKrOzOsVF5sFWZVVfB75c+9UEp153RMPEaLR8A+elHiV
	 l7nfN3xn2rH4HI8r4js9mbwxXuqHCE2EgjaPF5co333nv+0DvpbBaETS0e5a1Y9hs0m8H
	 8H0in62DcUhrA+/sD7IlfbOtFwwgI3qwReMFKjWhu0SadNl6yTNt3JFw3yxMV8wHoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418708;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fwDWT4Mmpm8BMhFiAZtu5y8GsjtunbyJMoZlSgIyM+Q=;
	b=J82IEbBWt2Mbd/C/si+IU1yzfZyN4jW84z1x5gBhW7oSaubBgFNZKvkag8wxXHGWDnNH
	 CKsXi5CeWVwiqhQ5VRI8nRkxuY7VmviAbz0G6O98HFLm2i+np+FNVXvkXaOgILCQPjSOa
	 ic74qfEiQhdfLGOuM0vecqyQs/hAsZmQsj9A16zgwuZP5B7xLHRssJ190X2/qdfRwzX5f
	 emNuYUWpNOfvTaSD5Ndfaf9y7OJf2RP5Am+3/LPKY4wsRo+6h89ov4DYM6FC9UjTfyutK
	 0ul2I08RYFybp5+SZdCHI5+OvZl2p5IlPZYr3mzugQnTYFbHwDBlEGU8P1Y8Q1RuKjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=a8hczlo4;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708C9606A333
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 10:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708C9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=a8hczlo4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=fwDW
	T4Mmpm8BMhFiAZtu5y8GsjtunbyJMoZlSgIyM+Q=; b=a8hczlo4Qphl+1eHAih4
	fUKtnFnULgMNehaRs4Ybiz9qK1k8NaLJ1rfEeZRjqcLxU2Yp+VTu0ggEKVNSWSMv
	J6Lmpea5uW7j+GRi47kQLXBMNxbwkFQ4i7PfL3cWSa9oXXB/DoOgHm0EA55W/iZT
	ntCLeFJ5xFJucrUNeP+8Dyw9lR7EYdVT9TZdjfmeFANkM4qU+Pfr8dfQe44JnExr
	xmbdlFgBLXho8NTZDXU/BrvZjO8ekv9i1Ns1rSJeMfJXSSGg6Axi2reX5IZdCAGK
	fA8nXDGdyE8oG8wt2wfJmYQoKyPqUAudO9ZHbcGoVG3yoGDxPXyg0e5Htkeut4hJ
	Bw==
Received: (qmail 1014582 invoked from network); 16 Dec 2026 11:58:24 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 11:58:24 +0100
X-UD-Smtp-Session: l3s3148p1@87BmJ75i1KYujnvj
Date: Wed, 16 Dec 2026 11:58:24 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H
 support
Message-ID: <ayJu0HlZcpP6bh00@shikoro>
References: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
 <20261207091127.6862-5-wsa+renesas@sang-engineering.com>
 <axcppgdTG2jMV-TD@shikoro>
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
In-Reply-To: <axcppgdTG2jMV-TD@shikoro>

On Mon, Dec 07, 2026 at 10:48:22PM +0100, Wolfram Sang wrote:
> On Mon, Dec 07, 2026 at 10:11:28AM +0100, Wolfram Sang wrote:
> > And with it, the family compatible for the Gen5 family.
> > 
> > Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> 
> Please do not apply yet. I had a misunderstanding and Geert and I are
> still discussing if we need to add a second reset here.

v3 with second reset is coming up.

