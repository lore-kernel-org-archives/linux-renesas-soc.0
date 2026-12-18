Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569716;
	b=ZYyZnyaUXpaOBvEqsF5cQ0SyRWMQrYKaZbPfWazF6HYuYc0YV4B7WR8sXtKYbFuNk3L7
	 HnXPAmJiaTOy37nDUUkff7uJ+g3fbOQmtNrYYD5W8F1n8zEuoM9fM2DuwPb8+Ady9pqyO
	 a2k/bsmiu2pTZOdyMLtIZ4b+e7uZ//MRT5LkEfVHFYzYYaGMl+vp6OR4b2Yh+Z+7XgSDZ
	 ZbSoECl/toeAMD56ZtDygJP8tbvhLxJKb4GJ6GBzvuu9UaZlSeOdfAWONt+JP2T+iDkxp
	 PI7sHtTuurh6EANF6bofFnTCsaiYsBDRW9V3dgI0tYJNH+IXnajexsPEeUwNhhG47lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=92Pqyvpgme/vTRw824z4bAd6sfg81pOiqHrQEifwDiU=;
	b=4jnB/z9UWYfpZ7jk50ZIJDaOJoQ9TPzcL9+d+9ukW15PKFiH36z+ZTyeNq5EB0zWeLsu
	 QfcLltOaMYFARj50AjjykJB37oqyVZzyf98BiSG3FdTb+ieE1Nwoy0bqQ9CHY54EFqceV
	 cELUIHX3f/fDdJgUwk4kesdWqzIlJbKolL8NCXRqpuv1UNTfzwQMlboGpZSGOM/BGeg9t
	 DjEeVW5bEf+wzij78BlEvIAeasQDu+NLwD0iviLoe0jjnJW5FEZ64N2Ek2q9mltZ9pCB2
	 4p0zd7HChS/AsT5/JysiGBqEM3iT1v7D6+hHQqWshH0A8FKJKuj17OrACIxxn1O2E8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9QxsiX;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422C6606A32C
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 04:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422C6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9QxsiX
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso2639657eec.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 20:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797569715; x=1798174515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92Pqyvpgme/vTRw824z4bAd6sfg81pOiqHrQEifwDiU=;
        b=HQ9QxsiXQroTQDE8ADE7FpF6NJFQEbUY/FWe4A/0+3WGViqHmv+ob/r+hLirk/YT16
         XjL/HDKO4jmWWDEsUUY4EMQIDxicXfzk8uQjmvDHD0T00GgpSQX19cGwuNmRwR+MdQTe
         Azgb4kDhy9w7ImJuvvXbJfD13/tNGNyDGiGxKxIDRy8I2SUk76phtl3xaH+cUQueoyR8
         LkMzp0r3Eh1cPG6aky80FGMIKnQFR65lNJ7qgzqL1S8dp7by3AgyGW39wdMvJYh0+70M
         GBZn8ldEVsyIJ6tbhpXBfJjcnPQemaLS0YG1AFp2RhcoK+g4lEhxd9B+cHVpwyWHZ8rL
         5y6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569715; x=1798174515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=92Pqyvpgme/vTRw824z4bAd6sfg81pOiqHrQEifwDiU=;
        b=P8hiixuMAs0QDVXN+GggG+VhlAtS58dvmCmYX9sZNNNmj3qw6+ZbNTrqLPcaTRdwkQ
         X0h7JQA46bXXQ6ylOGSnQWVIc9CR6prAC85Ic8Xgh7vAM8ld8Ih711tw/F0bDOfHhCl2
         8rwPzXeKVJRQEYmn+947I+oV1A/U2kwX0iuWgw74h3WPx9bSLwqH2tI6PE1wKKSWCwyz
         +MHE8hfzM6MwcZUZBtF70ATX4OpnbDfxICJXZuqluQyj+Z+xsPgRQcO5WATMm/vvedX+
         RmWLZStw16WCJt6/5xKuTytbYNxOQxPsWOlPzf8h8/ACGFPVqAnvYICBW0yhme1XnRcD
         r2/w==
