Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42619606A68C
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 21:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t3Gyrm32
Received: by kanga.kvack.org (Postfix)
	id D8BFC6B05C5; Fri, 18 Dec 2026 16:59:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3CF16B05C6; Fri, 18 Dec 2026 16:59:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C03AF6B05C9; Fri, 18 Dec 2026 16:59:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7A4C96B05C5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:59:38 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D8E891209DF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:59:37 +0000 (UTC)
X-FDA: 85558471194.29.B5435B2
Received: from mta0.migadu.com (out-13.mta0.migadu.com [91.218.175.13])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8C82D40009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:59:35 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=t3Gyrm32;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797631176;
	b=v60tdWGmdJY/uswNmMarzVSjndgYshOGoPfKe0btBXqRbw+z/iqJs6El0CkfDVnxxtyGOX
	+dEZtq62FY0bgzYgvIYB52cNFvunmHx3RIEyfV/GBwOSjrLyjkmf17yT5y3LHhQIZrfjRE
	fzjDl27fUhZ78xExeTR6oH07Vn3Ich8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797631176;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hQG9jNRUIApSPpRtQVMW2CZb7MYvE/4tCpntvWVZB1E=;
	b=lAG39UDD8uguWLlc/ULAsmzIX4ykfbICtUq021w/Nh1fPBWvWrE3pbcsfNYXT2s9nej9wf
	e3KYPFPcSkxUO+dfITjteTQE0GeRYzSmWAG7qvO2HwZvkbW36qn+Gtv7wX5nkBJA8rqUWu
	BQvE/hjV+WgJEH6QYJ6ogqVojDRRC1M=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=t3Gyrm32;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=SSdQyDIWeMwSCLNsPPH5nATMpMb96qx8PZjq14QWgQY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797631173; v=1; x=1798235973;
 b=t3Gyrm32ZnFoQRh9a1pZpPRsbAXXdQ1iZ8527937LPNerwOPUozu0Gg3dA51PJMJqINQDPa/
 nxh24gzNQ4Z5udMgqkcjY4L1FmwnRTQmlfoEdUMN5bFqPKh5pcxjg9Nh/RCl4IZuTTtFRRRr/gw
 KHYpeIPJ/42BAhq1KarR0kcE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 086525977665678f;
	Fri, 18 Dec 2026 21:59:33 +0000
X-Mizu-Trace-ID: 086525977665678f
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 13:59:31 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter
 in OOM scans
Message-ID: <ayWr04dDn-If5FWL@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-12-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215205342.1042564-12-tj@kernel.org>
X-Rspamd-Queue-Id: 8C82D40009
X-Stat-Signature: i1gukm1tbq51k8if68q1ry5ezu75ow8f
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797631175-442496
X-HE-Meta: U2FsdGVkX19FMZKwYQ/WtsK7zaKZJUyb9RAT7vaF+6MYKS0/n0G4C2MfQdLtiiTLsRxHBoUc40BRNXE2+UvPq9vFSIqe0+fGIMwS3ewvxssO5RpqOh1N7oD5z4RLuP7LOcgvF8N5FGVJ5JGJX0VWoVd9EJJzkoxMZEHXtmXtjZMF9wlObTt+YHNo2pj1Kk/Kd4XB8WXY/AHSyyyAKvNcP1zjw4V1i5Hm84UvIs8Hy/bh6mnDUDEJjeJ56qOsbTYNzV/yH3gSPZxMJ7hk30QkG74Ba82yekPndgxSZWO+Qe3KEm+OCVR+QSCG1j5nbRGPCxesvaLBEwlS6qZyM6V80gNETANmmTtXV22Oh4U0CDLQPRrCxvW204PBiI2chgnLB2H2QGThe5Vw6ZxlkX6+f84WO33crWYgFXUkQUe3kVTM17m7UMLsyyIEpDt7nDVzoroUTb8u3nqkdhUoEw17s0Hc+/Hhu8mh265VSnD+IQMhEPc4shdnYiybsd2csQDTRZyGjxBzaIqzySDQ+DR9yScOOnsRmweqYvvZkSRblaJny5Ro7tAIaDM6ZJ6HD2/WBHqLpFclfsWuFuH+RlplxTYA9/voCaP6oGkj1BkfHR29jt8w0MWXwU/MRwx9wQCU/ppk9VrYqYDF5jK3Jt0vAl6RsaEJa3MkelaaO0rryN7lVIME/N/b6tWZD8Eb5dr7GraukrGq3TLHOP5QvWkXCnNC0t2GdDOpkVNHBARFBi2Ffr6nD/g+yXbT/xvTXZp8jJTLKR9m6+MvN0EO+O+iKa2gJT9pPT5ZOnXov8uSnxzYRxcNkRczdULCY6G9rqnG4ys+PcbxN+vHYzg/z4UoXhPK5hFjM9kX0KRZzAI4R9RYEtN18GxopnZaOsW4ll9bdWnnxTctfEBgyJsfUU3wztqFN2DLyAMFIPzKMDL39oGaLMvdgmCFq7E6Nipsk58dhNOw/TutJRT7Ov9Ao4Z
 VpDFmWWW
 eLW/CVAVDxtYTatnbl3QIV1tQFcnQ76E33Al0hNIZ8UMBjkmQo6u3qO+cPdNpeXtyvAt46KRGTp4otWjJ93KTaIPM6xtvArI/tlx0hFF6Lcwh9IG2OMzycDmGri4SYPYKWbosgwQFL/HnpZeyeTuFBqwwOvq9zWiilRajdyNrXCAWSEC+XVFGIeTJEHqhjcPaE0QWhAhAH1pX9hCLbBRIQHvPBGj691jU6foHdZYob5/lojgvIphYgnUefK20xFrxl8pwb3lZRhlpcYWyZ/qKNxFrEBzPo7b6MCW5c4WALaYAKaJdTn0P9WAv4WxnsDa/Z72rKA0seGYIknPvl/Nr/umkhJD+ns/WSmz0sdStNuy8SlC4mPo9NgR7O9WkvKO7nCTpiKqtm2qdQ5BdZkaaW1Ohss5OMPtyfY9D2JND+VbczLZWVCz2IWTkoTrHOxw0J8BtjAc9PpgEJlQ7JjMVXMkG2wA1xiXPNv+0GNtifyYt7hOWMGRkjqmP6w4cS7OCkkEtvJxEwswAyshemT2yErkbvKv5lTMyBwJAdyGq0plpabNZ1zU29RFSnnTTMYLPn/26NZBja/dQpmBmUk9qFBms6ddtZsURB6kXv+TkrELOyPPePqYFneO+FmPbBctCKd6aMN+QQX2Qff0UZGw0atxYuYdeLK4c2Ph+xtxmrkAufZWt6swDBMs1dEZJG8qGV7KoZZREss4CtKY/GfogSCkhPG1sdiMkJhcLF3jrMUjuVC1xl49GOdg+kPwFfD70eCgaef63ReVwWT+h9t4/8CLDPQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:53:40AM -1000, Tejun Heo wrote:
> mem_cgroup_scan_tasks() walks the leaders in a memcg. A process whose leader
> was left behind exiting by a migration is found in the memcg it left and not
> in the one its threads are in. An OOM in the new memcg doesn't see it, and
> one in the old memcg can pick it.
> 
> Walk the processes that belong to the memcg with css_proc_iter, and hand
> each one's leader to the callback as before. The memcg an OOM victim's
> process belongs to can differ from the victim's own if the victim is an
> exited leader, so look up memory.oom.group and report task_memcg through the
> process's css.
> 
> On cgroup1, the threads of a process can be moved to different memcgs one by
> one. The scans found such a process in its leader's memcg and now find it in
> the memcg of the thread which was moved last. Neither is right for a process
> which is spread over memcgs, and the memory is charged to the memcg of
> mm->owner either way.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Andrew Morton <akpm@linux-foundation.org>

One question below otherwise:

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

> ---
>  mm/memcontrol.c | 32 ++++++++++++++++++++------------
>  1 file changed, 20 insertions(+), 12 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index a05d9a8baa1b..f510c8b0b97a 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -1429,13 +1429,13 @@ static void invalidate_reclaim_iterators(struct mem_cgroup *dead_memcg)
>  /**
>   * mem_cgroup_scan_tasks - iterate over tasks of a memory cgroup hierarchy
>   * @memcg: hierarchy root
> - * @fn: function to call for each task
> + * @fn: function to call for the leader of each process
>   * @arg: argument passed to @fn
>   *
> - * This function iterates over tasks attached to @memcg or to any of its
> - * descendants and calls @fn for each task. If @fn returns a non-zero
> - * value, the function breaks the iteration loop. Otherwise, it will iterate
> - * over all tasks and return 0.
> + * This function iterates over the processes which belong to @memcg or to any of
> + * its descendants and calls @fn for the leader of each. If @fn returns a
> + * non-zero value, the function breaks the iteration loop. Otherwise, it will
> + * iterate over all processes and return 0.
>   *
>   * This function must not be called for the root memory cgroup.
>   */
> @@ -1448,16 +1448,21 @@ void mem_cgroup_scan_tasks(struct mem_cgroup *memcg,
>  	BUG_ON(mem_cgroup_is_root(memcg));
>  
>  	for_each_mem_cgroup_tree(iter, memcg) {
> -		struct css_task_iter it;
> +		struct css_proc_iter it;
> +		struct signal_struct *sig;
>  		struct task_struct *task;
>  
> -		css_task_iter_start(&iter->css, CSS_TASK_ITER_PROCS, &it);
> -		while (!ret && (task = css_task_iter_next(&it))) {
> -			ret = fn(task, arg);
> +		css_proc_iter_start(&iter->css, 0, &it);
> +		while (!ret && (sig = css_proc_iter_next(&it))) {
> +			task = signal_get_leader(sig);
> +			if (task) {
> +				ret = fn(task, arg);
> +				put_task_struct(task);
> +			}
>  			/* Avoid potential softlockup warning */
>  			cond_resched();
>  		}
> -		css_task_iter_end(&it);
> +		css_proc_iter_end(&it);
>  		if (ret) {
>  			mem_cgroup_iter_break(memcg, iter);
>  			break;
> @@ -1842,8 +1847,10 @@ void mem_cgroup_print_oom_context(const struct mem_cgroup *memcg,
>  	} else
>  		pr_cont(",global_oom");
>  	if (p) {
> +		struct css_set *cset = signal_css_set(p->signal);
> +
>  		pr_cont(",task_memcg=");
> -		pr_cont_cgroup_path(task_cgroup(p, memory_cgrp_id));
> +		pr_cont_cgroup_path(cset->subsys[memory_cgrp_id]->cgroup);
>  	}
>  	rcu_read_unlock();
>  }
> @@ -2023,7 +2030,8 @@ struct mem_cgroup *mem_cgroup_get_oom_group(struct task_struct *victim,
>  
>  	rcu_read_lock();
>  
> -	memcg = mem_cgroup_from_task(victim);
> +	/* @victim's own cgroup is not its process's if it's an exited leader */
> +	memcg = mem_cgroup_from_css(signal_css_set(victim->signal)->subsys[memory_cgrp_id]);

Any reason we are not changing mem_cgroup_from_task() to do this?

>  	if (mem_cgroup_is_root(memcg))
>  		goto out;
>  
> -- 
> 2.56.1
> 

