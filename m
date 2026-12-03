Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E7E3606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQuuWLJh
Received: by kanga.kvack.org (Postfix)
	id C2EC96B05C0; Thu,  3 Dec 2026 15:18:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C09F46B05C1; Thu,  3 Dec 2026 15:18:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B434D6B05C2; Thu,  3 Dec 2026 15:18:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 987C56B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:18:53 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 306B140154
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:18:53 +0000 (UTC)
X-FDA: 85503785346.19.4DDC026
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 76F071C0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:18:51 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bQuuWLJh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sergeh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sergeh@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796329131;
	b=1bScTFIAPhgHzz7JPcB5eiuPbq1yGtXhdnZY4PCxk70jv5ynqH7pkYc5qhUCiqDl6e4KT6
	ILrj4DW196wKcvmfx5fgvbMz4AkaSTOf9xEZqCRzLmNyQXhK5vjqgyV/0RZ9k5rCAFCddH
	rHQLiHmUMfsgKj7nH7TYFsGYIo8IUaM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796329131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t+Ows3bx4igATbcJEp0UKfaQiPHimffY9W1IILYhWCg=;
	b=VD3wA/lu3bl9yTHmXGQ3x5wEAhwUrjr1lGq6RrxZ63Qm4Atd74muY5iqEoh5id0esMoTT0
	LBkcbr4pkxoyItIHq0sJhEOWyTGIe2HkA05Enq5VW3n/q/5WWnkcc6wljYjKUCo6+K5dwi
	V7Ta1MgHRpQcI/XGO0VM/x1qmXKgDqc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bQuuWLJh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sergeh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sergeh@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0FC3F60F27;
	Thu,  3 Dec 2026 20:18:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D0A1F000C2;
	Thu,  3 Dec 2026 20:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329130;
	bh=t+Ows3bx4igATbcJEp0UKfaQiPHimffY9W1IILYhWCg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bQuuWLJh5K63am/9TU+rH71qocPPOonOe9Fp8ZIpI2HmBgP36rZ3Xc+0y6u8GcdmL
	 gMQVMS47Abnpygy1FXOmOs7klHuJ8RRaAdZ1XHQXqIu0o8W7V/QlWt72makDrrW46G
	 7JkbjvYdo9HKz4e3+IH9U1y+fF0tWLUSPGGrY/F05Cp4sF3Jp8iBeq9w+PEkTcDuKg
	 5r4QKw3PpSaQVX0HzVu2za4NVICqD/Lm8NwFCnCHrGrnp6rr+mV/+Bw8mcZ3bQF3M9
	 6vg41XkadMt/zS6GIB7EbukC3Pr3N2P8bNyvVu9QsjeTo81wCdxTFk3qC3nrtyWn+0
	 ySFKviY0T7jJQ==
Date: Thu, 3 Dec 2026 14:18:42 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Jann Horn <jannh@google.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org,
	selinux@vger.kernel.org, Kees Cook <kees@kernel.org>,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH RFC 03/19] perf: copy counter values after dropping
 ctx->mutex
Message-ID: <axHOohXLX5a_Ubup@shallyn-amd>
References: <20261124-work-exec-update_lock-v1-0-e489035395b8@kernel.org>
 <20261124-work-exec-update_lock-v1-3-e489035395b8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-work-exec-update_lock-v1-3-e489035395b8@kernel.org>
