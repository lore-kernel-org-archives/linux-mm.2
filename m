Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53E66606A334
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PL0UQdDg
Received: by kanga.kvack.org (Postfix)
	id 744BF6B05BD; Sat,  5 Dec 2026 08:54:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FC126B05BE; Sat,  5 Dec 2026 08:54:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E4516B05BF; Sat,  5 Dec 2026 08:54:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id EE9236B05BD
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:54:13 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7C5D71204A3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:54:13 +0000 (UTC)
X-FDA: 85510073586.10.D63A357
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id DEDFC180003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:54:11 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PL0UQdDg;
	spf=pass (imf16.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796478852;
	b=TPz/G2Epd/mKiDdYAG949tMHf/RdWiXmP5zcgh5Nhvuwt+Gr5vsCbYwzeYY5wJrCQ57eW7
	eCc6tudq7kINMh9zIXUIJeVJt4/byZuQJJTcqgPctEsKNibtAvXW3t0gn0fv4EvczOJ4G4
	v0LGI+n8BKI+uOUQMc1597fRMNwAXWw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796478852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X6cLzCHN5d39eqammWKprWSROa8C6MWq2lnNRisvKKA=;
	b=MQXSo63MdVpPkvc+4JYmox0MmUVzgM+qjGwFF5ibTV6G3vWEAjohqg4s//mHeKc0q7jXrV
	UmTDRC12Vq4/O/z0rFv5V+sJ4B+A8zmnC6vCAHz/pRv02A8DaibqJt6SJm0l3Zxn+b7TF/
	YZY1vw8gXCSAa9EagRDqVB0HkVoOFQw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PL0UQdDg;
	spf=pass (imf16.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 641CF6061C;
	Sat,  5 Dec 2026 13:54:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0F61F0092B;
	Sat,  5 Dec 2026 13:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478851;
	bh=X6cLzCHN5d39eqammWKprWSROa8C6MWq2lnNRisvKKA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=PL0UQdDgAQw+IzrltiGt9Od6V/LqVmNvh38xlQ/eqrg8eIYFD+9XihB/KIs5zJDRn
	 v66iOyH3waJZvYZtt+6Jy/dDe5PMed8oXsIllj7LsZrHKtWArZf6LMkzNsysWnOudi
	 Wn21PRdqJFfvJOVhmPB9CJYtmvYq0eFI0nrp4hirf+C+a5d3Wi+LGbq1fLK7G00y1G
	 99KSiqmtI9zLLJ4qyiuzZ31pXZA3iYj+z0HnG6+GHwbOQ7UJcqQu7yVWq0pdu+jCWj
	 CIbBPW4NMD0InxdYzPwv9zF4wpvEke4xzJiHbw5Rn8pIjX7jDltpMb9wx/uNd96Q8P
	 OA3IO6ZGlOz5w==
Content-Type: multipart/mixed; boundary="===============1278083357336716250=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <bc27151c37a65661fc6c3c11299a4db9aaf3ae9f33362f02483549cf1b62b332@mail.kernel.org>
In-Reply-To: <20261204233428.14861-4-mason@kernel.org>
References: <20261204233428.14861-4-mason@kernel.org>
Subject: Re: [PATCH v2 3/8] exit: reset a released task's parent and leader
From: bot+bpf-ci@kernel.org
To: mason@kernel.org,brauner@kernel.org,oleg@redhat.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org,peterz@infradead.org,mingo@redhat.com,kees@kernel.org,viro@zeniv.linux.org.uk,jack@suse.cz,tj@kernel.org,hannes@cmpxchg.org,mkoutny@suse.com,bsingharora@gmail.com,eddyz87@gmail.com,memxor@gmail.com,yonghong.song@linux.dev,martin.lau@linux.dev,song@kernel.org,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,sched-ext@lists.linux.dev,cgroups@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-mm@kvack.org,mason@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 13:54:08 +0000 (UTC)
X-Stat-Signature: qp897j88qeiwzhwpdc5ua7ixjo8yhfhu
X-Rspam-User:
X-Rspamd-Queue-Id: DEDFC180003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796478851-656494
X-HE-Meta: U2FsdGVkX197U6aGZUQfJujP5mh+AagmkPwvkigLnvDYnpR70rNlhpJ2fR2A0oebBQfhFapI7lVWaB8aPpyhJ4d+gNmHCGk+ZmmfIAJN3KsI0JIxleAAqzN2eP8zfVlydjNT9+TbwFpM29vYXlKubogddcJjPAT6pIRApzOemb3//GmRW48xwzi241VyKBpFAtfBJGRNm6Z0BV3gIkdItvxlkQm4q6JzCvEK94/oCU9IIO54ZZ0JLiwhDqY4A1XcT9BHcGD+AnQCMAs7pWpP3NqKdYU5IqAkoIc5phvpR0q0jKfBm3KzbwMjb+BySd9BkZT8bVTvlP1IuXOuQjy7OUsH1nvpnufryfyunl+/TfhhrUwgJ60r7l6UrsxzxNIiACq+CYYLhFN7x+7S2GWyrLj1/5NfLh/AnmRB8m4qo6ZWZDHvzNEqpXAmS6jWUAhW5ZUPhUl9D7YwlPK7lj+bY6YgULl9krSTlgBFnPQRpHd0YGYsGl3uXZZg3ZVfTJy1zbRqLJjMOqZAgVE136skBxznNyYnCHWGSGvrBJ1N8be0pAdbJjE19bKbzYzo1LiJBsL4EJw0xNB70SCOAZstwlzNLUw4zmp30a5xN07c4BRuFZgECG/5GF/qPPGY3j7U8W+XCEVu3wJTORbouylEPpfKcFtv/Nz31BX+6Pvp2qynR5owZOc7/+Gpt9FFTdyfMorrsCaqu16l2GVHleCwupOt0c13b7+aR8E7aKlogV6kgvE2DeDwCW5jSXsFlvw1HbdIEP/PzfFwyn5eWK402gmjtwRyFFjLsMwbj13Qv5b7L4Vdk0on7tjSOhl+yhw6ydWHUbQANN/iV8w7sPQT9iiZKhrkFlL9WuDm536WQg7mxMpSeJZTgJbH5KpCzq5fak4E+rwplbc/lr3dcaTj36AtLoDf939P4Fk1psNhCMzhDlElrD3akTT08PlQEHmtoDaTE1AMmRHMyRHQLPD
 tU5bSkIi
 u1WcRX5THzinxLbevpNLQEH2nr4v7CrkTQyBtK31c7Ij95angtO/KJuX4BnLH3xUnSfT0uO3Is2bm25TC7E8V5chNd/xzmpZldSDHSTcr8of/qqM1y4zw6KFFX0+UMrT8lCEnMqNAcHL4NX7tvg23l28M+3Lqf8BQvb8pbFAhVUAaNIaz6TjxIJz0dbXznDqEtfm6H8nDhkriU1sdMrh6n20UZAY79repPUh5QBSAZ0I51vwUC5gsewVmsvd+AQf0E1Sw1HWO3vjTzqLBoUb69ylcnrspVJYvSmPVgVH3JBPqTGAXgYFD9nxObbNzIUwitQh8tc1yJB4YdbJR7g9FVzSMWS2d5CfhxnOeL8ApvIuVrVz6IV7MXB9sa/Jy7pummT9EqwH8Z52au8Vl3Varj3J1S9gEjfOS9K41EFY7kStPT2Cmh6bqVatScxXzxbs7NDnki7+Er1ff0OAbLkfWXymv606w9dwJJnOpnxqFnTFqz11RcFvKVcFOmVudUmgCTZh21ChgCuR155+2YJdfKnk034lD5BM5iq9fkG0eIed4oxWWtSz/Vy2J9MjZKNCKb6gEPIgz+7m7wK0s1vuv6PFQ4aqFrctHR6v3GWCyE1RGgY3zFdiQBNk2eqh/Y3aZ3lLKYe/HhT9C37aXdOLPvAKple6TsrOnbQhINTPfFUgWxFY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1278083357336716250==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> exit: reset a released task's parent and leader

TL;DR: Resetting group_leader to the released thread may let a BPF thread walk
reach a freed task (use-after-free) until a later patch in the series fixes
it; the commit message also omits this.

> diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
> --- a/include/linux/sched/task.h
> +++ b/include/linux/sched/task.h
> @@ -80,6 +80,17 @@ extern void fork_init(void);

[ ... ]

> +static inline void reset_parent_and_leader(struct task_struct *p)
> +{
> +	RCU_INIT_POINTER(p->real_parent, &init_task);
> +	RCU_INIT_POINTER(p->parent, &init_task);
> +	WRITE_ONCE(p->group_leader, p);
> +}

Can resetting group_leader to the released thread itself turn a safe BPF
idiom into a use-after-free?

The verifier treats task->group_leader as RCU-trusted, so a BPF program
can start a thread walk at the leader:

    leader = bpf_task_acquire(task->group_leader);
    bpf_iter_task_new(&it, leader, BPF_TASK_ITER_PROC_THREADS);
    while ((t = bpf_iter_task_next(&it)))
        ...

Before this patch, a released task T whose process was still alive had
T->group_leader pointing at a leader still linked on signal->thread_head,
so the walk only visited list members.

After this patch T->group_leader == T, so the walk starts at T.
__unhash_process() has already done list_del_rcu(&T->thread_node), which
leaves T->thread_node.next pointing at T's old successor S:

    release_task(T)
      list_del_rcu(&T->thread_node)    /* T still points to S */
      reset_parent_and_leader(T)       /* T->group_leader = T */
    release_task(S)                    /* S freed after a grace period */

    BPF prog holding T (e.g. tp_btf/sched_switch with prev == T in the
    do_exit() tail after exit_notify() autoreaped it, or a stashed kptr)
      leader = bpf_task_acquire(T->group_leader)   /* returns T */
      bpf_iter_task_next()  -> returns T
      bpf_iter_task_next()  -> __next_thread(T) returns freed S

This looks reachable for any untraced sub-thread, because exit_notify()
autoreaps those with release_task(current) while the thread is still
running the preemptible tail of do_exit().

The commit message only covers lockless parent walks ending early.  Does
it need to mention thread walks started at group_leader, and that
group_leader->pid, ->comm and ->start_time, as well as the test
task->group_leader == task, now describe the thread rather than the
process?

This is addressed later in the series: 438ba8469d28 ("bpf: Don't start a
thread walk at a released task") makes bpf_iter_task_new() refuse a task
that fails pid_alive(), and d4b728aefcfd ("signal: move group_leader into
signal_struct") removes the WRITE_ONCE(p->group_leader, p) reset.  Until
438ba8469d28 is applied, this commit widens the BPF use-after-free window.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47525108594
--===============1278083357336716250==--

