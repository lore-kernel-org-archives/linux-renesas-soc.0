Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061515;
	b=owCNvYnrAH2F6hh9J/hVSRSJOBHTKtRU9LPIQgWk6klYb8ZFL6BOceTU+sA0sRzCRwb6
	 ieOALE5SA6PHTdSXEDHJwZVulTpf2nU92PrNQ5fRD4/ojYk/wyJHScdX7/dtoXRZGEgGl
	 gxGoXYL4JHYIuZxEyns4xnRlxOC8kEvKV72l4sAhj7wVhG2/bsnlFaBPUG4bjbRrV5OAV
	 FpCkBTmZbie4hLDK4dbo84s+YqkcznH00cYReXdMn+4jK8OArBoC94hsbWJuU7gik6W5l
	 djdfwcOv3N6K6G99qnp9G0f8PvrrhgkaHhEYSl/NRly7E0EugFdLB6HXlbeIU/hycFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061515;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=g8NcpJTArSTwEjyxUPxXYJuiEa0kerPmIg+75/A1aYI=;
	b=UIfo0LRW7dLP86P8EzWuipX9eKpkaVVX/5U8Es17iCIhjKNFQR7FAeC4rWH2uV7x+EID
	 iF5Ih8egZ12VQat1/XYsVuEatPpveeQ/rV6QsBFszyfLV2YuzRQCBwNmg8JAzCeqplngG
	 RuBFQOgHqxvOmSLU8hvEfyXtdwl7l95L3YdUo51q8AsLRcOBd+3jJAfceLNkqbJvuYQ2/
	 DgRY7OM87KZRl7cJbsYREX3CUb1GlJfzVd8Q6585pBQupmAJLywR2U5od1zuw/g74wdeG
	 GbwMipdrPB7Saf360EYg8DUL4nYSAyqncvihhc+jIpsnwN+A/cO3acdbi3fTIKRNYkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxCKznXv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qc2nHCrQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8473606A332
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 17:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8473606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxCKznXv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qc2nHCrQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061513;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g8NcpJTArSTwEjyxUPxXYJuiEa0kerPmIg+75/A1aYI=;
	b=YxCKznXvfun1zS65nkyiaeLULGW9bH8IWuSRxjcxPxz0EG3ZQRuKY8fFyEcXjyEXwU14Fo
	JG4n+Ts8znM3pMNkwl40otBm8AA1rC8vf2fD6x0uaYFO/T1ap4JNav1BlgMPkbLsyiFAEJ
	vtYIuLot6FZL0UPZG2JAoYFLW0bSrrY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618--TgQ6BbPNnKbb2nCXQ_CLw-1; Mon, 30 Nov 2026 17:58:31 +0000
X-MC-Unique: -TgQ6BbPNnKbb2nCXQ_CLw-1
X-Mimecast-MFC-AGG-ID: -TgQ6BbPNnKbb2nCXQ_CLw_1796061510
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-49d70f45b22so6875578f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 09:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061510; x=1796666310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8NcpJTArSTwEjyxUPxXYJuiEa0kerPmIg+75/A1aYI=;
        b=Qc2nHCrQstzY5oF5iulgu3R3JBgE1cAjCn5DVq73VdTWVulKkqQHdVq9h8RFuAOjtG
         mKlN+HH06+qGEG5o/IhEzUi+/WnyGxVYBaQtEkJYEmB/3yYi9m8Nt0tpfdOhQ2jb1cwn
         ujS/g4m2TBAobLPCj9Wy221sgoePwzb4KlH5kR0agpaJ8ZYIs7oEMxKPliR13ainxsJ5
         sWWqzK8dVLHExQyLfb60AXQbjl3W2/qZ6zy6LVJEtgZxx2fAwGRBBfGYCe+wC9RznBqN
         TkSyraXGf5s1r+4PfFrwv+9bXYLi8YYZ2wADFEgNY5urg+jyV1i9Pnn/2MLXMw6Ad+Sk
         lPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061510; x=1796666310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8NcpJTArSTwEjyxUPxXYJuiEa0kerPmIg+75/A1aYI=;
        b=czbeXAj0pbL6oec/xDpBGTSXgHUexRXfhuhER8Nqx98MPiZTFHp+ot5aQSYGoqvyyB
         giErtk7Um8ZHvde5tK2kr1DbLtpMEyIe0fper4UFuLlWIcMsK3/5PHZF8mYThdu416FP
         c9ATjvyhHDSgoi24WTikNqoeyE9Q7swCAHPsyLgGHvVdmOAL+F89kLZ0ssS0dcMXK8O/
         8spAm5Wlnny5Z4EIWrNDsVUBnLAyfmRwKhVUCItAXGWbS6cAIG1XElogJU5yVVutU2/f
         8E+20DHdrRpsIo9cllMeSiQcZzJeYrucCU1YV/mMv71szJMquqQjBj6hso/JuTdXjzzE
         Mk2A==
