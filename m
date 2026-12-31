Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E47C606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 13:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=RSF23VLz
Received: by kanga.kvack.org (Postfix)
	id 905636B05B4; Thu, 31 Dec 2026 08:17:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B62B6B05B5; Thu, 31 Dec 2026 08:17:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CC106B05B6; Thu, 31 Dec 2026 08:17:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 63EAA6B05B4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:17:55 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A8A57A0C74
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:17:54 +0000 (UTC)
X-FDA: 85604330868.14.6C62F88
Received: from out28-43.mail.aliyun.com (out28-43.mail.aliyun.com [115.124.28.43])
	by imf29.hostedemail.com (Postfix) with ESMTP id 096B8120015
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:17:51 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=RSF23VLz;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.43 as permitted sender) smtp.mailfrom=ck@hitmux.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798723073;
	b=092jDy3gpvm8rTykLXss6ZA1SCy4zhEeB9U9NnFas/UH7MurpGM0uYV5Wf8geL3FA8LuPH
	nrBHZCZ5ieCa6UnWn7SzZUjigdNgKnhrbLGRV1/VArYLsvcGyQn2i1rzi8sRRVuVxbRoga
	U4MH/8m/QxD6mJjkUz77DNU9IQgx2Nc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798723073;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PIhDsxTxXDhR/z8ftABo7r0ijHKasJRCYf2oVqUirO0=;
	b=QAkloCu3XMb5ULD+yFqHWL9m27AVjvoqNy7ErIF4OtDSns5yXM0F3jESB2h7HZydAyFuV7
	YxEZ2drHvYIWDbKjhRfNnMpYySsJ3u2ZS91+Nvv0nxkyoftn7gSV64l2qJbnxQa4h0eM5r
	yf+4UCkb2AKbM5Bwn1P3LGOfEImQK5Q=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=RSF23VLz;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.43 as permitted sender) smtp.mailfrom=ck@hitmux.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798723068; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PIhDsxTxXDhR/z8ftABo7r0ijHKasJRCYf2oVqUirO0=;
	b=RSF23VLzyUU2cH7zXfuG8yk01Hpq5qJlZg0E9Q9BE/z6RP50qdGivS18OFAPE+q8PVI9rtP1/VWzhwjLhI8oQK8bGvZQtq0bdJIEMzSqLLHFdLQeGboIvaWLkZ7kkGIiY2i2of6kCMSaIl3xTnh8kj4BB8RZt5dOymKhtpmpOeVb7jSHcAUxVGjl6EukoPysTAR4hlClaO4xHuhwu+tyRXDsZ7gulyCiAdtQ4g7h6iej7Dd3D+jKattjgaxlJ3yzC0yO7DS4RXJKDtbRwE+hcweXQ027A+cvmtj0MQUWdT6s42tIoGxxk45ly+UJbY+VrW25+hp+tw2X6yOVk2h0zg==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1132987|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.051784-0.011383-0.936833;FP=11040700797643611899|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=ck@hitmux.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kaZF6Jk_1798723063;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaZF6Jk_1798723063 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 21:17:48 +0800
