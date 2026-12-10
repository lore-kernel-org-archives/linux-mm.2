Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75B73606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UJqwUVbo
Received: by kanga.kvack.org (Postfix)
	id 843C06B0606; Wed,  9 Dec 2026 21:02:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81B1A6B060F; Wed,  9 Dec 2026 21:02:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7589F6B0611; Wed,  9 Dec 2026 21:02:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 52B1E6B0606
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:02:59 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E575AC0632
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:02:58 +0000 (UTC)
X-FDA: 85526425236.14.45B043B
Received: from mta1.migadu.com (out-187.mta1.migadu.com [95.215.58.187])
	by imf15.hostedemail.com (Postfix) with ESMTP id CF5EFA0007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:02:56 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UJqwUVbo;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.187 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796868177;
	b=sJPLRHsXTgvRPHvgvvbWKDANdDTcBHUd2d2rv4h0HuRG91NwtW8ZvEgVPaWAUvVNdVtEFX
	Fu0vDKaFUmYVSNVdjDghSVbS97yscQfC98AvwdP93adbf4jiEQzZNEatRaLiaEOLX06I8/
	n/badgyAnHu0ug4r/FGm6tod/Xs06oY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796868177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tgWO76pQ/lZcr6oG1rSivJxn6VyqO8DccniTaN2A0gg=;
	b=rxcOvrKX0OrOvR3frJxEoVAdV4gSEVx/2501DTd0YtouqozLR6nlDrvILNRaXWF7VIFwgC
	P7mZm78rGTP2JAy5YSKtmI7qRdFZlY4j+ikgblQqrrPc0I9623Khipj1+szFsvd+qCuLWG
	QarK4b1cRGkpWqi8wolg3VUMpegmkNY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UJqwUVbo;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.187 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7D65g1wET5N7o5HHhm6tn6RHni0XaPrj0FjnrE3suLk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796868175; v=1; x=1797472975;
 b=UJqwUVbo47UN04ZY28E+UcTVvTkGWjjPal6jrBMewnKxyGG7KeUZVYNzYm0jUnqrWTCGsxqe
 s1b1y13VVq3K/Cjmqk7/0n9Tju19lE+ulo2AuCLc0Jq9t0U1xuyAZt0hblwr1rhU+xZeMDaUm5s
 xgnEFOJlaV6dG+dlsTeY0Wn8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 25ce809378228f59;
	Thu, 10 Dec 2026 02:02:55 +0000
X-Mizu-Trace-ID: 25ce809378228f59
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 10:02:47 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, david@kernel.org,
	kasong@tencent.com, ljs@kernel.org, qi.zheng@linux.dev,
	shakeel.butt@linux.dev, axelrasmussen@google.com,
	yuanchu@google.com, weixugc@google.com,
	baolin.wang@linux.alibaba.com, liam@infradead.org,
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
	riel@surriel.com, harry@kernel.org, jannh@google.com,
	lance.yang@linux.dev, hannes@cmpxchg.org,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH v6 2/4] mm/mglru: add PUD-level Bloom filter state and
 generic helpers
Message-ID: <axoIR6qmK_2id9J1@fedora>
References: <20261127061630.11290-1-baoquan.he@linux.dev>
 <20261127061630.11290-3-baoquan.he@linux.dev>
 <CAGsJ_4y1QkHph7MqgDLbfrrdkZkNiC79_U0hc8W8qMZABuCLTw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4y1QkHph7MqgDLbfrrdkZkNiC79_U0hc8W8qMZABuCLTw@mail.gmail.com>
