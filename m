Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48468606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=CeH6hBzC
Received: by kanga.kvack.org (Postfix)
	id 5C0756B00EF; Mon, 14 Dec 2026 02:07:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 596E96B05B1; Mon, 14 Dec 2026 02:07:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AC4D6B05B2; Mon, 14 Dec 2026 02:07:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 28E0B6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:07:35 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8E8BBA8B33
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:07:34 +0000 (UTC)
X-FDA: 85541708028.05.5874E65
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	by imf24.hostedemail.com (Postfix) with ESMTP id 290CB180014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:07:31 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=CeH6hBzC;
	spf=pass (imf24.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797232053;
	b=pG32YTT8NjYQkPBFLdXbiy5Dx7+QD2gOsRf38W0Vmry2/GCbCZjUnCjU96LrOcj7Rp9Pa2
	tWeW473fzhdiWi2sIGRoN10VuPbHQ3YbbJYqefLuh5vREKrNlbC17ZWghmj7B0kSENbuuQ
	blOvxcyInRLHdepwj9f5EwpHSmArxFg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797232053;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XFR0jkxmNedg5Q9cbyc5yMQDxTU3BfPl9wVMrfzwzh8=;
	b=PYZM5lgEDfCrYZy8Dz9C8M6GnPIwizjTHY/x0fpRI7oULcTfHv1MtQ1BjC9foTVXpgVIv1
	Wh9KxAH+VC1/5ru52Qp3kxrbMzR0yR4JEo0cI6YV03BPonHzZ7PnWQhQtXiUlQ+EARtMeL
	XuE4v2oSB84AdaQcHgpXn1H18heXlUA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=CeH6hBzC;
	spf=pass (imf24.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797232046; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XFR0jkxmNedg5Q9cbyc5yMQDxTU3BfPl9wVMrfzwzh8=;
 b=CeH6hBzCA8+DN3ax/18nve668dAKFyv8+N02uWv18L1Myyt4vuOVxdDMxmuM+/NimQgdM7
 lqTt4/nIzmfTEOVqTiqdQzKR4ci5PX4ggNkhTAkdtRudhc1tTf00SA0JgGiFeFb0owsVky
 41BqnnhFy8XCFQCqGfiSYpVYOgDNFntGa8pN86lGQVkXfBqa92+8Izs1jfzxIP9BN0RYer
 qZKUem/DZqKRUH/Tg0Be+Hf7K6nnYhdpxx9Xmut3lGbKym6sKRotWqlGNQx5M8xUm8N+ke
 nk5A3ComIppwnEzzBUBdlDNTANzXSZb15c2hECmA+GvJPjUyOv6SJpSQweHQRw==
In-Reply-To: <CAGsJ_4wO6MeMSabn83jbZb25Wbc2jiCNo8Qo25AfvUfMTsBh1Q@mail.gmail.com>
X-Lms-Return-Path: <lba+26b1f95ac+e3c7a2+kvack.org+liuxiang.277@bytedance.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Bo Zhang" <zhangbo56@xiaomi.com>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/3] mm/mglru: decouple min_ttl OOM check from per-memcg size threshold
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: "Xiang Liu" <liuxiang.277@bytedance.com>
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com> <20261209143133.4163015-3-liuxiang.277@bytedance.com> <CAGsJ_4wO6MeMSabn83jbZb25Wbc2jiCNo8Qo25AfvUfMTsBh1Q@mail.gmail.com>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
To: "Barry Song" <baohua@kernel.org>
Date: Mon, 14 Dec 2026 15:07:07 +0800
Message-Id: <20261214070707.2990967-1-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: cek68pf8pm3qjg64sdncqwm6rzodzy6y
X-Rspam-User:
X-Rspamd-Queue-Id: 290CB180014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797232051-299600
X-HE-Meta: U2FsdGVkX18qfDhtfOsQJs37am78IuH/kQu5FqzX8B/F01kRJCo98oW/ryHkan99bXdMSRTS0vVO3nh/ukNJsjz7F8vLLel6YSNyCLxcaElHhFUg1rIlCcaAPx6gII3PD7cgxgFs6hBHuVPBJqo6q8KZe8A3hJi/As0oril0bnbCOSWl7Aki4kWXGuLJFvzyyXJ96yvFQyyVu7pCf+5HJkPik38PR25/Kbtf++r2eGLdD0YP+yy/rpB5Vpv+9WIpBQJnTQ8hzgChKXAS9IbBR5X1HGOWpl16fl7R1OdZH0mg9npvhVLFIoxq4so4bFw/r2oUaHOUP+MPP27yqSIhSDHAJ7vYdSh+vqv1SeuM8tId7hLFMimjzBaE7zLSd6QiZv6MeSVy92pDH+iAlGJu3eWRfAGCYbR5lmHVjru+z0ZTOdrJe3tNFLSxRavR4RxPDLV9DXGrszb4/aTvb3ugkyi6rYQuziPIpI0DmGwzkgm1ovLF8e8cuhf/x4ixo4l5qDaT38dt0ok/cgyM7g9H81bB/gctgHhO6pikYmNiBW6FjSmwQnzl+nmHuk+q5+/044HjLY9oXysxtsKoI/XwmpyrK4Kuno9bb3kHfb5I+Ig4SGRYt4y/Zj/GoEGbMpOGeam+d/aZ9bNF8itM9FG0kRoUGSTStWtjt6XITMgjlzxaVmTGg1MiAkdekJ9cKHIfjaHVTVN0oOs/mxGt3pmkyXDjh7uQ1yThWFxP9NZk0OstslNXs+7JANIkg2JQ4KQXwpMPWABe5pnVn8hGzN1y9T4xXDT1s4q38Sr2dVHSKrPY5QVQ7yqtdMCPDSUcFCRC05qsxKUKmY1UlVJa8Ahpv3TvNu3ouahmsIFbeA3MWA7JyZDzNXpLOuZgKnp7NTAV7h8adkc5lQ1sDCOG1EKHFzLj7308XrtbhDC6H6RTh6+JTpyjdGnoc06+HfKYd4zC2/owHUCqF6pp4VD46aR
 2j/44muk
 Dg8OD201lUttNnlzD87slzJ/VnIR1D4fLUXvBqX8CU9lkarZNW5Uzx2Mf7Z4JcRUUlCtA3ckAvjd5VaIO5m71z7BX0JZm/WhMEKVtXCm990mP2BkP3ulnD/N3/VgY9PRYEudRQSxXal7Luw8Qj7Ce5Vn044ZkGAMsYn3Yv9sC9Rac/ntgaQRPeR5lwEf0mFo7uc0Q+M8gy4/tm1zBVlN7pQ1rwl+m1JJJJd3gafzNiVR3RdW/aqJFGAGDVywELT7AF2UuL35ailcZ6UXSBpYCkTpEhjtHtKJirc7y7uMk5wrm0HvfR00edSJY2ofd4aYXTMpNYq/9cQ6UCMphrCLUTcfhvSkQsQyeu2ekAFbN5ApTAmLzdfhpKXs/pPAweC1vQWi4T72TGYeroLaUSbNPrWRX5SyHjVCNtXQgzOiUva4JIUWQZOEhFCZarQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

Thanks for the review, the Reviewed-by on patch 1, and pointing out the
Sashiko bug report -- I'll add the Reported-by/Closes tags and quote the
relevant part in v2.

On patch 2, I agree with keeping the loose min_ttl semantics and using
min(sc->priority, DEF_PRIORITY / 2).  Since set_initial_priority()
clamps sc->priority to [DEF_PRIORITY / 2, DEF_PRIORITY], capping at
DEF_PRIORITY / 2 flattens that range to a constant 256 KiB floor --
decoupling the OOM check from set_initial_priority() and making its call
in lru_gen_age_node() redundant.  Below DEF_PRIORITY / 2, it still
follows balance_pgdat()'s decay down to priority 1, naturally avoiding
Sashiko's 1-page residual issue while preventing tiny idle cgroups from
aggregating to MIN_LRU_BATCH.

I'll re-test and send v2 shortly with patches 2 and 3 swapped as
suggested:

1/3: mm/mglru: skip lru_gen_age_node() during boosted reclaim
2/3: mm/mglru: drop set_initial_priority() from lru_gen_age_node()
3/3: mm/mglru: cap priority in lruvec_is_reclaimable()

Thanks,
Xiang

