Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331498;
	b=yFvfAH6Tc+LLYl95siE53nGQ9jryWjPngq76tepWyjeicktsddxckkZN/UzYt5LLVF3I
	 YwhaalCRyVaY3FkFzHNNgFxKOUe6mcHhUwlmmnBJN97UrMcAIv1bx6os1V6GCqbYnkJLx
	 t3YRqEKMd/vC3xvl28N1zvFxGTki18JujixihTtH9g7OHtv69lM5RhqzBoqb29dbAFEaN
	 Ij2XDgCofxfSBhrEXnxHrGmlexFd8WtVomRKzB644sAx2QcC3/qJ9irkKM46srXM6sL7k
	 i2K8StSrsIgiqJ9rcOfSWflVOTQZprWOTq9Xm0FrYKXrygoNP5i34nf0800unn2pvhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E2e/zkTZDtFaOMjTtXL5rrvdHwP7XjmQ7aJuNFfs388=;
	b=c3xPlr5Sb3xMGEmv7k99/KfFJQaFEtcOT2n8lK0lZVTckR9ja9HcTtxV/JHR14iNr6lw
	 NSzpNwtoutwDEHc30LLrobEbuag0BdiyBRdz59cwAFixw4eCN73ZHjsbnW8ayNuqSVqYT
	 vZSRMSmVYX1OdDb950sXEJ0cIn6DxUh2hUBx+WN7MCTEwH7e9OpxxG8cqAyIykC7TCQXp
	 dtvVTjsEV5HzsZrxuTeJ3Q9d6XZ2hyxsNMf1fzSEddioZDwxNn7mZJiKOAl2Ikn1LT/lx
	 SYPmuy3HN3xmRrsIWvSpNdjY3VGuDJdbz7/iQ7qGjxlO/7NAprzyMUUqEa6DdDuF/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWvzO9sG;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17372606A31F
	for <linux-renesas-soc@vger.kernel.org>; Tue, 15 Dec 2026 10:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17372606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWvzO9sG
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so485019f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Tue, 15 Dec 2026 02:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331496; x=1797936296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E2e/zkTZDtFaOMjTtXL5rrvdHwP7XjmQ7aJuNFfs388=;
        b=jWvzO9sGyn7pMAEbbGP/3QSgNJjvjQfAvTH/P9OSMIe89Au1ze+avqkiUP9ezy/tix
         n0eBo+BrIKFId5kdeVZHug+HNdw/tbmB/JBBEA90F7uXQ3ZgYZj3I4poO2fTkJ2gdFeV
         bKcnG+gCg2wEUsPKwkWcWR8i34gHSNkTpoBQe/EXScCzMHbjiqyRcjYsQ5OrsBBzYQgO
         pKuw8uUPhQDkVhaL/5BUkKwsx1ssdL8ENqNa39D0fz8CPqMIxVTkFb0MZ6ozRLuAj3g6
         jznGL29DZ6RHFFatLTXTXqQgjvO53A7AgZchirb9YNHTeaYfk1kYRo3eXP1+eJlTl/gW
         Bucg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331496; x=1797936296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E2e/zkTZDtFaOMjTtXL5rrvdHwP7XjmQ7aJuNFfs388=;
        b=LdK4snx+EYVJKocLCG4V9uoZrGA624A/T4Fap4EyOM1bjC+YnNIQSFMg5lPyzNWz+q
         UiodndO42OpNXu/Y6RxK25l0ifMi0i8qlcLm56K+e/f2xRWBy/aSbXuiOSbhDVar7nZr
         h1v0x5wv1CI/u+2BM5NzcfDpUYddpJN6+5TCgCd8WRNtO1Bsb5Md86HzdaYMPzV2ClN5
         W3fZK10Tvqj8pqs9kg6aO4Gl4pTTKu1bTLPyxx4ayPUGMPw5BTET5gkl2h466c5PezMF
         3YMCXThbpm7HodBJ74QOqPDQmhB+WKmhbJ9nZfR8IRKdGs18rh5kijYkmhwo94JgSeNH
         WCVw==
X-Forwarded-Encrypted: i=1; AL+hErH4D5QFbSjs2b2Gbjs9OVI0UZxa3JZTvfg558yK9M/2qSzAlUOvgbmH22oF3v3JbI1bPx1RTKlOAMxZ+yUd+6fq0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGI28g6eFIqzE2wFIh2misllrc8Pfo1albEycxwgPAedru3IvK5
	Qt45zJU8GhNenusAWObO4yDD+jYzGZN7kVOlB8MhNnPXuXaS3H2mLQs=
