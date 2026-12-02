Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206911;
	b=2SxiH9uyFaKkfcKoyiEKAuZOpcwOlOB8E/2NbejQI27oUBce7ieSwhTEouS8Bz94biC/
	 rumFXKfh/qxB1r7reRX9j7DubgonM25ZbdnjbaqMS+2kKA+cM6C+N/u3O0GMMHyoIJabC
	 75+TBA1OdqJFIl7ssUhtLlCa6rFV1N0/VMulBE+nzCeWc3EZgzt0E9QEva537rw0fek6A
	 MH2L25ictXUF6tOcKYatYJK359gZfmfkRr6eOya21mxActmTUNqP1X0YPDwoLqTdyNoyS
	 4iLDi5Si8R4O/7POFIhQ8UgjogYmSWkIxocpwALRua6JN8X4QRtT62ds3ckJuYiJYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MsZAqv8++J/gUsHpUybuu45lSpPUaNInQcKwOZnsMEk=;
	b=LrMKov2siFuuOkBahaXjsOPwLiybv3n9P/OnuIyQhQ7DqBfelBXkRScEINoLg7Nq++5+
	 OlijiKOPfaCg2tRQBipJAbn+S8rvC2l6pT8Mm+DcUN7Z7/9fnZ2f5NLyTSkZdi/pyWcur
	 SIiB4lv8XiVNksWzC5siOYuhTmE4rBLyxXdUSA4ZbhAFDrMBPaZTkwEYPYg6fVBjtrxul
	 MVqHLgSjXjlE1wOQ9uSqK0/YrAsDu2T3BWTh7ClUmoDifqeoMM5HBh57QF7d36p7EO2u3
	 JrJcLpAnLvg+xuD54hTQqAWDd5Io9jw3pGThdVssG1mMBa8gyCGizAne1ADoKN+0VEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=MDC2Ubn8;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4F1606A32A
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 10:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4F1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=MDC2Ubn8
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so77821205e9.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 02:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796206909; x=1796811709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsZAqv8++J/gUsHpUybuu45lSpPUaNInQcKwOZnsMEk=;
        b=MDC2Ubn8RHEuxUwMOrYO5kg633q+Vhh/f3zHAA3DnMAy4HrVhp8wuPrcCwq7Uix83T
         2dOR3Ieebhd8fp7oXU/vIVGTZJI8tHEweuBpeop6GOTKQq7CKxj8asdbVpG7d6ixMrv3
         lwo23fu1FCps5R/5OZH4/SoHOlPbn/o6hw+ESC4+fFHTKzEDZaO3q8Dud+5F3nLiI3sc
         s9th7bOAP7vd6Ihs7B7+P/Wv76REIJcZWRbApwEpuxQEy74+UiYoj5ACQzMU+TzvPle7
         f6799IIjm+aKldvuJeFgLq06OLXzlFh3VienjH2rNZ/Crea55YZpaNTWdBhJKIQWaljx
         sMwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206909; x=1796811709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsZAqv8++J/gUsHpUybuu45lSpPUaNInQcKwOZnsMEk=;
        b=tRjL/XihzHwXBRa36txIpcdF4Lzo6jtIgGH7mNx7sDEbXQmXPFAI+9OYl4b6XGBANg
         x8EpzeMhmfGArhyuqa0giHoqnlABNMuOK+uklXkhGHm+qqftpi+bJkNKs89rIyqwK084
         PzPvhbyRtbEbwOcjpL3MTa84zIvbo9I/W9eF8q1hRLClT1+Tzf1EFwkTr3pzV32cLUHz
         KDGNEAivHf7lEU+FbccXp2QTa0WiFWUs3EVXLvZudnEhoqWpj6H6WJHRUVkY9YR59pYJ
         v1mqHi0agiLCSZf5ZY92DUmxKuwwpsKP5oOA2t8yrIWyVHEuuO3tLTv03WGso+m+fsjq
         eRgw==
X-Forwarded-Encrypted: i=1; AL+hErEKYfO+3mDM88zK0WDnMNPGyRRvMvIFjQ6p1V3CUk/WsemdW2Ay3xYn7zU8vcsP5a8ZpHtepJDY398wT3ZRjkoFmw==@vger.kernel.org
X-Gm-Message-State: APuU4Z82q+ydjop+qcgaMZpl41dxA4oaB/zqIlMYfVsixMllrS28O2j6
	ywSvXNK2QIk3i1m5yaP6+8CmXlfKFb1mBhD8ysA+2Bb781LhU5MSZtBsW8aZYz2OyDg=