X-Rspamd-Queue-Id: 76F071C0009
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9ge9ygmr8hqqh6in6zpjet8cryitgq5n
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796329131-378295
X-HE-Meta: U2FsdGVkX18N8qIIT+cVkS/1O6MCNwKvfubm4YL72g/h6IBwRQ6rMC5BK4onfIyNpTu4mPwaIyn84jCHMNtGM9g4GCSmXCHTap/XS34wTLgYwYUH5uVr9wYAZfbzemZxa22fBbuEpSE73GNhf3ZX2rkt4uWul5uSIhb6ILT9mJYTp3ln9wLuFYoanbggNFxoICTJKp40evBAL6lzrVeHws+HLU9o25eiypf9dS35gk1aSbHZj3xZQyUQIS1JQikjwnTboOmZ4BJfuFwoYi5dSv5fQhXEf+vyZu/T+MwkUeZFrKABh/i06agQahi84Gsz65/z7u+yGzTdYisJCR+LXjZx05iz4299Lhpg97r1wJPQRhXNqHrBro9zGi9dnjELFBkfxnzjslarFVJzvR2ApOHrKBlJh5wLKyC/jFqMPnhl0brZBCzQA8IhFrs+OwMYBlxnEbYXVFwzDWBCRei6YcQ1wOtkD+1l7f7IaEFeHLemu4gJS2TBKU1sTGPN4IaYNTGsn33yIW3vPmqimarZuiC1yzv3yjKJz/aZE7/mFvSiMXF6J1oMZcwnHmyKQMg4hz1U9lP9S+e73ZlCoyS/PuxUI5uQ8bhKJk+9QP03mxd8lyF2LH6RdTByOB2SHlNdlo5qAzGs4ZaAqOe25xTlQibBJ2SW/iqYwLDslZ/gVXBGDzw5gz67x+2vY0wt6ZoCH5t5haJIFpaYAeFSeqJ7gmS4e6F5z+LxPONNvm5et0vqqU6gHmWVDj7lkWq0o88zRJHZ1MwfYOPlfn2TOdBIVhW9+7GqD+RCYWzVHYkh6Wbk6UgBLgpc3uIbWwTH0D2KwiaHute2H3XCDSX7XzJW5Hw6lbF/d40WHuXp4p8t3sXM0aRuaHBrd0sCHy9854JZt4FGWbUik+EaLcnNSI7hj82Yz7CHhnRSaVo+jp6PiV3lI1LsUlpfGNsHpdrjT410rSCfhUkQVQlEi2CFlXK
 zHyKYL44
 jVJzuYProVT09rw18zuAIClAHyBQ/wbjdAyeTiUVTbxYGckHB2BE9/pL9GEuNZYl/6SQg64xA+BmZ26buwuQISAat6764MKJRXF8S+RknCOnzoDFE362V/RH2ZPf79gvPf3sSEEIzC1EC2+wI7w/YYN7y91U9kHVOvHKgUdh2QmjFnjWRYFjZsvh/rUhPxO8++496NUIHkQZcqjBBsA1l43VmpZr+Mew9MhkD6KOgfIEIuJf2htK/8w5VTLGOkEkWtFG47a3popYV0RYuNHzQ9Fy9EfyypQQGRYag81V8EQUoDHmRRRMBduLhsdNHSMB6p79ACPFiu2MuM9xwfYEBroLP1AYTbXraZK+mz9KoP6khKDxOzCcydks/nfloP95xz5LHSVH2CfWM8Ap/8zHElGUz0JEbjYfp/jR3cOfyfESkrdYpPhG5zUA6A3r8AvtmTroyvNn5I2y5yPzNLjIVOlTgtVviJJ9IFCmVa38yKkC/rp8EGo9HsJ5KZIXq0Xd3KNbRDZD0BzbaljAsFbBhrH/tKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 11:58:26PM +0100, Christian Brauner wrote:
