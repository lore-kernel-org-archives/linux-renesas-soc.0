Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009948;
	b=pSzrcOyvX2cy6FEW+an+PhBxnPb+nE0rUxmjFYZ39wBk/YZdgxM1QA4FBA67SCoWOh+x
	 A1U+ZPAee2zZmXUaaXu/g9MfmpbUWvsO0p9xGWnBKxHit9DXznQb2yLjGc1FtM+GA7TSo
	 brjbeukDuakBJSRx14rtuVljUL2XcPPqW0jN3AhghB//D2VLwpc4k34dYUvp/UCo9ZI+g
	 BcaOJPzB4j0r7kEiViXOjb2ASnwq8TlPap6OqH3Q4Zmzp9vOkpKEwtIM6lSUhZKEeJbpW
	 yldqX9YHrC9jJFWrUae90Q0G+Ih95vVdhPJNiYh0mLaxjfppGug+Ykp4X3JI1UmXqHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hQ4mqLaABNetpyW0I5LITkqIuEjjo9V8RbYDhYtBgmo=;
	b=0EmTqPnCjr6Es7gRvbCjIbam/Wod0bsqZNL7brI/2GTdJ/ckj24x8VS1iJJf4mxfxcvA
	 g7ZRdlrBWqNpQWyp/yaxHWCRnsbwOCHIU+twykkEEtHjjhMaQF6rIH2V/EOGjMCewlYlM
	 1eY7tEw5XhQzmMhuomd2mTjxblpQP2XgywRAxx1ejHarLOP8D5w0z86YT/O9lG+M9BE7/
	 o6H9iaYf4RDBXYJMyLASUz6hTK5DDczmiidwX2xzKqFwY/rc0orPgTxBXRmMrBnQMAl+0
	 BhdO7eE1C7moa132vXtsu2Q/BfXw4K0JjwnOEV32MYjT5bXofnXtW6bvkIXYu56WzlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=PCA0Hcaf;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10F1606A31A
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 07:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D10F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=PCA0Hcaf
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso11023825e9.0
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 23:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798009946; x=1798614746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQ4mqLaABNetpyW0I5LITkqIuEjjo9V8RbYDhYtBgmo=;
        b=PCA0HcafMl1tGqs9nE5zqAJ/rDW/i6QtgrI5/82FgUl2Jl8Zbawu9HYw+GcqxGUsRg
         jYL/XKPIwYRvzCSp8PVE2N+WDI9IPy5rbZiNsixHsItZnhLBOKYE459BzcD4aaVGAxfG
         IL6WiVzNnSZrcEdrmECFWX0xiaDtIWL4+gMY+14dSDBp51kxDFRLskonVJNqHIdpOjcS
         Ek73d9mrxAFT8qe2os0dBjjwYu6el8bt6MIPrRDf/O/G2HtnS3N6zV3e8i/VfYUXY7KN
         EiDIKtY6IeDJL4uyu/RWSGkNt/qqddFzswAUItimDPXB+DpsfZD6xzYpHheivYYK4KzV
         XOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009946; x=1798614746;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQ4mqLaABNetpyW0I5LITkqIuEjjo9V8RbYDhYtBgmo=;
        b=HqSI+v1eO3dQquy+UmWU8495bWhu+rYyGpxEQhPhgN7AXzkYRsciex+VDrbx+H268h
         8HdK3mhnRImCJeC5q8eYY5LNHOpQNlD/BJtnErq6df31YueKhyn2ABnBtNVeeF/xwPiM
         9axj3v9YiO+L0Hd0OzUphEcbagreWG8QL8xKrEQ5wsuayeDT6KDTAvqJ6ZWoD49v0ZO9
         CW0o4JZjSSXXD59UNEvq+bUuhXpEJzoobzoXEqvADu+uhs2BXb8x/l9e455xikTV+Dav
         doj+tei7he4U0USbsGIGHAwDcAwSPQk5HBSuDM+xNrAcn+R/H8M5j39txAf8b2cyEEyW
         ADEA==
