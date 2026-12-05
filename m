Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B507606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eTy2MmFO
Received: by kanga.kvack.org (Postfix)
	id 79AAC6B00EF; Fri,  4 Dec 2026 23:28:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 771826B05B3; Fri,  4 Dec 2026 23:28:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 687EC6B05B4; Fri,  4 Dec 2026 23:28:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4A14C6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:28:33 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C4D131C3B09
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:28:27 +0000 (UTC)
X-FDA: 85508647854.04.1E3A8AB
Received: from mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
	by imf07.hostedemail.com (Postfix) with ESMTP id AC20240006
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:28:25 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eTy2MmFO;
	spf=pass (imf07.hostedemail.com: domain of cui.tao@linux.dev designates 91.218.175.44 as permitted sender) smtp.mailfrom=cui.tao@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444906;
	b=OePP+bQaGBKyrlBHohMP1aPwibLzH7cVXgBxbL2LWHhGJhYcLDhHDb2YSiVz1T0rrWYdoj
	m5ux6LWbfzRpYFxRZTQ/A/RC2v8vRxAfkchKs0HXcqfguQIPKOyK0+xeYdl+mZHQuLR/08
	LL2eWsxw4QFVG9Y6KZyESSInTjodEnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g2YVCVGkzJ2NZpSuwAUiZnyA8+ETEkTewsezf99C3tg=;
	b=BWkSt6XheaUIphUBWnOEGfQsTof+si/DAPYAY67eM7Mc6HDQSGjxYH/DrYH+Wz+JWhGCei
	Xq0PxKt+CkU1cVjpQ4cHRr6UdednB+tOaE2OuS7wYICPHmVu8IcsmZyDE3DO23xddykkwv
	qjcg+wCR67kdDh8K4qoCzO8VpTugM0Y=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eTy2MmFO;
	spf=pass (imf07.hostedemail.com: domain of cui.tao@linux.dev designates 91.218.175.44 as permitted sender) smtp.mailfrom=cui.tao@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=3Cnv+QFXQsrNb+Ndi0ATvI8QbFm/F0IIP9+nds9405U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796444904; v=1; x=1797049704;
 b=eTy2MmFOEEhUdRdelWA+2FkV2aVPNGOrbpMnYcoesYUWt+Bnn1u/3QrbQJncJbTnJ5e8oLjb
 67DZaZATJfy255xiOktTpT9U5Uh4sd6wBmJYwiq0gaTfKDnDvnmh5txCBfNTlIa+G6XEdqcHROH
 Xhp1RREdwrKnPpJBgiuru4JE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b0da3c034e956fc4;
	Sat, 05 Dec 2026 04:28:23 +0000
X-Mizu-Trace-ID: b0da3c034e956fc4
X-Migadu-Flow: FLOW_OUT
Message-ID: <ab8de3d7-f64e-4d09-a2d4-2499acc035c9@linux.dev>
Date: Sat, 5 Dec 2026 12:28:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org,
 Song Hu <husong@kylinos.cn>
Subject: Re: [PATCH v2 2/2] mm: memcg: fix memory.high throttle lost to u64
 overflow
To: Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Chris Down
 <chris@chrisdown.name>, zhangjiao2@cmss.chinamobile.com,
 Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AC20240006