> perf_read() copies the values to userspace with the mutex of the
> event's context held. If that faults the mutex is held for as long as
> the fault takes. With a buffer in a mapping of a file on a FUSE
> filesystem or in a range registered with userfaultfd it's the caller who
> decides how long that is:
> 
>   locks held by perf-reader/212:
>    #0: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0x18f/0x360
> 
> Since commit 2e498d0a74e5 ("perf: Add support for event removal on
> exec") perf_event_exec() takes that mutex whenever the task has a perf
> context. And begin_new_exec() calls it with exec_update_lock held. So an
> exec of the task the event counts for hangs past the point of no return
> until the fault is resolved. It can't be killed either:
> 
>   locks held by exec-task/211:
>    #0: (&sig->cred_guard_mutex){+.+.}-{4:4}, at: bprm_execve+0xb7/0x1400
>    #1: (&sig->exec_update_lock){++++}-{4:4}, at: begin_new_exec+0xa4b/0x2df0
>    #2: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_exec+0x17e/0xe40
> 
>   task:exec-task       state:D pid:211
>   Call Trace:
>    __schedule+0x1691/0x4b00
>    schedule+0xe0/0x2e0
>    schedule_preempt_disabled+0x11/0x20
>    __mutex_lock+0x6d7/0x2700
>    perf_event_exec+0x17e/0xe40
>    begin_new_exec+0x1c1e/0x2df0
>    load_elf_binary+0x340/0x4af0
>    bprm_execve+0x772/0x1400
>    do_execveat_common.isra.0+0x3d9/0x540
>    __x64_sys_execve+0x8c/0xc0
>    do_syscall_64+0x110/0x600
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> And everyone who needs the exec_update_lock of the task waits with it.
> Since commit 6650527444da ("proc: protect ptrace_may_access() with
> exec_update_lock (part 1)") that includes a read of /proc/<pid>/stat:
> 
>   task:stat-reader     state:D pid:214
>   Call Trace:
>    __schedule+0x1691/0x4b00
>    schedule+0xe0/0x2e0
>    schedule_preempt_disabled+0x11/0x20
>    rwsem_down_read_slowpath+0x5cc/0x10c0
>    down_read_killable+0xf1/0x5f0
>    do_task_stat+0x13b/0x2870
>    proc_single_show+0x110/0x1d0
>    seq_read_iter+0x2e4/0x1280
>    seq_read+0x29b/0x550
>    vfs_read+0x171/0xb20
>    ksys_read+0x111/0x250
>    do_syscall_64+0x110/0x600
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> The values are gathered in a kernel buffer anyway. So hand that buffer
> to perf_read() and copy it out after the mutex has been dropped. What a
> read returns goes into a struct on the stack of perf_read() that the
> helpers fill in.
> 
> Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>

> ---
>  kernel/events/core.c | 43 +++++++++++++++++++++++++------------------
>  1 file changed, 25 insertions(+), 18 deletions(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index e870f12c3ad81..f00eeded212c4 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -6188,8 +6188,15 @@ static int __perf_read_group_add(struct perf_event *leader,
>  	return ret;
>  }
>  
> -static int perf_read_group(struct perf_event *event,
> -				   u64 read_format, char __user *buf)
> +/* What a read of an event returns, filled in with ctx->mutex held. */
> +struct perf_read_buf {
> +	size_t	count;		/* room in the buffer of the reader */
> +	u64	values[5];	/* a single event */
> +	u64	*group_values;	/* PERF_FORMAT_GROUP, allocated */
> +};
> +
> +static int perf_read_group(struct perf_event *event, u64 read_format,
> +			   struct perf_read_buf *rb)
>  {
>  	struct perf_event *leader = event->group_leader, *child;
>  	struct perf_event_context *ctx = leader->ctx;
> @@ -6218,23 +6225,20 @@ static int perf_read_group(struct perf_event *event,
>  
>  	mutex_unlock(&leader->child_mutex);
>  
> -	ret = event->read_size;
> -	if (copy_to_user(buf, values, event->read_size))
> -		ret = -EFAULT;
> -	goto out;
> +	rb->group_values = values;
> +	return event->read_size;
>  
>  unlock:
>  	mutex_unlock(&leader->child_mutex);
> -out:
>  	kfree(values);
>  	return ret;
>  }
>  
> -static int perf_read_one(struct perf_event *event,
> -				 u64 read_format, char __user *buf)
> +static int perf_read_one(struct perf_event *event, u64 read_format,
> +			 struct perf_read_buf *rb)
>  {
>  	u64 enabled, running;
> -	u64 values[5];
> +	u64 *values = rb->values;
>  	int n = 0;
>  
>  	values[n++] = __perf_event_read_value(event, &enabled, &running);
> @@ -6247,9 +6251,6 @@ static int perf_read_one(struct perf_event *event,
>  	if (read_format & PERF_FORMAT_LOST)
>  		values[n++] = atomic64_read(&event->lost_samples);
>  
> -	if (copy_to_user(buf, values, n * sizeof(u64)))
> -		return -EFAULT;
> -
>  	return n * sizeof(u64);
>  }
>  
> @@ -6270,7 +6271,7 @@ static bool is_event_hup(struct perf_event *event)
>   * Read the performance event - simple non blocking version for now
>   */
>  static ssize_t
> -__perf_read(struct perf_event *event, char __user *buf, size_t count)
> +__perf_read(struct perf_event *event, struct perf_read_buf *rb)
>  {
>  	u64 read_format = event->attr.read_format;
>  	int ret;
> @@ -6283,14 +6284,14 @@ __perf_read(struct perf_event *event, char __user *buf, size_t count)
>  	if (event->state == PERF_EVENT_STATE_ERROR)
>  		return 0;
>  
> -	if (count < event->read_size)
> +	if (rb->count < event->read_size)
>  		return -ENOSPC;
>  
>  	WARN_ON_ONCE(event->ctx->parent_ctx);
>  	if (read_format & PERF_FORMAT_GROUP)
> -		ret = perf_read_group(event, read_format, buf);
> +		ret = perf_read_group(event, read_format, rb);
>  	else
> -		ret = perf_read_one(event, read_format, buf);
> +		ret = perf_read_one(event, read_format, rb);
>  
>  	return ret;
>  }
> @@ -6299,6 +6300,7 @@ static ssize_t
>  perf_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
>  {
>  	struct perf_event *event = file->private_data;
> +	struct perf_read_buf rb = { .count = count };
>  	struct perf_event_context *ctx;
>  	int ret;
>  
> @@ -6307,9 +6309,14 @@ perf_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
>  		return ret;
>  
>  	ctx = perf_event_ctx_lock(event);
> -	ret = __perf_read(event, buf, count);
> +	ret = __perf_read(event, &rb);
>  	perf_event_ctx_unlock(event, ctx);
>  
> +	/* The copy can sleep in a page fault. Don't hold ctx->mutex for it. */
> +	if (ret > 0 && copy_to_user(buf, rb.group_values ?: rb.values, ret))
> +		ret = -EFAULT;
> +
> +	kfree(rb.group_values);
>  	return ret;
>  }
>  
> 
> -- 
> 2.53.0
> 