X-Forwarded-Encrypted: i=1; AL+hErE174nYapy2fjgyfxCsgs+GsvhF81EIDDE1d37p2GlFrA9chfFAWnZPwmmYF3v+yPwDuECNKiCaRe3/BzLQU83SBA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+UllYmBN9oJvYWDyxp6N6/I0ScsZxoRys37u1JNk6MdpSJ/OTM
	VD+9FMSHqB+36QM5Xbhg9tjpWSpvW9zsDnqbKPt/J221Euifgcb4TBKcGsTD4yv1yi8g+PHx1Hy
	Zug8idi4xc0lGrGI2EV1/44QFojLtqfcBVxERN2FprTgdbvNLglRCVNaqc+bcGWwdpbpAPrsK
X-Gm-Gg: AZFdTZeDiV8PY/9N+Bj9qVq5UFsm5kKvKBawIIw7Q3pNMo/mzHhFg9qrTw48Ahj90Ug
	caYXmEa74T0ZE1HVxPNbKXiFTuDMeSgKhgv5iCvE2Lg9V7Hjfr1DqrpQRs46sukqKQh9h5V966w
	D3Tkf77CmDdRBat2k82YIXpvLDTuNkPQ424m5dFHg9RqMPddzZn+djZgJsCMD+32klfu1BuDpPq
	4BtfohXlCPIBwn1KbUs0l1QjeO86eb7lgKDnbeW7bRrL05T2zqk5a9PZQe62CbT3kNkb7c2xrjW
	vgR0dl7hWifnc6Y/4gRjNzcuMSBImZS1DXbiGH40Wbbv+jMbQjS5IGFGNenTr+baNS5Vl5o4Zs2
	685lgrabafdewn51YJim065pSQ4NcVF4k/7AajUiVHvJDclskQ4ky6omNO0ZzCWMRr2nFWwsArE
	94cBnA5YPHqA10d0k2P/ShsY0XS3Rkv4D2Yvvv0MGD7YT2
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bb8880c73emr710029075e9.21.1796061509921;
        Mon, 30 Nov 2026 09:58:29 -0800 (PST)
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bb8880c73emr710028615e9.21.1796061509545;
        Mon, 30 Nov 2026 09:58:29 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm1001954615e9.2.2026.11.30.09.58.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:58:29 -0800 (PST)
Message-ID: <4bcd6f8d-a48f-4db9-9a19-93e76ea27406@redhat.com>
Date: Mon, 30 Nov 2026 18:58:26 +0100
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
Subject: Re: [PATCH net v6 0/4] net: dsa: Fix various issues in rzn1-a5psw
 driver
To: Prabhakar <prabhakar.csengg@gmail.com>,
 =?UTF-8?B?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Ralph Siemsen <ralph.siemsen@linaro.org>, linux-renesas-soc@vger.kernel.org,
 netdev@vger.kernel.org, Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 Biju Das <biju.das.jz@bp.renesas.com>,
 Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 14:08, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> Hi all,
> 
> This series fixes several issues in the RZ/N1 Advanced 5-port Switch
> driver, including the LK_LEARNCOUNT write mode encoding, VLANTransmitted
> counter offset, MDIO clock divider calculation, and ensures the driver
> data is set in the probe function.
> 
> Note these fixes were part of series [0] as suggested by the reviewers
> sending this series to net instead of net-next and has been marked as v6.
> 
> [0] https://lore.kernel.org/all/20261120002549.1908299-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
IMO no patch in this series is net worthy, even less stable worthy:
minor issues, broken from the first revision. We are deep in the
release cycle only most critical stuff lands in 'net'.

Applying to net-next with stable tag stripped.

/P
