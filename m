Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 152F5606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Z3gBmBLV
Received: by kanga.kvack.org (Postfix)
	id A1C6F6B00EF; Thu,  3 Dec 2026 11:02:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CDA16B05B1; Thu,  3 Dec 2026 11:02:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8955D6B05B2; Thu,  3 Dec 2026 11:02:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5BE0D6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:02:15 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 898331A0777
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:02:14 +0000 (UTC)
X-FDA: 85503138588.07.0AA3982
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	by imf20.hostedemail.com (Postfix) with ESMTP id 2969D1C000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:02:10 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=Z3gBmBLV;
	spf=pass (imf20.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796313733;
	b=yQm0acdOIWVZwxN/WFpRKZNtDLhzVlG9AM4t6tLofzg2lYW1WOXSrF708a+u0ch5uHkY70
	gQQ18nBQbPtYnTOsmFSpVKnCmqENAupDF7PDJwqJwwcoY2LOknFZYeUmWCBQUIf7a0W7Lv
	tgZLPGU2Ju4Nc20283x5njwJoK+klD4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796313733;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A3J7MFiIdnMWbyRdlXlbs1ph/d9/UfKx4i0LQbukfqw=;
	b=zRsufwH0xFju1OPu6WzSLfIYDhPTUAUFhpefBupr3JN+2LlmdSAQMHELGMpAX4VfG95I2f
	WYEVkVrJlosNE2PQ+UjC2LqKRaNn6/hdOmMnpXop38vYxQb9hSNN/4UPx5gEkvQIuNUoX5
	TX2CEqODgrJcOUN5WxLGKDZY/k5I59Q=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=Z3gBmBLV;
	spf=pass (imf20.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796313726; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=A3J7MFiIdnMWbyRdlXlbs1ph/d9/UfKx4i0LQbukfqw=;
 b=Z3gBmBLVwebzoH99mnSZX/+1EpUJbizTwafDtHZ2rVMMHtKG/yMFtHLx3MHfXJQ6gQ0TcQ
 BNfeDF0PrJFyX3yvwJWRVVIySVqSWelBZinIBIRonV8QZtYSu+UaLgV4YI3rN+sbuxoY/N
 cmqx7mvYUWszg6p4tk71CWvgSfHhj/WmY+V26p3HpXl56Hg2TB9DjpQGfy06gWfwq5sTFe
 3GrcF97Bo2kaHsz2iJtWBuPdCUnaDk0n5N4sjv6LZUhE2M6Sz0bYb/s9z/CwQzXEpOWLOc
 yuh+ZZtj79eo0EicqGCFv/SO3MAmbwvZp10zeltWmQZMqYbL8Md1FLnzzNVeNg==
X-Lms-Return-Path: <lba+26b11927c+aa0289+kvack.org+liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
To: "Barry Song" <baohua@kernel.org>
Cc: "Xiang Liu" <liuxiang.277@bytedance.com>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Yuanchu Xie" <yuanchu@google.com>, 
	"Wei Xu" <weixugc@google.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, <linux-mm@kvack.org>
Subject: Re: [PATCH v9 12/16] mm/mglru: restrict eviction accounting to eligible zones
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Date: Fri,  4 Dec 2026 00:01:22 +0800
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261114200803.23129-13-baohua@kernel.org>
References: <20261114200803.23129-1-baohua@kernel.org> <20261114200803.23129-13-baohua@kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Message-Id: <20261203160122.1562883-1-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Stat-Signature: 68oti5a5krn6b7ffooubyerw3rpswiuo
X-Rspamd-Queue-Id: 2969D1C000F
X-Rspam-User:
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796313730-575365
X-HE-Meta: U2FsdGVkX1/QCN55plGnKsoKzpTfl1RXAyWo15IoNzFEl/I4AXHoNQUfJi+l7xaTAulW/SZZBYhe7T+QM4IGoMHTZrFL9OJINr04GFmLoH5X6XrJGINSbesMHTSAvtLvXe1rfwVXyIqZF1RzvdHpqPyIYN3H/q5SQvDc+bGNCvwrsWQFbZD3OY6FwpTIcf7w0HrvD5IDXplO+U1UxXaB6EU3tzBdXSIGKDYoAkulNm+IxBIGBKNea85n5uR3lGkXmaTpVptXyTBtVjjpKLJhCdxfIqZeOYbROjta7c3rZSfIp3qQ6dcBZ9wNLgBqwgnHasQjA3/kfVuEwe2NwX7MiSt5cq/Cf10cOqI4UlBeFFfvGV14Bi0PCKwZTpBtraVeZAWK/aOImqvfxGntzIPgX0MW2G6Q1NUKb24FalSHxmDeP9Ed9UDhVT889sjZ9nogYwKybAxs8XFY/5u9ylRD4Z55fuVUZ0ETYF0X1Q8MmWRevDseK6S97LsRysZS3UxuZO/Rf781O2JaPlZvfN11bfRF7y27mBGFZXsKtismrAtTlgRZV5zKGtbW/BhwUShxZ4HLQDDh0Dgbqisu1EhofzT9H10RSgM38bMUABOJNcuylCwKBdFANSHWfIA7GIu3xd/mEpl4yZzU+KKQl2a5sYM5AIu6B/IDNCHu67nHJIsEUSc7D/xDG1EPxC2BZFjM6rH1l4HS+ecchci2wpktU/WS72LsrvcPJWGb0xJY8T9i0x3sMXRm7qIpdfxExwZDC/tJOhY97U+uBtH1UIWNql5ak1idO9ORu7HNbFBT41erB1wZs54XeXRJPmS1UFomLeCzVcR69MFB9mcdG36JdtusD7TOPXqv+1tf95x1K7Pv3+ikUsYWkpHQ+vyZOsYdkxukaBPOCeHnVeDS8XZgewfTC6XdSBPYfh2wuLLA3OttBKL2ABW8eZhwHH+59CKtFlELnZscK2CbfRorptW
 83ZuXXim
 cicpxHUIzGs81/jOiCySE2Z15ox1wdTfVwQNlnS5zyzeRRYVylAPjDwbXX2g0GR4RMJCS4EXK5sBXJMpTId8u2llSBv335jKrwT9VlXJPXgwmAAwTxuGOyin51nCtSxx6IP5GwoDfZBodo5zFO3l/guag6RCqmoSJ5oLjxDpyHOQAnQnI101YdbxazRPDSvB67DTi3mtW3CY+3POkDLfDUgWVt4z38D/1uJwmMqfAieM0yoyiio20tnDgMBjf+mZIG5FoI6yKmQO+oJ4pCm1mUmzoXgI2Yq0u+gm1j0O7THTpdOWjvgztrdTQ2FmoXJWPlHIFL3Fi8M/JhlOxeP8wRho/s78l+dx/rr9y9iB9eGb574Rfe2rql4GS/OHO/QSeyf6JbJ5mB9LZ2Tw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

> Second, the LRU size check is coupled with the min_ttl check,
> which can lead to premature OOM. For example, consider a system
> with 100 memcgs, each containing fewer than 16 MB of evictable
> folios. At priority 12, shifting each memcg's LRU size by
> sc->priority can yield zero, causing all memcgs to be considered
> unreclaimable even if their generations are older than min_ttl.
>
> These issues should be addressed in a separate patch series
> rather than as part of this eviction accounting change.

I looked into the premature OOM side of min_ttl on mm-unstable (leaving
the first issue, per-memcg min_ttl enforcement, for a separate
discussion). Are you or Bo already working on a fix for this? If not,
I plan to put together patches for the two issues below soon, and would
appreciate your feedback on the direction first.

1. Regressions from commit 30d77b7eef01 in lru_gen_age_node()

Aside from the sc->order != 0 OOM issue discussed in Bingfang's recent
thread, tracing your 100-memcg (< 16 MB each) example turned up two
other quirks from commit 30d77b7eef01 ("mm/mglru: fix ineffective
protection calculation"):

- That commit added set_initial_priority(pgdat, sc) to
  lru_gen_age_node() specifically to lower sc->priority on the first
  pass and avoid premature OOM when min_ttl_ms is used. However,
  balance_pgdat() calls kswapd_age_node() before kswapd_shrink_node(),
  which is the only place that initializes sc->nr_to_reclaim. Because
  sc->nr_to_reclaim is still 0 (< MIN_LRU_BATCH) on the first pass,
  set_initial_priority() in lru_gen_age_node() returns early as a no-op
  and leaves sc->priority at DEF_PRIORITY (12).
- Boosted reclaim with !sc->may_writepage (and !sc->may_swap), where
  the node is already balanced and lru_gen_shrink_node() bails out
  immediately, is not excluded from the min_ttl OOM check either.

If nobody is already fixing these, I plan to send a fix for them soon.

2. Decoupling the size check from per-memcg lruvec_is_sizable()

Even with sc->nr_to_reclaim initialized before kswapd_age_node(), the
granularity mismatch you pointed out remains. In shrink_one(), using
(size >> sc->priority) per memcg works because reclaim is progressive:
skipping small memcgs at high priority simply prioritizes larger ones
first, and if that is not enough, balance_pgdat() lowers sc->priority
on subsequent passes so smaller memcgs get scanned later. Reusing
lruvec_is_sizable() in lruvec_is_reclaimable(), however, turns that
progressive per-memcg filter into an irreversible node-wide OOM gate on
the very first pass, before sc->priority ever gets a chance to decrease.

Instead of summing the whole node indiscriminately, the idea is to keep
the per-memcg eligibility checks unchanged -- only memcgs that are
unprotected and whose oldest generation is already older than min_ttl
qualify (young memcgs within min_ttl contribute 0) -- and sum the
evictable pages (across MAX_NR_ZONES) of only those expired memcgs in
lru_gen_age_node(), then apply the size check once to that expired
total. Compared to the current per-memcg check, this avoids premature
OOM when substantial cold memory is spread across many small memcgs, at
the trade-off that if expired memory is scattered across many tiny
memcgs, kswapd may spend extra passes lowering sc->priority to scan
them before triggering OOM.

Before sending the patch, I'd like to confirm two semantic questions:

a) Do you agree with moving the "big enough to be helpful" size check
   from per-memcg to the sum of expired, unprotected memcgs on the node
   (or do you prefer dropping the size heuristic from min_ttl
   completely, so any non-empty expired generation defers OOM)?
b) If we evaluate the size check on that expired total, do you prefer
   keeping (total >> sc->priority) -- which scales with node size (e.g.
   allowing OOM when total expired memory across a large node drops
   below 16 MB at priority 12) -- or using a priority-independent floor
   such as (total >= MIN_LRU_BATCH)?

Thanks,
Xiang