From: Cao Kai <ck@hitmux.com>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Cao Kai <ck@hitmux.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dev Jain <dev.jain@arm.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] mm/compaction: optimize fast search freelist handling
Date: Thu, 31 Dec 2026 21:17:37 +0800
Message-ID: <20261231131737.567208-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <72dbba7a-ba5b-4b7d-84c6-3ac277ede157@linux.dev>
References: <20261230123826.288731-1-ck@hitmux.com> <72dbba7a-ba5b-4b7d-84c6-3ac277ede157@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 096B8120015
X-Stat-Signature: 7ters88n557xduz1dxu8u8jxucajx6hn
X-Rspam-User:
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798723071-581548
X-HE-Meta: U2FsdGVkX1/42lReVskkgGOH+Exw17SikBdX31ClR06Z25I9j7iLP5SwZRMgE3gq+bWXat7l9dW6QCDbQAAbe9cyUy0AXkJScXmBA/Fn0kt4j2U5xYlpv7bUMAQ+0488UX63WhVV/0PX9iNxOKkVJ3dQqmhgCOcgW8Kw/f0MQ+3lx5nN9LrOYzTgDwv0P8GQB+CQtuIUR/tsymvwiLhyVSSaw8IrBYTfgwy/m5vb17b0zmNHCh95cxdyHlnQCqzLGY1egNQADBilDD9FwepaOrHP/Dq/DnhZaShrcSfQqodQKz691BO+VKNbqiDQcd2flc0C6+frXCg6J+W4yJ/Ar3zNrq5RPQgnDBSPRHNuzpqm4AwSw0kmijK9/iIM+4CGT4+H/RJKxkbyyIkZB7+/TBFqRoJzl2JBETKFa9Gg+pXIynpZuBazO0WnLifUWu+olwDL7NusuczuWvv4AGIpxKIHSRUZIq98FPxL4BCykRI6nMe9gUoCigfaPU+2RogHovABF4iNTB6dX70PRRG//I653IVJDhdOqP2ZLC85Fp9708U+Alc9VyYM3qKT+iw9w9iNopYSj/QPxRCJrKC0QoZYGmmPOX/wo0sx7cf4gjL2OgF4kZ+Ljn9J5oM8oXKrdRmJZ3uwZBlb90h+C21/OC2S79DK+3OtpLOiDlRW8QQx50E9bodxhFj2ohgy+HT4R6l1Z6nYCIRTl6YDCLkfN7CYvnAXGu2hd8kmU8slszvjm3dnUuC1lZ3mKjtQPo0+k/GpaDw5SWnC366UXG2UuLSzgtuj6IIxzmgf/9hNX8mnQPxrTs+UoelMaswAg24lc9MaD9UdYrHYeP8y9pq9UVQO4MLqYMsGnHCAAZ8JHhzItLgnGHGD6JXy9Z7wYbeKqQt/FnDdkcgEAbk81Q/00OcIHcv8xoqCjzFPnem76yZiSUHaiFNncUWK8c0EhHpIM2Eyql5t5jeey7iOltJ
 VWTQWioj
 CzG4z4DJLMLMtw6MYut0Zq6z41jdPP8iUnwvdW+/VGm4CR6yEewgMySeuJcSk4lGTnYD7OmKA5m374U5P7uQZyCbQZmo2TU8fxcxuKza79dCKngGp1HYb0Kj6ugf7vsdeEto1bYC1wZbzpXAA3HS1ujpSnt9H2+DD1oH0at38pBooA5Ew31wt/jqWZk9wxAYNlPwCSRtAwaJXsGRBdxQJKmtE6kkOnA0WybiAVlLAhn/TGFybHm8UYfsZewk7VVgwvBdsubCwSBZaBZZhFfeW4t2+KRVvrzGkSdiIeMMwCHetDL407TJ3dG8jNZoQ2/hPRBZ9X6BVgDD7j7YxVB+ZISW8ZNnyHINrpGco4c9UHgG4qiqg/JcPpqd2uyaH0ZIU6AanCdyfFddOTnV/QfxcFCpiXQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hui,

Thanks for the feedback!

On 31/12/26, Hui Zhu wrote:
> The lock-avoidance numbers are helpful, but I didn't see any end-to-end
> performance results -- only "no THP success-rate or latency regression."
> Do you have throughput/latency measurements showing the actual
> improvement, ideally on a higher-core setup where zone->lock contention
> is visible?

I ran a 16-vCPU single-zone (3 GiB RAM, single ZONE_DMA32 on a 16-core
Intel Xeon Gold 6230) evaluation comparing baseline vs patch 1+2 with
interleaved AB/BA boots under fragmented order-9 THP direct compaction:
- W1: 12 THP threads (64 MiB each) + 4 concurrent slab/pipe churn threads
- W2: 16 THP threads (48 MiB each, no background churn)

Summary of findings (full tables included in v2):
- Under CONFIG_LOCK_STAT=y (N=10 interleaved runs), fast_isolate_freepages()
  (inlined in compaction_alloc()) is the dominant &zone->lock contender.
  Total &zone->lock acquisitions drop 12.4% mean / 10.3% median (W1) and
  15.6% mean / 20.1% median (W2); median &zone->lock contentions drop
  15.7% in both workloads, with compaction_alloc contentions dropping
  56.9% median (W1) and 41.6% median (W2), though wait_total and mean
  contention counts remain noisy across N=10 (e.g. W2 wait_total moves
  +41.0% mean / +65.6% median).
- On a clean non-debug SMP kernel (N=30 interleaved runs), median wall
  time moves -10.8% (W1: 843.3 -> 752.0 ms) and -10.6% (W2: 677.2 ->
  605.5 ms), median fault P50 moves -9.7% / -15.7%, W1 median P99 moves
  -27.7% (127.7 -> 92.3 ms), and W1 concurrent churn throughput moves
  +15.2% median (+8.0% mean, Mann-Whitney p=0.079), while THP success
  rate also moved lower in this sample (-7.0%/-11.3% in W1, -7.2%/-9.8%
  in W2), which affects wall-time and throughput comparisons. Because
  direct compaction wall time and tail latency are dominated by page
  migration and stochastic compaction deferral, end-to-end results
  remain inconclusive (all Mann-Whitney p > 0.05 across N=30).

I will include the complete 16-vCPU throughput, P50/P95/P99 latency, and
lock_stat results in the v2 cover letter.

Best regards,
Cao Kai

