Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AE46606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+h2Znqw
Received: by kanga.kvack.org (Postfix)
	id AF1306B05CF; Fri,  4 Dec 2026 01:41:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC8256B05D0; Fri,  4 Dec 2026 01:41:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DF8B6B05D1; Fri,  4 Dec 2026 01:41:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 708F76B05CF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:41:52 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8E8DF140269
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:41:51 +0000 (UTC)
X-FDA: 85505355222.09.3817939
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id A888840002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:41:49 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z+h2Znqw;
	spf=pass (imf04.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366509;
	b=iih2U3L88ZCKALURJXa6eGTo6gztBsuR0BW42rnOvhCeclqGWObet6iF6OQtGvmfwA0dkq
	RTEw2M7aRTrWpjiCIVO0S8PIjpEaYuxlpjF66KZ+0kwAoM7R2DbE9N//v7/AHJGuXL1W1B
	gRqmff+zorY0STmAXIzm731ZX8QPzMY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+E1ZCFCnZbjD/+5ZT5TjiQdI1n0Wi/IWzfOYCma1pRU=;
	b=yC9XOv7k/Fs1vZbh/9UcNkdK3HvDMUguOs8y4lpR/mYKVKP8YNh541ytL+9ALK1KbA8Xri
	ZVUoHrkoaeovi5llaWZYJNztgGd6XkXpLajINzcOOW7DhK8yDVI+m847301I6Ay1yrT6Iw
	Hgyy/k9jt2Yot1Vpxx9J88L7Ad5/pOw=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z+h2Znqw;
	spf=pass (imf04.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F8A7605DE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:41:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08EBB1F0092C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366508;
	bh=+E1ZCFCnZbjD/+5ZT5TjiQdI1n0Wi/IWzfOYCma1pRU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z+h2ZnqwAQQBmT7EpEHGVODbupE1Yy+bESB6eDOGcCw8bWTWJdLpJwV5muVo4kts1
	 v1+ukt/ctQ9fPs7rRKumDVote91ymEaGp+zCihX69P1FIIEqetbGR5wGIfrNJijMyj
	 +we1otpLJmOWPVR0r9Mfs6IasMOoig/U5qQTnal85Wwc/Lj9GZLHcOPZlr6ilOoSum
	 ZpaMr7E/00BgCWXGlaKBIbxQPx6ESnyzKMjZ9nMkKStHtbrs4qyC9cL1leODZwp/GN
	 MglSnhxD2dYVxGhnYW64Qzy8QrXQFKCu2564/eZ0HrRmw7CcwCm7bVfXOpf+iGivsN
	 b6UlwP99FEOhg==
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949dcf80821so48559385a.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 22:41:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhMvzHFZp+HctfE5odhGPCBqaIFb2fZOfY+uYc/6NqzjsfIZpvigP6z9H8+A990Wv5s0ACDZ11bw==@kvack.org
X-Gm-Message-State: APuU4Z+vvzT+BqaOZR/l3IiQ0HVovkJM4YQ2plNkOfZcjqJyJuupEea4
	WIvt7VLs0ZQMv+VWZgZHAxk9EToA1g04hq4RxM7sSkOAunlR7SC+YpIVFsNDhHUxjNc+/Bt85HM
	oKqksJAN80EnENdbUjv14BL+K4+wBBu0=
X-Received: by 2002:a05:620a:4805:b0:949:7c8c:54dd with SMTP id
 af79cd13be357-94a82f2b68bmr167563285a.59.1796366507397; Thu, 03 Dec 2026
 22:41:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114200803.23129-1-baohua@kernel.org> <20261114200803.23129-13-baohua@kernel.org>
 <20261203160122.1562883-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261203160122.1562883-1-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 14:41:36 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wUd5K99n+rsxNN0E_NwnW+hnNxkVZJxHtsP2Fa-HcdhQ@mail.gmail.com>
X-Gm-Features: Aa3M54py2xtLYbtRodOjV0VU9WFpAiBAhdgigM_F0ZymCJvMWPE2rRygNpBJDuo
Message-ID: <CAGsJ_4wUd5K99n+rsxNN0E_NwnW+hnNxkVZJxHtsP2Fa-HcdhQ@mail.gmail.com>
Subject: Re: [PATCH v9 12/16] mm/mglru: restrict eviction accounting to
 eligible zones
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A888840002
X-Rspam-User:
X-Stat-Signature: znko71p88rhui93nn4ddzu9fbwxz8ndx
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796366509-752554
X-HE-Meta: U2FsdGVkX1+3d4aMuX6bFmEyCCAIhxjQoZ08lfTXrBggaPYnpZkjeG8EdJJDFOUB0wML7a6tcJ+1xYqHE/kbVgjz73dbnlSfvJTlTRG/5JvE6EUyH3KyMayvRH5PJgyxobSIoeymuhC3rh5FwhdPd3/cNGrP4xp/paIE+DqmvCbyAl6hjWdXh0qFVvY6kM0YkROGdlkYUlcQ4CJ0E8dYG40YO5H8CGWZrZyg73cYN377pz9AYugKI6VLLQuSJquC4osAtM3pmR2VobfDiuB39AYTGhEhDbQCGGYZjZzpFmzQ7+zGx+7kz+vivNlLcphVPQ8bOMSpfd1xPfNwDbaBMzCw9bhW60tpiLg1ktXKc7R1jRbhvTmoStVvX+02mB6GMB7ANcV1dEwx0BjdOOMhkvLVlLLRnZTgg9xc72xw0RbddKiFAaPIKTn+1ji8DnZFOvUIFp3/2E1AsMTn18zFiOYlVoRsQkpeXO5d29kfqCGQNLy2PxAWa4JSRykRtf8Egzuvk/2fnco+hl3sxQLo0g7KWu51ixKP724SdWX1Mhbc7RSf6q7q8Ppj8wsPVM1YUOU/V22inl8LE2hlSph72636wBIRE1SQ5hIxicPsMh9qxuW2sODU1O6cYPu/YYKDaimGejK443FZeBiQjOJyIIR5hlWq4eAA/FvkXPzjcoYrh9KI0m/AlMgOaEZtoA/vU35hVVwt+00hZXn3+6tjrFvn+W8QAreAsORq6zU3YaOC6JE+kmEEeJMiShyIw425JaZgXLB1FFfGLjNe+U8jbjbj3RIGYC98rFhLmAaJ/OiUUgxkN7HCHi/XeFBMgqDZWyAOoSklGqNBaaq82CnyfAUWH/IzPrYO7NNYhWGuSnQVJub6RW7YLep+u/MsD1lD6iprM5cJxR4vI/z27Ha7ry71fe07038wYjlVtBm0xvRYzN41VYqNoe1YhERkzBA31fLLRlHvQIz8ZR7tbnq
 5Fj0b8sv
 qGIkrJsCyXZqlrC9ehgWAL7oO1X91DynS23x29UPm/VXaPYL25fVy8fGrRTIZ9+sYq0doN7E2PlZaBfUNXJtGMUxggcVdS9yvJAQF10M/kSzOit6yQu5JdxW+axE+GreVguRJN08nJq9hH+4oVywFL4yxtBNuujyWg0zpVjmcrq0+Z9PaWnxOUfpqpFEIfNFO+PdPyY1ctcAC1CnEwebGWQ3Jp+fhxBpqdaL+fS+sFtzcZ0kJUJ7lx9GMXeuYT9JiR5MqW1B7F9gdy3gxEh08kRfC47c50vBLhaML66hpWOPrpguCbW7I4d7pk5xM4T4KnWAZrSW/K5Wpvs+96ZWkwBw6OG8IL127IaUtH4yBcSBJL8B6IjvWpRFgdV1Mgq0xH7vDzDUMRreLvdOGZUgOiOH21VMYJVkNnM9UbhlRqMuLIycy8omEi6tsBcqjMMQIW71/EQ6Jx0DEczRvYGvzfjXHgPwjMyisYh7a1OnXu5nMQQ3YEncStXYnbcnwK5EtJl6MXbZRvoIy6MtyBq/hN0oKcl2kGNJpgfJKTMnXRqSyurSN9FWGBJ/OA6pOdAz5KuJFw+TyMTBy1PQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 12:02=E2=80=AFAM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> Hi Barry,
>
> > Second, the LRU size check is coupled with the min_ttl check,
> > which can lead to premature OOM. For example, consider a system
> > with 100 memcgs, each containing fewer than 16 MB of evictable
> > folios. At priority 12, shifting each memcg's LRU size by
> > sc->priority can yield zero, causing all memcgs to be considered
> > unreclaimable even if their generations are older than min_ttl.
> >
> > These issues should be addressed in a separate patch series
> > rather than as part of this eviction accounting change.
>
> I looked into the premature OOM side of min_ttl on mm-unstable (leaving
> the first issue, per-memcg min_ttl enforcement, for a separate
> discussion). Are you or Bo already working on a fix for this? If not,
> I plan to put together patches for the two issues below soon, and would
> appreciate your feedback on the direction first.

Hi Xiang,

Thanks for reaching out. I really appreciate your efforts to fix
min_ttl, as it's quite a mess at the moment.

>
> 1. Regressions from commit 30d77b7eef01 in lru_gen_age_node()
>
> Aside from the sc->order !=3D 0 OOM issue discussed in Bingfang's recent
> thread, tracing your 100-memcg (< 16 MB each) example turned up two
> other quirks from commit 30d77b7eef01 ("mm/mglru: fix ineffective
> protection calculation"):
>
> - That commit added set_initial_priority(pgdat, sc) to
>   lru_gen_age_node() specifically to lower sc->priority on the first
>   pass and avoid premature OOM when min_ttl_ms is used. However,
>   balance_pgdat() calls kswapd_age_node() before kswapd_shrink_node(),
>   which is the only place that initializes sc->nr_to_reclaim. Because
>   sc->nr_to_reclaim is still 0 (< MIN_LRU_BATCH) on the first pass,
>   set_initial_priority() in lru_gen_age_node() returns early as a no-op
>   and leaves sc->priority at DEF_PRIORITY (12).

Yes, this is indeed a problem. The code is effectively dead.
we have two places calling set_initial_priority().

1. lru_gen_age_node()
2. lru_gen_shrink_node()

1 can happen before we set any value to sc->nr_to_reclaim. so we are
returning immediately for lru_gen_age_node().

static void set_initial_priority(struct pglist_data *pgdat, struct
scan_control *sc)
{
        int priority;
        unsigned long reclaimable;

        if (sc->priority !=3D DEF_PRIORITY || sc->nr_to_reclaim < MIN_LRU_B=
ATCH)
                return;
}

> - Boosted reclaim with !sc->may_writepage (and !sc->may_swap), where
>   the node is already balanced and lru_gen_shrink_node() bails out
>   immediately, is not excluded from the min_ttl OOM check either.
>

I'm not sure how you plan to exclude this case, or whether it
would already be covered by your other changes.

> If nobody is already fixing these, I plan to send a fix for them soon.
>
> 2. Decoupling the size check from per-memcg lruvec_is_sizable()
>
> Even with sc->nr_to_reclaim initialized before kswapd_age_node(), the
> granularity mismatch you pointed out remains. In shrink_one(), using
> (size >> sc->priority) per memcg works because reclaim is progressive:
> skipping small memcgs at high priority simply prioritizes larger ones
> first, and if that is not enough, balance_pgdat() lowers sc->priority
> on subsequent passes so smaller memcgs get scanned later. Reusing
> lruvec_is_sizable() in lruvec_is_reclaimable(), however, turns that
> progressive per-memcg filter into an irreversible node-wide OOM gate on
> the very first pass, before sc->priority ever gets a chance to decrease.
>
> Instead of summing the whole node indiscriminately, the idea is to keep
> the per-memcg eligibility checks unchanged -- only memcgs that are
> unprotected and whose oldest generation is already older than min_ttl
> qualify (young memcgs within min_ttl contribute 0) -- and sum the
> evictable pages (across MAX_NR_ZONES) of only those expired memcgs in
> lru_gen_age_node(), then apply the size check once to that expired
> total. Compared to the current per-memcg check, this avoids premature
> OOM when substantial cold memory is spread across many small memcgs, at
> the trade-off that if expired memory is scattered across many tiny
> memcgs, kswapd may spend extra passes lowering sc->priority to scan
> them before triggering OOM.

Do you mean something like the following?

for each memcg
        if (unprotected && oldest_gen_is_older_than_min_ttl)
                total +=3D lruvec_evictable_size(memcg);

if (total < some_threshold)
        out_of_memory();

>
> Before sending the patch, I'd like to confirm two semantic questions:
>
> a) Do you agree with moving the "big enough to be helpful" size check
>    from per-memcg to the sum of expired, unprotected memcgs on the node
>    (or do you prefer dropping the size heuristic from min_ttl
>    completely, so any non-empty expired generation defers OOM)?
> b) If we evaluate the size check on that expired total, do you prefer
>    keeping (total >> sc->priority) -- which scales with node size (e.g.
>    allowing OOM when total expired memory across a large node drops
>    below 16 MB at priority 12) -- or using a priority-independent floor
>    such as (total >=3D MIN_LRU_BATCH)?

I was wondering whether we could drop the size check entirely
from the min_ttl OOM check in kswapd and rely solely on the age
of the generations.

But then I realized that empty memcgs may not be aged at all,
so their generations can be very old. Without a size check,
we might mistakenly assume that there is some memory older
than min_ttl available for reclaim.
It seems we still need some form of size check after all.

I'd lean towards a simple, priority-independent threshold(option 2):

if (total < MIN_LRU_BATCH)
        out_of_memory();

Note that Bingfang's patch addresses a different problem, where
higher-order allocations can lead to excessively frequent aging.

I'm fine with going ahead with the interim fix below if fixing
the underlying over-reclaim issue is going to take longer:

https://lore.kernel.org/all/CAGsJ_4w9-YnL0kMg+6KitrpDyoeJxGeY9Yg5CmrAiEeWqa=
h-cg@mail.gmail.com/

Thanks,
Barry

