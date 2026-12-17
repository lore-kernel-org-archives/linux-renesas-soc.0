Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532963;
	b=cgpjZLj7y3EYYZyLvYdUITpe9KarqmXjhC+eOz9NNqlka9JySPZqfjAlQsuD++qjlhqd
	 Jb3VS6TLoG0O4YSqnLqk5P6LcDaLPDtD9/wBGT6CyztARp3aw7We5xpBIabf35CElsWP2
	 Ga0RL1Nur0g2cxmA2kPnZr/eU6AzMfNz5QfRMWrWBM7KIiRoU9JSJcHsn8Zz+mQ+eFJ82
	 6hM0dzvLqTp0m/ny5zKCx1OBnAYnSDvwa9m/4zJbRkrob73ja2GTZgWA+T/KlxXPLGzem
	 dVP51gaPXtXCe1GXWj3XDHe/rfnhSUJPrhmnJQLcyJN/5NkQDWivtwP6Wt9Ddfx8rPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532963;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=CjiVLGaWTsbHmQeZWDBbWpqEiQeAiCByT8I4LhwBSkk=;
	b=IoQLbFshk/eId0Mb1Pz1kcfJxdqdmisiM4GgcCj+R20nzPlUsBrV/AX6GoaHT+tRveE7
	 mFwjxoVDzYWWreJcyYmKrbtkgNpfJD1RIna9XGM3H3p7HgA8Em7PuNxyC8EepIFV9nzcH
	 2DCyOGBdS26fDHdBCAnnxE2ggZemnu46btfE0uhnLfK14sZuXL7Sq7jkNDij0sAIIRzSc
	 D4oY8yua3w+21imdXBNiudopy0YEcYDLHbsCYL9gzLL6puIAhuTsfR+LhwYJokGfFJAYx
	 HPkH6kINKUXBy6ZM+caLzIPo0OY36HX6ml/gJqFfr0z0PlCldUy9O+3Ugcj9dWLpa3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dLzpp67Q;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kRrzHb6H;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDF0606A329
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 18:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFDF0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dLzpp67Q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kRrzHb6H
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 0C24A1380A32
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 13:42:41 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 13:42:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797532955;
	 x=1797536555; bh=CjiVLGaWTsbHmQeZWDBbWpqEiQeAiCByT8I4LhwBSkk=; b=
	dLzpp67QA9IFqTPmuq/p9wboVg6tWvjabJ5VBm2tXUdppfzh9IsbLwDl3HU4YVi2
	sStnxMJYlcm9C4SHJXVVuxOUfqcjkXq/OxwRiT85LkKErS+l0fvtbwx6yDZtmaON
	KiFcGnu2Va5h5+XnElc718IOQxNLQ3SpJm3SmY63brV+QgNw7fl09aK7+qN5TL0v
	Sg+74S7fN7MW2Cxnv8AxhnnMOVDDF6an7C/Hh/stfwJzxE9P37NIfOMpo33mMmfE
	x0U+xcp+PZ7QVkCdd8sGAJwYnWO0TvfTwllhhWDGaNmoqdzN7Jgjx4Od0vJn5/yr
	CPqX8mCFb/tdlEwZ3Zym1g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797532955; x=
	1797536555; bh=CjiVLGaWTsbHmQeZWDBbWpqEiQeAiCByT8I4LhwBSkk=; b=k
	RrzHb6HgsQYoLw3n03/cHJDJJJqHe11K6wpVics0fdR8PecF/GcCKfjvDmNKT8AG
	RK/HSwYDZmC+6PA2/4MMMSFroPDEw0r6tX0456llqk/oGDWjXpnohpk+UUTrUW9z
	+hRFTV86ehsGvfBgXDDYzc6mTNwiX+6RaZYgHBgv4/qOh2gstQ4kIO1YwWS5FioW
	mWN0wAvS1SzaO7eyVOqDDNkQUPzLmeUzkfgzboQm1dI2gOjfEJGNR+lpkTqhOOSi
	LKYivoRcgtD564xvZ0aotZbsXrfrjx/ZKsfYXiA01YH1g0/96UJ+JReeu75N0hng
	OFE5vVGXxTToMqxqGeF1w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797532955; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:lwfjF6tc9n2BkIME3S5G+hbQSS3lhKwCA4xIpYrDd4xeh8H
	+9epkaM/D/yjPTcSJKoqc6HX7y5Si/+Fwe3ycKpaQSTpiB3Swl6fnRKNPAP8nO8H
	rXDN5YqHGDSKtLEvebu8hX4pf0+/cuG55sLSyTyZIqalYgObLOpRN4z4kMpD12VS
	DaaNkHdmSf2jb3D4h7ewI8nN0zpk+Wflkt2g4T8nd4ZTVUwoatft9pVMOsiyT201
	tTBnX5RhgSWBYFvsEAPJXtqA6JwcKkYjaURFbkn86qFK10yYDP6olqZJk1NERSOU
	ls+3bzeKBlKCZk5okA6KqJc8VHY7OofscBfZErw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Ou2Qn9dU9hFMeMT4fE5ZiV73nvu5AR/WdKrBxcl3Ud8=:EMfR8z55fDBz3gqklPj2iAgi2XfEPfrODvKMxXVD0qE=;
X-ME-Sender: <xms:GC0kaw8WxStv6n_C9LAasud7dDZdv4QL1A6DTkBcSXWiRfNQkJpX3A>
    <xme:GC0kaziyHujJusZlp1zjZDwzEj0DdSC8A-Koyty4OarUpadnUuEuI337rh6zEyeQ7
    vvAoeKossMPOs4KFZJzJ-WikWOBLB9VL58L5HHaH_ZLeNITRFHfgLU>
X-ME-Proxy-Cause: dmFkZTGZasUghRluUwq1iEq6jYUj+9iwdjMJXiHS6JOnczZdpJxQwnWzPR7XM6zj/HuBOF
    oN1mGeWxsvJkXV1sEn08cKq+miU1yme2zXyyIejdxwc0ywqvWb+5+vNEpdGf6SyWAOb/AC
    c67boz9jhU2Z7cArqN5yLHgso68OWmEbMZRQVvPoyog/VG7Udd36AxYimqHFq9+EfSn441
    kTZKDF1nj8VquNkH2+o54vvz3iM1rkntvEPDqGRcDZ9ChFeLw09U8AWslIbkEWprjGCwOg
    9kgUUMBEjwoJpGt2nbwYsUvfkcfsBHWznwwxgSFhMHrYQb0OTZfQapfbcyquAT3Gr1FdFy
    8/pGDQ/+UAXUjNUonWS3tMrS3+d9wncK4ewnpJXHnaV1ftEsG2K+9T7C1WIpgJU8TRtoa2
    bSHV/eqGihSsGIqsTqlEDkCTj+/wbzvhwqXIZ5QxMQzeS57C/kDFk9BNso02NyxqXLxKgd
    rVxenTbQvVgzZHeA7MPq38s5I5jo2cKi09C7lMOoFpCaPN4bSsFCSylulsV/el577G0KrN
    F1B/FsWI1UZFXIZEuGr2zu33W8ufPl14Vv+Tm19Fpt0w9EotIcxeyVw7YFjuA39oLc0fA6
    7FQ0jW5YZ2wfrUaUhqn7NfneKH7iLPP1eLT+YCW3lINl1ZuHm94/8QOZ/ANQ
X-ME-Proxy: <xmx:Gi0kawO1mTdnh9OZi0dZFdJJYzNI2QpAjlpr0cB1zydQ5878qlLyTg>
    <xmx:Gi0kazVEt36dRJ6_eHR3Pt9RD4GudYuLn1KP5C99-xwlZbKpmagYWA>
    <xmx:Gi0ka7s557QRxxkLAyClWx2rse3TmT25MKTIo3Mow5efvxW9f-oTtw>
    <xmx:Gi0ka22r6q2tY036Ff7-ybcJ2RY2kszPhwgGFWhVq--MGguYq9P0VA>
    <xmx:Gy0ka3Xn7ik-P-LovGcm-iPxz1Zjra09l36WbUcZGCcF31Jfq3bimMj9>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1CF3CF8009C; Thu, 17 Dec 2026 13:42:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: APN8NE9fMq4R
Date: Thu, 17 Dec 2026 19:42:11 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>
Message-Id: <e1c10d98-2828-4fee-a48b-51984023c4b9@app.fastmail.com>
In-Reply-To: <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
Subject: Re: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Sat, Dec 5, 2026, at 17:56, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Document the serial communication interface (RSCI) found on the Renesas
> RZ/T2N (R9A07G076) SoC.

Thanks for your patch!

> The RSCI IP on RZ/T2N is similar to that on RZ/T2H (R9A09G077), but its
> serial clock (SCK) is not a fixed bus clock. It is fed by a CPG mux that

s/SCK/PCLKSCIn/

> selects between the PLL1/PLL4 dividers and an external clock input. Since

The RZ/T2H serial clock is also fed by a mux, but that mux lacks the
external clock input (SCIEXTCLK), and only selects among PLL1/PLL4
dividers (4 dividers instead of 3).  On both SoCs, the mux is part of
the CPG, i.e. external to the SCI.

> the clock topology and the resulting clock handling differ from RZ/T2H,
> add a separate compatible instead of reusing the RZ/T2H one.

Comparing the SCI chapters of RZ/T2N and RZ/T2H, I see no
differences in the SCI block itself.  Hence I think you should list
renesas,r9a09g077-rsci as a fallback...

> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

> index 85ebb3056066..4fc9a7b0a9e8 100644
> --- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> +++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> @@ -14,6 +14,7 @@ properties:
>    compatible:
>      oneOf:
>        - enum:
> +          - renesas,r9a07g076-rsci # RZ/T2N

... hence  this compatible value should be added to the RZ/N2H and
RZ/T2H block below...

>            - renesas,r9a08g046-rsci # RZ/G3L
>            - renesas,r9a09g047-rsci # RZ/G3E
>            - renesas,r9a09g077-rsci # RZ/T2H


> @@ -102,7 +103,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: renesas,r9a09g077-rsci
> +            enum:
> +              - renesas,r9a07g076-rsci
> +              - renesas,r9a09g077-rsci

... and this part can be dropped.

>      then:
>        properties:
>          interrupts:

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