X-Rspam-User:
X-Stat-Signature: xme6a7qd65krg78bfefotyrub88pcpj1
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796444905-521271
X-HE-Meta: U2FsdGVkX1+SiIZllKZr8hB6O9GUuAyEbBQ88HJjYcXlkODXZ0MVxM+f/OgPc8aungHobGCzhlzLXt3JzcLBaT1TGXyZREYuhdO+wy4ttDL/TkNZYNRlhrRhVeDKbMpFvQ3E5tIa/t81VUzIZymQwrKi6sR+G4hv9PsoCGG5q7fV7jj0c1FdAkqYO/yKlLtWX+ZJPzrbq/vI+yzwWqX7IeyNkq7knuFlYkv4Ll6wGzhfMV9X0LBid0tYYP7pfvFk7l7PHoPYV+yL8bGYeNDjpX2KIzA1B+65QSzCv1VV1Z1fYuP9/s1V7bn6Fi3LQ6h5IvobpxsHD7QZeNaCyfHP2meZwnbAaMWdaALqQkSLPvhxhb84wTQjX2hqSw8q3ByYNLovMMzYMz8b9AdidJceIudj4h2+Ky3moRA5Du2Kux7vvwe/S5k/8c4j9kQtcAgUeBJLbURZr34uSZ64GXOJfGlvhOFGV3Ky794LrMzUSIGEzefbvNCXg6F5Z14A3rroYgBFrgSO06rQQoMQ7rQdqza2f8XgrIkxxz4dikvaKD13iVQ8kNa3wrsYtc5PaSbduyIaxFmRgOaSu+zkNp+I65QOZHewUs51Pv5Dcxrj5JK/KX6DLOJP3Wb7zuNZQKjqOmTPwqC2L5vR8SGie0claLqK5Jim+CKPRVfL6sH1Tlwm8xHGHJ3uVdMhnUs16ZGDAi5WG/J98qNBKCgVKgDWMbbvHMnM9sESzy8mv8ssImpXnRHL2ypUil6ZqFnqJBikmwNGSs6bj7kZYi4HVIF9K+xpF9Ysn9lcM/vAh3OQKpU+AEffaP33E1YqyqzJdR0rE8sl5T36AOk4LT3C/ABGSbKkNZkholuVKLuQS1Q6d6vtxKYi7zH+Q4YE6bIDUBhyjsFOJvciOW25eovaLVQusPS0WuB01lFsJCfvo3dpzkpqJbe9Yi57B4q70vRIcHzbKpKS5PgQLZ1sGY4wDx2
 Q8qsI11z
 Dp9mqJZA9p0pncUfgvLOg+AWLTaDDPqEW39s5cmsIi95r/kUEIw+0stVzgPXmCqCSst9SdxuA2WrnD07ScEEXK6RUaql+LKubh5P7veQYG2EaC5ziRBHDBaK3uzcfjzouFLL/qL+0/KsbFP54Mk3qmzWpiLpvpo9OiDtoFevJOyFwbqpEKOemL0CqIyRtNhdmeCU9Z83zZEFws6MRZMm263SyNpE+uhaE8l7CIoX186kfETcZzEWMIpW0kcuHKjHzNrJWJj6fWfGTRaas79SA9ppQxBQtECQ+laXi7hHlTPULFmjcnzNEF1hjE6f32IRrRESnbYbDhm59MK7RAuolxC4IGjRIDqxeDQDm35ln3UPVnBbW76n9+x42lusPb/3XpqEd54Ckx0eUupWSFEVSZoC3OuwqtIMqHDEXHKmzVJy8bQeRQc8XoSo9zrdSUGf3RT7xzIvFLg4srukaHXYV8lc8voF3fuUdsLpxeBvEW+H+nzYSjcN7gtlF2M+4ENo8udAtMZxE7XJQlZYwluLwtrERO+8DsWbBamiYDyw0ySs0jpl4v1/9A6LquQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/4 15:18, Hui Zhu 写道:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> calculate_high_delay() squares max_overage and scales it by HZ in u64.
> max_overage is the ratio ((usage - high) << 20) / high, and memory.high has
> no lower bound, so the product wraps once a cgroup is about 130x over its
> limit (at HZ=1000). The wrapped value is arbitrary and can be exactly zero:
> with memory.high set to one page and usage at 2049 pages, max_overage is
> 2^31, the product wraps to zero and the penalty comes out 0 jiffies instead
> of the 2 seconds the formula calls for. The caller then takes its
> "penalty_jiffies <= HZ / 100" exit, skipping both the throttle and the
> reclaim retry loop.
> 
> Use check_mul_overflow() for the two multiplications and return
> MEMCG_MAX_HIGH_DELAY_JIFFIES when either of them wraps. An overflow means
> the exact product is at least 2^64, so the delay is past its cap even when
> nr_pages is a single page, and the caller clamps to the same value anyway.
> 
> Song Hu reported this and proposed check_mul_overflow(). Zhang Jiao posted
> an earlier fix using an overage cap; per Johannes Weiner's review this
> version uses check_mul_overflow() instead.
> 
> Fixes: 0e4b01df8659 ("mm, memcg: throttle allocators when failing reclaim over memory.high")
> Link: https://lore.kernel.org/all/20260818012115.65838-1-husong@kylinos.cn/
> Link: https://lore.kernel.org/all/20261029073857.974-1-zhangjiao2@cmss.chinamobile.com/
> Cc: stable@vger.kernel.org
> Co-developed-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---
Reviewed-by: Tao Cui <cuitao@kylinos.cn>

