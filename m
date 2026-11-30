Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025314;
	b=C1llcagWqcgEl/cPfxfHnwxE7FIKSftMUFn3rbhObiW5aRvDqLvnFXyEUKCP4OTux7Lq
	 m+78LJIhqCodY+OrQ/oU1nikmHaAw+Z5wh4yec2Y3QHeDoYLOFxEHF1dnCdSFugqnMdCG
	 MvbY/0NH29KCqOnrRDqJ8lxS0k62Z6sqRbK0FQbVbqGuXQ9/VxK2J6xiERy0YkmQEm8eH
	 wXwEYY9FXG10m+zlZF+flQgOGR3FULwaEEDigCx1UAyWLjUj8yWCjAWEj6Dhrg4+9Rv5G
	 2A5iy9VqUF210M27Qn/C2f2JfheRHr6ELYCBGj01MchHQPlvgNoQLxPNyNVGeVN+axw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OfI17SllQacIVJYxV+j7ZwXMZsC16PRyEwpCQgFlGSg=;
	b=WysVoV0olGYidKGN1E1Phz9OSMFlFt2rCvmE5/4Awwzltnyezre3Vof5LipEKuA92GV0
	 AtnSMtSK+M00LTJ+LwxxvJQ4X56c06aeBs1BqjSzddBsYbPQ3oAEjPZ5t6oQmdWO4djRu
	 DYKMZDbfpUikwOcYQvxXn+LaaPGQrVBiRIuG4u2C+hIdJfFyNLdEnVw1z7Q8/WoYxHQhg
	 jTu26TC4CZWhR8O4pm76S3Z7GLhQxVZ1fSmLuFYcbtRlto5KRM+pJaijbyDeApMEuY7he
	 2vYsAO9ElfMHRexUv2p63h5fCBYpM+9MWDsDaFNz8RcWAFdaVGfyoEiu7rdzezuIzhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=G0Mxn2EA;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D5B606A320
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 07:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D5B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=G0Mxn2EA
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so103991255e9.2
        for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 23:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796025312; x=1796630112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfI17SllQacIVJYxV+j7ZwXMZsC16PRyEwpCQgFlGSg=;
        b=G0Mxn2EAKUCwMcYRXeh/eWMixdSFkFzP5fo+SMNJvf0IROgCqR9owcbU6XZdinn5uE
         DYO7lqjv6nCzZR/L5dlNFfki4ovhYb7XiU3Y3cYIDpA5PqfFHp6454QfCySrrtXS0QPX
         Up9WfWBfi0hR5RdiWmP1wq5BC0VutLWBcvEEps7sYguZyjCYsttoHuArpY1U5PMfyDtI
         yIdm3BEf1GjUZ59aTTALvXm6kGc6wTE+J9sivur6ytNDil/ib8OD9MWY811xnpAM59V3
         6D33JFZtBfALWMMo61nkYDOt1J8FjrabOgUpm2EaHkRYhNutqcGjoS3PoS4UWr4SHboe
         dS8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025312; x=1796630112;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OfI17SllQacIVJYxV+j7ZwXMZsC16PRyEwpCQgFlGSg=;
        b=K49rakyso0S0Fyy7n8ZopZQ60gH5CipzCVTIpop5JEGB7ikxFWrjny1H+tWe3j09mR
         /+oCwVd23GEur2uM7fEIXWeDbsezxRDqUw2XJGoVC7xPk23sWQ0gQ1gGJR8sf/lRJRk7
         z+tKjrj+g3+hnlDwiDgx1tPA2lbLxYzQSOGDrZdAn1uS5+YToJ3cgPW70Aa0BoRc5ViP
         mgA1OX1lsCZZNYs1aH0djC3ezxOLoXWSI+omU7NdrRh33z/rOioi+or55Bum/XEHcXFy
         mpk9+j8P9V7V3yaw8eZqg3FAzgWbg5r4rZ8Xh7kXkaqlqXzTiY57wve/LGITGQYvaxem
         SvEw==
X-Forwarded-Encrypted: i=1; AL+hErHUn45ycqG3d8Y3FYynFlodnVLXVAb0psI+a/QD95ovqd0Dl6gISxAn/2ZR4pLnlIABzEAJ66NwiaY1KtNYDqhM2g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/SS7PZS0SsXdWNBJuv7mAusjm72fXojzKl9wtLEksWbJ6KpadF
	efTZ/7gUWUWhNIDpXjOSaQlaA7eZWHISeH/itwF2z+EKM1ayWru1YG4kftYfUcMzdaE=
X-Gm-Gg: AZFdTZff5/grjUWuwlsOvELtZUoQ/Nkjxc21QBy+c+oVNx9onGPlxihVEvp5d4m4veA
	iwk60YlvfAgg1sexDUHfyLHey9Pciuwods2GLgoZQABBzirEE4xIGrT8wp+6AM43+0648fc/nEL
	P7oSajf0Drr41mb5aybqxHgOSgMSMlkNCkWuSVwmCmYXpAWpaIDVl2Q+1OaHFT2BAaQQtBNAUyK
	xtzUsAgr92U0fpEake3NM6De2wPwgyEeFUSGAUtX1cgCHt74F2+xpvm+fijEr8ADEMxMFH946uu
	InV1UaX930xLA4zY/GwJ0eifkYcOKQy9fhVOuq28BuF5HEYoKWOwr/tMGm74BMQpo7VnCzvH+2L
	sUJwv51uSXSvD1tj7D/CfYAu+GrDcoEYT2uQkOHqosN0tD/AnVqnnO14+EYB7TFxO/31efUFmBX
	YoVwG1y1mEzy9Whue9+6X8ehHW0oL+XpqXGPuRt6JbixOJaRbFPAmmkdSLCObrKFHuL722XR7u7
	CUqmS7cBwPjbP79nkNyu//byORWiXCNy4AzO0+VV3qcpKEo+ReLray9MKIT8lbeQTjgppouOazo
	bb7CPPskfO9SUhkLO2DxhEGqwQHaaawTPs2CwKkHN6tbZF3EhFA=
X-Received: by 2002:a05:600c:4e16:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bb88810991mr691485695e9.21.1796025312485;
        Sun, 29 Nov 2026 23:55:12 -0800 (PST)
Received: from [10.115.255.165] ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm58763585f8f.18.2026.11.29.23.55.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:55:12 -0800 (PST)
Message-ID: <f2916171-019f-4e9d-87d0-52c76f788fff@sigma-star.at>
Date: Mon, 30 Nov 2026 08:55:11 +0100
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
Subject: Re: [PATCH] net: ravb: Honor the promsicuous mode state on device
 re-init
To: netdev-bot+sinfo@kernel.org
Cc: paul@pbarker.dev, niklas.soderlund@ragnatech.se, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
 upstream+netdev@sigma-star.at
References: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>
 <179602400313.3305.8034427961133358606@kernel.org>
Content-Language: en-US
From: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
In-Reply-To: <179602400313.3305.8034427961133358606@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 8:33 AM, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 

The issue was hit during development of a new revision of an existing,
production device, where an older SoC has been replaced.

Bridging between interfaces worked on the old revision. On the new
revision, multi-/broadcast frames are forwarded, but unicast frames
addressed to the device on the respective other side are dropped.
The silently disabled promiscuous mode was considered to be the root
cause, the issue no longer appears with this fix applied.

>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware.
> 

This was tested on a proprietary board with a Renesas R9A07G044L2 SoC.

Greetings,

David

