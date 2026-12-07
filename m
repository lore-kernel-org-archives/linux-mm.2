Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C054606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dq9jU4SG
Received: by kanga.kvack.org (Postfix)
	id 382B86B05BD; Mon,  7 Dec 2026 17:30:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 333246B05BE; Mon,  7 Dec 2026 17:30:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 270236B05BF; Mon,  7 Dec 2026 17:30:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 000936B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:30:08 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 80556140845
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:30:08 +0000 (UTC)
X-FDA: 85518631296.14.8B6E5AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id D1A15C001B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:30:06 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dq9jU4SG;
	spf=pass (imf10.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796682607;
	b=mgSvt/T2caUrwHCx9/zsXDswisjlgE4Mddb2VfuKXlwlt0JopxjLLFLD7A9bvorBoy/v5r
	R+Xkfl7sRDPRihEfKSMbmefdWIrFdJqu94V94Otlww75dTWriqSXDPeqijUhxMRq4BSMNW
	+TEzmAA6eos42qU2nO5S9l9TRsQwPuk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796682607;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gnmOZoPbadSDwAun/bTFyYNA9o/k9Phk6ekUBdqJgk4=;
	b=QBY6OWRPOGuJ2xCSzVwLQto7kQY38jESbjwQ4rxXWuOVsMAa+DZtiyZyy0bLedR2QgAXLx
	vas65v27/kBaUQGsQlFAopLMaGZ+w8jdNTnhOJNZHfBAz7hYXnRyVeC0cbiKULRYyYfJc3
	4u6UtiKUoGOt81m5nLTdctg8K1rvMJI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dq9jU4SG;
	spf=pass (imf10.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 319394449B;
	Mon,  7 Dec 2026 22:30:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF4B1F00A1C;
	Mon,  7 Dec 2026 22:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682606;
	bh=gnmOZoPbadSDwAun/bTFyYNA9o/k9Phk6ekUBdqJgk4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Dq9jU4SGaO5/5vwQEAUc+L1i+7n6Z9vOkbajiAuVG4HEjJm7MVSsjYHnZ21hkSj1W
	 3D6f+aC8fFXTegAOmmQ/BqiopWnehLmSJv27hhBKZQhkCAFV0lX9fWd/s51s/RQcqr
	 wiOQW1B4j+wyc4pif0TSPuMqL16+s2gqyQWeaLE3e2d662ZXI2QKUQVxhj8/uGnJCB
	 qJyC1QXIR1aDjJvK7dMxNu86HbKfSsDjyGJjVtUY0QywGxfjzddHim8fPhI8d0uxrl
	 SApDudMo4GDjQ2EHuqm5HFjpvY04tE+vkZdH0X3Dz6C5syxPja0F12unVo3fR65F6x
	 1QE7j+8mf04Ww==
Content-Type: multipart/mixed; boundary="===============7577405866811544288=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <69f5453d841a5c10840919c3cdc17efd2bb9fd0160829e44ef4b6ef7a4ab6285@mail.kernel.org>
In-Reply-To: <20261207210718.14861-7-mason@kernel.org>
References: <20261207210718.14861-7-mason@kernel.org>
Subject: Re: [PATCH v3 6/7] bpf: don't trust a task's parent and group leader
From: bot+bpf-ci@kernel.org
To: mason@kernel.org,brauner@kernel.org,oleg@redhat.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org
Cc: Felix.Kuehling@amd.com,amd-gfx@lists.freedesktop.org,akpm@linux-foundation.org,peterz@infradead.org,mingo@redhat.com,kees@kernel.org,tj@kernel.org,bsingharora@gmail.com,eddyz87@gmail.com,memxor@gmail.com,yonghong.song@linux.dev,martin.lau@linux.dev,song@kernel.org,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,jason.wessel@windriver.com,danielt@kernel.org,dianders@chromium.org,kgdb-bugreport@lists.sourceforge.net,sched-ext@lists.linux.dev,linux-mm@kvack.org,mason@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 22:30:02 +0000 (UTC)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D1A15C001B
X-Rspam-User:
X-Stat-Signature: 7tdgkuuhwo57wctuzgewyzhic19y6pam
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796682606-762114
X-HE-Meta: U2FsdGVkX19fcuTRECTDvMMekESQBEvTpzQ9HGbzN+pYL6gviCIl9geVP0VxHpPCrggiGX5IAC0GOAWwpjmH8NXl15SBcTUaaHv2H4dDkCZ9UvqwsnfTNttLJKI/AeadgnR46WAByZBp42D6zTqKXV/8gTcN6G55MVKnnVKnpIyU5ZIETxBvwcCJqCdLcL9tphIJjQy3VUri5ow248xB5GElLprZKVG3LlghI+U3WH/3WnNfFtynuJAgdLlEV70/CGVmfqr9+gpeKZqeZTg5lecTaM8aqNy317NvSptr0XZNXjaM7VUbRFIE5fhVtghFD1MQomCsSnK+y9W7HgSVo0cvSk2FaOWXiIucWyC/dK2Q7YJsK9Ed5BopMlZokpjs+ZVAS1gqOxz4HQtxXh/3Fg9JOuaqbvMW9eDaysSoVzhOOnYFOUjAOsct2ufemBd2dvvzUgbF8C8y7AzBN2YK/9ydmdp6szLZzFIbUsTC0N8c+WS/hSMoTbT8tnZKvfkNsgVfGrjV4f9gHKBC3bu6eP0HSul87pZLqOI+g/Ympd94vqp/FuyjYk0GHxBcUfBnj/KgkZS8NdbBBeFmGIRNDqsTEMTNKKXKP7MFw5EFDwUBjV0XZhHK5T+MF+mmU0whw6a0vMpvE/zgz8NUJRROVuSULYb/iRSB5MfzAjusFTneA0w7olUJGrPrCMRgiesGtRFAzvfwfSkddvjRsnQfaNRmUF54fKSGvGMOCk+XkJ63aTWB7udHhnvoeTcZqYowk8koA2+qs8GQfSBRH6nNtpCEu/kA++KtVW0CPz2OiPaDUP0JrgSfevun8VI0/CBMW/ahC0eaLDlGb/YaaiFJRPNOGL9p5X3t2B9hvu3yNP9/TUE0ffWs+7J1og+/D59fb0ascd9eDZYarxnFIeNb2kx3r8BaBpg1xgWd6kvnwZF7WnI2npQKvDUUVZ22p4W4tGvmGHvLti45Bs7aHGy
 i79LOlJm
 JdGdMbjQEM0Iiz+ZN2FSShgHRVSSF2eOBAF+y8pE5KIYTFV+3uPH6cts+XJW6s5SJrAe+EMEiILJ8TwZcsOZ5gsObS/D8BnF9sJXU81SD7SRRcKbmHrJa0rASbtB/2brNFxZVG75vPMkAIfR/kv0MZ7Jwv6KG/5o9ptdiR2lLTp1oINkcGReacmsmY78oZDrfVGotrTLX/54E8v4knh+e/JScJdoWbUF4dHmcGLUrqD7MURPTpVQV4HMZQeLZxq2wMuJasDHa08yTXJ9NCyN7UnjdzIpZYLF8wFrf2AL02leJ5dkGK5VnktYyNCrYdr0G5rws3VunLkUq7/x2tN4LEs49gWHuGTwmFrKkZTHZGBHnv5Ia7cch63T1j0xkJtI/JKmfnp8JNguc25jhbLyEhG0ceJ0uPY/I57l0Ivp6v0ZmTPkgnczWnn2WrMkciWOH5/FCMvZ/G3AohqJLY376MKaa/qJSWsifKRtLILZHrt+h3x/vqkNaRmtyMMNOsvKAORdO948sU/RUZeASj9jo4whVRDjq3zrGPO2KnRiAhCVirBW0zznM2JbvamUGeYTdP+0sSLEUdslR4vNC12CrIkPSSNUNySQf6KON2bMfeaqn/zvEcf/s5bgGmZkmsPv5Ixb0r5bdFm9VmdYKe44hIOWLwOrrfbRXW/q6prakdVRv2cAzcmL6ZJJiuI3B64eh4mbo5DNZXl/Z0lk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7577405866811544288==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: don't trust a task's parent and group leader

TL;DR:
- Fixes: tag points at the bpf_get_task_stack() commit, likely the wrong
  commit
- selftest rcu_window_rcu_ptr may no longer test RCU invalidation across
  subprogs; convert it as the other tests were

> bpf: don't trust a task's parent and group leader
>
> BPF programs cause a use-after-free if they use the parent or group
> leader of a task that has been reaped.
>
> The verifier treats these pointers as valid in an RCU section, so
> helpers and kfuncs accept them. But nobody updates them once the task
> has been reaped, so they can point to tasks that were freed long ago.
>
> The fix used here is to mark real_parent, parent and group_leader as
> untrusted, so that programs can only read through them.
>
> Programs that pass them, or a pointer read through them, to a task
> helper or kfunc no longer load. They have to look the task up first. The
> new bpf_task_from_pid_rcu() does that in all program types, and takes no
> reference.
>
> Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
> Signed-off-by: Chris Mason <mason@kernel.org>

The Fixes: tag points at the commit that introduced bpf_get_task_stack(),
which does not look related to the verifier treating real_parent and
group_leader as RCU-trusted.  Those fields were added to the
BTF_TYPE_SAFE_RCU(struct task_struct) table by a different commit.  Should
this be:

  Fixes: 6fcd486b3a0a ("bpf: Refactor RCU enforcement in the verifier.")

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -7292,9 +7308,11 @@ static int check_ptr_to_btf_access(struct bpf_verifier_env *env,
>  	if (ret != PTR_TO_BTF_ID) {
>  		/* just mark; */
>
> -	} else if (type_flag(reg->type) & PTR_UNTRUSTED) {
> +	} else if (type_flag(reg->type) & PTR_UNTRUSTED ||
> +		   is_untrusted_task_ptr(reg->btf, tname, field_name, btf_id)) {
>  		/* If this is an untrusted pointer, all pointers formed by walking it
> -		 * also inherit the untrusted flag.
> +		 * also inherit the untrusted flag. Those in untrusted_task_ptrs always
> +		 * get it.
>  		 */
>  		flag = PTR_UNTRUSTED;

This isn't a bug, but does rcu_window_rcu_ptr in
tools/testing/selftests/bpf/progs/verifier_subprog_callers.c still test what
its description says?

That test does:

	bpf_rcu_read_lock();
	parent = task->real_parent;
	if (!parent)
		goto out;
	rcu_window();
	parent = bpf_task_acquire(parent);

and expects __msg("R1 must be a rcu pointer").  Before this patch, parent
was MEM_RCU and only became PTR_UNTRUSTED because rcu_window() (a static
subprog calling bpf_rcu_read_unlock() then bpf_rcu_read_lock()) triggered
invalidate_rcu_protected_refs().

With this patch, is_untrusted_task_ptr() makes parent PTR_UNTRUSTED as soon
as it is loaded, so bpf_task_acquire() fails in check_func_arg() with the
same message whether or not rcu_window() is called.  The test would keep
passing even if the cross-subprog RCU invalidation broke.

The equivalent tests in rcu_read_lock.c and verifier_global_ptr_args.c were
converted to bpf_task_from_pid_rcu().  Would the same conversion work here,
for example:

	parent = bpf_task_from_pid_rcu(task->real_parent->tgid);


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47930854332
--===============7577405866811544288==--