X-Stat-Signature: fch9wdt7muzz1pjepzc3rnc9b6p66hu3
X-Rspam-User:
X-Rspamd-Queue-Id: CF5EFA0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796868176-735618
X-HE-Meta: U2FsdGVkX18ktf7majx5DnHNm9L0n5JO4rYIrbwsDoLabvuEq3a+pC+6lVRlwWCRxWK0H7BCPZhItjHraZ+KXripjaHFQLS1/fcp+2lPOqIx+Lk1+mY9Z0/g6OjoDMVFt3/ASEUljeFGtGGG49t2MEb/P1QBdzD6zqHGHXoR5C67VxPJjL7P83TjH5SALGX3g08yqGn4oIjJEkdSE4uvOMdl97u+2Vprxnz8WBwmv8zknQRlqSUtAwYy1ar1rswIqaAGy2SWC8OjfsY769FjwYv6wBSsCwq9W9UEOKlVzlp6pOGIXWhn7278mA+cmSrU89mWx1CZLexsnDdfwSE66JMsRhtZMCm5/k4GDRxt+DWZhtYQBOW8YrMrgFAVs9BN2PDMo0po7QAztF3qMF5CtFYXEmM6aaDkBPnWZ3HC+Zo6JE64t73b69VFsioddvW8ZGJl3VYXlzmAoi6+U7LjlcZxyE5CkPF/GP4lgQE3E5rANavFXYTAdcjpdkMnb/0BrnnOaY9a3ABKhoUukXyepQLkdUo3z3ejA2lH2ZRlHGG0mxMxXclKKC8GwlL6OXt64QS6PK+6OtHZmPOHA/5yWAg1jkkb6503aZDVHYSIDWg+2F7MTBZQ3DY1aEaSdKLJcflGkbicwauTc3HwxV49hCcVnpjQhSxLAI/FJxMkl4zHXAJbWxowEHjss7SBhN2bmIAjR/RfYsmlK+FUBA3+IHRdIaq8w9pe6+1hOn3IGbXwPHBXdfiAcWUEbWCuMyuPq9L0dlG9Z7IZRqbV7IA7ctwVPYwbpTO/hx0UIC6pnW31LHgbaztyri7xU8lVM8RUQZq4pRFhai5Rrm6xKZbTkPlJdRwnCaCUkYOMXXBov9PPSO8pQ2LTTZujT7mXnUKx6zlba6MTvwtS5HuV6Z6Gyovd1MocLkaYEeXtUTHDXRiAxb7K6RN4MOeU3JVWlQcQaaN0USaEil/rYubyL9p
 CsUGUaZe
 u86iMIoXmtQwShohjSyi06IwTg5yoBZ0SwG2QLEFDXzHQ5L79A0nmXdzIQhjjCt35nGMf5rlORjf9Lvo87825U6gtP9IqHkmpXtMxsarmNdbPx/K3ysDilWhUoAbqVCyUpATmvqr01o0d2Te4ijwVTgKPMWk3y4NT4Z62FrzC4NGilFsIgq0f0hp455f0necuNSbS1JrltQSOg3nDR0lH5zN21nyYBPibDVyVt/B2XaGxbv/vU3sFY0Fg8c9iBs3tMCACQt0mQHDdQEqTJQt4XZWpDDHY+7LFqmKyl1pkMSG7HhhW5+kJGkuTvjje+hBBRY3BudN8SCY3sVekOrLypjcANENA5AY3IMTHFSATe1tI1AZnMbInTJoyhnnUhHGF3sdAxJEffI52o9cZZ20/kyAW1ZdUqj+roJYTsJKg7UaSfPBTo7NeoANPxZlEaJfDB3xerIph5o28zdzvEeDOJCBVdXlJE+VQ7mM/nqkhFdwpKvV5+ZoVmgWf/hg2GBLmhvzH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 at 07:22am, Barry Song wrote:
> On Fri, Nov 27, 2026 at 2:17 PM Baoquan He <baoquan.he@linux.dev> wrote:
> >
> > From: Baoquan He <hebaoquan@kylinos.cn>
> 
> [...]
> 
> >
> > -static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long seq)
> > +static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, int level,
> > +                              unsigned long seq)
> >  {
> >         unsigned long *filter;
> >         int gen = filter_gen_from_seq(seq);
> >
> > -       filter = mm_state->filters[gen];
> > +       filter = mm_state->filters[level][gen];
> >         if (filter) {
> >                 bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
> >                 return;
> > @@ -3116,7 +3117,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
> >
> >         filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
> >                                __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
> 
> Hi Baoquan,
> 
> Would it be possible to use different Bloom filter shifts for PUD
> and PMD?
> 
> Memory is quite expensive these days, and Android is moving towards
> per-PID memcgs. This means we could easily have 1,000 memcgs on a
> phone with only 4, 6, or 8GB of RAM. With double buffering, the PUD
> Bloom filters alone could add roughly 8MB of memory overhead.
> 
> Given that the number of distinct PUD keys is likely to be much
> smaller than that of PMD keys, I wonder if we could use a much
> smaller bitmap for PUD, say 256 bytes instead of 4KB.
> 
> For example:
> 
> #define PMD_BLOOM_FILTER_SHIFT 15
> #define PUD_BLOOM_FILTER_SHIFT 11
> 
> This would reduce the additional memory overhead to roughly 500KB
> for 1,000 memcgs.

Thanks for careful checking and reviewing.

Yes. This is what the follow-up series I sent separately does,

[RFC PATCH 0/2] mm: multi-gen LRU: fix the Bloom filter size and keys

That patchset lets each level pick its own m from its own insertion count,
so no separate constant is needed for PUD. Please see below stat from my
earlier testing:

   hot anon   PMD shift  PMD bitmap   PUD shift  PUD bitmap
   --------   ---------  ----------   ---------  ----------
     2 GiB       12         512 B         12        512 B
   9.5 GiB       15          4 KB         12        512 B
    19 GiB       16          8 KB         12        512 B
    38 GiB       17         16 KB         12        512 B

The PUD level never goes above shift 12, because it only ever holds 2 to 42
keys. n counts dense hot regions, and 1 GiB regions are far fewer than
2 MiB ones, so the PUD level always lands on the smallest rung.

For your 1000 memcg case that is 1000 x 2 x 512 B = 1 MB for the PUD level,
instead of 8 MB.

512 B is still twice the 256 B you suggested. If that matters, a shift 11
rung (256 B) is a one line change to the tier table. But I would suggest
keeping it as is because PUD false positive is more expensive then PMD,
it will cost 512 PMD walks. 

Thanks
Baoquan

