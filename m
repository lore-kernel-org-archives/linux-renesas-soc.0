Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706533;
	b=Ob4+CbzzS6J9IhGwkqjdC3UieGCAmM1c3obotAcgItBWyxpmv4rZtKMeRjDlrLFFkpbI
	 GjHElL5aV03NH3b+4bralR1FSV03DsCifgqPtD4zjXSdgBIj3AnqHgmKiAJhU80PFllfo
	 nNVJJj9wPlHqsNOGHSSDBLhPlGlQ0RCfRicAc5K8aTBkTBBPKfdlaJSruSskv5n8cy1ze
	 EIlyAhtLKbDmuLhbDhr8ub38mTy33IMT6XuA5ey7M7hHfOWpU9xc7Yd0sd/NLZ0k/+S3O
	 Y89QJG3kcrNOJG8D2wVBCVrPJLBHVpd1mcLMO0YxxSw9FL2WJ2sWskuuxbuYE06LOMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hX3secD1nzvaQEN79/4kMAveibgu2OGiZqsWgunWNaQ=;
	b=wdYCvJ7leFPCRfv7lTEFG9auzz4+9YM8dgw/D5lARtGhT0Lmn0/9a5O9x1evUCDBiMDq
	 l+LECD0oZb2g7UmyxIY6O4qCdI5CJrQ1su+tT5csHu3p1QkV63l1i6UaDZmkK/yyeqDOb
	 KlGJnk7L2094lg/Rlud2HjslrC+4dSvmdWGCRFSREAgTWbuq07sMU81rNvUt12yEFGYXo
	 NhasPDCiE3vowBATjBlyA+IqHwA63WY3E4Nx0sckO8mWgSz8pA3nbSqL07YpVAmEZPj6T
	 facZvzW8+f9t8q0+mqST4j528hS8JVzvm9aPzgwqmvtIVVCcoTnuSKedgbnuu9fQ5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="suFX/4hu";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DFF606A68C
	for <linux-renesas-soc@vger.kernel.org>; Thu, 31 Dec 2026 08:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DFF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suFX/4hu
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f86bf51a28so8688955ad.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 31 Dec 2026 00:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706533; x=1799311333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hX3secD1nzvaQEN79/4kMAveibgu2OGiZqsWgunWNaQ=;
        b=suFX/4huKK5UY4GnjvfXh9qi2VsYBmp8tUHHytyQRxvcteyX3JmlxQFnV+s93jdoUa
         jYrJGeebK5d9A8J1q8Nt8XLzcXDo9pHsxYQe2yQNfe3TYo3UcCIU2sv5rXzAxEH8Mt1G
         5cnTzhC9pR0YRdvBXkYCTDLkRm2DHbcVUexWi7OZFnjVMmtWCF5qLqgprEzlq1Zosihd
         8weNdq16+d13k4wW4zBUs+XGU/Rh5B4BODOUJNe+fBKXJuOryeLWjOZJVxMlBE2EF3vz
         9Wuk/wMNTcOLM5/pAk/ahL9Axb9roonmvSZhy8xOolzWzpAaGpnSZFtCSRrIRvMBDqjl
         XGfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706533; x=1799311333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hX3secD1nzvaQEN79/4kMAveibgu2OGiZqsWgunWNaQ=;
        b=wYVE4mp/ErdFdZ6uOLtx7Zm7DEoPBJDOiIYW7wGz5rWME+U9vkQK4xEIsUzfudYgb2
         1M+RZTgblDaJheYphk7xN1Av4EPTJC0iUYAdlm9ZU35tVkmSFnmwSx5ZmIkgI2pVDFAL
         1RlWLUlffC2Zze8tQ2Ze0vQ5yfTK/VfOnwbRXB2hM27aDsYn3nJqyz/PLT9YyyBXdT9O
         nKAGtQjXB1P67SvoBpJac2rUqoJpVvkRcrI9kEgdiUl9dwG1AAxLCbS1Chu0W1ZDekGO
         coRGepJs76I70W2vdW2NICGn64nEqnymwtGaEe4jUbP7LaKsHkZmbmi0QxOieAmfJy/f
         cknQ==
X-Forwarded-Encrypted: i=1; AL+hErGErJ6W9Yxu7t6COpaOM7k4zQ1+cVvAbmy8mT25Dl9XWQ+yY3ZV0c1EqWD6bGcKbhnv7vN4z58Tk4X4hza8tlI/mg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDW6LQc/zAyVVWwigtibcerMkrXbU5y3hab3qi//5x85irBoeO
	GLMfzyw6641O/BzVjDzDy2MaLLQULPFWTk903KgmGdY8Ptv34FSfQWUu
