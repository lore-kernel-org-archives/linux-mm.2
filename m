Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6E3C606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ETsZDsDw
Received: by kanga.kvack.org (Postfix)
	id 75DC56B0807; Thu, 10 Dec 2026 07:30:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E7A36B0809; Thu, 10 Dec 2026 07:30:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AF996B080A; Thu, 10 Dec 2026 07:30:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CF1086B0807
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:30:39 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A39451406BC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:30:38 +0000 (UTC)
X-FDA: 85528006956.10.CCA6F57
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf24.hostedemail.com (Postfix) with ESMTP id 75DE0180013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:30:36 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ETsZDsDw;
	spf=pass (imf24.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905836;
	b=uU2qxUc2RSat4pv0x8a7XEYKJGmX1/6iOTHyuOv/5eIA31ZhuTBzy46sP7Kxcz4Qw4+cO9
	b6c5XrIc/R6jfi+rEYFBWv/kQUkg6UkdxQ/bbRCEiLu+pYR/LjqKGfklPqverF2KceU7C1
	JsmYsXqR7my0BMmU1Y+IoMUa5ikMIec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905836;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KWdELzIqyLdXEKf4Ic+nvKF4+gmM8Wu4CmGFYjoqPj4=;
	b=YGhX7oUMVxs606vPcZZ9GepnawND6hM2fEY5JxzfYl2lZFSEoF0uxL2FsifcG//O2fctiP
	NF8UILklzCNUF2dLHpFX1zJmcRRwvmAEbZ4qIRqiEquUtzrOrkYGQJXrzHE1VGSHS1HObs
	lJ62LffHUgCH06Hxs8CFB/n2qyw4lJY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ETsZDsDw;
	spf=pass (imf24.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so419010f8f.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796905835; x=1797510635; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KWdELzIqyLdXEKf4Ic+nvKF4+gmM8Wu4CmGFYjoqPj4=;
        b=ETsZDsDwf86NVjEZSRtSi5qtaZ9C5niSpMYwxAEqnrZO0BHfdnV7beaf/XFRVrG8FN
         haIk1rF5a/06zV2J5X0ig3S2zI4GGkRKUuMP57mmsvmH2Uz5qigvdgVtivS5J05qKjep
         xwM7b3jjQ0mlMDBKIIHStfhDH743/AddUAoCnq+jlo+9+2p7I8+4E3iGB6dyOmAY6KsF
         GUQsk0jhvCi6Ji6hmUbQs4Ugaicvppp8z2iCQhJwCQfRirkaKiPf7AZ6u1OPETgizq5T
         PhXZt3cmsFA5TbmIsoj8Q4RXq3hnYnwhjruYdMpw8GHqWadFcSH1k+e7TkY8fAVpMC43
         zQTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905835; x=1797510635;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KWdELzIqyLdXEKf4Ic+nvKF4+gmM8Wu4CmGFYjoqPj4=;
        b=gAsHzrUFBpVLZbp17kVDjnMMqWj88Yb24A7eaX+STme23n9f0q9lF7gbXQzL6hmlim
         ysaVChnfXO/lcgcpYbRmfPJPEZ6zmodMloc+kRsRHHMQ3WY64JFiYzIf2hYbn0fXn75/
         hU7ELYqAKet1lNN7LfP+AyVSSdwfYlIL2egat2Z4hff/it7M/ZaEKEJVEMk1X5QFJfhm
         Me03Bkx9qGXZbs0HMZKufV1o8rCcXM2kDJIpt6Y7xkHY81f0SLY5gtdDC2eLM1af5YNs
         a8Gc1IqXoRrNhH655qoy3OTKJzxDL79I8CeaYirnPSYzSsM3V4G4CCwKZ9eqJ3Jd8Dgo
         92Vw==
X-Forwarded-Encrypted: i=1; AL+hErHko6QXDKhVySswlWP+nFpNtPUF7SM56FqNtm0VRIckoJH7jwevs/NSMQ0HyHLqZg88b+MovETgzQ==@kvack.org
X-Gm-Message-State: AB4q+uG4oFoi/HCMfYLqcjuyDNeH5FBNnsf58+B6f37N7dyWR7Sonrmx
	9BaC+CgZVkNmxEgIsPRtp8aEfrFcflzW0YT2/wOIS709kH3qGZPEP1xoro8m+rbHQtc=
X-Gm-Gg: AZFdTZcoonh7IvVcOVt5GDUkgaG80knuwA/WyKMWvJU3j7nxxm2H1D+tQY+ME+CgWH2
	ptCI51wpudaVh5DZM/BNvWSR+YqdtvrEvpilYya7aq564LcIhD9Q2tZ5g48FEaJG9A+j8YJJd5Z
	mUimZ8yjMO0W1WyN1TWx8yMtRrnSKWDjNnHgzaFJe29QmsQCpCI+t045EtNotszBDZPlfwxTJvT
	XH6ty8Igd4Ve3YfT31pX5S9YZlPOkgqOhA0YYAhLmzSnindVdXculeIxQCUstUxRwCluvsvwsFW
	avN8lyI7jUu11ZO++bhZzt/PaTxQ2IXgaIfevTUhQ2uWWsgc7xd5YTukGKHwMGjVQsemdoCzkYc
	n1goZUb+tnmW019w7b/nDFfEVuqFPN6PNhf9cbXON7pWV3LPQlRLJCgOYyPrCYOYtrLTHG2hy6F
	F9xkAGNsar3qBqmINlzdl7YQmAwfldzhpRXrysKvbBt+Df77ElcMdYwmYWKYcHkszFa92d0KGYa
	8DDKc4tvaiGAKlrArYMcXOwRgWl/l3/MbglyiamqSHH7RBU/vnN/s3AT5I/q5AU7RUQ91oc2nuI
	iLZ834a1DNIt4v6/V6R+Zvj/U3xsle7pQHITVWgKy1yYymb74SCxVy5yKEkpZLBe
X-Received: by 2002:a05:6000:2909:b0:4d1:41c0:23ad with SMTP id ffacd0b85a97d-4e0466ffd68mr10245798f8f.24.1796905834629;
        Thu, 10 Dec 2026 04:30:34 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e1c18ddc47sm5678767f8f.11.2026.12.10.04.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:30:34 -0800 (PST)
Date: Thu, 10 Dec 2026 13:30:22 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <axqbXhKs7_IlQuqb@tiehlicka>
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
 <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
X-Stat-Signature: hd4bjmeu39na7oieu6xs8bb58fetgidz
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 75DE0180013
X-Rspamd-Server: rspam01
X-HE-Tag: 1796905836-729369
X-HE-Meta: U2FsdGVkX18KbIlhrXW7MYUn9LRD7MCt3AsaACA9EIaaqBxhdXjWZe5BCNJWUcMz5IwJvkO+BcRRaFDoIBew8HWaRhtiMJoRADnRrA4RL6eAqBz3kyPFnxXh9sN64xjf3QcKWN/HwC98lQc8dGC2Uct3ZUcnCXe/dmCFWVgYWx8ZmfKN4dZ9zc4b6QHz7eXNPYA5fVVeBkVumf+JX62/mh1gipTOM2DMrrypda/e2zQTr1NEjg/7dBHFrM1ZYqTqI7uZvxsvefKSkLzvCG2mzY/vQ8pxNQ1ne9LsnksX4fqhNhTuYfF1+YsAZ33JO4hJqL9mONb9LRD8jTKc8WDhBMQLd/4R1IhQnP/q86wVzVm4nmaq6m8TTrEQ9vzaEoJ3QsIpKMRJRGLjseEQoqe8NBOY/5guRtfJHueA2uMQ4uJUUJ7cCCiOG5sfXiAzXlQod1Scy/Q397DlwMmQNL/hMbCO+i1Drm5HL8JolDUF4kn3ySLb8A5JYyt42v2ZDRNVuWclC3gFmdAnoUABvF+hEFfspqTcCUw4sG6oHGkfPL5RqCxnGz8s4fQCh5H8OVB/bdRgXOT3pBvoQIwueRecxlszWE2NwIwz5zyko1bqBxHcLVuAtV1tcpYO0h596gf7oMGjmlR0BQwLAMrjHbdzSQQOfwWXRLkzJpDnSuc2HMSeAirw7qrRgsLh8COATaVVzgOw3XKorR0jDBjmIR+FQVmjvm7k+Dw2fmrRtnckSgvsEIJj+U80aKDBtqZo8Y0hkqg3r/y9dgjfjzKZcgzdF/fLOcaofYAhPvS0QqqaZpW9pCZ22bxiQEbsBJP6zFY7VYlNCAzcoiWgg3R9uiBCoL7QOE+PCkpxKbugsKhBUWMbnOqdl5vc8t/9lb0A5B0607Yu4Pi0mScfBa+J0WswOQDggNdsFLerX3BaJeh/HDHeXyR68cbwO1JRGmjMDCAQaVBjENCYs4NPXFAWHuo
 6IUR9npi
 OnuPgQQvXOb+jPljB7ULysShDsSu37DFYH65ZRKa3j5RSye1g+EApEMzXU9CpaxeyhR8vPMrCKITRFdbKlfzSsFOW9R57RRxO3bibFlH75alrUOrfWhhsp+z+CzT6rRNcwNtNmqf9iaykWpwebpc0phPpfP/5RCu8Ph5a4ydyiihNq9ehSA+FCs4mRlHzV0FZsJ6ispGtnbvDcioS4K4VwVt2KoHcbJ+knVFpf64lOmQM8KeNTooP2CSVujckPwWZTw6+tVTeMBnHRmEgtw1nHlJfDMg3yH9AorCGBUMhoHlfjCPTC3oRnOPmWKWreawOuXT3kbpINplZQ1Kj8umSwTa42Gs2VQ1DTwYUOJ+Kj4fqke7325k9WUuzWCb2VmLZLWjkGgaOmGCxvlRpLIbN4b6ZVV9zjh9yNyq6mG/GV0iDFS7o/jbP5kyuD8ZQcNt1UxGS9ZVrSK+hljChG5JAOYFV6P/xZtwMvo/E77rhWOEzWo1boFd5mPMYlA7QBLvNZjonvbsDbFyzabD1q8iXT4ZsojjrLs41X2xFeUfIG20vBzCIcOkP5XwZIBeyOJ/sKY4bmQM4CCKQ4m+EvQ11/JXErNtT15cbuhibHf8ImlJnD+HRXmtQajYc+GW7iDfdFOBu2+WBNm7FIGKagtVmIFgVBiwfa4qAtN0/eL/qBgnYB3fI4wX3PXLKu/uupxJ8TWBN01BtUrpjSAk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 07-12-26 09:38:48, Paul E. McKenney wrote:
> On Mon, Dec 07, 2026 at 03:42:30PM +0100, Michal Hocko wrote:
> > Let me add Paul, see the question at the end please. I am leaving the
> > full report for more context.
> > 
> > On Sat 05-12-26 09:08:49, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Medium] mm: unconditional rcu_barrier() in exit_mmap() causes
> > >   host-wide IPI fan-out
> > > --
> > > 
> > > commit 9787fa5ac768ab0418163ad0ad5fc79777504b21
> > > Author: Michal Hocko <mhocko@suse.com>
> > > 
> > > mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> > > 
> > > This commit moves mm_flags_set(MMF_OOM_SKIP, mm) in exit_mmap() to run
> > > after free_pgtables() and tlb_finish_mmu(), adding an rcu_barrier() for
> > > OOM victims before setting MMF_OOM_SKIP.
> > > 
> > > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > > index 43e2a1ede9b84..754e3efa73666 100644
> > > > --- a/mm/mmap.c
> > > > +++ b/mm/mmap.c
> > > 
> > > [ ... ]
> > > 
> > > > @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
> > > >  	free_pgtables(&tlb, &unmap);
> > > >  	tlb_finish_mmu(&tlb);
> > > >  
> > > > +	/*
> > > > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > > +	 * killer will only skip this mm if it's already freed all it can.
> > > > +	 */
> > > > +	if (mm_is_oom_victim(mm))
> > > > +		rcu_barrier();
> > > > +	mm_flags_set(MMF_OOM_SKIP, mm);
> > > 
> > > [Severity: Medium]
> > > Can calling rcu_barrier() unconditionally here cause host-wide IPI storms
> > > under memcg OOMs?
> > > 
> > > rcu_barrier() serializes on the global rcu_state.barrier_mutex, sends a
> > > synchronous cross-CPU IPI to every online CPU with pending callbacks
> > > (including nohz_full and rcu_nocbs CPUs), and flushes bypass queues,
> > > hurrying CONFIG_RCU_LAZY callbacks host-wide.
> > > 
> > > Because memcg OOM kills are not rate-limited and mark_oom_victim() sets
> > > MMF_OOM_VICTIM on every victim, an unprivileged workload in a
> > > memory-limited cgroup (especially with memory.oom.group=1) can trigger
> > > repeated host-wide rcu_barrier() waves as tasks exit.
> > 
> > Yes, this is quite possible.
> 
> True, although concurrent rcu_barrier() calls will share a
> single underlying rcu_barrier() operation.  See the use of
> rcu_state.barrier_sequence for more information on how this is done.
> 
> But to your point, an unprivileged user-level workload could cause a
> continuous back-to-back series of underlying rcu_barrier() operations.
> Which would not be such a good thing.

It is not like unlimited run but a group of thousands tasks being group
killed might exercise rcu_barrier synchronization and this is avoidable.
At least that is my understanding of the Sashiko concern. How much of a
real deal this really is I cannot really judge TBH.

> > > This also runs when MMF_OOM_SKIP is already set (such as by
> > > oom_reap_task())
> > 
> > Yes, I will add the test. Adding a barrier when the oom_reaper wins the
> > race is pointless.
> > 
> > > or when free_pgtables() queued no RCU-deferred page-table
> > > frees.  Skipping rcu_barrier() in those cases, or using
> > > rcu_barrier_throttled(), would avoid unnecessary global barriers.
> > 
> > Paul, is using rcu_barrier_throttled generally recommended.
> > Documentation is not really explicit about that but talks mostly about
> > tests...
> 
> In another thread, there was concern about rcu_barrier() latency, and
> rcu_barrier() can be invoked directly from rcu_barrier_throttled().

Yes, that was latency (resp no fwd progress guarantee) in the oom
reaper. Here we are in the exit_mmap path which is not critical (for oom
victims) from that perspective. 

> But you are already invoking rcu_barrier() directly here, so presumably
> this is OK.

Yes.

> Also, please look carefully at the rcu_barrier_throttled() function.
> Is its brand of throttling really what you want in this case?  What
> it does is:
> 
> o	Loop until it has been 1/16th of a second since the last start
> 	of a throttled rcu_barrier() and this task successfully updated
> 	the start-of-throttled-rcu_barrier() time.
> 
> o	Each pass through the loop waits 1/16th of a second, then checks
> 	to see if some other call to rcu_barrier_throttled() invoked and
> 	completed rcu_barrier() in the meantime.  If this check passes,
> 	the rcu_barrier_throttled() does an early exit.
> 
> o	Upon exit from the loop, rcu_barrier_throttled() invokes
> 	rcu_barrier() and returns.

OK, thanks for the clarification. It seems to be overdoing for what I
really need here. Especially for the group kill I would be more than
fine to wait for the first batch of rcu callbacks. This should free up
just enough to not worry about delayed frees anymore. The problem is
that I have not enough information to make that decision at that time.

So is plain rcu_barrier acceptable considering that in a group kill
situation it might hit many tasks at the same time?
-- 
Michal Hocko
SUSE Labs

