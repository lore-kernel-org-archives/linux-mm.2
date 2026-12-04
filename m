Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87BA5606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hcBpYMSG
Received: by kanga.kvack.org (Postfix)
	id 5ECE76B05B6; Fri,  4 Dec 2026 11:36:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59DF86B05B8; Fri,  4 Dec 2026 11:36:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48CF66B05B9; Fri,  4 Dec 2026 11:36:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 288746B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:36:29 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A466EA7FB6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:36:28 +0000 (UTC)
X-FDA: 85506853656.17.24A0D71
Received: from mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	by imf25.hostedemail.com (Postfix) with ESMTP id 68632A000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:36:26 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hcBpYMSG;
	spf=pass (imf25.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.107 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796402186;
	b=QpV4Dpz04Wz+IWi0HgcI4e6N1MFY/htbVxRG/kM/c4XeXLwFE8gElpGvw0F/qiVP5flwxV
	v0C3pB/FFOoJY+WFCLb4xdrUInU6F1QNwA+YIn23gUDC+OJiRkfE65ZgqGY0+Y1/P3cgVN
	TiWG/j5Abfg8wHW72PKb9w1UKRQ2USc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796402186;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pyb9GkQIWzQCUnpfJa2DRLjbakQGJJ05wdPqP+d8Gg8=;
	b=EvZGex4vIZKhmq7mDQdFw/Jo9ypgr+L/ddI4AV3/T1TycQS+YVWQkN/kHrdUW1kVSKPtiT
	CLSltsA1EbXaoxcrktd6qI+Sxe3oNjMK61+xlXYp2FvUXKO8Ja4ID5Kt6lWQQeWouQ8Ks9
	LniSLMj72G3vpmvia0/FJrexbLc/yeU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hcBpYMSG;
	spf=pass (imf25.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.107 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=wVGiZc2BbWO+FNrqePFcxsmP0s6X4u6DnESlyw1xNNs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796402184; v=1; x=1797006984;
 b=hcBpYMSGrGmYN6pFvaJxFkxVcuqgmSJRT+B35PBOnJVMTYGeBG2BnnkN4wDKuT69tcdeh+k2
 KojxdTEItQi0C1Agw226likO9cyzp/+dQLCaRYGm701IKwu3tm3mazQcPK3g1EGyr+vbLBge+Rq
 +94juKCfprdaye7hJMc5mMBs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a4dbaa9ac8ed91ec;
	Fri, 04 Dec 2026 16:36:24 +0000
X-Mizu-Trace-ID: a4dbaa9ac8ed91ec
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 08:36:19 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Down <chris@chrisdown.name>, 
	zhangjiao2@cmss.chinamobile.com, Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, Hui Zhu <zhuhui@kylinos.cn>, 
	stable@vger.kernel.org, Song Hu <husong@kylinos.cn>
Subject: Re: [PATCH v2 2/2] mm: memcg: fix memory.high throttle lost to u64
 overflow
Message-ID: <axLr7FjjNvqOT1XB@linux.dev>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 68632A000B
X-Stat-Signature: stb6165gno3agfft5ot686x8f5pmxthu
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796402186-372079
X-HE-Meta: U2FsdGVkX18J5gkTXc8yT6r1ThIVw1GXhWHtPbvNlayQl2b5I6Vv+n3ZG3E6u0NVMQQVdcBWymuGYofVgvzv290jggFdBfyWUq4BX33nCxEnx59hZHNdMkaPbCBK8EX/hvaT1ToaVi7K7ZOt5flvNn5fQxxjKf1MYk2+m9Y1lFZ9Cup3CCE08d36zE3BbC40insGOWckytcB3hUwz0odXwvjC63ngHK2JRx8UiLq0jK6GnjWLNO1oncFgQimYs+ATPino6SeGryMdQ/DkCfFDW3IkmU5n9ZqQpyyyyO9+0JaltYa3O0ifZOZ4X/jCps01cd77EVRyKnQ/BKxboFCkcJEzTIn1ez9Om09BF16Cpe7v/3QrU9OQia7vwxzSeU9vKHv4NWuI0vv/mP77JsY4Ee+096XhkAInf6NQv84Gf0ucIv3KYTyRWVz5yj/Qh3YaBqCy0vyRACWlWyz2d9JdgjelGdq9IzaKleZZCXZ56YIuT+XeTPe3+Sp7L6qVb9nGdyQe2i9cyCuQmYXHB67ml8OGqyC9uvTqI8OOf7WEON74TTqKK4C0xL/GociBP8i/eWEW/jPAilj97PWbLyK/nUoHx9TF2a4/3ikjGCSen/7Mre5y+JolElixhsy/1N6+9/kdF1yLzm1MmPypSH+UavF3gmDZiHwe1CWPvGJk6zHnFyhHr9Naj0MmkFr3lO5LsvpqCF6sYH2eu8FZpV9bHKDxwfk7SaYevutQ2vnxfj85UE2VpRe0yAQ4CvTrRree2UNHGvFNjcqrWdkjhwg9zsNxifepbARucMU9xFpd+uKxRIPf5FPJoR5eeBGKCEAJFua2vDvzf9ZDZZVL80h0RYIqPw+erfAn5PItnrCgx1rB7/nX7cNfSTczoCl9e3yk8D7xasiXfE+XGLxPl1/HyMP/mHpZJe56QZ+DED8RebQbw51Izwe1DESdMj6GBrmQXu6JDQTxN3a43dprmL
 aemTOYc8
 4toxZr45eaNeLh1jt9ri+7EEY9kkxC1nXexR2fgL+Saqdg6Q2seG0q62yyImryigFcpQhzGiD/0nbVyXM5uUShUNqVi4edMq9wuDHiAhQdta6wKTPJqh9j4EELYIIP2iZfd1ZzTxIQChgDqxI3E6LdOELymu3L76Tf8O3Srxvzcjfq/eONcDqVlrso6+lyXDu4uPWDxCDA83RAKpEstOyD7Riaf1qP6pYT3RIPY0MSKV6K80xQlLdKWuhTEfFJ9VV3nAvVFS8u8CoeZOK1mmdYi5LQ6/hNu1nQ2LTgqn9EMA72AOzMSm1MV5CTouCNc/Xn3cMZ5W3PjXlRsNFBCc7KeGDtMAVgrfSps/xmGejmKkZ9x0IogpLRvDgHjd3QF5l0gqfK4M2pB+7f1l3TZ5BplVS5lZWA2RJphLeQBNDJL8hDoaL8SzTlBwG2RAWCK7ieVp3iXmCzGTTyh+RjKkChtgD2sf6ZDWrMpsAjsQ61u0+DIYAGbp5TrMMMmwz3+UoUaBP3gX93ZaURD5VBeCU/aGRxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 03:18:20PM +0800, Hui Zhu wrote:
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

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