X-Gm-Gg: AZFdTZfDBbRKuYi7twll35SujGOvIpgIN+cP6tH8LP2LLJBcYD6QeucyOvIZZhNdDHl
	D6Hdee4lExT5EoL7/hOoiBfU9BUISPLdCh8vWQXPWllrG9jt7/DNFP4xeozpuu++tlJ3pMtWUqS
	9RI9LzKZCcUI63iSxGT+5X+LAyft3pBUBSWsvYFmnqMHHQloX5JX1ODZyagfCUJZ4BS/W2DfGUy
	CgdOqd7aRFC64NRUwaY91ZCykUXLg03/Orar4j/6vga+H9pNH/aLpzaimyonQkEz7XNQ3HIzMWQ
	pYJ37HAbMKMv+7/FAHR1xG54Yd8gqC7VVbH16tv2hzYEH5++TJ3EQPhomSace196PBpFgSf4RKu
	TK7wCM3SczjYdzyOyQ3LhCjwlcyCFL3x8A75eZr9qrgaFIoG+p8k24Jyoy5Z2f8+bQVYlCWRKsl
	tFc7cu2NGnn4rgfZnE/w1IaFLuNgQ8oBCNhMdZkfOMgr3kE70qrNAO28byV4gcF1vyIguD3NwBM
	LR/ppZzkvYcJtqNVCykpkz4mywdsEKBkDk8J55xAoLONZmfs3GItBWDzPC9eTnxZCj1VPtI8GH4
	ltXeLH2zF3cT4gP4WGII33EOvmCYU5N00MObN5xRiyZqnVvd0e5dldJxFHsWn7AGJhM=
X-Received: by 2002:a17:902:e80a:b0:2f7:348e:4e14 with SMTP id d9443c01a7336-2f7722e751fmr236675655ad.18.1798706532619;
        Thu, 31 Dec 2026 00:42:12 -0800 (PST)
Received: from SuWin11.localdomain ([171.248.118.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm216706415ad.35.2026.12.31.00.42.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:42:12 -0800 (PST)
From: Duc Viet Le <levietduc0712@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v1 0/2] soc: renesas: Serialize protected R-Car V4H MFIS writes
Date: Thu, 31 Dec 2026 15:41:53 +0700
Message-Id: <20261231084155.39401-1-levietduc0712@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi,

On R-Car V4H, Linux and a Cortex-R52 can both ring MFIS doorbells.
Each protected write first selects a target in MFISWACNTR. If the
other core changes that selection between the two stores, the
doorbell write can be lost.

This series proposes a lock index on the MFIS provider. All writers
sharing the authorizer must agree on it. Even releasing another lock
uses the same register, so the bank cannot serve independent lock
clients in this mode.

The first user is a local remoteproc client for AP0 and RT0 on
Sparrow Hawk. Protected mode supports only channel 0 and uses the
sleepable direct mailbox API. Existing device trees keep queued TX
and the generic hardware lock bank. The client and board DT are
outside this series.

If the lock stays busy for 2 ms, TX returns without posting. Once
the request is posted, the driver releases both writer locks before
waiting up to 100 ms for the peer to clear IIR. A timeout at this
stage leaves the request in place.

The RX thread verifies the EIR clear before notifying the client.
A failed clear leaves the interrupt masked. The peer sends one
reply per grant and the client checks its sequence in shared memory.

I would appreciate feedback on three points.

  - Is a provider-local index the right way to describe this lock?
  - Is reading the target back before the separately authorized
    unlock sufficient to order these accesses across cores?
  - Is clearing EIR before notification appropriate for this
    payload-free doorbell protocol?

The base is Jassi Brar's mailbox for-next at 378d1cd62e07. The
revised series passed a RAM-only Sparrow Hawk run with AP0, RT0
and MFIS lock 63. It completed 100 checked RPMsg exchanges, four
PARK retirements including a stalled guest, and reattach. An SW1
cycle restored stock MMC boot. The host MMIO model exercised the
revised error paths. The ARM64 objects and binding check passed.

ChatGPT and Codex were used as development assistants for technical
research, implementation refinement, and code review.

Thanks,
Duc

Duc Viet Le (2):
  dt-bindings: soc: renesas: Describe the MFIS write protection lock
  soc: renesas: rcar-mfis: Serialize protected V4H doorbells

 .../soc/renesas/renesas,r8a78000-mfis.yaml   |  23 +-
 drivers/soc/renesas/rcar-mfis.c              | 213 ++++++++++++++++-
 2 files changed, 232 insertions(+), 4 deletions(-)

base-commit: 378d1cd62e071d086eec9aa9a0a480d432861fcd
