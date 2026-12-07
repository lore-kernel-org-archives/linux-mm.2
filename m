Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45050606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KG4SLcAq
Received: by kanga.kvack.org (Postfix)
	id 677DB6B05B5; Mon,  7 Dec 2026 12:38:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 628486B05B7; Mon,  7 Dec 2026 12:38:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53E946B05BE; Mon,  7 Dec 2026 12:38:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DAB9C6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:38:51 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6BAF2160A41
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:38:51 +0000 (UTC)
X-FDA: 85517897262.24.0DB8C36
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id B738620016
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:38:49 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KG4SLcAq;
	spf=pass (imf03.hostedemail.com: domain of "SRS0=G3gu=J2=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=G3gu=J2=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796665129;
	b=H9UInEL2RgEIalrT7xeznJ6tLoJEn4tyWiaT/0wLCYy3EUc0uYwGUfwqqtb8qP/0azBtAt
	09+zHgyTjSEr13NWfrUGuRvciIV8ipCClfPJ322/epWsWE9bqowVSw/icv/H803vTZQv8G
	7eqeeI/3v+YH/GTFjseVhPLgS5xILw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796665129;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IQ0rdsOpQoMhupCOXlE00qG9NEbv3dXWFX0uK2Iw+oM=;
	b=pyOMX3Hc6K6FYO9Q9/D2oOTyGq86RbgY4PUQfwv3WY8IH9e5z0IMKCE3gGAqQe8f4Vab5r
	aBvtaB9VsnQUQtKB2rBpbq8em7xKmOi1BiHwBbTMfTmDj6VfPhhXzDLIC05zyqJaAFi3A2
	pikSwN4CEpIYJTns02VTBd3HXIqubFg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KG4SLcAq;
	spf=pass (imf03.hostedemail.com: domain of "SRS0=G3gu=J2=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=G3gu=J2=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3FA856156C;
	Mon,  7 Dec 2026 17:38:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E97341F00936;
	Mon,  7 Dec 2026 17:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665129;
	bh=IQ0rdsOpQoMhupCOXlE00qG9NEbv3dXWFX0uK2Iw+oM=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=KG4SLcAqQIVkz9igLljlx35nM15D5i08Gfs/V77gBTNR/ACRDh5qd04+hGZ5pYlhe
	 b3qYSb330RSZLJsVrhI7WBq5xmvkDDXt94UC9ayTCo4oB+d/+5QzAFGAd9KQwJNL7v
	 zNYZvVelwrBLRXjLZ9ZutJ5H+kHImx2CLRBQHvltawTG0Es0BnP2uKr4rE9Qe2S9E0
	 /ACVNnTsKWwJVW1y38ji8A5lsndnTRMnfQ91bAmOCLm4ToqriXhtzIFBpNLgG11AHq
	 Tys7QeURAWkNNOqKKihThJpgQsc3xhf2zUyuvxy1IV3XBg0T9BkDlKOXfeKQjK/B42
	 9sBa4m/2GD5Mg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id A9700CE08D3; Mon,  7 Dec 2026 09:38:48 -0800 (PST)
Date: Mon, 7 Dec 2026 09:38:48 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axbF1lkAO8Fo8bq-@tiehlicka>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B738620016
X-Stat-Signature: 5gfk4nhb5foe74snsapxcpnfq39hp8ns
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796665129-27463
X-HE-Meta: U2FsdGVkX1/J13hVy1YALNqT9oYMtTKnQ94k3fIISjJmpACP5ZN55n1J7y19GEOTzgI6zhGM6OvqUXFlcOKiTxVZQfXUZASo/snsyTgkmlSc8L6q07XRRr6MdzxRnDQWKTUtZIoDJ4yuLqg0M/KDsFZkx6ZM3MQOIHFylZKox/z7DHtvzVqF3iydQtKtMWxJgoGhgsx96L5y74l6eJQN/HS2/0gzzhenVprQ4Jz/6dJnNCbvFtd2ebD8X7gh+F7Ge2iJtVkKchen10YeZMQWXWgYT7ZUQ9dQMzS+NVtAVCEFPPG9bjEj4D9EwSWpK9uRkyst7fHJGzgPAew0B6D2bX9riYdhJ7gPDgfxos5X9VLtwNDSALPwDXiDBy2Qwtaxzm9gN77+UHPHPL/E1RQPDNPSdZk6p0GucXA5hkbcDrR3Nwh2R5+c4uTISGe4b2CvruLhRvQe2PTUlt9bCsfn5akq0VySsDLZFwbglIuf3reUftydmd+DYm3HFiBcEwuVREW4D+u+N/dTDWtuLSAcx13h6BIXcYZXYftH1BoBQXFT6T0SNhHkL8mdw/2RZvcRwMB2VyWLNcr6qkWtf4nhLzcU1CCLhtmRwJQHa6fUjjpEUSlc8H6vjJ1nHsMMRR9/l+kaVQnII5iipFwDkvQBimI1nc/32iQeZXq2DLJ3vSv+nGnol7/cMMQMPmgmzhBvppDOOxQCXvGJNyJzy72G8I7F9vKE38IM91+YfGn0+2548TVvjdJ5jqh7XzW9l7dekl6D+I6HFC52YnFV2JvvUIBMi2mmv2hBRc56eX4+lSWF5NrdoF52zG+iJnetmlzKPfHqZbQ+FoIV3Q1o31SZzz5ESP0RB/obLd9tBaHWJANGEV/dzCBrgyHCATwsDijnGVovBN0lXj05qDs/8islCeRNdwfci2PvCKew6mB7xit/slerCEOUbnaijRFgEDDMllsPd+nOU4girdU/gkY
 yfv8zwMu
 eQ89/DOKxkIq6z/4oTGB9EBFh+9iw49t9Js56Sndp+Z/T6hqoo6TD0zcASrhs+v4gEYP4C5qUv29Oox6ZuSlFX1XYDUt+zGTMq55AGp55rzQOGOwL+dEVf5HgbaPq/1dNjIdfwLNJF1l+rqHvuF+V61/TxNsGzih0dwG3PPO3elKZ+dIWEmshHtAdoNHR8d65UcwQBzLoT3J6pHK33+gENTss0Ytin/Rmui1y79AwH3vCyf9nOZwS988Al/ek7HT/WWowuoSHWfXQBKzU/GGpdUyVImtwP8vSC0pTepu5vZhsq0MfQT2ZAo3fRkQdWmQZkY8dJZrNtT32dKiDEUm51pUMqmZldFrOAE1RZXgDgjhf85YFC/NvEUolPw1vxQ6mMNdZmqT6f+KudYLjG6+49MfXU2SLfg0lU47CDcUnLyoEUBp1y+zOz+TUFSgPO2n1T4+4rlrDPS/yQi/KQ1LBosq2ayxQWI34lu5GMUCOSNuqMiHspWwkAE064jG6WMDKIOWEErkNQ+uMbHh5mYmbsgEr9oI6neAR704vBKn8a8ulNUk+S9HvpdZarXcKVY4LVR6gHB/JZ+/dyIgVr/LCDjijpJnreZhmdN1gWwI+CVI85QkKm6pCDH4q52Yd6O4phdd5q6vnOJzgWIwoNhIcXyEjST7A4fZkhMYP9SLazWkf6Gq26jvQ+wlR9bDOcgp1HQNjaNon+E8WBOl84VREjz2KiyHW5veoUGUJxboJa0b22eQTsRwY3ZzwMvIN86XwQz9HeX3gwkq7auC5lUeW/Nj/OsooiVGXrPs7OFfV9lCKl2ll0qruFoUWnAEOG0BhmiC2SD2WEvB8YEw+RRqtMlShzCqcCY8AOcw/q5ESgspEE0JmlfNVclAiZLSswZVmJPW9qAA2ISuv5BT+4La/aTWEohO1nCtqfb9FvDOHuyV04LAkY64/mqv9jMUqeq1P28y9s0f9PVicfwaQHOxp1V7J3Klo
 VSQ26N/N
 EzinbYsunDKZE2z0J35rrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 03:42:30PM +0100, Michal Hocko wrote:
> Let me add Paul, see the question at the end please. I am leaving the
> full report for more context.
> 
> On Sat 05-12-26 09:08:49, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mm: unconditional rcu_barrier() in exit_mmap() causes
> >   host-wide IPI fan-out
> > --
> > 
> > commit 9787fa5ac768ab0418163ad0ad5fc79777504b21
> > Author: Michal Hocko <mhocko@suse.com>
> > 
> > mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> > 
> > This commit moves mm_flags_set(MMF_OOM_SKIP, mm) in exit_mmap() to run
> > after free_pgtables() and tlb_finish_mmu(), adding an rcu_barrier() for
> > OOM victims before setting MMF_OOM_SKIP.
> > 
> > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > index 43e2a1ede9b84..754e3efa73666 100644
> > > --- a/mm/mmap.c
> > > +++ b/mm/mmap.c
> > 
> > [ ... ]
> > 
> > > @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
> > >  	free_pgtables(&tlb, &unmap);
> > >  	tlb_finish_mmu(&tlb);
> > >  
> > > +	/*
> > > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > +	 * killer will only skip this mm if it's already freed all it can.
> > > +	 */
> > > +	if (mm_is_oom_victim(mm))
> > > +		rcu_barrier();
> > > +	mm_flags_set(MMF_OOM_SKIP, mm);
> > 
> > [Severity: Medium]
> > Can calling rcu_barrier() unconditionally here cause host-wide IPI storms
> > under memcg OOMs?
> > 
> > rcu_barrier() serializes on the global rcu_state.barrier_mutex, sends a
> > synchronous cross-CPU IPI to every online CPU with pending callbacks
> > (including nohz_full and rcu_nocbs CPUs), and flushes bypass queues,
> > hurrying CONFIG_RCU_LAZY callbacks host-wide.
> > 
> > Because memcg OOM kills are not rate-limited and mark_oom_victim() sets
> > MMF_OOM_VICTIM on every victim, an unprivileged workload in a
> > memory-limited cgroup (especially with memory.oom.group=1) can trigger
> > repeated host-wide rcu_barrier() waves as tasks exit.
> 
> Yes, this is quite possible.

True, although concurrent rcu_barrier() calls will share a
single underlying rcu_barrier() operation.  See the use of
rcu_state.barrier_sequence for more information on how this is done.

But to your point, an unprivileged user-level workload could cause a
continuous back-to-back series of underlying rcu_barrier() operations.
Which would not be such a good thing.

> > This also runs when MMF_OOM_SKIP is already set (such as by
> > oom_reap_task())
> 
> Yes, I will add the test. Adding a barrier when the oom_reaper wins the
> race is pointless.
> 
> > or when free_pgtables() queued no RCU-deferred page-table
> > frees.  Skipping rcu_barrier() in those cases, or using
> > rcu_barrier_throttled(), would avoid unnecessary global barriers.
> 
> Paul, is using rcu_barrier_throttled generally recommended.
> Documentation is not really explicit about that but talks mostly about
> tests...

In another thread, there was concern about rcu_barrier() latency, and
rcu_barrier() can be invoked directly from rcu_barrier_throttled().
But you are already invoking rcu_barrier() directly here, so presumably
this is OK.

Also, please look carefully at the rcu_barrier_throttled() function.
Is its brand of throttling really what you want in this case?  What
it does is:

o	Loop until it has been 1/16th of a second since the last start
	of a throttled rcu_barrier() and this task successfully updated
	the start-of-throttled-rcu_barrier() time.

o	Each pass through the loop waits 1/16th of a second, then checks
	to see if some other call to rcu_barrier_throttled() invoked and
	completed rcu_barrier() in the meantime.  If this check passes,
	the rcu_barrier_throttled() does an early exit.

o	Upon exit from the loop, rcu_barrier_throttled() invokes
	rcu_barrier() and returns.

For example, if there is a long RCU grace period (say a few seconds),
and if there are callbacks that cause rcu_barrier() to wait for
that grace period, you can end up with multiple concurrent calls to
rcu_barrier_throttled() all waiting on rcu_barrier().  Maybe that is OK?

Other than that, rcu_barrier_throttled() is declared static, and to be
used in mm/mmap.c, it would need to be exported.  Which can be done.

But please check that it really does what you want first.  ;-)

							Thanx, Paul

> I will fold this into v4 unless there are any objections
> --- 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index eeb39eaeb23a..65d336c8b2ca 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1330,8 +1330,8 @@ void exit_mmap(struct mm_struct *mm)
>  	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
>  	 * killer will only skip this mm if it's already freed all it can.
>  	 */
> -	if (mm_is_oom_victim(mm))
> -		rcu_barrier();
> +	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
> +		rcu_barrier_throttled();
>  	mm_flags_set(MMF_OOM_SKIP, mm);
>  
>  	/*
> -- 
> Michal Hocko
> SUSE Labs

