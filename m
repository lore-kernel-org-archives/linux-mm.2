Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B7CE606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baecji9h
Received: by kanga.kvack.org (Postfix)
	id 2B9426B05B2; Thu,  3 Dec 2026 15:19:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 290FC6B05BC; Thu,  3 Dec 2026 15:19:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CE896B05C2; Thu,  3 Dec 2026 15:19:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EA2086B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:19:05 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7CC7F16015B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:19:05 +0000 (UTC)
X-FDA: 85503785850.09.DDE980D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id C5367C000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:19:03 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=baecji9h;
	spf=pass (imf22.hostedemail.com: domain of sergeh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sergeh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796329143;
	b=lDIk4zoeBMu9sq2dEEtj5+WZqZmpdsy4AzFo45oYDvX3OQPZTwNobFDyuGBC6mHkxxFtDJ
	d35XKLt/G1IQh9lFA3isGxLh6qd7/zWJe8JiABfFCDJxj2HINkBXoyvF9p8eZEY8Ekcpat
	MEyXZm1D0PelMeOWqSGqnrwWDKHz00I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796329143;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J+bzAD4hskaID6bG/zxYp4tBEohXDQOMTPO2ke6mB6U=;
	b=OVnGg+9PFSr/8lfwS97zlJVcQrUqCxY8EFooy+7EFnFuVlsN+ttEXVTHWEHwaGa93u1qUR
	VbjGoX92VxgQzAls+bNsXK7ftJ3JuiMQsY5CKomKXIz5XCZZy/8u6p5w9uf7wqX6ct2my1
	xDZVSUPgCKijuwb5+w+tRTXfyMqFq4A=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=baecji9h;
	spf=pass (imf22.hostedemail.com: domain of sergeh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sergeh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D5606181C;
	Thu,  3 Dec 2026 20:19:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E2A41F000CE;
	Thu,  3 Dec 2026 20:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329143;
	bh=J+bzAD4hskaID6bG/zxYp4tBEohXDQOMTPO2ke6mB6U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=baecji9hyl0aU0EfM82Z/3L3X7oOv9SU09cpqEJLsH2ZYFiWhTlRPmBv64EM4Unwu
	 j+WnbfgJxAPOm72TsQKgULVmAj6YNybA4G5c3twnm2BJWvIO195yt0feKGJT+jypzZ
	 Bdc+m2z/8w+ewBwGMmloa7QrR5xUm+ASYwAEsrx3ziAXr0vpL7J/X9cZN+EmECEFNn
	 pewtaWV9oxfKtnPgnAZ2hwdWJUJlcGuaX7dmXzKlcmUmklE+DiOGREfnGG0l+Juaak
	 bMr/N6Fl1AKm4YXqtiLMqW2uH01rM2YpvUaVfAfFMR7/9jNkIlZreU6+3SHmdvsjFe
	 T2yVx1CfmkMRQ==
Date: Thu, 3 Dec 2026 14:18:58 -0600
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
Subject: Re: [PATCH RFC 04/19] perf: copy ioctl arguments without ctx->mutex
 held
Message-ID: <axHOsq0ohP5JnXEP@shallyn-amd>
References: <20261124-work-exec-update_lock-v1-0-e489035395b8@kernel.org>
 <20261124-work-exec-update_lock-v1-4-e489035395b8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-work-exec-update_lock-v1-4-e489035395b8@kernel.org>
X-Rspamd-Queue-Id: C5367C000E
X-Rspamd-Server: rspam03
X-Stat-Signature: mefah7d31qfcw6591d7n9ea6d393s48u
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796329143-449101
X-HE-Meta: U2FsdGVkX1+BQAAEdRrgKJcxMUiF+eYNDnjvqqcyjhfTtH3XWjr/kLpfm8vdIh2E29dIwS0aceRV4ceDJ3upIqo4OyvS2URVFX3yt0j2ODieGAUFyOUVHO+Bn3qfZM1l8cth26IaUfiN1vUYtfQpbun2tSpA8/pqOR2bR0KkpO6CIjtAFeXHNPOZNXiX+FwpA7xUZLrmSd+MRLfQCUR58JWjLHzs9eyRhgtrQrBbvbipUSvnOuU1p8KBjoEztKb+HpZRLSuFPXdcyonPaY6Bj/yJjHJKTxghB6X/vcfsFDfaeqR7d7pKL2yfanJrN59eSbX6sBJQg63bdGJvECaIlQTPYbuhCQPvr5uDC0hHYZ2JheZE2/ISLtTDKMPLxlPLUojc++LYjuY+QPjht58NaBcyae6pRkStu1gmsGrV0vn3wDLWSC0E1fptptBw06QjEpavqx1sHxRu7vE6yQzDf5iZoJfNg//lqjg1OIhvbEAfY+uYu/lGEGptq5uTsRo0Oru7Ohc4j5SQEWsBkZnf2nb7PuKxZX9tQ5Q9lswNb2Vi8qEPIP/YXcHtQ3z8cBSO6FfbH3C0LgH2isNDbC5bWV4RL68rCJ8TfOfN+6emagXW4RqKlSOSG5x0hScKWgJzdeqKBqIPTc4vABuzurMsMAgMeBLas+6EO0Z5D19t9iuo3Fw42GfZurFbkwO8uFVcY+oUYwYHvs+WLJtVkXMjvp8sN69ORGvx4lMBOmvpyVJU0+bRZEH7/PKfFttI9tBdWTVanEQKyi96sj9zlnlKtXapTNY8vHGnVYcXDWUTrgMP0RnsaNLecnOT/Zff8XiYYKYqiTdW/XCPYyf9RHKo4IscyHXLEVE7gGZ/S2odhEA4EYIoo7ezY89t++BzilaPgOMX+QvMp2SCQ43T84Z1qig8h1PGTY6P8DIgbpsjz44I/ZFRwwOcVuInUPSQAVcdeRqfOjrrykhhb4U+QGW
 9CBjqaSN
 Uo4ygkP2SpxLPBMdd/ftzStvzC42y6PgK/nGFwHzyHzDDcJr/X7nol8t3/fsB451V2ottmkKz5me+1o7ItzgRVOEnWJP3H0qBKNhsQ/2Pf3DhnUJ33zEJREVCJjUTmEeYmlqfOWldbiPVkcWCHgxEmS1tk2G4iSY349F2dqCiWLtbHKED648+koLdgrkQ53H5aLb+0ILx/Rw491/ynwKwecWrkUvozL8mRvnt530yIa2+0FJrqgaHd1Uy6D55iolP9Q8b9e+dROuAPmw5pTu5gT70w9wxi27eKIoSitOpV8mKwu6ppPq7ICG/keQY+gBaWHGuNN8K2C9X8W3wMritNOHfcz16mcS0IUNFbDGREJUAoN77QyhsIe5xEEuFT2xZ8yaoRCdfyc0UGifeHuOl+/Wvlc9ie77/VUY3GOJq8wfw6y/WTYIesqedo731L/RG7KH1JQiMCi/jko9jCZLnKf0CNc6MXKFO/O1jIc4rcu1CxuNdnn47qDBDfQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 11:58:27PM +0100, Christian Brauner wrote:
> perf_ioctl() calls _perf_ioctl() with the mutex of the event's context
> held and a number of commands access userspace from there:
> 
> - PERF_EVENT_IOC_PERIOD copies the period from userspace.
> 
> - PERF_EVENT_IOC_ID copies the id to userspace.
> 
> - PERF_EVENT_IOC_SET_FILTER copies the filter string from userspace.
> 
> - PERF_EVENT_IOC_QUERY_BPF copies the query from userspace and the ids
>   of the programs back.
> 
> - PERF_EVENT_IOC_MODIFY_ATTRIBUTES copies the attributes from userspace.
> 
> This is the same problem as for read(). If one of them faults the mutex
> is held for as long as the fault takes and an exec of the task the event
> counts for hangs with exec_update_lock held:
> 
>   locks held by perf-ioctl/217:
>    #0: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0x18f/0x360
>   locks held by exec-task/216:
>    #0: (&sig->cred_guard_mutex){+.+.}-{4:4}, at: bprm_execve+0xb7/0x1400
>    #1: (&sig->exec_update_lock){++++}-{4:4}, at: begin_new_exec+0xa4b/0x2df0
>    #2: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_exec+0x17e/0xe40
>   locks held by stat-reader/218:
>    #0: (&p->lock){+.+.}-{4:4}, at: seq_read_iter+0xc5/0x1280
>    #1: (&sig->exec_update_lock){++++}-{4:4}, at: do_task_stat+0x13b/0x2870
> 
> Copy what comes from userspace before the mutex is taken and what goes
> to userspace after it has been dropped.
> 
> PERF_EVENT_IOC_QUERY_BPF doesn't need the mutex. The programs of a
> tracepoint are protected by bpf_event_mutex. So call
> perf_event_query_prog_array() before the mutex is taken.
> 
> Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>

> ---
>  kernel/events/core.c | 93 ++++++++++++++++++++++++++++++++--------------------
>  1 file changed, 57 insertions(+), 36 deletions(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index f00eeded212c4..5f648e00ae661 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -6635,14 +6635,25 @@ static inline bool is_perf_file(struct fd f)
>  
>  static int perf_event_set_output(struct perf_event *event,
>  				 struct perf_event *output_event);
> -static int perf_event_set_filter(struct perf_event *event, void __user *arg);
> +static int perf_event_set_filter(struct perf_event *event, char *filter_str);
>  static int perf_copy_attr(struct perf_event_attr __user *uattr,
>  			  struct perf_event_attr *attr);
>  static int __perf_event_set_bpf_prog(struct perf_event *event,
>  				     struct bpf_prog *prog,
>  				     u64 bpf_cookie);
>  
> -static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned long arg)
> +/*
> + * What perf_ioctl() copies from userspace before it takes ctx->mutex and
> + * what it copies back once it dropped it.
> + */
> +struct perf_ioctl_data {
> +	u64			value;
> +	char			*filter;
> +	struct perf_event_attr	attr;
> +};
> +
> +static long _perf_ioctl(struct perf_event *event, unsigned int cmd,
> +			unsigned long arg, struct perf_ioctl_data *data)
>  {
>  	void (*func)(struct perf_event *);
>  	u32 flags = arg;
> @@ -6665,22 +6676,11 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
>  		return _perf_event_refresh(event, arg);
>  
>  	case PERF_EVENT_IOC_PERIOD:
> -	{
> -		u64 value;
> +		return _perf_event_period(event, data->value);
>  
> -		if (copy_from_user(&value, (u64 __user *)arg, sizeof(value)))
> -			return -EFAULT;
> -
> -		return _perf_event_period(event, value);
> -	}
>  	case PERF_EVENT_IOC_ID:
> -	{
> -		u64 id = primary_event_id(event);
> -
> -		if (copy_to_user((void __user *)arg, &id, sizeof(id)))
> -			return -EFAULT;
> +		data->value = primary_event_id(event);
>  		return 0;
> -	}
>  
>  	case PERF_EVENT_IOC_SET_OUTPUT:
>  	{
> @@ -6695,7 +6695,7 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
>  	}
>  
>  	case PERF_EVENT_IOC_SET_FILTER:
> -		return perf_event_set_filter(event, (void __user *)arg);
> +		return perf_event_set_filter(event, data->filter);
>  
>  	case PERF_EVENT_IOC_SET_BPF:
>  	{
> @@ -6729,19 +6729,9 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
>  		return 0;
>  	}
>  
> -	case PERF_EVENT_IOC_QUERY_BPF:
> -		return perf_event_query_prog_array(event, (void __user *)arg);
> -
> -	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES: {
> -		struct perf_event_attr new_attr;
> -		int err = perf_copy_attr((struct perf_event_attr __user *)arg,
> -					 &new_attr);
> +	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES:
> +		return perf_event_modify_attr(event, &data->attr);
>  
> -		if (err)
> -			return err;
> -
> -		return perf_event_modify_attr(event,  &new_attr);
> -	}
>  	default:
>  		return -ENOTTY;
>  	}
> @@ -6758,6 +6748,7 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
>  {
>  	struct perf_event *event = file->private_data;
>  	struct perf_event_context *ctx;
> +	struct perf_ioctl_data data;
>  	long ret;
>  
>  	/* Treat ioctl like writes as it is likely a mutating operation. */
> @@ -6765,10 +6756,46 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
>  	if (ret)
>  		return ret;
>  
> +	/*
> +	 * A copy from or to userspace can sleep in a page fault. Don't hold
> +	 * ctx->mutex for it.
> +	 */
> +	data.filter = NULL;
> +	switch (cmd) {
> +	case PERF_EVENT_IOC_PERIOD:
> +		if (copy_from_user(&data.value, (u64 __user *)arg,
> +				   sizeof(data.value)))
> +			return -EFAULT;
> +		break;
> +
> +	case PERF_EVENT_IOC_SET_FILTER:
> +		data.filter = strndup_user((void __user *)arg, PAGE_SIZE);
> +		if (IS_ERR(data.filter))
> +			return PTR_ERR(data.filter);
> +		break;
> +
> +	case PERF_EVENT_IOC_QUERY_BPF:
> +		/* Looks at the tracepoint's programs under bpf_event_mutex. */
> +		return perf_event_query_prog_array(event, (void __user *)arg);
> +
> +	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES:
> +		ret = perf_copy_attr((struct perf_event_attr __user *)arg,
> +				     &data.attr);
> +		if (ret)
> +			return ret;
> +		break;
> +	}
> +
>  	ctx = perf_event_ctx_lock(event);
> -	ret = _perf_ioctl(event, cmd, arg);
> +	ret = _perf_ioctl(event, cmd, arg, &data);
>  	perf_event_ctx_unlock(event, ctx);
>  
> +	kfree(data.filter);
> +
> +	if (!ret && cmd == PERF_EVENT_IOC_ID &&
> +	    copy_to_user((void __user *)arg, &data.value, sizeof(data.value)))
> +		return -EFAULT;
> +
>  	return ret;
>  }
>  
> @@ -12367,14 +12394,9 @@ perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
>  	return ret;
>  }
>  
> -static int perf_event_set_filter(struct perf_event *event, void __user *arg)
> +static int perf_event_set_filter(struct perf_event *event, char *filter_str)
>  {
>  	int ret = -EINVAL;
> -	char *filter_str;
> -
> -	filter_str = strndup_user(arg, PAGE_SIZE);
> -	if (IS_ERR(filter_str))
> -		return PTR_ERR(filter_str);
>  
>  #ifdef CONFIG_EVENT_TRACING
>  	if (perf_event_is_tracing(event)) {
> @@ -12399,7 +12421,6 @@ static int perf_event_set_filter(struct perf_event *event, void __user *arg)
>  	if (has_addr_filter(event))
>  		ret = perf_event_set_addr_filter(event, filter_str);
>  
> -	kfree(filter_str);
>  	return ret;
>  }
>  
> 
> -- 
> 2.53.0
> 

