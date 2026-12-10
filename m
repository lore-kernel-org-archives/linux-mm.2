Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6AF6606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PwWGtEKv
Received: by kanga.kvack.org (Postfix)
	id 191826B06B2; Wed,  9 Dec 2026 22:49:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 142246B06B3; Wed,  9 Dec 2026 22:49:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 030B56B06B4; Wed,  9 Dec 2026 22:49:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BD8766B06B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:49:15 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 92B761605F5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:49:14 +0000 (UTC)
X-FDA: 85526693028.27.6FC3154
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	by imf18.hostedemail.com (Postfix) with ESMTP id AAA881C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:49:12 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PwWGtEKv;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.176 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796874552;
	b=JddKCpey+OVvSqJldsEWJmWaxaprgA6v0HCrM+DxnnpiOIr9zOiRj4dP9wmi+OvTZpO/Ub
	hiYMD4dRA6q20jjKnZqE2paumvHGTTxSgF06eAkbDLBax5NaAgzvPmtzZ24fK0Xi579bka
	beYse55d7015m6104o05LgWiQAZ4ahg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796874552;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
	b=vW4X33tCkL45BBwwf2gMK4twlsZXGsOD5ox1Ycu26M9npqeTZnKiO+4bTvMK/SNI3wAM3o
	jdkri/Xs+DKtTLncC5u7nM/2kaILvsE8mXZTc1wnfya9jZ4bG00vyTcAPlUknJsFNUT8/H
	MBWIdBvdZjZgUADqZFlFpERmFmfQyk8=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PwWGtEKv;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.176 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4d26094beso16459437b3.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874552; x=1797479352; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
        b=PwWGtEKvCUrzXL63L21/G6R4OZDLj6j8++wdrfYkhdThcTR11lolaEtxdyI1eFRvjO
         96kfgW/xAS7OP6whxjeZstDmQXLWtud0dAOS/QCkjzFY9CcG1Cl1B6xsDuVMYQaWQbJ+
         s9LO8cnfOEAPVn+EQqz756maurX6L4fo2Mapw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874552; x=1797479352;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
        b=Rh1LleW+hmzvisYx9NA6d2AU3Sn+DNiNMW/3JJbfTIGI8KsJ9hNVdOyVA47z4e7h4I
         E/s+6EkucpB/vjNgD08Qh3IcR9vpCYOLRmmXZJlUwRGA5i3pzOmsZJhlkxBeRfvIk5de
         Yn3pc71M6Si4LSYvKqup4HJtxPjgFVW7a0uyXlj8ae49RsQcGfepyXhHKivRXzLO7fVC
         wv9oSbWfzZoitfDjJvGGbi8AGztyQg3IGFKsXWMBXDPPwZjDsYcH/3Ah6MOolOe/WSRt
         Vkld5+ukSQvZJdUPTDX2DP9x7eA5VUY8ZhVcLMvPixQZLd33QM+Odqtu9lERy27+Cca0
         n/SA==
X-Forwarded-Encrypted: i=1; AL+hErHsAWpTxANJ+JRRzfywHxRgwySJ0Y0wc9Wtfs0i9W51BvzkHHKrq81N9KIFhdduBA5ajlpFe/iU1Q==@kvack.org
X-Gm-Message-State: APuU4Z+xJT+2VHKS657BOUTnNFIY+Xk1HG4hZ9qblEpMxPpMFFLJAdUA
	UUmFSF6x/41xR1jeeW1nnQ4i9xbt87CQ6jPQKpvjKLSp1+9Q6uFdxj+K+Ob5gqkRIvE=
X-Gm-Gg: AZFdTZccn7AKPoelQj9As1xWyISv7ekZE3ssWjnIoYmsFZZcCKV6RQ9VvB3639PVtvv
	y2oQOLyRJjl4EdzaZpPTJMXLQUgUluEwUNoDaV5sxidhpjuzgtDzfR3GHN0ojBUfulK+E58Bg4E
	N/LmOSlXpc+RdtBxPjBvVQPlXO4L8TFxWK3NRAoFtLG4DyKfurdAy4oFLBkYnPok0vEpqtJnBLh
	DO8PVAugOZjO3w7iF7MWXSVPkPowxjlNO3BNTj7iDje73HNSGOkqh8Y/7bPuv2zLdUzCLwaXyDO
	f+XZv8s8ptU5fd15Fr8wcm46r3pQltG0ax6nYBi/F7RxwFviNalzjGuqywXEqaG755YU4lULLgN
	/XvgIyrfXQ4a2bfH5T3jay6PXARphixAiUUt2RIiQqI9tGPzYJwzkJH8ITMI2X1KD26vi703o7T
	GMX8Wp47+6qfH8nf2mO5zVg7Uf6/VqB4poeZUhq+o9ofmQHKXwsWSsQzef9KI8zKQ++UH3ckUPu
	eYtCkzfYO07C2wnZFOmZ7S01hIeKBGWXweWnuakPa8AVWPfqm7bIFtilfPj481R59o7euZVENMr
	jYjDtsK9FECAaJP/jWJjcULrgKPIGYpUhwT3/8Ay/rxyTzLVSf33r4ZaHZWiKHr81x/mH9G6qSE
	qcKFmfcifqTN4Gj3TGw0sW+m+CoZQDzcZQov7VVtrXA3l6uarTG7Dxtf9nUhAHMJOdj8MufKFCF
	iBPcIt//B2Zyc5kUHyQRfELf+pZj+3aVe2dqNW19eT7/nRxTlhD1SLLUCry60ojIgIqneztsiQa
	52GtvKr/5xRXrUrpyI=
