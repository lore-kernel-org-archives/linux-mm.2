Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58AC4606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyp5qJHC
Received: by kanga.kvack.org (Postfix)
	id 6DCF56B0677; Fri, 11 Dec 2026 02:40:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68E1D6B0679; Fri, 11 Dec 2026 02:40:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57D856B067A; Fri, 11 Dec 2026 02:40:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 326F66B0677
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:40:42 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B8845A86A1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:40:41 +0000 (UTC)
X-FDA: 85530905082.18.8ABB823
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	by imf14.hostedemail.com (Postfix) with ESMTP id BC7BA100010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:40:39 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Hyp5qJHC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of xueyuan.chen21@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=xueyuan.chen21@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796974839;
	b=IK/dhdKAoCEfSfeTOtoANniq5MhPBy5pMZXMsf7lvlh50kMS+ahnreuLE5BuoMBG9Qqc6Y
	3285kn4x/axj2VLz550XM8RhLZLNoOSwUNAC1JDlKCb53u9JF1C5C9fM2Bg+aXgcFfZrzX
	oaprgfrg9wafJLlStbKEhO2F7VDo0ik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796974839;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a6JDB46Isk2OmeHEAbchDuFqivV5RF84BGMxmLrqXw8=;
	b=eeyo4cyFLCcRGZ7T/jSF97KGQz/+4/wQA79tWq71AMDCtFODxrM3ZGW4tqw2OL6UmtHOOp
	bcZjqXiMhSGyBVPZS9yv3vx/VqAFMlcze2gmAny9LMpxWdfqLcaPLIyaYDnME4TIoPs5JX
	kvYrIA+tW9wv7SC5hQyK9jlr/P3CChE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Hyp5qJHC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of xueyuan.chen21@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=xueyuan.chen21@gmail.com
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2ed3df47bc7so2547935ad.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974838; x=1797579638; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6JDB46Isk2OmeHEAbchDuFqivV5RF84BGMxmLrqXw8=;
        b=Hyp5qJHCIXIJN9tPV5oBzeBI/yisQ4xaRnxufV2hMZtqmzVY07vWs9+aBvKhZHiXHm
         CeGuZMjbjdUuR0fNw+KbF5BIzFDYjazb50Nz+jzH0237U4JEduDKuGcMecVub3xM0Wb3
         ccNAvO4uxpLovOVPwjUhXBec4LIwRpTYj/IwdYd/QnxgxHuvU1eFxEXPnZdTSEl6g1Nq
         gSzcnpjbJF5s4FdbRypNYbIg/JY8kLs2MdJcnsrB3QWoL36lV+UeXIwyqlINffDTqaNp
         xWGw0f6Wd5IPVG4UvBx1IS9deLL+W4nPUXpUT4cJIgHXckqjgw2+9NlonzPbGwQMmjFQ
         dHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974838; x=1797579638;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6JDB46Isk2OmeHEAbchDuFqivV5RF84BGMxmLrqXw8=;
        b=tmcWvgOag1mOxVO6ul9CnrCpzOr+b1cQv/d3dEyk+OJ2Z8eVnU9Eomsy7334zxjVUE
         nES9cQQwIOwAZQXfCOWCuYxUx2zaPiYQSaKLYgfA98j2olNxoCIft61ynVgrAvFDu0Q0
         R2WWyCjPJ6jDMwzae9tyy1rgAZ211AwHQ68x8zhagsoeqTHXU4ZWDdmqTgmyQB54oZVs
         jscXuYvZxAGk6qbDPMoZR5a6JTfghp/LXHoHhcDlllcJnKC4BZ5cfOU7xHYQYi3dccMV
         GvVtxxxAoFQ1oz4NOzchwJ46Xw1Oc75EjLYZehFHW9Hn/rHQeAACBlTEiAdQ8K/bd5Xa
         Uemg==
X-Forwarded-Encrypted: i=1; AL+hErGdA07v2Sar7caOHOBPqZ9K0xZX5BstTbNhSciGknZKa2e7cTu0feM9dxmHjIGNNR2zxTSehGnybw==@kvack.org
X-Gm-Message-State: AB4q+uH+NnzJrX7bXYDuTNuMTNapLcqSAnwwxnOUgN6SdjAtrxqVSrAQ
	xC1xXpM2tUauKMtRr2gq6vwwIZQkpjLMPWVC7NM+RRkcZlJBe2V4ClYc