X-Forwarded-Encrypted: i=1; AL+hErGK/cwV4WfTh55uKR6z+Z8xVZWOn3R5USwgcgRifZJoXXz6fDIJ0wj/Ux1EPJ23LieCL3jyHdJZjUJgFTz374NPng==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMfswPzb+/qb5irc2wQw8P4EesnwumX+mE4v+hgsaDQxkQTOSH
	WR5jSpKjDRWp3dxn8u+FrNfWI6oCxs+1mqCHznSf3UbU+ny0KhG46kpw
X-Gm-Gg: AZFdTZdzMu8gSA8HQ5DbYuInixhwZ/dLdob0It9EceFV5rPQCUXyZUZoKsJ66foFznc
	tayXARnSQrYOGxiekn/bPSdz44HdDU1H4sI+BXWVHwVUpz8KQ445uZb9DxfQsYX69IhHXr3FCWx
	b+SfNeBD8tVavP3NT/fPHhooLn+BdiZIp8rAdK2+qectCRvQjq2J/ArCkHDx1OFlGKYL9Tk5SuH
	NpKmigsN4jp9tcFn7SpXjnjRczn5hXmVwbSnXqnm0H9l86RM7a+clBmVZQVT1thrlIeLAn/LvL3
	TMguOTWaGX6GHbt4XlFwzJrbwbUsnjNP4TfHvewUYBbDJYY9wwcTHlPf8gxtuq9giT/yCFt1hBF
	2dOLXIWeRHAx+rtKfBKyXY8MKz64b/K5+fcu3w3qcToblMjgz1bior0G+E0/hXiuPja2b9/XQkF
	NJ+XpNMlYFgRZpc7nHQZNbu0Hmz5tbuHIcxEGQMbu3pO3aOQMwWrqOOUn58zpHy4F0dFdHURaH5
	vJxl2uSjFqFjOfHq7NYoeng42lNB4n4WeTZmTwcApqFbqhW2SQefbDPbKQhnN6ISE4KQsnXfOYV
	HJbgpYwobkkCyHgbE62L1UxWCkVmB9BmvIo/Rf7ldKGmK6u/SoTqdLlgbHo9xoBcFr6wSSOC5hF
	PDh9uPUHL7qpiev9pAjbr+5i2Nm/QX1aKXCEZ
X-Received: by 2002:a05:7300:320f:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38a84dba22bmr1181950eec.28.1797569715286;
        Thu, 17 Dec 2026 20:55:15 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm24198036eec.28.2026.12.17.20.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:55:14 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rppx1: Validate and process a copy of the parameters buffer
Date: Fri, 18 Dec 2026 13:55:03 +0900
Message-Id: <20261218045503.319447-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
References: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Dan,

Earlier in this thread I told Niklas I would rework this patch as a
series on top of your "Introduce v4l2-isp reset buffers" series [1]:
move the copy of the parameters buffer into the v4l2-isp helpers and
convert the four drivers that use them (rkisp1, mali-c55, c3-isp and
rppx1), then drop this patch.

Before I start I would like to check the base with you.

v1 no longer applies to media-committers next (fe39b5f05004). Patches
1/7 and 2/7 apply, 3/7 fails in rppx1.h, rkisp1-common.h and
rkisp1-params.c.

In the discussion on your cover letter you mentioned two possible
changes: moving the "reapply on resume" flag into
struct v4l2_isp_params_block_type_info, and adding the block handlers
there so that the v4l2-isp core walks the blocks and calls them.

If the core ends up walking the blocks, I think the copy belongs in
that walker: copy the buffer once, validate the copy, and call the
handlers on the copy. The drivers would then not need to do anything
for it.

So my questions are:

- Are you planning a v2, and is it going in that direction?
- If so, should I wait for it and base my series on it?
- If not, is it fine if I rebase v1 myself and build on top of it?

[1] https://lore.kernel.org/r/20261104-v4l2-isp-resume-v1-0-06aeb8cf2940@ideasonboard.com

Thanks,
Hyeonjun
