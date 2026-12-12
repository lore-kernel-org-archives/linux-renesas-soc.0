Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073390;
	b=K5P/MTyKnW7AidyCRctquqIqo+R/4I3z46cvbtbcsjTO8xL95bkSnrD8F1FwDg34B8tG
	 dvSVZ7BdI5njLwaNDzP8a3PXJTGi8EgLdFWJjInRtRoDQMZykCl24WagTXlyw6YAjmmIl
	 L9cSemZAIyLvUKg+LhtiLNbsWZCJIp5aKZ/sKfM4Y3QBkQG563aqxykUS9AErnf/xOWuf
	 uSY/7jSbhokk95WrrPZaTcLyPblTdfx0e96P/S4VOs9GKo2YKoSYAr/tMslnzEQ4cU5Xm
	 FDYygly0yRakj3cpq3vhRrn7WZsU4BlzrLiLCoUi9R9uaILZlAZvnOqVz4Us7YnzyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KGrMNci/0JyjqJX+EDmADwQ2kHvjMXbK8VVZwcIFTsA=;
	b=217aZh0PCl+TzEmwqe8TZ8l4Fa1dsx0M+KsbklkgNuqUTrM3HNbwDMjsYpi4kJZbHlmq
	 1zQo2po8jBDLN0as+5aguUbyQN2c+Mx4m2naaJcfIfq9QU8NZZtOgZ1vf04JxX7O5+MXS
	 j2+7MlN1C0Cyn7Qx3Z6iUu9v3+IL1E7ptdUNu+to+PRB9BJQebIrrVepUbCpni9Atlg8B
	 auenbXSuJVaC/YVEtkUvob6eSP8F9r8W4gbvizeJtaco1USN9+D8TEiPod0nADo2REfaN
	 eGW8ITsYRc1zzbQLqP3Yrik5jHndhbpi2k5IrwjlTECGleGYpPBFY/Tt2Le9VbTf4bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cogentembedded.com;
	spf=pass smtp.mailfrom=cogentembedded.com;
	dkim=pass header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="naDwc/BY";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED743606A31D
	for <linux-renesas-soc@vger.kernel.org>; Sat, 12 Dec 2026 11:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED743606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=naDwc/BY
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9479775e9.1
        for <linux-renesas-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cogentembedded-com.20260707.gappssmtp.com; s=20260707; t=1797073388; x=1797678188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGrMNci/0JyjqJX+EDmADwQ2kHvjMXbK8VVZwcIFTsA=;
        b=naDwc/BYbriDCiiy57P0aTHaUAxZ1j+LH9kqN+lkSYzzTjB5TC/fEiB7l1GP/Njz0M
         U/FTfZ/kV8VQCerueGq9Tbh7wGCoTfh8hOD5qj9hWI/caWNK2w7mD9gFkgKIFXj46U0I
         0Xh/h8kEhuOn7Hwywn/qec8UzWUikWBfIY70BO4sGUhW6O+kyaNq/z4Ty1whVLYveoW7
         vVqtoWV2LOJ3MOFoKrl/r3KEZ/6v5cgNgcoIJ5Z1aRDyB2+LaX/emU34zhryIX8DUMfO
         oqVo7+ljQ//OcBMKVxSFzbSBCiv24smXn8Olm1tEUNZr61p5qoVn/vvVFOfNR6cTXYLO
         A1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073388; x=1797678188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGrMNci/0JyjqJX+EDmADwQ2kHvjMXbK8VVZwcIFTsA=;
        b=Kw0zA8keVL3g5rD1hNVTC1LXB9XCV+OOSpPy7lu5I1lYqLHuY+Qnyi5eW8+KVDqB6M
         uj/F8Kz7S0JyD4ZZI0x6OXUisEo7tpqO2hlioW+H78UjyrgNlwC/hXmPm0Z+1K+rKbeg
         HYUTTNPrvM5Keh1ZkiJvmZupfPo1WflKifDTdlvWKBLQQxn9Sx6UOwljQ+3uEOC2brlv
         RZ6uwCvdzdB2rECICj51POlKAtpPuVrMRub0lcFjJmeBjF5MsfzFc+XpBTdIAg48vdIO
         0H2nkeHK/qBjt1CSpDYu6+E75J+Ioyx6M/RDfkzSXu2DysHUWDDWg+Qh9RCQi46yqCWj
         vyPg==