X-Gm-Gg: AZFdTZc0IFt9fNCSxiK+7iuVwym8bSPWq66tegoYQLfGjNhR4aHWrzVOCN1Z6FF6R2N
	pgpy1Gt6n+ytrWpH9EtIgdTQLbKXV0t4euZ0mnvo0BKb/9OItuwhSYdGf6OS3vLMcvqjduThZUW
	nmayrPuf+Y7lhCMNDo4OPen6ZQ+Kz9H3PD+KQpDlKzFIMDl4u1v7/lh0aZpw1VW0jMcyrl/my6f
	A9sS/Z7pVpJ+SvrS0Ol99y+rqsCCLOe7WuD1keDCMi2s7GQJ8RQLxhv+E5wkwTeUulkN8+nBidF
	ZHlYbeU7gXiDOiDrqEnn08/haXYhLROU7oMbhHpiYV0WH/jat+fJiYaWVXR7m7gDujbAx8PPzrF
	ss93NfC9qFnf4kyS8xU+nijy4cO/wK5a7oD5CeMXGbC0fZhVQvtXiwdkgDb1gOlN1wSbeUGtUYB
	HEU4kFPsonRjh50ZtOZdoWaPjmbBYgzyom2AGSCG/0nzZ+CWS1jtXq8zEXrQZQ9OnHbScTInhrd
	UtDZHhHV1GNvhKicAJHj8OtVGXv+EOPpcWeYXztgd4pTXhXCTfE07FK8ckA5LPdKhnOpHUTlReW
	XuVXYYNKv89lc/YyJJbsUoLsKO5ZDbx2r9s2rFdO9DmQg8at+ZyDFAn1izl8hDh2WRAeK4QSPaR
	KuvNQxXmfd+tn+Ekf+8g1c88Z6z1a6QGH3vyVef72
X-Received: by 2002:adf:e18b:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4e9259c7b94mr2753526f8f.57.1797331496139;
        Tue, 15 Dec 2026 02:44:56 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc687bsm2566626f8f.33.2026.12.15.02.44.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:44:55 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: lee@kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: andi.shyti@kernel.org,
	niklas.soderlund+renesas@ragnatech.se,
	linux-i2c@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: Re: [PATCH v2 3/9] i2c: sh_mobile: Terminate DMA before freeing bounce buffer in sh_mobile_xfer()
Date: Tue, 15 Dec 2026 11:44:51 +0100
Message-ID: <20261215104452.11273-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209170434.GU12361@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org> <20261208163248.1658285-4-lee@kernel.org> <axmF0oMsCPJ5B_12@shikoro> <20261209170434.GU12361@kernel.org>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Lee, Wolfram,

On Wed, Dec 09, 2026 at 05:46:15PM +0100, Wolfram Sang wrote:
> > @@ -682,15 +687,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
> >  					pd->sr & (ICSR_TACK | SW_DONE),
> >  					pd->adap.timeout);
> >
> > +			if (pd->dma_buf && (!time_left || (pd->sr & ICSR_TACK)))
> > +				sh_mobile_i2c_cleanup_dma(pd, true);
> > +
>
> Hmm, instead of handling all these corner cases when to do cleanup, why
> not move i2c_put_dma_safe_msg_buf() to a later point when we know that
> the cleanup has definitely been done?

I was looking at this same bug recently and Andi pointed me to this
thread.

+1 to Wolfram's suggestion to move the cleanup and
i2c_put_dma_safe_msg_buf() after poll_busy()/poll_dte(). If
wait_event_timeout() returns early on ICSR_TACK with time_left > 0 (and
SW_DONE not set), calling sh_mobile_i2c_cleanup_dma(pd, true) before
poll_busy()/poll_dte() terminates DMA and resets pd->dma_direction to
DMA_NONE while ICCR_ICE and ICIC interrupts are still enabled during the
poll loop. Any WAIT interrupt firing during that window sees
pd->dma_direction == DMA_NONE in sh_mobile_i2c_isr() and falls back into
the PIO handlers on pd->msg->buf (or if ICIC_TDMAE/ICIC_RDMAE stays set
and masks WAIT interrupts, OP_TX_STOP/OP_RX_STOP is never issued and
poll_busy() spins until -ETIMEDOUT instead of returning -ENXIO).

One thing to watch out for when moving i2c_put_dma_safe_msg_buf() after
poll_busy()/poll_dte() is that sh_mobile_i2c_cleanup_dma(pd, true) also
has to run there, not just under !time_left. Otherwise an early
ICSR_TACK wakeup with time_left > 0 skips !time_left, fails in
poll_busy() with -ENXIO, and still frees pd->dma_buf without terminating
or unmapping DMA.

Also, if we drop sh_mobile_i2c_cleanup_dma(pd, false) from
sh_mobile_i2c_dma_callback() and always unmap in sh_mobile_xfer()
(checking !pd->stop_after_dma under pd->lock before calling
dmaengine_terminate_sync()), only the transfer thread ever touches
pd->dma_direction. That avoids the callback race on pd->dma_direction
altogether without adding dmaengine_terminate_sync() overhead to normal
transfers, e.g.:

		if (!time_left)
			err = -ETIMEDOUT;
		else if (pd->send_stop)
			err = poll_busy(pd);
		else
			err = poll_dte(pd);

		if (!pd->atomic_xfer) {
			if (pd->dma_direction != DMA_NONE)
				sh_mobile_i2c_cleanup_dma(pd, true);

			/* 'stop_after_dma' tells if DMA xfer was complete */
			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
						 pd->stop_after_dma && !err);
		}

		if (err < 0)
			break;

Thanks,
Gianfranco