X-Gm-Gg: AZFdTZeQ2M4B83IqL4qFjFypFqQxrflTJw81c57JdGBKKdVl31FzeTpl3DAOBm1ux4v
	nUGjNS31kth/eFraducVbEP9bhwM3UcZ3gZU0PIi3SrupOSvHD+czZU6uJ+9nqIhnZNtbvsLJCl
	Xic6dtci4BBn20wttSxhG77b8W49DtJnvIKTEUUMPruBTEFUdVnUfVYm+vhaPqmlg+Zy7wQgvrc
	NAmxpLH9FqNdLTJeAeSpf4+Gq1smtInMFAWGVVvqIskP6ImSU5xmcKrHdX+1L4ij/Fk/C/Ht8A9
	90ysIJkSuAsHehgDjSTn+eE6ZNkIFqWawU302nCvLVmAmkPs4f/wcxisUor1DbTcxJBRk5W7/HY
	wQAM0rP8ulhPXfcapwNT/aa+wrnYp47hx86S4527BS7ckco/6nX7Dxj6L8DCXv4lZWmASk2lPFz
	H6a2O1WbIuo6y0ZFKSDH0EVuXiSzv2vgldL2wjYFKT7s5rYwba69BO4NlmLC4VT07DSxt8e5dUN
	wcxpD9uB3aEa6Dua/cLuyJaSTieLcEEuuNmUjPRd0NKtwALrfvr8Tb5suxE3coZgDFmWf5cymuP
	cyMpbCTLe5P9Jo1W6XY9h8D/pEDTWq17M57PMd9rRQUZppMNrt/8ywjHONF7J5mA0ZWU
X-Received: by 2002:a17:90b:3952:b0:3ae:629:ca12 with SMTP id 98e67ed59e1d1-3b8ba69d025mr2314631a91.3.1796974838258;
        Thu, 10 Dec 2026 23:40:38 -0800 (PST)
