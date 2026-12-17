Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2293A606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LpWc9Ps0
Received: by kanga.kvack.org (Postfix)
	id 3B3E66B05B8; Thu, 17 Dec 2026 07:10:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 384E96B05B9; Thu, 17 Dec 2026 07:10:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29DEA6B05BA; Thu, 17 Dec 2026 07:10:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 06A7D6B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:10:21 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8B0DBC0202
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:10:19 +0000 (UTC)
X-FDA: 85553357358.02.8DD527C
Received: from mta0.migadu.com (out-228.mta0.migadu.com [91.218.175.228])
	by imf31.hostedemail.com (Postfix) with ESMTP id 602392000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:10:17 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LpWc9Ps0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.228 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509417;
	b=75g8aQ+t57EaHbaEMBkMomFSe3flY9UNtme0pLVdyEHc6WA8mb2qZN0TRRE+HZaMENdgU6
	FE9QAgKk8cWBB8J5Ju/PrPgGAkmVJbDDn3AopjgrXHlTc42VYJY17icuqZV0gfiCN8JVbv
	qENPrhloski3CQJCjgmUtaR4ViIB1kw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509417;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MDdMWWx6ykr/BXuEYII8rWBTgUzZAmyfyaNvbpnQNLc=;
	b=1IIHxig+63gpk85sTSswMsjdOqSHprCKJHkTSZytQ3+2ywle5ROXvmrmDqWr9d6P4rpZ80
	0SoMXTvWaZ8DGU5c6rQMblWBLcj42L3D4F+KEm458B35/2pJlQlMxpCEicbp3dsh6EVJmV
	75q4JSy8SpClISYu6d/0B4pf/HYA+g4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LpWc9Ps0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.228 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=23QXzBhCQ2il3G1VI13DY4DpNMVm9HmDjOFICUiHmCo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797509415; v=1; x=1798114215;
 b=LpWc9Ps0xXKnTWhVWNPteTWV0quCD7YWr1kJGojKdRTChhH+SY5Msgkpmz/i/OLzPYyxeaBb
 //egl6p5b8hf9CYh6Vb4eLhGfDFtWn53fEJ8I2xVqs+gA6zBfzMBkC+KPvF7Nk0NVASdSfmi31A
 7NsNILBMLzxOjeYgKRFGDhFE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id afd3bb40d1e89ab5;
	Thu, 17 Dec 2026 12:10:14 +0000
X-Mizu-Trace-ID: afd3bb40d1e89ab5
X-Migadu-Flow: FLOW_OUT
Message-ID: <699d6c31-d999-4ac5-998c-e0068d1346b1@linux.dev>
Date: Thu, 17 Dec 2026 20:10:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/13] cgroup: Move the css_set iteration state of
 css_task_iter into its own struct