X-Forwarded-Encrypted: i=1; AL+hErGvGUBbnGerQS9Uv2PXpH2YXBlUfPOcs6Yus8SwDWRJcHHxDVKh8zT7j1t8tz5xxi5p8hceE6SffjM4F5gn1Jee5Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9kKTqivlRCVGQtornzmCw359dwLk2ALTuM5J8wPk/qfrNlzLHc
	N4pZK1Dbu4yrwtnrcI2HcHkSELm8+nzInz/7mvLxC641DRiqQ6RVju4S7j9YzHWUaSjOVgi2rq3
	0CP+/
X-Gm-Gg: AZFdTZd+p/S0s0z5x+f2y8k9ys10bb/VTv2yoHfS/LQcEF38pXuZ8CWBrTmsO4459e2
	yWWg0l9lKSJz2RLuwBQEKShLc7qvkzkAdr8w9lHaXO6QrvJONKQAjiubGPtcB99J+s6g0ERc7w+
	QSaHhebpOD9yd9u2Mpd98CN5kYk9MJM9r1VzemlfTS1uuLIB08CVE5tDK56xqyWkoy6/8UWkxIG
	J/GDLdC1txx6W3Lj8LCt+KO6gru+73O9v27dcolXyP8oxDP/Nga7a3Jm+BtNvRijofym+AF0qf1
	DTZgn8w/GKb7GCRIegdGRCtxYMW0c3ECvIlXJiv23pA5wfK2/TW0eGpnV+HE85p40M4ei6bxLa2
	WG4xXsCbEwCC6ljquRjHA2M4Pztxw8/Yrk0Q0RsLTf+5x1LZOJplWWxBVN3csyq7kZybiFBCiad
	m6R14Mwus775pL1iTuZFCzqHv6kASpBm5+QQCfmr0iK8Gnzq9BgjNbwqbYxEvhPHs+ZiTDME44K
	VoDaqn49/W7DGjF6nGgMxPp+IcWnXoQhiXnNJmyNqvdXWouvYI8bmosc3L/6kLdy58D+wUV3D8v
	l4MVGQ7rThP9iaXfCrH74sW93jqZ83AU+0+zZSwYXrKWnIrBGIefeyjw
X-Received: by 2002:a05:600c:474e:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bc31c39734mr47101805e9.16.1797073388287;
        Sat, 12 Dec 2026 03:03:08 -0800 (PST)
Received: from ?IPV6:2a02:810a:130c:3600::608c? ([2a02:810a:130c:3600::608c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm86564695e9.6.2026.12.12.03.03.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 03:03:08 -0800 (PST)
Message-ID: <6053db6e-bd79-440e-a963-cb8d7df57047@cogentembedded.com>
Date: Sat, 12 Dec 2026 12:03:06 +0100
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
Subject: Re: [PATCH] media: rcar-jpu: free the IRQ before releasing m2m_dev
To: Hao Jiang <haojiang@stu.pku.edu.cn>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211135143.2257865-1-haojiang@stu.pku.edu.cn>
Content-Language: en-US, ru-RU
From: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
In-Reply-To: <20261211135143.2257865-1-haojiang@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
> CONFIG_PROVE_LOCKING=y, using a stub platform device that supplies MMIO,
> IRQ and clock resources; only the test environment was modified and the
> rcar_jpu module under test was unmodified.  In the test environment only,
> the remove() window was widened with a kretprobe.  Without the patch the
> report reproduces in 3/3 runs on 7.4-rc6 and in 1/1 run on mainline; with
> the patch applied it does not appear in 2/2 runs, although the fake
> interrupt is still delivered inside the same removal window in every run.

The pattern of not explicitly unregistering interrupt handler looks to be massive over the drivers in 
the kernel. Indeed, interrupt handler registered via devm framework typically remains registered when 
device is being unregistered, resulting into windows with interrupt handler registered for devices no 
longer valid.

However, a properly written driver must ensure that the device being unregistered is no longer running.
And, for a device that is no longer running, interrupt handler can't be called. The call you are 
observing happened due to your test environment is creating a scenario that is not possible in practice.

Due to that, I won't ack your patch. I think it just pollutes the code for no valid reason.
Devm framework was once introduced to avoid exactly this sort of pollution.

If we indeed want to avoid interrupt handlers to remain registered over device unregister even in case 
when a real interrupt can't happen, then I believe we shall address this at core level and not at driver 
level.

Nikita
