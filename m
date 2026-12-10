Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EEE2606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=roUysT2i
Received: by kanga.kvack.org (Postfix)
	id 27A4B6B06F0; Thu, 10 Dec 2026 00:32:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 22B7B6B06F1; Thu, 10 Dec 2026 00:32:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 141AB6B06F2; Thu, 10 Dec 2026 00:32:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D3F506B06F0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:32:27 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 53F9B160644
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:32:27 +0000 (UTC)
X-FDA: 85526953134.06.469DA78
Received: from mta0.migadu.com (out-31.mta0.migadu.com [91.218.175.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id B0987100007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:32:23 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=roUysT2i;
	spf=pass (imf05.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.31 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796880745;
	b=tMYaqKlEj1QU77s/y3tQAKsN5GjbZorpr2OTbasB7+TcudCV48DjlZ/O+YutXMjiKi+JNv
	TsDRw/bYpnqQYf4DXdHqu6eRy3Hey7hcK6AlM8YGWMhQS/8G9cHgxAVo+0+ND/1nHdtieu
	/ELMHQelm5dtoemp+NTucg8cxj7Qx3o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796880745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r20vkmb1EZeNkRwTl52Qbj5we893FWdXnKVP6Tr3SdI=;
	b=WQfoR2Q3cCUZglNCefZalvGkrTn2c4bjHg1wBJc2fNNllphzmQGYAL1m9g/ZT8P8MxbPqu
	M2vGTIABa8evVp/wiJuKrLm3C7nPk21g5Czs18cmEj8URjmheOeV6qjpbgl/kREMhjZamG
	QUcAMPM2DK1SSIdzd4KMTH+7C/Im1Zw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=roUysT2i;
	spf=pass (imf05.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.31 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=IfF/z6QP6S0g4vWutb7MaRnfJ2wshTDS7nuh9322Xww=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796880742; v=1; x=1797485542;
 b=roUysT2iAjFPPY1J2RLdYh+IPPTbS8x43gobD5TcW3X45p+5+nklkhV6vID3MI9d2rbjZMUg
 dMrTHX1arLSUzjCB2RZYoJuOYGdloCg4jF6IOH4U4FQmwbdkMjSRF8jhs3FBaOf8N7wY5LuLZ7n
 KfCRiojamkagv+LpZRYUKRDA=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id d9df0a911cd19a09;
	Thu, 10 Dec 2026 05:32:22 +0000
X-Mizu-Trace-ID: d9df0a911cd19a09
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 13:32:13 +0800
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
Message-ID: <axo47ArjbHA9Yt-c@fedora>
References: <20261127061630.11290-1-baoquan.he@linux.dev>
 <20261127061630.11290-3-baoquan.he@linux.dev>
 <CAGsJ_4y1QkHph7MqgDLbfrrdkZkNiC79_U0hc8W8qMZABuCLTw@mail.gmail.com>
 <axoIR6qmK_2id9J1@fedora>
 <CAGsJ_4zXADN8h36DUeXt0VLh_X1DhYUAXMcN-oPquiaEfYQcQw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4zXADN8h36DUeXt0VLh_X1DhYUAXMcN-oPquiaEfYQcQw@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: B0987100007
X-Rspamd-Server: rspam03
X-Stat-Signature: qc9hsobot9iobn6uk8s5u3fw1n1wpacy
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796880743-288467
X-HE-Meta: U2FsdGVkX1+is2gAlWR81h4KOO9uFGJyA5tR0+Xx7reYS0q2bNSAjR/WkEgM7p3nmBh5Q/1dBTDpmTLlPLjnMMGUfgeDYYacojzFOtCK+CQCJ+Xpbp53GomV6lwq5IsUDR13EcFJZhQgzE4ZXwHEsz9OWxp911RJfgWaiIR6G7M/brsUrJBVyZxMcnYxybQRRYgZJRC7E5KopE1Dch1Aigc6Xnjo2JVasHPQ+pf3GFlw9gl4YwBT4h/RqxuNE7AqXwjmhXE49hou7nUNnYj0JvW7kNen/iENxTTIer+G1UYmAPhwq9Hv07dhtCE3fyGVg1S0396Cmi+YzSsMrKMbBBystGPwxLzB4OjfHHYOZRFTDhmEK9An3IxB9dFbpLVHpw0riJgR7l9s8TmLeN733BYMHt1Xp2vGg/uadGj5KsGErF/leU44yFXliY7P7/5+rdjW5Ohydp4YhM6sBnDYbnBxQ0VZc7GRLp0lqtFQHOxoTz6bnUlhfCAElhgipwLvBu6YyroDf1U6CsiqzmxLWdpZl+XgOxQnzXkkKele1TwwCJfEGjr62TIFLlwlCrCYDpopw2Px3NaX7k5vck+U2dc3wIsKr6UJEyxBFbaWvfVSMnGnd9BhYYHrhfIyfakZlc2Ar/Pq1JTJthmg0AlTRXX9NZhEVFQQCz6ofQpKXYnyv5svFDzeGy3eW3LsAEgagwMJyWt1HBkNKg/D8oQsZTFO6ebhx6zDoaH8OIcm8J4/Po/ay7rrXL1+2HNqYLKhCpKKWb5B4Lv4yDXw284iPyUu+pPiL6fQ51ukoxWGM+vtGjnTY9AmULMJGQ9WIvlMEnnr2Rl21j2twyhMvNbdR6xmKX9nZW0mweOtPx6NClkDWh0fky8chp5FRJyyqqYSSMQDi+mWlO9jilX56bZ+tUscbEajzBFTvL7L8ueCfAvtXhj4f2r+YcqkFpdpVWrE7SH174sbF6G61KmN9Ln
 jY00eesd
 rD8elB1/YQXWi0Ldchu3YA31f2Sh62DoITe8TAhwCSgd0nz9sAln5ngkUl7x785EXtG7xo7hMxa3qcHrlQb4HRPUAgcYkDufnrfCR4wqgE6uzgT/kztSX50PAxkfbj/F5mzWrTmOQUBemfQwndpMFblfpC8ediIk/VoLnXY11S5doyOCvjmSWYe+SD11ySlCcOUI2IHoJsaZftrz4jWxli5g7sS/cTd5CZzUnWn0j9reaJCgIdrJSL4epN08xYfyQ0Z35piTmcKjQp9i2pmqo6QxEB8HGNAITv2pdn/rmsg+cDi6dAP1+XcD8AisNxoET5sej1xPC2q2xXf0OS4ZNQrMC0Al2E0oJFOWN5FXn9JF2xqS1TFQLa7kS4PLZdDOEtX46MWc2N8RWBZlwL2gszDpYuhyx0N3ViUgRq4TpDTE+KwyK5VNG0Yp0/M8JodnmH12BFlV5PoTEceSxpp2+ujsNXuABPaCbVjSbOkSns6GIlpiirSECOPwT2mg34TcS026Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 at 12:03pm, Barry Song wrote:
> On Thu, Dec 10, 2026 at 10:02 AM Baoquan He <baoquan.he@linux.dev> wrote:
> >
> > On 12/10/26 at 07:22am, Barry Song wrote:
> > > On Fri, Nov 27, 2026 at 2:17 PM Baoquan He <baoquan.he@linux.dev> wrote:
> > > >
> > > > From: Baoquan He <hebaoquan@kylinos.cn>
> > >
> > > [...]
> > >
> > > >
> > > > -static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long seq)
> > > > +static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, int level,
> > > > +                              unsigned long seq)
> > > >  {
> > > >         unsigned long *filter;
> > > >         int gen = filter_gen_from_seq(seq);
> > > >
> > > > -       filter = mm_state->filters[gen];
> > > > +       filter = mm_state->filters[level][gen];
> > > >         if (filter) {
> > > >                 bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
> > > >                 return;
> > > > @@ -3116,7 +3117,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
> > > >
> > > >         filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
> > > >                                __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
> > >
> > > Hi Baoquan,
> > >
> > > Would it be possible to use different Bloom filter shifts for PUD
> > > and PMD?
> > >
> > > Memory is quite expensive these days, and Android is moving towards
> > > per-PID memcgs. This means we could easily have 1,000 memcgs on a
> > > phone with only 4, 6, or 8GB of RAM. With double buffering, the PUD
> > > Bloom filters alone could add roughly 8MB of memory overhead.
> > >
> > > Given that the number of distinct PUD keys is likely to be much
> > > smaller than that of PMD keys, I wonder if we could use a much
> > > smaller bitmap for PUD, say 256 bytes instead of 4KB.
> > >
> > > For example:
> > >
> > > #define PMD_BLOOM_FILTER_SHIFT 15
> > > #define PUD_BLOOM_FILTER_SHIFT 11
> > >
> > > This would reduce the additional memory overhead to roughly 500KB
> > > for 1,000 memcgs.
> >
> > Thanks for careful checking and reviewing.
> >
> > Yes. This is what the follow-up series I sent separately does,
> >
> > [RFC PATCH 0/2] mm: multi-gen LRU: fix the Bloom filter size and keys
> >
> > That patchset lets each level pick its own m from its own insertion count,
> > so no separate constant is needed for PUD. Please see below stat from my
> > earlier testing:
> >
> >    hot anon   PMD shift  PMD bitmap   PUD shift  PUD bitmap
> >    --------   ---------  ----------   ---------  ----------
> >      2 GiB       12         512 B         12        512 B
> >    9.5 GiB       15          4 KB         12        512 B
> >     19 GiB       16          8 KB         12        512 B
> >     38 GiB       17         16 KB         12        512 B
> >
> > The PUD level never goes above shift 12, because it only ever holds 2 to 42
> > keys. n counts dense hot regions, and 1 GiB regions are far fewer than
> > 2 MiB ones, so the PUD level always lands on the smallest rung.
> >
> > For your 1000 memcg case that is 1000 x 2 x 512 B = 1 MB for the PUD level,
> > instead of 8 MB.
> >
> > 512 B is still twice the 256 B you suggested. If that matters, a shift 11
> > rung (256 B) is a one line change to the tier table. But I would suggest
> > keeping it as is because PUD false positive is more expensive then PMD,
> > it will cost 512 PMD walks.
> 
> Sounds good to me. Perhaps we could start by hardcoding the PUD
> Bloom filter shift to 12 in this patchset and revisit your
> follow-up proposal once this series has landed?

Unless you are only interested in this patchset, but exclude that 
scaling Bloom filter size patch, I suppose both of them can be posted
and picked after 7.5 merge window. If it's that case, I can hard code it
to 12. I have no strong preference in both way though, just need write
down the reason in commit log and change log.

Thanks
Baoquan