To: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 Zhan Xusheng <zhanxusheng1024@gmail.com>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-6-tj@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261215205342.1042564-6-tj@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4gqiadmp5msfau6oxydrmm799iy1ofe9
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 602392000F
X-HE-Tag: 1797509417-697356
X-HE-Meta: U2FsdGVkX193/Zkycalikg9Noa4VCqwTqp7UxfIswedqYNeBkB0VVIqgphKO9ysM9TWZhTlD46LUHqkMtq00abC3UDdROdUEppdwQMCo7PxfBM7qJ3s/5mgFRscvHjlaKy2O2G4ibkIgLvaInB4YTkP/glxUf8osa3EmguObuBcUG3SwrhNUx5/LqgbnS9NiVSKOSd42egwQXeSA2TNfLm0uFw6il+MvSkomcZ9lfJJJMYG1aoPZBtAs4BLC2I9dQ6MfHG+VddoFgcoGXRP+tC6K2AYcY8Ld4oXHJjQ5TANi24E5gj3WtBmMyK+htBtNwBONxmZBwuOFQTo1Fdcvj2MwGXcm3/WLYH4OLY81FMP+jBwJIaMDK7yTsM6BUn0cI+W/Mw6gvS/+cZGJi+QGTLoNmuLs+xVKt+7BChedwsOzo29OaUUXEq9Ky9k6eFr39a1R0ChhLqSAm28X0sC7EWJ/t4Hjb0Om/bQ3p2RWU31kjPx17DHf6JjN+nJkgG2zgiqrGI2+R6ixMZICx2RzX/o2vtJ+ecAfYZeA3SX9cSEQFjSV4Q9yG3/wjoSpMW6HcEKvVFLN299XCYr/d2jwQCor0MKHz2kKw/8WDkcTb5sfcdijxhW7H3C4oAkcPA0NTR8xJSB/OdoaUoksp8sZUpMwN2Eeeu2FcqO01KYC4Jgz1YJxL8639IhnY6f5RnQ6cvkUsJeCMu6mMTjeOkn/3TmtSdvWc3/r6jXfCvfkAsiysNnUUDiF3iFRytJpC2tTVbzM32j8qdpsgxo5Ig9GktR7MlORTXivD4CdqZaUjDmlHMEhw56cFZASdSR6jebOiZWMnwoz51/APxZhfMyhwUA32atGPBQuOaPy6zc9VDxFii6N3lMvKkCx7QgCxXSGDlvn8bl6I77mJoppbedNYXh2lgt3AqYUF5KkfxW18EbyxFafamQJyhD6oONNQwU9V7zqDbmQEHXqmnLRlPH
 jtEAFgIV
 8DChlKJICp6UGgao6s69sMSMDJdesHwU1uqIK4ORYr0LtZGSvQ9zR13LOAIX2KdAjM7EOCTVALVhT+9w+o7H625MVKG2Mpj1mR/1Nkqaj5OHzsKX/SW47LINxwsOLkKp6Q5uBPDm9h+vM1rsNM8/x3bnKz70fNpT99mlK7OdBFssQJtOzdgjqXVNSqj/KN/YtFdpcPIUcuHkKc0785b4hQ294Xj1kxn6SVTD3qr4BDpoLHz+lbTOeFPWwAspeMklCo0WNk4oKE5gfiKlYOmZq1ORHz+rcwshO9WYafQlWVuaeTJiknH1Io7Uw484eOa0X7xaxYv5W6Hbj4hk4GzOH8GFD0mITL5eK6BpgY0N3Xci9ugCWW6+KhTt/HWjB2KSGDRNShZYyFFX3SeWy8+e92vKKobwW3H2Odt05bink1sXnyfVGI4emu5ys5rj/+1mQ6UEpP+qbdNJxY8Gt/sDLrf4J73KoA3UIgod6pLJ5rb6sG+n+5Fi7JMpqT0jQzXvCMfwQgYmZutsDh3eTc+gNRqpVOdBBrZay2Ln6x90TGO+0Y1grICIlKDuWM3EHVIzJ+AQSB8+piecB8B4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 4:53 AM, Tejun Heo wrote:
