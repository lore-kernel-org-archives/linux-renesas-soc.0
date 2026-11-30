Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027504;
	b=wfUGU0YBiobEKJHZxd8zDSGXVtLAZdnamSpRqZ5cMYkjfPOgM6l2M+tH0RseQd2UelSW
	 lnHYUwC1m+oc8nvJF/jPhwR0h2ZbiF3HRaEKrTAIGugd5yBP8c0LlS8xdjZT0AXYgLBbq
	 8XCE+OCQmLZEh0K4eu/73/rUe9kQ7WBX2+d8UHjTs5a4X2A/u+fdZwhUEWu6wke2AKxfI
	 byDOhsDDf6ascqswpjEZi+fMFBkCAyIycmfcL/Gy74emgFZ+zOOszpNE/uoPaQJKFj6YX
	 7y5xOseH1vL6PgVM8uXJ+wLBucth/XaHF4nw9/aATqVQ7pagJr/eLJZjMVTxtJEP5MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027504;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ZZu2NM2n81KwSW4KXjh14A2pi9KUUO4Hq62EibX3AP8=;
	b=fnD7ZGFmnwPTTQvBOqHh41K1eMHPL1RojHOHiaDalSVjL6mbDzlzPp0HSleTZhwIDpWI
	 U+Cg2OiydyON2RjeXLi9jTahqho8gUVkMP9YykxqmqzbCoa+OWbGdfW0x2I3aNbXHJztl
	 fU+QCeEk4fS6pVRz/oT0RyErE+im2htvXy9JyHqdnDO04ngHQ+8yUuAJakBRssByBcPLl
	 hicLBItJuSJeKPjtJ19mDtRaMSo62xvtmpKi1wa2SNSwMmVjCbnQgIAIHt4jvMUb4i39D
	 T3WJmktN0QTrlcr8hypUUwFadWnrzabktoc4W4dgGNhLJ60XnVAuxuutFqhNU9ZEXzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=GstTM4mx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=tywJi1q3;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45094606A31C
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45094606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=GstTM4mx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=tywJi1q3
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 62910130345A
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 03:31:43 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 03:31:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796027501;
	 x=1796031101; bh=ZZu2NM2n81KwSW4KXjh14A2pi9KUUO4Hq62EibX3AP8=; b=
	GstTM4mxWVeXg4J6If5a73xve1YDOncBrsmwFPu9zckMFfYVXrKler89AebDBP9z
	oIt+6Ax9T1pQfGhKVPj/oYJm2gZfRxzEXLIJlXCl5ipgX0XDRrNhlJRHJDmbClMc
	GbvDpePiwjn3ibJe6rYSxaTQa5vr8oRdwIilhdRrqNx0IGKeJe/5UHee6dMXvCEx
	Qj7LL9DvN9jSvE6Ku8L3QIO/H+SlDpNhFIqVOJztwT+/58anWbnlo5Bh4tJgGL4j
	44YzLsyDHbdlyQRljCTa4c1vvuAnEEJitkZa+riE4P00i+jRPu5pGiGgDqlluAjT
	Pngb9MvNUzljT1n7E9he7A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796027501; x=
	1796031101; bh=ZZu2NM2n81KwSW4KXjh14A2pi9KUUO4Hq62EibX3AP8=; b=t
	ywJi1q3BGnQgCVOO93SL+Ph2U41srsOBiOhqlAnXpK8JUPK12X7GSPG+2rGcg9no
	pC+B/RMYFn41t/yVCBIkn2wGAoVBHXSGdd77AvJ4WYEmKVeBIP7qZQFT9vOhYisy
	UK2RJV42mWXADu+GsurVFeTa+b6bEjyn1uZGnowkNocuj66pjNV9JdCd9MDQ8oY0
	qdcSx8y6ggfJgHy5vaBUKulJM7q+xA+GNUKR/qk3nO6pcBOgJPLHmE1OM8877Z0g
	AaE8/VAxd2aP/2bhzR5f9ljbG+Wt+1nfj7gVvarG8X+2hOwEAViFxrJAoP/npfDM
	l7ekwAe7dhGd4pOrucHWg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796027501; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:mziTQl1sK4j8Ufub7IioEPdRa/AyWe5ASkNnKAh5vZFuOLm
	OcRquu6QPmqLqaWBKuivJ3Hs7rN88OT2cpWTLKREw4fYOx85zgWjEeXHZ++Vfd9a
	KcB4bpLY1IlYYY1rtbXjMXqA3u0fgWKIsnFx9y+Z4KbrWKdNyk8tkenPny80xr/c
	eM/zgEGzL3R9nOkkTyaKc9TwI9TeJViycZmw0iuQeQHS91531/D3/HnRaWQEyYJi
	MdGd70ZvUwcIxzZEs19GgUPUSNw8iGJ5dYtCWxT2jegG14VQ6Qo8Rj4TwKiP/DZS
	jUUcn2yYemh4xqXHM2QDZcETR0MHqSgqKaO6R1w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6YF80OYSVmzNzTh7uXSpDyyfinNe41T9fS13T1YpufE=:4vQfGWPbcYtbmJ0GFUf+dTh00xrbDnVAjeTcExgkHXw=;
X-ME-Sender: <xms:azQNa7-ZqaJ478hf6JhBug4xkQJXaXbJcMlLTZeVehU5CgGDbtrOOw>
    <xme:azQNayjk-tv4whU6tXCVFHMauhJ-rN5EF_tSajB36v3-ngoMylEAWq-CM4VsAlyEg
    wdYz7NEAFpBm3_aGzhjpkk6YDz4LZZIbF_dKNqOEJ9zQ0JMTzuwuA>
X-ME-Proxy-Cause: dmFkZTFHcN1Vb03YDpZ4LevKZwnUdlrFXWP4DzCLMv6VaxttKPAwsUI6h7VtBWG1rd+UNI
    K0PWIQ6GUntTagRHENg4eqYD4/v88qRhaiGLT3TvWoKjr0KbIa8S5fPm25GxEXan5JUTFw
    KOyl+RqnQAfczWlasAczfWMtQsrRcWyTWsnsZxg+U/U1zanyo3eC9WnFzk8CwF4L4fuFyk
    4PlTC5FQIlAExbdYfKVJKpd6Qk63Iwo1qtvqC8RcAsQ/KdxiXgEb6DpLhqekY/ZxJBV09A
    hSOrl5iptkYaJ7TUNNiXC07+KSJp7jIUPXYwSB+4koYbYHwZ3f54BssGhoj7FtjK3hBcP2
    OlIP4ndLl4tabiuas4+8HMrqjt1zFGD55TF8IWCGpJZHg55Moouk1Z9g4t2BtM2bksEqAV
    G68jjN8S+8WN8CLsAtN4cXBNna7JA76cfRkQuPKcrbfhVlE2BdIhPLIgfQ2uNLOUj1ufvu
    3lJkSvJN+Mr1Q7gxKbHZJBf0qUoAp86owHyP7WswN9w92l3lfONLEXzK/f74l2zWi6FJ4w
    iRtS+PCG5+7k0IixkdNiWtX3usNWx3MhB8a9aC1WCu2R+FdIV0Yi7fT4/Cz7qL03XKx4vM
    xqN8dCGuhJ68LpKfYppK36vqx5PI3R/Ailm5u78PlH37a4d1r5lGdiW4r6ng
X-ME-Proxy: <xmx:bDQNa3h3aqFoPpGHLmopGgTC4976pyS1bTs0tx83gWyk02Ch4VkZwQ>
    <xmx:bDQNa0Iv3J7Kix_6kKs-YtxYF4juZLo0JOXiJamIKgs5EFcmEQanzw>
    <xmx:bDQNa_B04LB9ejNek76oqzhIeEUDmdB5Af9sc6cLnzXSup-kllyvbQ>
    <xmx:bDQNa8gqEElg0RFIaFndc4LGPcWWwURMq9o4FYSMJnWT6kTIQSWbYw>
    <xmx:bTQNa0zcXpU4R0kotONJmlLzXtlcdBNOyYglTUT6uvDa23qH7L2gglwR>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 44D9BF800A1; Mon, 30 Nov 2026 03:31:39 -0500 (EST)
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
X-ThreadId: AIr3IR_M6Pog
Date: Mon, 30 Nov 2026 09:31:17 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Laurent Pinchart" <laurent.pinchart+renesas@ideasonboard.com>,
 dri-devel@lists.freedesktop.org
Cc: linux-renesas-soc@vger.kernel.org
Message-Id: <0d5533be-0ad8-481f-b206-9eac18b00c56@app.fastmail.com>
In-Reply-To: 
 <20261130073320.64363-1-laurent.pinchart+renesas@ideasonboard.com>
References: 
 <20261130073320.64363-1-laurent.pinchart+renesas@ideasonboard.com>
Subject: Re: [PATCH] MAINTAINERS: Retire Laurent Pinchart from shmobile-lcdc
 maintainership
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Laurent,

On Mon, Nov 30, 2026, at 08:33, Laurent Pinchart wrote:
> Geert has taken over shmobile-lcdc maintainership and I haven't worked
> on the driver for a while. Update MAINTAINERS to reflect this.

Thanks for your work during all these years!

> Signed-off-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Acked-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
