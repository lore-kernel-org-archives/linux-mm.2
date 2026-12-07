Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09B0A606A335
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Onz3CwGf
Received: by kanga.kvack.org (Postfix)
	id DC1ED6B05C0; Mon,  7 Dec 2026 09:42:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D99606B05C1; Mon,  7 Dec 2026 09:42:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAFD26B05C2; Mon,  7 Dec 2026 09:42:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AB1A76B05C0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:42:35 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3E122A09BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:35 +0000 (UTC)
X-FDA: 85517453070.01.CA6CD67
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf06.hostedemail.com (Postfix) with ESMTP id 1344A180009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:32 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=Onz3CwGf;
	spf=pass (imf06.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654553;
	b=0vyBjcbbhJfXdX2xsZSuWEzblcBST2nYGqIxXk/A8soD8V+hYo8mry9E6UV6YrfHGdTIkm
	0HfuRaaVD7tIXuLUKaPhgYDowjRB0CZa+5zw2+sAND0Mc0oVxsOedSzAcYBqwKcv0z/46F
	cWwOr9QBFU7BJwFKtSUnUqRJNDbayD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654553;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AHWOtK9jytMpI3XOyJc584o0cGfR1yvwvJY3i5snpHM=;
	b=JGVWWGYxM7+xM6XpariFvuRZ8YdhkpmvJvYNRxlrHB3PlNlqYtfIK7zOMTiQIcGKReQZCi
	6fd6MdFObOqKX+3lqR6ZafDHIhpg3wIOYlcIG40s1vKSrGh1SPY9NIqUP6g2sGr85MO+qp
	oeYB8N72lM7RuebKnjK0v5t0jjNFIp0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=Onz3CwGf;
	spf=pass (imf06.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so26475905e9.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796654551; x=1797259351; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AHWOtK9jytMpI3XOyJc584o0cGfR1yvwvJY3i5snpHM=;
        b=Onz3CwGfBigORZxKKj0SqPVY7AU0JCY6o3F9l6Ql8mQW6+NEy+zxHSgXPJb94SwVfi
         yjQFk7g19bbaXOJzbn309zAYrDYQtmvkkBNeWTl66bztM8bq7neuFibpe3G2+xWC6u4d
         xobaKXnodSvn7f3cQarahZKp8FOyBmoh14JffQ+M+jxehCOIrCfAvGX6wcuw1YNHum7r
         3Ka5qunYjqd3MZ9zmnAcnxz07diaZ+e2WNIMJ+6OarZuz/posGWxdFjxMg4EDXjcU2gw
         syHyRKCyfpCAzUvzy+vaP9yEVHxnmoUHbRxscF60m+hqv5py/C5gBQ9ht4r4BHTASsid
         HhjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654551; x=1797259351;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHWOtK9jytMpI3XOyJc584o0cGfR1yvwvJY3i5snpHM=;
        b=unYz9DxXniFnf/LrApUrFx3Tc/fWFkXEflFRlO6DTrocZnVD8DcUXS2zcJHgAzsa6Q
         T4sp8rdjq7u16pRPaEs/WMnC7d+bre12Z7nNvaz6IJ/CDqMORSmi6Av8jSzRq9oBxfw1
         YqFXk5qpIroo7ZkMtpOepuTqLVhd7yIWBHehNHMwtnRuLzfIHILe+tfrTlSWRgy4G0qs
         avnMxpf9jyyEutVfV7cGHDNmMo/2XlrcBB5tcSxntWbUk6Nct9GIMv/bOEdpPv/56uuR
         skVV0Km9x57nR2aeZchBWexEjo5jT5AjZuBAL4+c5PVM7F9ROFrKeFDh/bkY9lraL36u
         JUVA==
X-Forwarded-Encrypted: i=1; AL+hErE/mv+O+fvE4gAUfRBuDEP75rdih1VhtmDm7ze09NGvGgYfI3CXbHbbMfHW5YLSS9+msHFIpqlO7w==@kvack.org
X-Gm-Message-State: APuU4Z8K9Z11vdRd2E/JwexrveDItLKoZaBP2/+lJhV//ntkymYIFt5b
	GKZaANjWdR3CrbkXrLilnIKnF0m+vdncHEDXrxhlAq2yfCsQZql7A82P8gH4LnmUcLk=
X-Gm-Gg: AZFdTZdYaLTPDBrTlp79bPolBP7HVLpwMoMZVysTN2vBlkW5X6zmPl2p0oNhckB8JLU
	y/Tk24yVFaVMZpj4LAllLgnodh4tGoWqie4itjMV0jVporhMOeJ9ED8ZviNl5u7m9Q8rZxUCDvn
	Saf4R8LV0gTz9olNTItANSpONh2AFR2JQKhReyj/xBEyu0Q03WPgeRObWw7hIT6QuibZeLs95o7
	c97izTBxc4j1B6Wjr2lxGZzmW4+3JST6ppl0XROUNXlsF0h/bQpgi4wCVQIhk44LywSTLIzygRM
	jYK+nMUaJCQhVykgQ3/dA08aJ2HHPDO0aKsuCsg25zkkARfBFRqnwsAyqonZG2FE3Jyy/A6TNGq
	eSczWZYnXQlIuoqNjvS053i8Hgrm+0N6s5Xl+I6iqs4JULewjuDIp6R8rZ6NFnzMB/Zer+wbE9X
	TVStJiMkIU5wZMLGkFceqvAjsEWaVNEPfy5LLAMqTGEUk8g86n6lv3FVxAzSU2wPz2hYJOt3EOS
	2tbTNpU3GIWWiKRD9FpAZGxHX2lO/k4pO4beUhniDl9JVOEf7u5FVdr7vGBOoMrs42wAAEqNIOh
	0EYb3sOrq+ghyDE3jU/K8HAoIKWMJ0YPCsU=
X-Received: by 2002:a05:600c:4595:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bbeb6ec489mr204488435e9.4.1796654551457;
        Mon, 07 Dec 2026 06:42:31 -0800 (PST)
Received: from localhost (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm441241515e9.2.2026.12.07.06.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:42:31 -0800 (PST)
Date: Mon, 7 Dec 2026 15:42:30 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev,
	"Paul E. McKenney" <paulmck@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <axbF1lkAO8Fo8bq-@tiehlicka>
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-251335@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 1344A180009
X-Rspamd-Server: rspam03
X-Stat-Signature: gtrt58jn4z4pstptu6imcps8c6d5acr7
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796654552-226265
X-HE-Meta: U2FsdGVkX1/vDtLjTaDMNsPI6b0193scLxGCdhFknMtDve/yQOFRPpm3z/OPrqoxyUhIXcq2XGYsQyfSahQ9cXnvGWk1YVoq+skKVEQPJiAaNorqbacgo/PaT5AJ56IGbA6c+oSzEzKn1CdTRKXGLb+BtCJsbeBo8NuOqzZTPo0sT9ts+T7b/mJLyR+zVxEBPTlBOZ9plrLbmacQiNiFIwlv+Klsixwl2if4SEHT7Tj5aneoBOxn8b8dvZgppCV+BOsmtmVAu5QDFLCbgcTaqz06l9HUQ5FAEGdNPeOQkXd9IdQI9Mi0/HCM5DvX+RyDC0L5LCJZExRmXHpW9laFzmZNnWGz8XyjD4dtfW3YQsSV/mJGpSuZtIEvyHawjI9jAv+sHqUl+QXhjkTA/Q1bZBszgN6N95CCEW/1Mss9Yxv7WmKWyZ4AjryTWiq5BT7K+GxtYVVbpvBdqcahwwlIcZeAnbwsK0aBxDTa5fwD4UpmlLH1UoaHeAeAg2vLNxMty48QWo7d/8CSWutO2KFDtS6htAfD3O3M8ajmsAO8HQ2bfabAAV3dUXknh9glG2/pFWbzGtcp5BzZideihaEk03KrkeNqmb1Rveq/qpcNOxgboQDes8PDDUm58IA9tDCmQAmMrrgSIh1mSACiKS4pl55pQqzHCCIJaJhzfRwRa89h9zzAsLWvjgm+M91RYk8ISOSE3zuYe8ExO2gqG3PaFO1jc3ZBfJ/ScckyqbeuqNKVxl9cDrY80+1PihVEVvviOlGGeYKWT/H10bqqq+h8C0HuaWz5e3jHBdQI5bzbZtCQepQ9lajoAigPqPe2ZckbjxRA5WXDwJ/JpfCqN71SxlmIhQTIcdZlNqJj9g2gT0aFD78WHnqC8gc5DohevhgRU25z/d2KA7LDTNuEQa81cOw14cL1g3tZ4BxthP+HAHaIaQ7/Ljcx3Vy8SunH/xMOUiYjmkugXtcdjV/5byh
 EUNUuKQZ
 q7X3E/Ptq1hYfoiBvzTMfKNFtIshiuqYvaS/wIp+GLac1dc2/g1K9F0z3Min7TWi7F8qi2cPRja+JpSvB7Sey4MNUV5NukZpdcwm0dOS8pRek540sbRVePPgAr0eGO1R6WtVoLrViOlrubHwMdGa3bP1UsZhWQxxanChqmNGVOF54JKzs7zHKIPfLGKadTXpj1PZKMFChGtrCg2VMFsgY1a1PKJK2nnDI40spKge48FhWsEb9hEPoSj0XXBdOZhEI9vKn6l5ltohuJBNfd/8Jxg6G7TNnf/mNkFk89NT9O7SG9NLjpIg6rmhFreFmF71zftV9At3Z6NQjROdoPTSz3jPY6fNsUiFcV0i99zSdxiiIITo82EoZJEhLqARSsuQ1wnpw6xtJmyhJ6ML/7YhUwnPNExRG4Ob1E0TH/DMdXo6Pv07938zwuKW7yiOLCFmY8kyFskcjBJT9y1TuCErZbGql7nC4fpKd53OtHpk+rln64kY03RkbU+4z2DVMAv5iSEhd4u4U6FVy/s7vKleM8iyn1huX0THHtZtRSuHD1vVSXg/+Vkb6FHJUa1+YZB9UdBNfN77IrEozBgNxAivIKdbuNA9N5YJR5cqQQ6Y5Sl8w+RolTpRRj7lb5mR5iQ/tsa62pWlFLHKIDWnaKGaLcVzw2+tY70it7EQ5VnlokwN9xtoXeoW/vd5OgvNmU50Tiijh45cCuUVvBH8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Let me add Paul, see the question at the end please. I am leaving the
full report for more context.

On Sat 05-12-26 09:08:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: unconditional rcu_barrier() in exit_mmap() causes
>   host-wide IPI fan-out
> --
> 
> commit 9787fa5ac768ab0418163ad0ad5fc79777504b21
> Author: Michal Hocko <mhocko@suse.com>
> 
> mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> 
> This commit moves mm_flags_set(MMF_OOM_SKIP, mm) in exit_mmap() to run
> after free_pgtables() and tlb_finish_mmu(), adding an rcu_barrier() for
> OOM victims before setting MMF_OOM_SKIP.
> 
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 43e2a1ede9b84..754e3efa73666 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> 
> [ ... ]
> 
> > @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
> >  	free_pgtables(&tlb, &unmap);
> >  	tlb_finish_mmu(&tlb);
> >  
> > +	/*
> > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > +	 * killer will only skip this mm if it's already freed all it can.
> > +	 */
> > +	if (mm_is_oom_victim(mm))
> > +		rcu_barrier();
> > +	mm_flags_set(MMF_OOM_SKIP, mm);
> 
> [Severity: Medium]
> Can calling rcu_barrier() unconditionally here cause host-wide IPI storms
> under memcg OOMs?
> 
> rcu_barrier() serializes on the global rcu_state.barrier_mutex, sends a
> synchronous cross-CPU IPI to every online CPU with pending callbacks
> (including nohz_full and rcu_nocbs CPUs), and flushes bypass queues,
> hurrying CONFIG_RCU_LAZY callbacks host-wide.
> 
> Because memcg OOM kills are not rate-limited and mark_oom_victim() sets
> MMF_OOM_VICTIM on every victim, an unprivileged workload in a
> memory-limited cgroup (especially with memory.oom.group=1) can trigger
> repeated host-wide rcu_barrier() waves as tasks exit.

Yes, this is quite possible.

> This also runs when MMF_OOM_SKIP is already set (such as by
> oom_reap_task())

Yes, I will add the test. Adding a barrier when the oom_reaper wins the
race is pointless.

> or when free_pgtables() queued no RCU-deferred page-table
> frees.  Skipping rcu_barrier() in those cases, or using
> rcu_barrier_throttled(), would avoid unnecessary global barriers.

Paul, is using rcu_barrier_throttled generally recommended.
Documentation is not really explicit about that but talks mostly about
tests...

I will fold this into v4 unless there are any objections
--- 
diff --git a/mm/mmap.c b/mm/mmap.c
index eeb39eaeb23a..65d336c8b2ca 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1330,8 +1330,8 @@ void exit_mmap(struct mm_struct *mm)
 	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
 	 * killer will only skip this mm if it's already freed all it can.
 	 */
-	if (mm_is_oom_victim(mm))
-		rcu_barrier();
+	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
+		rcu_barrier_throttled();
 	mm_flags_set(MMF_OOM_SKIP, mm);
 
 	/*
-- 
Michal Hocko
SUSE Labs