> css_task_iter walks the css_sets of a css and the tasks on each. Most of its
> state is about the former and about holding a position on a list of the
> css_set being walked, neither of which is specific to tasks.
> 
> An iterator over the processes of a css is going to be added and needs the
> same. To prepare for sharing it, move that state into struct css_set_iter
> and embed it in css_task_iter as ->csi. ->task_pos becomes ->csi.pos. No
> functional change.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
>   include/linux/cgroup.h |  24 ++++++---
>   kernel/cgroup/cgroup.c | 119 +++++++++++++++++++++--------------------
>   2 files changed, 77 insertions(+), 66 deletions(-)
> 
> diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
> index 98b9e194a654..a01f47485bf9 100644
> --- a/include/linux/cgroup.h
> +++ b/include/linux/cgroup.h
> @@ -57,10 +57,12 @@ enum css_task_iter_flags {
>   	CSS_TASK_ITER_WITH_DEAD = (1U << 2),  /* include exiting tasks */
>   };
>   
> -/* a css_task_iter should be treated as an opaque object */
> -struct css_task_iter {
> +/*
> + * Walks the css_sets of a css and, in each, the entries on one of its lists.
> + * Embedded in the iterators below.
> + */
> +struct css_set_iter {
>   	struct cgroup_subsys		*ss;
> -	unsigned int			flags;
>   
>   	struct list_head		*cset_pos;
>   	struct list_head		*cset_head;
> @@ -68,15 +70,23 @@ struct css_task_iter {
>   	struct list_head		*tcset_pos;
>   	struct list_head		*tcset_head;
>   
> -	struct list_head		*task_pos;
> +	struct css_set			*cur_dcset;
>   
> -	struct list_head		*cur_tasks_head;
> +	/* the css_set being walked and the next entry to look at in it */
>   	struct css_set			*cur_cset;
> -	struct css_set			*cur_dcset;
> -	struct task_struct		*cur_task;
> +	struct list_head		*pos;
>   	struct list_head		iters_node;	/* css_set->task_iters */
>   };
>   
> +/* a css_task_iter should be treated as an opaque object */
> +struct css_task_iter {
> +	struct css_set_iter		csi;
> +	unsigned int			flags;
> +
> +	struct list_head		*cur_tasks_head;
> +	struct task_struct		*cur_task;
> +};
> +
>   enum cgroup_lifetime_events {
>   	CGROUP_LIFETIME_ONLINE,
>   	CGROUP_LIFETIME_OFFLINE,
> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index 5268f430bf37..f23782536702 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -871,7 +871,7 @@ static void css_set_skip_task_iters(struct css_set *cset,
>   {
>   	struct css_task_iter *it;
>   
> -	list_for_each_entry(it, &cset->task_iters, iters_node)
> +	list_for_each_entry(it, &cset->task_iters, csi.iters_node)
>   		css_task_iter_skip(it, task);
>   }
>   
> @@ -895,9 +895,9 @@ static void css_set_splice_mg_tasks(struct css_set *cset)
>   		return;
>   
>   	/* an iterator which is done with ->tasks is at its head */
> -	list_for_each_entry(it, &cset->task_iters, iters_node)
> -		if (it->task_pos == &cset->tasks)
> -			it->task_pos = cset->mg_tasks.next;
> +	list_for_each_entry(it, &cset->task_iters, csi.iters_node)
> +		if (it->csi.pos == &cset->tasks)
> +			it->csi.pos = cset->mg_tasks.next;
>   
>   	list_splice_tail_init(&cset->mg_tasks, &cset->tasks);
>   }
> @@ -2159,12 +2159,12 @@ int rebind_subsystems(struct cgroup_root *dst_root, u32 ss_mask)
>   			 * all css_sets of scgrp together in same order to dcgrp,
>   			 * patch in-flight iterators to preserve correct iteration.
>   			 * since the iterator is always advanced right away and
> -			 * finished when it->cset_pos meets it->cset_head, so only
> -			 * update it->cset_head is enough here.
> +			 * finished when cset_pos meets cset_head, so only
> +			 * update cset_head is enough here.
>   			 */
> -			list_for_each_entry(it, &cset->task_iters, iters_node)
> -				if (it->cset_head == &scgrp->e_csets[ss->id])
> -					it->cset_head = &dcgrp->e_csets[ss->id];
> +			list_for_each_entry(it, &cset->task_iters, csi.iters_node)
> +				if (it->csi.cset_head == &scgrp->e_csets[ss->id])
> +					it->csi.cset_head = &dcgrp->e_csets[ss->id];
>   		}
>   		spin_unlock_irq(&css_set_lock);
>   
> @@ -5336,16 +5336,17 @@ static void css_task_iter_clear_cur_cset(struct css_task_iter *it)
>   {
>   	lockdep_assert_held(&css_set_lock);
>   
> -	if (it->cur_cset) {
> -		list_del(&it->iters_node);
> -		put_css_set_locked(it->cur_cset);
> -		it->cur_cset = NULL;
> +	if (it->csi.cur_cset) {
> +		list_del(&it->csi.iters_node);
> +		put_css_set_locked(it->csi.cur_cset);
> +		it->csi.cur_cset = NULL;
>   	}
> -	it->task_pos = NULL;
> +	it->csi.pos = NULL;
>   }
>   
>   static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
>   {
> +	struct css_set_iter *csi = &it->csi;
>   	struct list_head *l;
>   	struct cgrp_cset_link *link;
>   	struct css_set *cset;
> @@ -5353,44 +5354,44 @@ static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
>   	lockdep_assert_held(&css_set_lock);
>   
>   	/* find the next threaded cset */
> -	if (it->tcset_pos) {
> -		l = it->tcset_pos->next;
> +	if (csi->tcset_pos) {
> +		l = csi->tcset_pos->next;
>   
> -		if (l != it->tcset_head) {
> -			it->tcset_pos = l;
> +		if (l != csi->tcset_head) {
> +			csi->tcset_pos = l;
>   			return container_of(l, struct css_set,
>   					    threaded_csets_node);
>   		}
>   
> -		it->tcset_pos = NULL;
> +		csi->tcset_pos = NULL;
>   	}
>   
>   	/* find the next cset */
> -	l = it->cset_pos;
> +	l = csi->cset_pos;
>   	l = l->next;
> -	if (l == it->cset_head) {
> -		it->cset_pos = NULL;
> +	if (l == csi->cset_head) {
> +		csi->cset_pos = NULL;
>   		return NULL;
>   	}
>   
> -	if (it->ss) {
> -		cset = container_of(l, struct css_set, e_cset_node[it->ss->id]);
> +	if (csi->ss) {
> +		cset = container_of(l, struct css_set, e_cset_node[csi->ss->id]);
>   	} else {
>   		link = list_entry(l, struct cgrp_cset_link, cset_link);
>   		cset = link->cset;
>   	}
>   
> -	it->cset_pos = l;
> +	csi->cset_pos = l;
>   
>   	/* initialize threaded css_set walking */
>   	if (it->flags & CSS_TASK_ITER_THREADED) {
> -		if (it->cur_dcset)
> -			put_css_set_locked(it->cur_dcset);
> -		it->cur_dcset = cset;
> +		if (csi->cur_dcset)
> +			put_css_set_locked(csi->cur_dcset);
> +		csi->cur_dcset = cset;
>   		get_css_set(cset);
>   
> -		it->tcset_head = &cset->threaded_csets;
> -		it->tcset_pos = &cset->threaded_csets;
> +		csi->tcset_head = &cset->threaded_csets;
> +		csi->tcset_pos = &cset->threaded_csets;
>   	}
>   
>   	return cset;
> @@ -5417,9 +5418,9 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
>   		 * freed.
>   		 */
>   		css_task_iter_clear_cur_cset(it);
> -		if (it->cur_dcset) {
> -			put_css_set_locked(it->cur_dcset);
> -			it->cur_dcset = NULL;
> +		if (it->csi.cur_dcset) {
> +			put_css_set_locked(it->csi.cur_dcset);
> +			it->csi.cur_dcset = NULL;
>   		}
>   		return;
>   	}
> @@ -5441,15 +5442,15 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
>   	 */
>   	css_task_iter_clear_cur_cset(it);
>   	get_css_set(cset);
> -	it->cur_cset = cset;
> -	list_add(&it->iters_node, &cset->task_iters);
> +	it->csi.cur_cset = cset;
> +	list_add(&it->csi.iters_node, &cset->task_iters);
>   
>   	/*
>   	 * Start on ->tasks whether it has tasks or not. css_task_iter_advance()
>   	 * moves on from an empty list like it does from one it is done with.
>   	 */
>   	it->cur_tasks_head = &cset->tasks;
> -	it->task_pos = it->cur_tasks_head->next;
> +	it->csi.pos = it->cur_tasks_head->next;
>   }
>   
>   static void css_task_iter_skip(struct css_task_iter *it,
> @@ -5457,8 +5458,8 @@ static void css_task_iter_skip(struct css_task_iter *it,
>   {
>   	lockdep_assert_held(&css_set_lock);
>   
> -	if (it->task_pos == &task->cg_list)
> -		it->task_pos = it->task_pos->next;
> +	if (it->csi.pos == &task->cg_list)
> +		it->csi.pos = it->csi.pos->next;
>   }
>   
>   /**
> @@ -5468,7 +5469,7 @@ static void css_task_iter_skip(struct css_task_iter *it,
>    * Return the next task which @it should visit and move @it past it, or %NULL if
>    * the walk is over.
>    *
> - * ->task_pos is the next entry to look at. It isn't looked at until this
> + * ->csi.pos is the next entry to look at. It isn't looked at until this
>    * function gets to it, so it may be a task which is going to be filtered out or
>    * the head of a list which @it is done with. This is what allows
>    * css_task_iter_skip() to just move it to the next entry.
> @@ -5479,28 +5480,28 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
>   
>   	lockdep_assert_held(&css_set_lock);
>   repeat:
> -	if (!it->task_pos)
> +	if (!it->csi.pos)
>   		return NULL;
>   
>   	/*
>   	 * We go through cset tasks, mg_tasks and dying_tasks, when consumed we
>   	 * move onto the next cset.
>   	 */
> -	if (it->task_pos == &it->cur_cset->tasks) {
> -		it->cur_tasks_head = &it->cur_cset->mg_tasks;
> -		it->task_pos = it->cur_tasks_head->next;
> +	if (it->csi.pos == &it->csi.cur_cset->tasks) {
> +		it->cur_tasks_head = &it->csi.cur_cset->mg_tasks;
> +		it->csi.pos = it->cur_tasks_head->next;
>   	}
> -	if (it->task_pos == &it->cur_cset->mg_tasks) {
> -		it->cur_tasks_head = &it->cur_cset->dying_tasks;
> -		it->task_pos = it->cur_tasks_head->next;
> +	if (it->csi.pos == &it->csi.cur_cset->mg_tasks) {
> +		it->cur_tasks_head = &it->csi.cur_cset->dying_tasks;
> +		it->csi.pos = it->cur_tasks_head->next;
>   	}
> -	if (it->task_pos == &it->cur_cset->dying_tasks) {
> +	if (it->csi.pos == &it->csi.cur_cset->dying_tasks) {
>   		css_task_iter_advance_css_set(it);
>   		goto repeat;
>   	}
>   
> -	task = list_entry(it->task_pos, struct task_struct, cg_list);
> -	it->task_pos = it->task_pos->next;
> +	task = list_entry(it->csi.pos, struct task_struct, cg_list);
> +	it->csi.pos = it->csi.pos->next;
>   
>   	/*
>   	 * Hide tasks that are exiting but not yet removed by default. Keep
> @@ -5517,12 +5518,12 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
>   			goto repeat;
>   
>   		/* and dying leaders w/o live member threads */
> -		if (it->cur_tasks_head == &it->cur_cset->dying_tasks &&
> +		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks &&
>   		    !atomic_read(&task->signal->live))
>   			goto repeat;
>   	} else {
>   		/* skip all dying ones */
> -		if (it->cur_tasks_head == &it->cur_cset->dying_tasks)
> +		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks)
>   			goto repeat;
>   	}
>   
> @@ -5549,15 +5550,15 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
>   
>   	spin_lock_irqsave(&css_set_lock, irqflags);
>   
> -	it->ss = css->ss;
> +	it->csi.ss = css->ss;
>   	it->flags = flags;
>   
> -	if (CGROUP_HAS_SUBSYS_CONFIG && it->ss)
> -		it->cset_pos = &css->cgroup->e_csets[css->ss->id];
> +	if (CGROUP_HAS_SUBSYS_CONFIG && it->csi.ss)
> +		it->csi.cset_pos = &css->cgroup->e_csets[css->ss->id];
>   	else
> -		it->cset_pos = &css->cgroup->cset_links;
> +		it->csi.cset_pos = &css->cgroup->cset_links;
>   
> -	it->cset_head = it->cset_pos;
> +	it->csi.cset_head = it->csi.cset_pos;
>   
>   	css_task_iter_advance_css_set(it);
>   
> @@ -5608,14 +5609,14 @@ void css_task_iter_end(struct css_task_iter *it)
>   {
>   	unsigned long irqflags;
>   
> -	if (it->cur_cset) {
> +	if (it->csi.cur_cset) {
>   		spin_lock_irqsave(&css_set_lock, irqflags);
>   		css_task_iter_clear_cur_cset(it);
>   		spin_unlock_irqrestore(&css_set_lock, irqflags);
>   	}
>   
> -	if (it->cur_dcset)
> -		put_css_set(it->cur_dcset);
> +	if (it->csi.cur_dcset)
> +		put_css_set(it->csi.cur_dcset);
>   
>   	if (it->cur_task)
>   		put_task_struct(it->cur_task);

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong


