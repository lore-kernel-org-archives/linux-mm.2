Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76161606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 08:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Fa/bBoEq
Received: by kanga.kvack.org (Postfix)
	id 2A8386B05B1; Sat,  5 Dec 2026 03:58:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 258E06B05B2; Sat,  5 Dec 2026 03:58:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 147FF6B05B4; Sat,  5 Dec 2026 03:58:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 854F96B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:58:30 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EA9E41A05BD
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:58:29 +0000 (UTC)
X-FDA: 85509328338.24.A951FBD
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.8])
	by imf09.hostedemail.com (Postfix) with ESMTP id B0378140005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:58:23 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b="Fa/bBoEq";
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine);
	spf=pass (imf09.hostedemail.com: domain of nzzhao@126.com designates 117.135.210.8 as permitted sender) smtp.mailfrom=nzzhao@126.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796461107;
	b=kR6wJHBRbEnYaQOzN+YJHme+rv5QOJA1xM6oxPQLyvQM4UiwCpU2j2sE4XBKRD/3c92CY2
	tZjDpuJbidgrKMSyof9JQEAhYPuHfxWMIYqCJslHOoxRlMwr6PZ0zV1F8oXwcTEoz+DR83
	KGM15S0m23E5K7T+zxwHViB8AGATkHM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796461107;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6rngEAvw+6snxrBxk62ZMY45mXV3i7SMOLc3ke9vnvQ=;
	b=4r6MfkwTTbqbg9ANsPb7sqlYoXJ/GWPXdnlwvnZjb8oQOUdXUUIf72IoGFle8Krqx4A5Ta
	/lqPpQ9kew/+0SdCdGALcL+q8F3cZ2BLn+x+jDRyPnyV0APTt6gLmJ1aPNpwC6k57l8DzY
	fGDtDZOGXzqyuurjNvPYM165GY1mk4I=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b="Fa/bBoEq";
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine);
	spf=pass (imf09.hostedemail.com: domain of nzzhao@126.com designates 117.135.210.8 as permitted sender) smtp.mailfrom=nzzhao@126.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=6rngEAvw+6snxrBxk62ZMY45mXV3i7SMOLc3ke9vnvQ=;
	b=Fa/bBoEq39IN/f1jg5otHbBpGCdoCTVBxVBMbigavUR+77TRrad8LNBrS4nXNi
	J3EglRb8bWpYn/7Zrgw/rFHi55mKEQdsS3I3Gpw+vM0qEDS0ILHzO/UYAOf70JxU
	zkb7oc/lKmFecXb8rXW7xSB9Z6oyeRwtzhhtf0GdtAYGY=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCkvCgD3X_wK0hNrFmXgEg--.34645S2;
	Sat, 05 Dec 2026 16:57:47 +0800 (CST)