Received: from o6.lan ([2602:fce1:44f:115e::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm2211771a91.0.2026.12.10.23.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm: multi-gen LRU: migrate every mm owner on memcg
 attach
From: Xueyuan Chen <xueyuan.chen21@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brian Geffon <bgeffon@google.com>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
References: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
Date: Fri, 11 Dec 2026 15:40:28 +0800
Message-Id: <179697482851.480236.883600760611251350.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: BC7BA100010
X-Stat-Signature: snqqdnmnormhtoh6mbkx8fichyhrotht
X-Rspam-User:
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796974839-295437
X-HE-Meta: U2FsdGVkX1/+6kctA36xWkusvveWdZbySsBIAO+T5yKrbUksS2rfoPUZke+9oZwF3CbY+vprpDcPc36zsZhakIE/ScZSLdo9ydvqwRNVTOuPMbCtNPyYL+KFDsw4a4jvxGL1Use+g0GgzbVv6y64Bj6KLGsqomt28URcLpaRlLDL4icB3LSEQAueOtsSk69moqmlqNP3Ve5zSBkJdbpPUN6geSRZ/tekX//XaqHQIBKrAyccUPeOgQ5TMi2QdfCmksmN2qJdol2V0FFrlHUFXwpZa8oRStSo2G8pUoBINKTZ/cPsP2Z7H3fSqM6F0Dppi4fT/x98k/54y/Rl354I5YevJdRobCPARveSCPN/FynxQUYWZsBtGcU2Qax0J/otkHfwDn4OB9QKMsuzP9YyByNm4WkujKatFQrtDOhavjKoE6JnRf2h/8YxKJS1l+6ppalkvmo3pdA/bXj/1FlFUfGgmvh25o3deI3q5cPEUoqYZdEt77jtjQ/YswXl/DLA9QVm6p+wcKKZlLSfV4ZkixOYyqLvaBw6ch201oODjntoIJpWNSQXV6INL1xrqi/jCe22gIRGjfqKAjdFCosmxgbN8Qt4uQRcMjjzW/5l8/2HI/rW/aFXXSRsXMM9/MCGyMCzvMuy93k7IDcduT9+Gl27llddcpWkzl4PqDQ6AvebtpmoKWUtOJN+HKI3Yvq2ZUG+iUycBrBh36XPVnLORR+5+JYGl9g7JHzTcnul6rIndgw4lOD8M46/t/w56v5iI7VtlmQ2iegAeRmghzwV17yxGxBHNPjnVE0IGb9uJUUFS/iuHZCk0coZAR5hsAE7B8ZVbZGNWrBFOsp9wJIni0nUKUO2U5S6UKpbl/FcnoSS0uVNo7PzKXhUxQV3maXWmOr5JwzIQJtBhP146nxvXakjqK6QCv2G3lMnErQLAennHSOXCiSpN+R58wo6hDusOq6Q8rRfTfxB8TO1Ger
 WbXsPzbf
 z0TgjwliXuQxqd3RLZjCcNxE7riCIIRkToKOsVFsuYhctPbvwiFTEhdti7ZVTfz3/mFr6FKmyveM6ICfkCHv0LqzKxYjYHx2GJijrWyuAQPxEuhA7I9INnb75jh413XFMgYfxW4xKEkY84rGPAQb19I4fmVdrHQBX8LeDIh1DyRJPxtB9JfJq/V5WKQV/JlFMTXkJX3R6LIYllWbWPmVgco6HgIjZKmmAfmN3341xHgTvIvU4DfRzu6RhWd3tgOpBNtASLkmD37tO0yCBazhXbTrYjhNmUA5bNoKEG8RtBF8fmo5jMsrB50qjzEx+IQKd6BueVWAztLzqQiJCJBSXYi2GF8HJ5Mv10MPDbv0AbjEj6ysPLGzPQyIB4zes+AIy5894Nh1EMVVgBuqI8ihZipJHkf6HuNcZeOev31tkApLJi2CBuj32Bh8G7hd6OBa+DzstxDoVF+5vmjW8YNp+MA0ljKLwjKCJ1XWO0QrtS5Cu1Ih7aT8ia0kMKVb98mx4Y76yucraNTCcSMfQ4MI4qrTDTh5XnHYae5FEuh790tOpzsp0PyKVfmbVrpXxgZOqFD98eL1FPvg5EgirIVWt3BAAU5XT3qOjGuX4JFblAcm25CcfRZzHnoPAJlse1ebDHzX6lEjXJEfHgRnFDZkTF8LieO8pHNEILQbOtNme3ZELalEMCkUSTQyGvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-12 01:11 +1100, Aveline Noir wrote:
> When a task moves to another memcg, MGLRU should move the mm it owns to
> the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
> first thread-group leader in the taskset, though.  A taskset can have
> several processes, e.g., when +memory is enabled on a parent, or no
> leader at all if the leader has exited.  An mm missed this way stays on
> the old list, so the new memcg's aging doesn't walk it, and it keeps the
> old memcg alive after its memory controller is disabled.
> 
> Check every task in the taskset instead.  Skip this when MGLRU doesn't
> walk page tables, since lru_gen_migrate_mm() does nothing then.
> 
> This takes task_lock() for every task being moved.  Moving a 256-thread
> process via cgroup.procs got about 2.8 us (26%) slower in a QEMU/KVM
> microbenchmark.

Hi Aveline,

I have an idea to reduce the overhead of your patch. Since threads in the
same thread group share the same mm, could we cache the last successfully
processed thread group to avoid unnecessary task_lock() calls?

Something like this:

	static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
	{
		struct task_struct *task;
		struct cgroup_subsys_state *css;
		struct signal_struct *last_signal = NULL;

		cgroup_taskset_for_each(task, css, tset) {
			if (task->signal == last_signal)
				continue;

			task_lock(task);
			if (task->mm && READ_ONCE(task->mm->owner) == task) {
				lru_gen_migrate_mm(task->mm);
				last_signal = task->signal;
			}
			task_unlock(task);
		}
	}


I tested this on ARM64. For a process with 256 threads, it reduced attach latency
by 31.3% (53.4 us) compared to your patch, and all functional tests passed.

What do you think?

> 
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Reproducers for both cases pass on x86_64.
> ---
>  mm/memcontrol.c | 21 ++++++++-------------
>  1 file changed, 8 insertions(+), 13 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 84f4a8fd4d16..4590a9bfd9ff 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4762,27 +4762,22 @@ static void mem_cgroup_exit(struct task_struct *task)
>  	task->objcg = NULL;
>  }
>  
> -#ifdef CONFIG_LRU_GEN
> +#ifdef CONFIG_LRU_GEN_WALKS_MMU
>  static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
>  {
>  	struct task_struct *task;
>  	struct cgroup_subsys_state *css;
>  
> -	/* find the first leader if there is any */
> -	cgroup_taskset_for_each_leader(task, css, tset)
> -		break;
> -
> -	if (!task)
> -		return;
> -
> -	task_lock(task);
> -	if (task->mm && READ_ONCE(task->mm->owner) == task)
> -		lru_gen_migrate_mm(task->mm);
> -	task_unlock(task);
> +	cgroup_taskset_for_each(task, css, tset) {
> +		task_lock(task);
> +		if (task->mm && READ_ONCE(task->mm->owner) == task)
> +			lru_gen_migrate_mm(task->mm);
> +		task_unlock(task);
> +	}
>  }
>  #else
>  static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
> -#endif /* CONFIG_LRU_GEN */
> +#endif /* CONFIG_LRU_GEN_WALKS_MMU */
>  
>  static void mem_cgroup_kmem_attach(struct cgroup_taskset *tset)
>  {
> 
> ---
> base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
> change-id: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c
> 
> Best regards,
> --  
> Aveline Noir <jm5905938@gmail.com>
> 
> 
> 



