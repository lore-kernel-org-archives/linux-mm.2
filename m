Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3590B606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xiRMwzB+
Received: by kanga.kvack.org (Postfix)
	id 035DA6B06BD; Wed,  9 Dec 2026 23:09:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F280D6B06BF; Wed,  9 Dec 2026 23:09:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E16F86B06C0; Wed,  9 Dec 2026 23:09:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AFAEE6B06BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:09:03 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3DCF4A065D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:09:03 +0000 (UTC)
X-FDA: 85526742966.17.159B648
Received: from mta0.migadu.com (out-77.mta0.migadu.com [91.218.175.77])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1152220003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:09:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xiRMwzB+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.77 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796875741;
	b=aQrZo++2vqB9q2TQg8U1h84tYCvK5eCheWT/PEorE+CF9WM1V776FC35HLBY7ML77b/bw5
	byD3hAx2jVWNSj8qnDSeWjb2Y5j+8FgSlXmU2ccHheJlZVNHAlrLX+rTtS/Wvxoatfihpg
	b8s0e5KJQKCF/oUEhH5rXhrkD97hSrI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796875741;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wutls4JK8X4Y6PxyAGtWwO0aQj6LSvJRGo8TbAUZcqg=;
	b=Ed+TYHFzzrGMJUSSprFULnJLhdMlhgOeGRqgR5LPiOG/hnl2IDs87tEhmvDiycTNho1opl
	y1lUx0z9LWNGsL8eQ7e2eOjhL8edzmMbOyKfuTFMVqof3ITxq2oSVdltwJk8v2TNsJi23k
	4AUIxgq+lSBMy9nh/yvxwH3+Ft3MFic=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xiRMwzB+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.77 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=JXlfChikbYUKIKIlNcdLKVPQNLKE88d8W9WWoOPoybQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796875739; v=1; x=1797480539;
 b=xiRMwzB+WXk2BAY56L6bykHLrFmqlF7ygig6OkBv1hlCPIRbKPNAKJNG1Yvjh7Cgtte0PzV+
 MCl4ZOOb47h1Gv5k8MHi34cq7Vm5TyupjJwyjIBie39qUs29cF+A3LuLxBBrZClXXGtgr14LooH
 +cGTMdoUCsmZaOKiLj1T+9gU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id ae41e8767e43062f;
	Thu, 10 Dec 2026 04:08:59 +0000