X-Gm-Gg: AZFdTZdmhcQ6iYp2gTXgSXDx2AUxYGtJQ3elDebXY0LvRmmbftCOvQ8GS/J7CYc+sdN
	733cqQ9Lokh5zOrV0SmR7F+Ic3fTPmHz7Ak8VpOero+dW8uBWWi6m1mFQAjnF9go786Ytb/yjK7
	vKNRwmrh7uQn0Vw5YZuMs0l4ofNpR990gBZPqsRDrKDQoAztq+72i/s1+PTIaF3UeqWFIPgs8WC
	sNLsyJqXNIijJkP7BzJsplsiJGctsX3292+rXWhRXmt0c+QvqduWOzxA5A5TnCrk9O710HYq+OA
	16y1HhYLt2lVqBqgV4M8zKdFhcJomVIeqMwKYlJeHqUKrbW3CHIpcTVp93e6BbB9uaxckYtb+l1
	B1+YLhwzXuT4iFbGiKDcKD6JU2gEnWQB/643/rqtSynar2cUsIaxs2xbD1QNzBvpX6VVW4sjqvQ
	QqTg/7vzJHux8HoNbquVeXcnrNUpY/h1RYIh/74+e/Cwfoq0gA+lzw+RWKWNAkZQdisbEkCZ0XV
	6qZ5FJEuIwSRJd7PmNWBR7/VMIMR0w9BpNOFAiK0QZDZDZYt7bj47I6vqKCrVFLdZ2rrXzL4Iw2
	afU8ytxSJHUYHE3A1jtxA5+SGSPAAw4+5BA145C7hj+CEKJe2l8aJpGX
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bb8881099cmr748768165e9.12.1796206908678;
        Wed, 02 Dec 2026 02:21:48 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1470472875e9.11.2026.12.02.02.21.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:21:48 -0800 (PST)
Message-ID: <5b0fdcb1-aaf1-4b1a-a774-99fc9d403b5a@tuxon.dev>
Date: Wed, 2 Dec 2026 12:21:46 +0200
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
Subject: Re: [PATCH v2 1/7] i3c: renesas: Fix zero I2C SCL rate on pure I3C
 buses
To: Diogo Ivo <diogo.ivo.sx@renesas.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, stable@vger.kernel.org
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com>
 <20261026-divo-ssgrlpcsrc-2966-i3c-v2-1-2e76b87209bb@renesas.com>
 <bd8014fe-6a77-445d-b73d-e87404638593@tuxon.dev>
 <d132b7e9-ead1-4f6b-a3c2-7240b89156ae@renesas.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <d132b7e9-ead1-4f6b-a3c2-7240b89156ae@renesas.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi, Diogo,

On 11/27/26 15:51, Diogo Ivo wrote:
> On 11/27/2026 10:12 AM, claudiu beznea wrote:
>> Hi, Diogo,
>>
>> On 10/26/26 13:35, Diogo Ivo wrote:
>>> On a pure I3C bus there are no I2C devices, so the I3C core leaves
>>> bus->scl_rate.i2c at zero if i2c-scl-hz is not specified in DT.
>>> Deriving i2c_total_ticks from that zero rate programs a zero-width
>>> open-drain SCL into the STDBR open-drain fields, which are still used
>>> in pure I3C mode for example in DAA.
>>>
>>> Fall back to the 1 MHz FM+ limit instead, the fastest rate an I2C
>>> device could have, so that a sane open-drain timing is programmed.
>>>
>>> Fixes: d028219a9f14 ("i3c: master: Add basic driver for the Renesas I3C 
>>> controller")
>>> Cc: stable@vger.kernel.org
>>> Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
>>> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
>>> ---
>>> Changes in v2:
>>>   - Substituted if/else with ternary operator
>>>   - Picked up R-b from Wolfram Sang
>>> ---
>>>   drivers/i3c/master/renesas-i3c.c | 10 +++++++++-
>>>   1 file changed, 9 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/ renesas- 
>>> i3c.c
>>> index 8b264f72e55c..78d0a2c4a19e 100644
>>> --- a/drivers/i3c/master/renesas-i3c.c
>>> +++ b/drivers/i3c/master/renesas-i3c.c
>>> @@ -579,7 +579,15 @@ static int renesas_i3c_bus_init(struct 
>>> i3c_master_controller *m)
>>>       if (!i3c->rate)
>>>           return -EINVAL;
>>> -    i2c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i2c);
>>> +    /*
>>> +     * A pure I3C bus has no I2C devices, so the I3C core leaves
>>> +     * scl_rate.i2c at zero if not explicitly defined in DT. The
>>> +     * open-drain SCL fields of STDBR, which are used for the DAA
>>> +     * pending read, are derived from it though, so fall back to
>>> +     * the 1 MHz FM+ limit instead of programming a zero-width clock.
>>> +     */
>>> +    i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
>>> +                       bus->scl_rate.i2c ?: I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE);
>>
>> The manual (at lest the RZ/G3S, Rev.1.30) mentions on the documentation of 
>> BFCTL.FMPE bit:
>>
>> Set this bit to 1 when using the transmission rate within a range up to 1 Mbps 
>> (Fast-mode Plus [Fm+]) of the I3C-bus specification. Set this bit to 0 when 
>> using the transmission rate at other rates (up to 100 kbps [Sm], up to 400 kbps
>> [Fm]).
>>
>> In case the i2c_total_ticks = I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE should the 
>> BFCTL.FMPE bit also be set for the operation you mentioned? If so, maybe set 
>> the default to I3C_BUS_I2C_FM_SCL_MAX_RATE to avoid any further changes?
> 
> I checked the RZ/G3L manual Rev 1.00 and this same block about FMPE is there. 
> However, in that case shouldn't this be applied to the whole driver? For example 
> on a pure I3C bus with a bus speed of 12.5 MHz what
> this section says is that the bit should be enabled. I checked the driver and 
> neither the BFCTL register nor the FMPE bit in the register
> are defined, so if I understand this correctly the FMPE bit seems like
> something that should be addressed for the entire driver on a separate
> patch and here we can keep this speed, but please correct me if I am wrong.
You're right, it should be applied to the entire driver. I overlooked it. Sorry 
for the noise.

Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