X-Received: by 2002:a05:690e:4006:b0:679:941a:5b74 with SMTP id 956f58d0204a3-6802d9272e9mr2501265d50.9.1796874551778;
        Wed, 09 Dec 2026 19:49:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb13cb2sm2372721d50.21.2026.12.09.19.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:11 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:08 -0500
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk,
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org,
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com,
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net,
 joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-2-usama.arif@linux.dev>
Message-ID: <axohNN1Q9qF-xuAy@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AAA881C0004
X-Rspam-User:
X-Stat-Signature: j3646i6t86pfgthk78cdce4fieo6h4hz
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796874552-455972
X-HE-Meta: U2FsdGVkX186nhT3VTEH25CWvJL28zPgrX5M9IMlxNZDwd02KLLJmZSzefHi60Z4QkG+jxrGvNi583TVdwhU6FMa4bx+q4EEb73N0GIk1pl8BdS2dzcivxBF1dXM/e8HH7Mm9lll1LwTu+JdyoSkLwNiQ/aFluiubRoDxYqydPFpAVaNuH+cbUlPJ1ko/jb1NNBKShVF3cOmnYTBytAx58ytANgVdK1qEYMDpNUCUWL42ShC3KfuC4qxDkbPohmhGnvptTvQtIdTUwYzU5RVZKdDMskYdOIq4VD8+aTVf8yWmRqk3QQF3Zllp13jYu+quiYvJWo4U25dJelnlnX6Uao0xWyELwu3LAoo4Ng8K3/6MAc5zNl9Bp6FSS4f/zlKCrLCUbhkurepdfJRGGlSDV4lZBx1E8AP3/N83noykGh72L4+jkCpI2trVId5SoHU8Z8FBuJJnQkda0DEW/mgbtU54i5mOZ23kPuEwn/hYI9aEQYBpCZm0kmiYVt5Bo0qDgOtyActBJH3Dz86jT8Xfi3CLqLfvFI3sa/5t0oxDjf4JeL87jwf+Cqw859sBMWmvXx02q3OHsF2kXAJa5IWlcZoaahKnbFfzdTOAJqkF7P1zm5NkLq3p0y8caz3EYVyhpjgWLbdnObVab71Mtlnn13LgY3McwKKjp9bbdggZEsWy393wGVZyRbTtTpsvIhQ/hYNo7ZqmmlmupuopAnf1bk817vCApzlGUDTIP2xMiChC5/EKpS/elRS9/GoLHiwEQkbJ3Siy9oXDWHae8qzdaEcB3wO5QGJ5VYJQu2FQC8L47MX2Jl1fI+JGZoHQPISw8Gzp5SqUUD+pMaH2PrLClYXiZZ8Zau/yDZnoPYkVF8Iouv+hcSe79qUkMifY9FfgtwKX0uDns12fTWc7vfNNOddYfiFYWtQw3hQXx/q5DHupu2r07NfyDB7yTMMvCFpIvJDma74xwAa7Yh0Kgg
 GSUFsKk4
 OzHDKF8RvkjoDaUM/lE47zKhZeSpLfrvtSGLd1JjYXxRSGnJZKypAoGDxXmdHggLle3FfHGR9jiZMcYsd67JZ4ag+HY84cG7XU9XAkXQ6GeGCnIBF8PmJrlGkj0LJw3Ypmj78nPF6wJBIZqVQdOVzJak49jFGxu3t4JNJVR01INJkTcmOtbfhU+07Fc87zEbKPM0lgl+teLWM8reTNvoilHUcvym4C2c8HlPUmiOpS5L5GCMWalNVHif9oejRQUnVDKlxQemo79R/r7CmCrgfU8mGGSUOxtE2t9b912a0fud0UHGvQ0bPMjrH4SmutdmgE6AxSYPy+tst8s8H0m7a83LYrY69VGGToeCu9MU3AydPAEJw61YbDc6nMu57HCoa3157W2Mh2JicEN+eu5pDI3qwYstu05KptDKNln55VQ1I53jvb20BKplsvlf/lqHTvV6tYv3AMS47AbMCzGFxhEqt2ic5/Gi/VJqngHoQQCMwPTxWCe8gf58/e+3R/xOG5uIoWDd7N6yfBX3IbZWRJs90Py/VgFCPmw8p0I95lS+jcZ97OuqHRFSGxbUc7Fcafz3BVKM6VAU069CBDh35CCiHvROTjEeQP7WbKJwYqgQT4A1lrTxbh5FbN3Tg+HKYUTK9Njon00yQOo9AB0aFrrXxUCzuHWaFcY8MQS9VkP8CwEdrrwz0oO8vVZyBZg0KoU+Uly93a6kHj9pzP3eMeBGAseZh+0FYQ1w2jcBNtJbiZDfzNfDDBUzBBAFCGtiOGaYfrQnvl8V1sS1WJt9SV6ixSvROZizV1W/FAADX7A46heL5vOJV/6JtbPJcKYZZBICz036kGdgMZGsuSwEncsFSTiS9jZCcDmLQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, I've reproduced the WB_DONTCACHE_DIRTY leak with RWF_DONTCACHE
writes on XFS while compaction was running, and have verified that this
patch fixes it.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