X-Mizu-Trace-ID: ae41e8767e43062f
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 12:08:52 +0800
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
Subject: Re: [PATCH v6 1/4] mm/mglru: add MM_WALK_EMPTY stats and tracepoint
Message-ID: <axol1IvUK3gwMd58@fedora>
References: <20261127061630.11290-1-baoquan.he@linux.dev>
 <20261127061630.11290-2-baoquan.he@linux.dev>
 <CAGsJ_4yokTDkw4zB9z+ezvqPADB2egRyZ6FYj8VEs5Ruh+h0Dg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4yokTDkw4zB9z+ezvqPADB2egRyZ6FYj8VEs5Ruh+h0Dg@mail.gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ygb6g8ssu1fbnyjx95k7pgmx8pba9tm7
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1152220003
X-HE-Tag: 1796875740-143071
X-HE-Meta: U2FsdGVkX18uFjXGFw+YaNFWNHl0d0tWFZ6geHJP1W2y3LHTkkraaBklkSiYF49XKXOWlUGLofStyUihkkMGjzyKktOVAyQAG4D8UMZVZI3L+b2vovwVxUi32WHC5mCliAl8MypwhkaDwnJZk7uATiPOhgT3u5Sz2TZ3Wnsq7WmCPK1B8SHoLKiyOtqadeIx+OOERdkhZnshDJiZ5jH/AgqxdV3uyGB8aX6O8n8ez+mxbMlKYUS7plEreuZanxjO8ju7k6Bt253lsK9GkaLWA7BnGrG0Fkdq4HGPBzSIGFWDF76rh9O7TMMrs3XtVxaPMIJegR7wlG0+AlL2JMDFHSPz0YMH/ncF8EIyU4ehHEZeIWt18obDeSYd5NysasMy4erDe0rkfY8KeD9Dz8McheoBmqfEzVaX1oJtNwmBhzYMzW/RcYmTzGI3IAVwa2V+mCBEuFMB11wwVCzlxhtLbyspB43VFyv1eN6WxOQWnfaJViwppxxRZANpXnicppm5VZ7pOQB/d81XoS9H8ubv8xM5ve88jRYJgRqGOyWE++/F8ov/81WMPDm9fTpcguTMNoFrq+aTz2SwfPP8R8alcD3xImrlBxik3xFtYEsinOpgVzqYYoHjVQ1q3Mt4p/MbaummwDnTTKSe2ND5zboyQsbnDKPA4v+mXyauYnftXmABex7CvCPl/x7uUX/64LgLfnxABnNPn90+/QQ87C2XHTgP6r9YfVEBr7QIxADWdK1RAcPz7maMrFNc9OE2pRiMTCgGFzcX4Lu3jICm1b1eCG+Wt5ekTy7wA+Q31gFYBO0Asi0nb9nbHWEfpjWja5cowNbnFhMqjjU/P5vPlu1m1GpPhvW3A8kEHpHlR5TXdwEoiEFDTF68jtAPvOVoCXDH2LAgZ7/1lwL8JVLAGQJGjt5a9h8ZEVndokNN2OqMlHlL97xmV14OEHX9/98hVURsa3bFMAFQDSQQtXMjdeK
 8R28zwxQ
 c6rOcqX2+XTYqNUFtnyFaJDPykRrwzrTB4gMXOGDMf8thiEl2EJXqQvu5c1jrnO1XiMoFnnI2jqCZ+uxVClzaWXord7f/sqIbyfHTC3gG0aolO0LMPc1IoNaS0AsZJVq61wj61XL5NLNYm3HZj4daL+n+BDI0M4s+7C8GRcQ7URVD1ef2j5e0j7YZ+mMZbNQpprq7aIWE3MUci5nBTec+oOb5IHVmfJdm+M/U/G5luCWECl1xS76UudGbzZWmKOS0XgjlN9iTMlb+J7LTMo+kr21vv4y3wuZSG+yU/swSWJ8wWTLHerLSZeX7IDDHFW2ZghST6xHkxzYTHhTaqf9mEzDVx2EX96oGxUPp9H0CIE4Goe8EPqjjk3NCl593AzGwdualDwJFAMTUdtW6FT8ltESZB0mM9qFj2HH2gy4q2x3LMnxkKmB4tzT3HF+77l2qYfw6yNbafcppfnCgklJYBbEE8+52UtjSqX+iPcMcqWllNwHSuOAVXGyMgCWQIdFxP3axVkQCeQUxebbEg7JnK0TagX8ZclxcajLqW6IOa0uVdALoNs2QEVuyjA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 at 08:56am, Barry Song wrote:
> On Fri, Nov 27, 2026 at 2:16 PM Baoquan He <baoquan.he@linux.dev> wrote:
> >
> > From: Baoquan He <hebaoquan@kylinos.cn>
> >
...snip...
> > diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> > index 14c58bbd1606..12cba15a02fa 100644
> > --- a/include/linux/mmzone.h
> > +++ b/include/linux/mmzone.h
> > @@ -631,6 +631,9 @@ enum {
> >         MM_LEAF_YOUNG,          /* young leaf entries */
> >         MM_NONLEAF_FOUND,       /* non-leaf entries found in Bloom filters */
> >         MM_NONLEAF_ADDED,       /* non-leaf entries added to Bloom filters */
> > +       MM_WALK_TOTAL,          /* page-table walks completed */
> > +       MM_WALK_EMPTY,          /* walks that found no young leaf for this lruvec */
> > +       MM_LEAF_EMPTY_WALKS,    /* leaf entries scanned during empty walks */
> >         NR_MM_STATS
> >  };
> >
> > diff --git a/mm/trace_vmscan.h b/mm/trace_vmscan.h
> > index 9dafdb5bd3ce..b0c2af65c1ea 100644
> > --- a/mm/trace_vmscan.h
> > +++ b/mm/trace_vmscan.h
> > @@ -508,6 +508,34 @@ TRACE_EVENT(mm_mglru_aging,
> >                 __print_array(__entry->nr_anon, MAX_NR_GENS, sizeof(unsigned long)),
> >                 __print_array(__entry->nr_file, MAX_NR_GENS, sizeof(unsigned long)))
> >  );
> > +TRACE_EVENT(mm_vmscan_lru_gen_walk,
> > +
> > +       TP_PROTO(int nid, unsigned long seq, int leaf_total,
> > +                int leaf_young, bool empty),
> 
> Could we include the memcg ID here as well? Otherwise, there's
> no way to tell which memcg is being scanned.

Makes sense, will add it, thanks.

> 
> > +
> > +       TP_ARGS(nid, seq, leaf_total, leaf_young, empty),
> > +
> > +       TP_STRUCT__entry(
> > +               __field(int, nid)
> > +               __field(unsigned long, seq)
> > +               __field(int, leaf_total)
> > +               __field(int, leaf_young)
> > +               __field(bool, empty)
> > +       ),
> > +
> > +       TP_fast_assign(
> > +               __entry->nid = nid;
> > +               __entry->seq = seq;
> > +               __entry->leaf_total = leaf_total;
> > +               __entry->leaf_young = leaf_young;
> > +               __entry->empty = empty;
> > +       ),
> > +
> > +       TP_printk("nid=%d seq=%lu leaf_total=%d leaf_young=%d empty=%d",
> > +               __entry->nid, __entry->seq, __entry->leaf_total,
> > +               __entry->leaf_young, __entry->empty)
> > +);
> > +
> >  #endif /* CONFIG_LRU_GEN */
> >
> >  TRACE_EVENT(mm_vmscan_write_folio,
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index 81797b71228f..c755d4914d76 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -4375,8 +4375,32 @@ static bool try_to_inc_max_seq(struct lruvec *lruvec, unsigned long seq,
> >
> >         do {
> >                 success = iterate_mm_list(walk, &mm);
> > -               if (mm)
> > +               if (mm) {
> > +                       bool empty = false;
> > +
> >                         walk_mm(mm, walk);
> > +                       /*
> > +                        * A walk that traversed page tables but found no young
> > +                        * leaf for this lruvec (node+memcg) is pure waste: the
> > +                        * PUD-level filter will skip it next generation.
> > +                        * MM_LEAF_YOUNG only counts leaves whose folio belongs
> > +                        * to this lruvec, so it is the condition the filter
> > +                        * uses as well.
> > +                        */
> > +                       if (walk->mm_stats[MM_LEAF_TOTAL]) {
> > +                               walk->mm_stats[MM_WALK_TOTAL]++;
> > +                               if (walk->mm_stats[MM_LEAF_YOUNG] == 0) {
> > +                                       walk->mm_stats[MM_WALK_EMPTY]++;
> > +                                       walk->mm_stats[MM_LEAF_EMPTY_WALKS] +=
> > +                                               walk->mm_stats[MM_LEAF_TOTAL];
> > +                                       empty = true;
> > +                               }
> > +                       }
> > +                       trace_mm_vmscan_lru_gen_walk(
> > +                                       lruvec_pgdat(lruvec)->node_id, walk->seq,
> > +                                       walk->mm_stats[MM_LEAF_TOTAL],
> > +                                       walk->mm_stats[MM_LEAF_YOUNG], empty);
> > +               }
> 
> Since we're tracing each individual mm walk here, we might want
> to include some information to identify the mm as well. Also,
> as mentioned above, we're missing the memcg ID.
> 
> If we don't need to identify individual mms (which seems somewhat
> tricky anyway, given that mm_struct has no unique ID), could we
> instead accumulate the stats in local variables and emit a single
> trace event after the do-while loop?

Fair enough. 

reset_mm_stats() already folds each mm's counters into mm_state->stats[]
and then clears walk->mm_stats[], after every mm. So the difference of
mm_state->stats[hist] across the loop is exactly the total for this pass:

    for (i = 0; i < NR_MM_STATS; i++)
        stats[i] = READ_ONCE(mm_state->stats[hist][i]);

    do {
        success = iterate_mm_list(walk, &mm);
        if (mm)
            walk_mm(mm, walk);
    } while (mm);

    for (i = 0; i < NR_MM_STATS; i++)
        stats[i] = READ_ONCE(mm_state->stats[hist][i]) - stats[i];

Note that reading walk->mm_stats[] after the loop would not work: the last
iterate_mm_list() call, the one that returns mm == NULL, also runs
reset_mm_stats() and zeroes the array.

Once the event is per pass, the bool "empty" no longer works, people can
calculate empty_walks / walks to get ratio the bool was standing for.


> 
> >         } while (mm);
> >  done:
> >         if (success) {
> > @@ -6010,14 +6034,14 @@ static void lru_gen_seq_show_full(struct seq_file *m, struct lruvec *lruvec,
> >
> >         seq_puts(m, "                      ");
> >         for (i = 0; i < NR_MM_STATS; i++) {
> > -               const char *s = "xxxx";
> > +               const char *s = "xxxxxxxx";
> >                 unsigned long n = 0;
> >
> >                 if (seq == max_seq && NR_HIST_GENS == 1) {
> > -                       s = "TYFA";
> > +                       s = "TYFAWEE";
> >                         n = READ_ONCE(mm_state->stats[hist][i]);
> >                 } else if (seq != max_seq && NR_HIST_GENS > 1) {
> > -                       s = "tyfa";
> > +                       s = "tyfawee";
> 
> 
> This is definitely not your fault, of course.
> 
> These magic letters have been driving me crazy for quite some
> time. I'm dying here. :-)
> 
> Now that we're touching this code, could we make the output
> a bit more human-readable?

Agreed, and thank you for the patch. I will take that form.
> 
> Anyway, it's up to you. We can always address this in a
> follow-up patch. Or perhaps we don't need to expose these
> stats through debugfs at all, given that you've already
> added the tracepoint above. That would also save us some
> memory in mm_state.

I would rather keep them.

The cost is small. stats[] is NR_HIST_GENS x NR_MM_STATS unsigned longs per
lruvec, that is 64 B with CONFIG_LRU_GEN_STATS=n, which is the default.  For
1000 memcgs on 2 nodes it comes to about 125 KB.

And it's not introduced in this patchset, should be done in another series
if we decide to do. My personal opinion.

Thanks
Baoquan
> 
> @@ -6121,6 +6122,13 @@ static void *lru_gen_seq_next(struct seq_file
> *m, void *v, loff_t *pos)
>         return mem_cgroup_lruvec(memcg, NODE_DATA(nid));
>  }
> 
> +static const char * const mm_stat_names[NR_MM_STATS] = {
> +       [MM_LEAF_TOTAL]         = "leaf_total",
> +       [MM_LEAF_YOUNG]         = "leaf_young",
> +       [MM_NONLEAF_FOUND]      = "nonleaf_found",
> +       [MM_NONLEAF_ADDED]      = "nonleaf_added",
> +};
> +
>  static void lru_gen_seq_show_full(struct seq_file *m, struct lruvec *lruvec,
>                                   unsigned long max_seq, unsigned long *min_seq,
>                                   unsigned long seq)
> @@ -6158,20 +6166,16 @@ static void lru_gen_seq_show_full(struct
> seq_file *m, struct lruvec *lruvec,
>                 return;
> 
>         seq_puts(m, "                      ");
> -       for (i = 0; i < NR_MM_STATS; i++) {
> -               const char *s = "xxxx";
> -               unsigned long n = 0;
> -
> -               if (seq == max_seq && NR_HIST_GENS == 1) {
> -                       s = "TYFA";
> -                       n = READ_ONCE(mm_state->stats[hist][i]);
> -               } else if (seq != max_seq && NR_HIST_GENS > 1) {
> -                       s = "tyfa";
> -                       n = READ_ONCE(mm_state->stats[hist][i]);
> -               }
> +       if (seq == max_seq && NR_HIST_GENS == 1)
> +               seq_puts(m, "    mm_walk (current):\n");
> +       else if (seq != max_seq && NR_HIST_GENS > 1)
> +               seq_puts(m, "    mm_walk (historical):\n");
> +       else
> +               return;
> 
> -               seq_printf(m, " %10lu%c", n, s[i]);
> -       }
> +       for (i = 0; i < NR_MM_STATS; i++)
> +               seq_printf(m, "      %-20s %lu\n", mm_stat_names[i],
> +                               READ_ONCE(mm_state->stats[hist][i]));
>         seq_putc(m, '\n');
> 
>  }
> 
> >                         n = READ_ONCE(mm_state->stats[hist][i]);
> >                 }
> >
> 
> Thanks,
> Barry