From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred compaction
Date: Sat,  5 Dec 2026 16:57:45 +0800
Message-ID: <20261205085745.12736-1-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axI4Om3xVmMSG9R7@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org> <axI4Om3xVmMSG9R7@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCkvCgD3X_wK0hNrFmXgEg--.34645S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFWktFW3Xr4xtr15CFyxGrg_yoW5Jr18pr
	Waqryqya98XF4xGr1UtF1xXF1fuFs7KF4Y9rn2yF4FyrW3CF1rtr17KFWUJFyUXws3X34F
	qFZ8XwnxAFn0qaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRm2N_UUUUU=
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBsQtWJmsT0gu98gAA3k
X-Stat-Signature: utx91553e4ryz9psy3s6rjeq9kj7ewii
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-Rspam-User:
X-Rspamd-Queue-Id: B0378140005
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1796461103-208269
X-HE-Meta: U2FsdGVkX1/rJbtbihDdsxP0gTk4VHuda3PTtiwD4sfNkA6SbISqjGzWrySqw/QySTCHDNqdIcC+S/QU9jtT+awo5eQuqrnhqe+1EM07cYa0Mgi4sBCHDbtIng8Z/u1hPd8vgVypN0WwL+XLzdFk0zlgIjTE6N0HAqKjQyQkJhohxCdahewNR7kvq2GlFu71bk7VAjxWbMoP3xtoHqtTTJQ0rjADdYMO4pQ/ChuJTvTuN6a6AAS+nwCxn2p4IOX4R0OAhzwcZm6uUpxNDErI9BitXPURnQWTrCDp0Uu3XH4hWDBUir+kVeEaexlsyjny72L06u0d2GJ5NtfdDmyiwSjIAa2TsNXV+2gLDG7/kUh02YiItBGdSPgRJlGNBQPLEO/g3jwzp+qI9F9W5pQidHH8/D2nlAE9bkqe/M9Jn1a/fALKXsVmb3hcYSxuX34DH60NBNV1wdXofRiFgCSk9raULA6+ZTpQz21zm+j1QUqCioEuZB4Uq5dWDzQhh6yem/+C/1M8OyWJBXysMbOBlyJzFgVfDp3VpTOYm1Vewg/9T/b/PozcGRxSBA4kFJUVWm2fYr5ZTyo6OudsvXSTaH3rFjdzBHThan+YkSc0VtnL7J8GCUh9VdTLVPNQFH+6QPis/4okq8sKH8JaxZp95SH+XbBjyzxJVKgfexofo3vyTBrqR/5MHwZDQQK7K5vJOAue+wIrvOqbA3LZRT1aZMkToSUBKdNvkPquo/y3OsrIPZYZHcYh/AP461Ds7CDuWeDz6SKkOqKGzZwd2DCBoeM5XPTneao5B7lHW1WPHku3Y8WbNe4ZuIusKWyhne+tLpHsi6hFxD47iI4fFalKA/uLHjdQaIgBlgqu8ZdXLOe2GuSq5pdNVUvk2W0b7ILY5/fDQDHNow5LQltVLPA/cIJnPs7rSWheqLusSYp3Tex+4luQjMxyT+SW6ojOKej0C8afIXlT76HwBtvM+pR
 5ornsUpv
 hXeNfnlUOR0wp/y1M4xAGds0Li0xvo6m6RGORv60pCsq+coFjYIe/GUI+xaWX4kOq4FjK/VwgIabMn35kTxL0RKsRrHT3QcXSt17musXSH8g9HbMTI3fxb4EgCzA96mhti6aI3KbfingbYwOcBo/SEKuFSLJy5dkkW9AfgEjLhIzadRp2Rk83RbeKs7yW5od5NSLow6YclVB1QkZdF+zskG5WJHQiG4113pl1xeVCyJbMG1eKQLS2afFNgD6Kgtt80NfBPbDgEPPjnnaFUThHWyVE4QdbZthHDoWHfu2wc5TWIz2y/JdaLCzw4ANde1Qymyx6O/vhqYi1IBI5lV/2U1oL0sg06Tqi0fQyPiVmI3s4wONwQK8qfE/9TieAaFhrWzOcHEvtQoHYPxsl2+IRbKSgw6F98ICH6qAybn0wbDZZMD5p9gdy2WZpIP9Aq79KmqXUjjh17Kgi/XlOSWfJSJHt77R3s78jmLlGZwSYGVqlRW2y9RjNkFDa4wX+Fet4mWlZWwAkmY/WuPqbYwWz/AGUt1ELLefA05x1IbNY7mwogmrHKUbrCJACiM1Q8FfNLq2+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>	pages_to_free = zs_pool_can_compact(pool);
>	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
>		goto backoff;
...
>backoff:
>	if (shift < ZS_COMPACT_MAX_DEFER_SHIFT)
>		WRITE_ONCE(pool->compact_defer_shift, shift + 1);

Is increasing the delay every time the threshold is not met a bit too
aggressive?

I tested this on Pixel 6 with a shorter workload. Sampling the wasted memory
(mem_used_total - compr_data_size) time series, the dynamic delay (5s-80s)
gave a median waste of ~33 MB and P90 of ~127 MB (P99 ~217 MB). With a fixed
5s delay, the median stayed at ~18 MB with a P90 of ~47 MB (P99 ~109 MB), and
with 1s it was ~15 MB with a P90 of ~31 MB.

What happened was that in about 62% of the executions, the work ran when pool
fragmentation was still below the 5% threshold, taking the backoff branch.
Because so many checks found the pool below threshold, the delay quickly
climbed to the 80s ceiling (about a quarter of all queues were at 40s-80s).
As a result of staying at 80s, waste above 100 MB lingered for 15.4% of the
run time on average (ranging 9% to 27%, lasting 14-71s). By contrast, under
fixed 5s waste above 100 MB only lasted 1.1% of the time (2-3s episodes), and
under 1s it was 0.3%.

Looking at the queueing side:

>static void maybe_schedule_compact(struct zs_pool *pool,
>				   struct size_class *class)
>{
>	if (!READ_ONCE(pool->compact_threshold))
>		return;
>	if (delayed_work_pending(&pool->compact_work))
>		return;
>	if (!zs_class_can_compact(class))
>		return;
>
>	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
>	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
>}

Could we also check the pool fragmentation threshold at queue time before
queueing the work, and only queue when the threshold is reached?

In our data, about 75% of the works were queued when pool-wide fragmentation
was actually below 5%. Under active churn, zs_class_can_compact(class) almost
always passes for some class. These premature queues are the direct source
of why the queued works repeatedly run, find the threshold not met, and
rapidly push the delay to 80s.

Perhaps we could consider a dual-watermark design? For example, check against
a lower watermark at queue time to avoid scheduling premature work, and check
against a higher watermark when the work runs before actually compacting.

What do you think?

Thanks,
Nanzhe


