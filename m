Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825849;
	b=C5EI6jU9v/C3rauTsCFDcngbL5wl/T6Z5RE3R2o+Ysq5OQTxH9q2KUA3c9OlDS1tCyJe
	 ZPV6LUNl81+9Z/8ch0P8l8yQPkEkh5GB9Z7RwM2lrTfUaNRx0/I4aPVl4rhVoliEmATTa
	 cyIDAgXbEZgehqke/WlvSj/E3HB8pPiAfEcMDS/WsDkzlHQit2+tVr3BLvB5kBSC9Lr4G
	 hNTURWvqA/fKzjaxLh/oPg+TtWsZ0HOo7Cp4CbSP1pdaG5ITao+QopSqzirQomBAiSS07
	 DLebKzb5nGLXDb0LwJOvoOmL+634DZ2wutltXd5b4leL1EfrpWJ2OcJiNHUjpkLXA9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
	b=FoJQ4CezRK2pX6oD1VlUynLi2W7MEblQ3jmmm58DUPOb7pRDUrWqY3IQW6pjlJlrZxGU
	 jSkaeuFDo4X4IpTimC55cPyg3hNoHPtlmk9hNuP/SRoodvlFlBVjY9GfGW4EYNbxXgSgs
	 hg0H72I29Rmq42InN/mNYfeIPkxptz9CAJjUSY8XBVr3vEaU2LaZOeMas/Hqoa2VOsSUR
	 BXLPFh8zP24NzrJaOPcjV7Bvs9DDKsV0AV1oTFTqgRNBOgO4dmgLqkjlumIeeE5JeMqVq
	 a78R71OAaNn4noOkn40c2D86m8Ws6T8V7orp8q5OMX3M+gaDikfeYJsMxXaQlLKpInQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cogentembedded.com;
	spf=pass smtp.mailfrom=cogentembedded.com;
	dkim=pass header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OThJnsv+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB24A606A32D
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 14:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB24A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OThJnsv+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b467581b98so5796125e9.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 06:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cogentembedded-com.20260707.gappssmtp.com; s=20260707; t=1796825847; x=1797430647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
        b=OThJnsv+XpQajp7GsIBhXOjbG4aAflERUScezbtQ7Shi8kA5tiTbbZZoknOrmcl56P
         btrVdrkg2aH5JGEtAV7r8vMBn8anyUelkCWNgc42AT63+c345XvhHM61vGA/5isg/9wM
         WVajGU0S+0ilbpRuTuFP+4lnuKRD5RQuulVA9DRbV2xmIC76m4+W3ucp7zvGyckyv4jh
         jHP5H67skBk1IGD4uHrwjcM6RRtzEerP2/cFYM+X3DciDRBnx3nMLopmhXXHM8EWkz+f
         MY5pPYdJxfVdENKJJKggk6jrgg0JcnzRFvgBWhhpgD2LjK+sETyiPNvNNG//8dqJDTUO
         Hn9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825847; x=1797430647;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
        b=jW/IjzhTt8GYnchnYBfIirM5xuTOFR+aYpdorhQ11RkNFFwaJ07qPSLYm8Zl2QEBrR
         AczXtBwUa8ctT2WesLHukd4xu+o1Av4Nup3cPWTBHwtYeYHu+CxLHMZDc33ozVnHYTTB
         rTh8PHLaEHYYS81t1RZC5wkUBW8MbUYomVjo3SSQMRx6fEJQdYJPtGEpnwK0o00KKnfm
         JGmC21Heyzgxcj8NEJCou3cKvipyu6VyUMWEDUrIgvJa0XFrfVyTf9OhIvlGYAZH+Yz6
         UQhwN6/Au3483D23H23AhKv3QV0nvdOHLZN3//n+Hhg0T8MjWJvBlCkVlQu4dBzY5IPY
         LsIA==
X-Forwarded-Encrypted: i=1; AL+hErGwerL8Vrg5QEvWMB5312i3y3p4Q1cnV1clJPCjDvhkYVLx4WXvEEEiagsP/KiV72hP5M8CEU6vKwBWzXcUxKRtZg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+t1eGor8NC88k+DiSqE6J9rC/lcbAAT7iseBfJ6JFgtF6pfjKi
	g+J+3jkg/POaEcuNg2Zm7D5An0i8s8TvIQGG5vhcCkXdcqyobh0pd3EIM40gvKMDbyY=
X-Gm-Gg: AZFdTZcMKC6InS39dSMQkqnK81XIic3oY5XLqX26AHcEd8KS1Woer7KK0S8uyMQMmXh
	U4VpOupf9ZgSm5RajM9T49Ysq+IbLxbOJjhwUfLb1d6YFgzLzI1HcQmibcdxhJ0AgEI0DgWHIBj
	GkFFz/mfMD2Z2Lf5hYvn6NC0R7tWXhP8LHny6ev6vrmwM/6bxhVojTaJ4UNh2ZMS7XTsHgJD/pH
	4ofkCmiXRvDjEvN/dsFj3UNJ/UZQ1+Bv1KYamp5j+jxf6sCnwKYXZgKdEb5odWBV2+RD7bfAUIB
	jh5/RddPofWIu3e3t5EM3XxfzQuoSYOvkKrOZ/xFtLFOkGVunsGN2/8t0inHCbJNkpfggnWI6yn
	lzG2ph32c52nV9tHDk0Xgv8tiwupN1oZ2ViK/c/hspBSB2KS8iPd2/V+nR95mArTIUU9aJW839i
	VWww9C0xmQZNSxUR535A+hiowUFsvTPgFezA0OKJyNv6nvBtfwiXsgPc0OwOL90zgXsTwkITdff
	csPQmHBDxvGABfV7fD//2JdE/kpq1Gi3qmXwWeJwdSgsJ9ELNeWFtr7ttC+clxtAoIS6kGuxq/Y
	bj7z4+b9gS+xonalcWLPYtB3gztqha5qXFul7dceyCyEL/1opHbhgwvc
X-Received: by 2002:a05:600c:c4a7:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc0ed3913bmr54760485e9.31.1796825847019;
        Wed, 09 Dec 2026 06:17:27 -0800 (PST)
Received: from ?IPV6:2a02:810a:130c:3600::608c? ([2a02:810a:130c:3600::608c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm5333199f8f.19.2026.12.09.06.17.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:26 -0800 (PST)
Message-ID: <ed22c460-1c1d-4857-bd97-56074d41548c@cogentembedded.com>
Date: Wed, 9 Dec 2026 15:17:26 +0100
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
Subject: Re: [PATCH] media: rcar_jpu: set drvdata before
 video_register_device()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <12C0CD25-A3FF-4640-B928-81B633EB607E@stu.pku.edu.cn>
Content-Language: en-US, ru-RU
From: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
In-Reply-To: <12C0CD25-A3FF-4640-B928-81B633EB607E@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> Store the driver data on each video device right before it is
> registered, so that an open() always finds a set up jpu.  The rollback
> paths already unregister the devices in the right order; they need no
> other change.

Acked-By: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