X-Gm-Message-State: AB4q+uFM6lK7KoGhR5g5jyknvRCF2HTi0+vQt7WnH9hd3SqhcOEk9ZwT
	+A5MSheNK+i3Qp+z6BxrjpWVKfQu2oZOLzZ7W1e7gPmLVBFXoh7wOO1Hva5suE/EjpY=
X-Gm-Gg: AZFdTZcy2Vs1X84hbkDCLgxVB5gIMsW1/pQ0TV6BO6Zq1z/hkV6NCfnzeIPEb7vVI13
	NihaS78X7tlvjuuyABD62whFNygld+SeQDAUDvhUItg9/If/gps5NY/tttzYNmmLQUyN9iJboQJ
	hicP8itfySsJIT0xggx3o00iGNUYot+rWyB4u24f2UjeL5pM4XYMONq3rh2ImVf0yjjoyT2Gm+a
	I7u3pT2g5j0Bp7gVGtHh0O3KLqTX8U/6hzx9Yg+tncro7WYx5NJLpPaFZac1wSdmRFqRrSXz+Po
	dTtMZd21rhf8M8Xy+hzkBR4C2tRyx3Ejf0GUtjemWAY4ortyNCRhdP+fX8KSo2524DAtKDHv8Z+
	2T6vCb/IDrMWPL5UJS0GzdftFABrZzOvuR0JN491G/3C6DbsKWGfOlPYrqOscNbTqUbu6UTrzY8
	fbAi4PSu+w+A0PQdXM4tGx1+RXAnYcBQzU8xdjr8eaCgcqH/deFcEO/ep6qItKzMCHG377VKdDB
	i/ja/nIov8kaQoscy7aksfa/D2rlTtS53JTyHAMy4eohkKYpczaavN5UivVhbl3ffjWfn4GCeUl
	8Edjrnql5CaW670ITsqTOdj+hQmzbgcGkqtV1GL61uUew7JYlbmoKvwxuQ==
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr77753375e9.9.1798009946172;
        Tue, 22 Dec 2026 23:12:26 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm290003725e9.15.2026.12.22.23.12.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 23:12:25 -0800 (PST)
Message-ID: <d32245ba-c83d-4bf1-9c9a-b126cec301c9@tuxon.dev>
Date: Wed, 23 Dec 2026 09:12:24 +0200
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] clk: renesas: rzg2l-cpg: MSTOP adjustments
To: Claudiu Beznea <claudiu.beznea@kernel.org>, geert+renesas@glider.be,
 sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
References: <20261204094532.1052522-1-claudiu.beznea@kernel.org>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261204094532.1052522-1-claudiu.beznea@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

Gentle ping.

A PCIe fix [1] also depends on patch 1/2 from this series now.

Thank you,
Claudiu

[1] https://lore.kernel.org/all/sashiko-outbox-257430@kernel.org


On 12/4/26 11:45, Claudiu Beznea wrote:
> From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> 
> Hi,
> 
> This series adds two patches for the RZ/G2L CPG driver:
> - patch 1/2 fixes the MSTOP state restore when resuming
> - patch 2/2 skips restoring the MSTOP and reset settings when resuming
>    from a suspend that did not go through the firmware (e.g. s2idle),
>    as the CPG state is preserved in that case
> 
> Please let me know your feedback.
> 
> Thank you,
> Claudiu
> 
> Changes in v2:
> - added patch "clk: renesas: rzg2l-cpg: Do not set MSTOP to standby on
>    resume if in use"
> - adjusted the description for patch 2/2
> 
> Claudiu Beznea (2):
>    clk: renesas: rzg2l-cpg: Do not set MSTOP to standby on resume if in
>      use
>    clk: renesas: rzg2l-cpg: Skip resets and MSTOP restore on s2idle
>      resume
> 
>   drivers/clk/renesas/rzg2l-cpg.c | 12 +++++++++---
>   1 file changed, 9 insertions(+), 3 deletions(-)
> 

