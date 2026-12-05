Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFB9F606A336
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 15:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TjIdD/fu
Received: by kanga.kvack.org (Postfix)
	id DD1506B05B4; Sat,  5 Dec 2026 10:35:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5AD36B05B5; Sat,  5 Dec 2026 10:35:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C710B6B05B6; Sat,  5 Dec 2026 10:35:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6DEA16B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:35:55 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 000BA1C3BD5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:35:54 +0000 (UTC)
X-FDA: 85510329870.29.E7D65BE
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf14.hostedemail.com (Postfix) with ESMTP id 99031100010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:35:52 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="TjIdD/fu";
	spf=pass (imf14.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796484953;
	b=FbCAlFUv6PbxBAMyS5tpaSY0VemAwF7F1vsowTCqGxCULJFxWcwzkd5/y4ppHPrqrVJTJr
	n7chGe+wXb1/vGHIeHCAaWlEsq1BUv6cGsK8LqRs0/3E/znj692KKO9+IMWP33/cCz7GGT
	RXi2ZsGGWZ4ztIfSrTuDIBkKUWgvAis=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796484953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mq7a9PfFm4a9SIJNhgtUfEWws9u5jDGj3q9DpS0IcRM=;
	b=GtIR7qh5+GgY1R0ygbkMlPQkPJe/YzfUVq8CvUg9fvKeecJoQRHaaOYqr8RN1BEDGP5eYM
	silGiUfKfsnHumInc3/+x1ykMAwTLcROgpLhyGj4bNquuMPMY8PzlL8nnO9M9hDMksJ7yl
	/R6HlAmHUtqeeZYLDyxwI8ZCf97hHFs=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="TjIdD/fu";
	spf=pass (imf14.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796484951;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mq7a9PfFm4a9SIJNhgtUfEWws9u5jDGj3q9DpS0IcRM=;
	b=TjIdD/fueSGvsjP7Y5o+Cs5dOB8CK+Wtt45ButTfpzzhS42omrfSo2bBZrTakady6RAadt
	se872wTNOfuwEpyJcC3FGkc3eMReSYXaVx//VkvGS2021+MXWjJ5yryKEgagL/YMJu4DAn
	9d4sLWnKVOQvXvw3PxFMGgvH2PBzJpM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-551-uHHmGOFmNYK_kfmuumqXZg-1; Sat,
 5 Dec 2026 15:35:49 +0000
X-MC-Unique: uHHmGOFmNYK_kfmuumqXZg-1
X-Mimecast-MFC-AGG-ID: uHHmGOFmNYK_kfmuumqXZg_1796484946
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AD03F19560B3;
	Sat,  5 Dec 2026 15:35:45 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B1CC9180054C;
	Sat,  5 Dec 2026 15:35:37 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:35:45 +0100 (CET)
Date: Sat, 5 Dec 2026 16:35:36 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 2/8] exec, cgroup, prlimit: prepare for group_leader
 resets
Message-ID: <axQvSHPDwnJ2rH3z@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-3-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261204233428.14861-3-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: UhEA3-J7pAVGrDyZcHtXjO9BUhj9kPKonuOT1OF5qkY_1796484946
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 99031100010
X-Stat-Signature: qfwmkn1uy5isjjz7p9kpw89b9u7xwqu1
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796484952-771019
X-HE-Meta: U2FsdGVkX189XYrMjeULuJr0yfzppbr8XL+gRUDVuQRImJ/ZmanGHST/JV7LqDNugR9BgDYddeOfON6RXZcuuWYKglfEIcdHMS9xiWwN6A0zmLcGbSCFfTRwg30qJMtiijm0BTlt8U+KIGnmC9fCrAMwFtbFj/2J97vxSyLCRlJvbbHxY44KFNJu79CG5wXqGUZqv35e9jCGD5yE+pks5jmMD75MJsjt1WxHaerO6pAn5Fpk3YJD2SrXmoyuq0GU5XUvxmEDurz7Xen+hetM73vMcH5LI6XMyYD0MLXaojN4jySZaPed8WEZJZ1gjZTZsCI5LEsuk5KgRDNv2QhKT4qZQ8/xsd9hEHScEkw8YNaPIbqJ/bcnlcWQ2n/RZK7zxSuVxzVtCpG244fUTgzv2bc1JvewRni1WE1wvGnS5sr55iF7n9roc4ksUfJzojBTiRWwVoF+1eDI/uC4ADLzC3Ls0dRoUUzt7dEwXQoJvMKDCwsJoIOtgZNvx8qE9Tl4TPWNKaSJPPLxMrnwon2tTMx5I/BdoTmdm1gzsmndYuipp9B7c98ia0hwrs5XafZ8ooTnt5o7hne16eit0SxJhZUMFja65h5k6l3H/OdXLuQqCGEoy4nmOyT+7/zIHh6TiL5t+7xoogGW6Fyc/ZEYCCnhfbpm4CODOhTITuj7TP+6l4Tp3+PSv0zRr+mjyqBd0xQIsWv2WqxiLqPIWOvfKW+crNcve5CKNSrGUP0E+ZgmrLdwQMUPw50KwXoyqWpJHImFKhwjN5uIobazWqVzWW1U7TGz/NgLBAk4eDtB/j1kUCyX5R6K1oYPAUUl1UxLu9QALOdMfo/iQl3aDAl2fGYa6zxm35gaK7m2pTU1tyEPjJ2C7t50BpFp6o2JFaH+oScwCiw2iOBvPaeSfN8d6hTqPlvoExq4cXqWPygD6xEmgANSQioJA8I7TIL0NOloy25wAoESRfGi+bzZhww
 OCP4OXro
 dvKCMXCJElY2mzjPy55jkpSlPOMZAP6DeVVdlPrbBxR+dDSZqVKYXboKAftF/4O/z542mNte2n55FYPZSG/ya5GboPchgFa5uSGZb0pTli2e/toYIIejo1jOsNx0hEe/HuCJYyVNQZHrf6mT1xEZXwAVHHsnXlGwnfvb/kC61a10LF8VkUJWUEIlE+u6YpZUVXkWe4MxhNgpicIy/t2FmKD/abPvZczyitCJbOvCxYDp3jjDxQsvXg0w1dEamQj44IEVuQNUe51d0n+xVrG6WJDYuW6N42QZQeuJlcqTjEjjJdd6AK13ThPWLDqYESf0qzScdxxE9hTdxKr8wRQ85EkS8u/E+IvcUsbpfbkXRwdaVsEoGjU2a8R2r8abCHkLJMd9jl6bjlTnb5AeZL0YuKvlDh8XTHBQp/GAlIa869791+ZVGdTnBJsFDJuIQ/qmId7qxsrgCVXjlrvBycA1PbL3HA4RNwW+v+G2BSYI5b+exeM0TASAq5CinmsJV2FJxCz+vdl216y8AHBdREcD3luUfecNFBKH2uqC4NLLPXA9cvpvkWTQSapFWMeSDjISb0TPjnOx9pXSELof2ov/zIoA6sQ38XQgzXaQ44wR7F7ehN5p2vKv4FjBXV2Y/OWrQVXoH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/05, Chris Mason wrote:
>
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -3075,12 +3075,12 @@ int cgroup_migrate(struct task_struct *leader, bool threadgroup,
>  	 * spin_lock_irq() implies RCU critical section here.
>  	 */
>  	spin_lock_irq(&css_set_lock);
> -	task = leader;
> -	do {
> -		cgroup_migrate_add_task(task, mgctx);
> -		if (!threadgroup)
> -			break;
> -	} while_each_thread(leader, task);
> +	if (threadgroup) {
> +		for_each_thread(leader, task)
> +			cgroup_migrate_add_task(task, mgctx);
> +	} else {
> +		cgroup_migrate_add_task(leader, mgctx);
> +	}
>  	spin_unlock_irq(&css_set_lock);
>  
>  	return cgroup_migrate_execute(mgctx);
> @@ -3103,12 +3103,12 @@ int cgroup_attach_task(struct cgroup *dst_cgrp, struct task_struct *leader,
>  
>  	/* look up all src csets */
>  	spin_lock_irq(&css_set_lock);
> -	task = leader;
> -	do {
> -		cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
> -		if (!threadgroup)
> -			break;
> -	} while_each_thread(leader, task);
> +	if (threadgroup) {
> +		for_each_thread(leader, task)
> +			cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
> +	} else {
> +		cgroup_migrate_add_src(task_css_set(leader), dst_cgrp, &mgctx);
> +	}
>  	spin_unlock_irq(&css_set_lock);

This change in my TODO list, but for another reason: avoid ->group_leader
in next_thread(). I'll try to send for review. If it can work, then at
least some changes from this patch could be dropped.

Oleg.


