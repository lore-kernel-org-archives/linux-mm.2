Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B749606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9syik6k
Received: by kanga.kvack.org (Postfix)
	id DBF076B0731; Thu, 17 Dec 2026 19:05:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D970C6B0733; Thu, 17 Dec 2026 19:05:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD55D6B0734; Thu, 17 Dec 2026 19:05:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 707916B0731
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:05:57 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E422A1C3988
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:56 +0000 (UTC)
X-FDA: 85555160712.07.28B573E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5A4B44000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:55 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e9syik6k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552355;
	b=IritTf8IcX2dUfmmxGMiUCAZ/cXjxuzCg1PuabTmnRrgDAmmwFuXx5jgREhMRnMfAaHe8T
	pK0HhFclKy3J/csracj4GVwEQMboyg/ZWNJqbOmDyLgmvVq7DpWSIZA2+obzvf4S7eLx0C
	y//ffz69n62S8w+5ChXegrbW7EbF+q8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552355;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DFiwWG4VBrUmOxGJbnphnRKU9bqZ6owNA9W4Ok3adM0=;
	b=KzLBDd7rx64IRO93PPSEi9cgNlmfjQ+T9BxSnzWLgxilwQJqhl3GO//i+Cyuo76Kdor321
	iOBrAbmBG6bB5N10Uedf60HJYeRvZqZ1iGalnlW/IHCVAnYZEokV+y54wZLIi4qvlaj1fN
	4PIqJ527qlBzvWbdxVJf4XLZAGmSQfA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e9syik6k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E5BF3613AB;
	Fri, 18 Dec 2026 00:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477C41F000DA;
	Fri, 18 Dec 2026 00:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552354;
	bh=DFiwWG4VBrUmOxGJbnphnRKU9bqZ6owNA9W4Ok3adM0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=e9syik6kc6XOIr0p5J5gvrLkG8JFGqmzZvJ/YHh6oqMu/7jRFMtj6mNGYIJJOPnL0
	 NkjtiDh2w9i7/hhYjNPkFfsM/1N/ph/AdWCe8Tm+z+fmUXHVM9QN/aOGUjMVlTd9oX
	 aGIJ4PIMcHkOCJojZOy039s/MVZwXgawG3+3Xo+oOymSid8cCH7NybRqD9V9Ld7Bgr
	 EJvZPlLq+hzU9vkCRVO7moceH3ABQO1Hwh4fLugUYmYf94I0/HBeZDv2Hnn80act7/
	 dKyRm096I3J67C0TnE7qKLIufuAw5TjD0l5VOh60EAIdnqZFqe4mO++9JL9mDJHj2u
	 KhRvoLTbc/UoQ==
Content-Type: multipart/mixed; boundary="===============5446347302283228338=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <5f8be53c3c9504ad69ef4f868beee403b676eaa15d8d50df17ccfe37f3e6ba38@mail.kernel.org>
In-Reply-To: <70e826f4e892c4a9fcd3707b3f8b3e76c14a42f1.1797549893.git.bgardon@google.com>
References: <70e826f4e892c4a9fcd3707b3f8b3e76c14a42f1.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 13/36] bpf, preload, oomd: generalize oomd xattrs to OOM_SCORE_ADJ scale
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:50 +0000 (UTC)
X-Rspamd-Queue-Id: 5A4B44000F
X-Stat-Signature: x6x71g5wtx5rkpoxitdrkabs9x3xe836
X-Rspam-User:
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797552355-904143
X-HE-Meta: U2FsdGVkX1/8NpQja557ZssF2j0ChKADUkrmsypa8OW9WQZAGHp0R4yH2cByK+cUs4Hy13yfuQ9SdIcpTnpOZtkPAcFg9KmPFsa9SA1xS7hximUUUMKp+vAn1T/VMn6V7r5lXu/srh9BKjpRISIkFoWB5jsbdRhexy+sokt1J15MDzeiY8VNGH/1PGQURyigP4VWZ+wsmPO9zioNP5ch5js44SP1Utqv0GpkBbZ7Wof+ZT6e/J69QaVCcF9ytG5OJX+OkwbhKfNpYAN4VwqqhXdi8O0vGi4racrbmfo7BmuTKYPLsxLW95joKQLQ7qX3oE7NOAqAsNrI+hgN/Pz27gz7ih8m0pboL4Iu9zKAa9mH4GsBDwUdQh23iRHsX/kRoSJhk8nQjr8a+2RXd5J/dUuJ9SaZFYRxP1bNFluwpUMfJn3nbG0nCI2BXzGawKj1h8zdYsXI664WtkgygenTcTgVRXXd69buROKW/iFCcCmrcZMY3E4Mv+sDcvVA2ObDME5E5eEaEyrcD0LwYS4mS7frg0uPjQ2QoIE7u4R2DyUVb2etAoA5fPz2y1cNHh81+kXs5BOk6ltn4j+ldiNdiY7HCCv+KpFP9LKVh8Kksu2mXXK8xtPXqdvlONkBKi+3B1kWLH82UjLY3gRou1aUY7aiNJ/G1Ok7jVKI51DSY0Su8ZGX146ZduNgDgxBwzXkfEuTFItcWDAxCDVG5T5oXbvcPu14+/lbVsk9lZ+FCyoa4F57acET+qlui9D6XFl7Qnby0p9TTTS0CEbkcF6VdZm0YUwr7skK896BWH36Vk+Fp+W65zmaxrZrvrMBhLf6YriqQFikWronoxUJpxa3Cz5Q+c0RGO4Yhh5bp3f10fwG4gD7vHSb7M1ewdq4E1CKpiBBgTVX42D4cw5kPGae9SPIMTOUQ6fJXywT95mJBazgmKGEhWt1FnC/SHCJfpz3/q3X8j4D//RkAje1Jlq
 c9/ARdsO
 ae3OgZGbdiSZWSixSa3C5rH6rr2D2yhI34d4Pto57GHyynYtAzjLULZ08A3VuEQMhUErAW91DSr2ImtpJwe8mA6HRFDkA24Cv64z64XqpbM6vzPXTXFK+L/Pr0X1J6UQvaYqAWMezly6fivT7zARww1ThJjetwhB5OrmojpB4JKF0hKtPBKAWkLNVjZNbm7VSMrBlqVMXg2DzRyrQBGsF63kCpvsfrOCy6NJGv6CdcUGknwW+5Bw62qvBJdHk+vi3HRS2Q1q5HmT1To+m4cunfVdNiLRQdZirHcRvY1BlUCIX8xEtBTPq84Cl6xwA/iJeP9N8XL/85izAJeBKrJaBE5nsDVwJPAJ1flV7bM1SgVD7EOpOdJ8DL6IbzEWj7HEZqaxQTpgV+eTM8lvHZg68l0zlxhOhXsxZdinUISzl/Y9g/GOL2u62EqDue8mAPcs7DbKg57JWWwrDpFiIu9pb4fetsq26v2iGODw5Ml3SmrcMSq/9rg8YUK6qPO147c06v+/6QXGUYxnJsX2AFai82t7+A42ZmlwO5RKiJjwPw4QWniLKELOS4/4sjgQYt/ucL8hAoEcHs/IVi6vdwAlg0cugjp8N95hl586W1Tu6DrocYqWjWRHx4v3WkXYHnAa+I7ujUNCotH74JBQdXrybklUj6VetTzxgTNKypacDM25TRbACMpf1D5ezOCkU3QKhU6UrOgszKK8qADGwjdISidq+znqWT2pPk/oTFzSjEfRMkxpk7a/TfFOJyFxWQSF1OxmRZFE9hghAhJSuwse8qTWQ6B2xLaTTsQBG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5446347302283228338==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: generalize oomd xattrs to OOM_SCORE_ADJ scale

TL;DR: Commit message only, no bugs found: it claims reactive policy ranking
changes that came from an earlier commit and doesn't explain the no-op
min_priority floor; the xattr mapping comment is also duplicated.

>     bpf, preload, oomd: generalize oomd xattrs to OOM_SCORE_ADJ scale
>
>     Add kernel/bpf/preload/oomd/oomd_priority.h and map cgroup OOM xattrs to
>     a scalar priority on the oom_score_adj scale [-1000, 1000] (higher
>     values are terminated first):
>
>       - user.oomd_omit="1" (or user.oomd_priority="-1000") -> -1000 (exempt
>         from OOM termination)
>       - user.oomd_avoid="1" -> -500 (deprioritized)
>       - user.oomd_priority="<int>" -> parsed integer in [-1000, 1000]
>         (out-of-range or malformed values fail with -EINVAL and are treated
>         as unset)
>       - unmarked -> inherits parent priority (default 0 at root)
>
>     If multiple of the above xattrs are applied to a cgroup, the lowest
>     (most protective) priority wins.
>
>     Non-root-owned cgroups continue to have their xattrs ignored so
>     unprivileged users cannot exempt delegated subtrees. Add a min_priority
>     floor to oomd_select_victim_memcg(), update oomd_reactive.bpf.c to rank
>     by priority, pgscan delta, then memory.current, and add the
>     user_oomd_scalar_priority selftest (covering -1000, out-of-range
>     rejection, and user.oomd_avoid precedence).
>
>     Signed-off-by: Ben Gardon <bgardon@google.com>

This isn't a bug, but the changelog doesn't seem to match the diff in two
places.

The message says oomd_reactive.bpf.c is updated "to rank by priority, pgscan
delta, then memory.current".  oomd_better_candidate() already compares prio,
then delta, then usage, and that ordering came from the previous commit
6732397827e3 ("bpf, preload, oomd: add pgscan delta ranking to reactive
policy").  In this commit oomd_reactive.bpf.c only gets a new header comment
and the .min_priority initializer.

The message also adds a min_priority floor without saying why.  The only
caller sets .min_priority = OOMD_PRIORITY_OMIT + 1, and omitted cgroups are
already skipped before that check, so the floor has no effect here.  Its real
consumer, proactive_min_priority, arrives later in 68e0a268cf2d.

Could the changelog drop the ranking claim, and say why min_priority is added
here, for example that the proactive mode later in the series needs it?

> diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h b/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
> index a51183be7ea5..fa4bdca0b9b5 100644
> --- a/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
> +++ b/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
> @@ -1,15 +1,21 @@
>  /* SPDX-License-Identifier: GPL-2.0-only */
>  /*
> - * Root-owned cgroup xattr policy resolution for BPF OOMd.
> + * Root-owned cgroup xattr priority resolution for BPF OOMd.
>   *
> - * Reads systemd-oomd-style cgroup xattrs (user.oomd_omit, user.oomd_avoid)
> - * only on root-owned cgroups so unprivileged users cannot exempt delegated
> - * subtrees.
> + * Maps root-owned cgroup xattrs onto the oom_score_adj scale [-1000, 1000]
> + * (higher values are selected first):
> + *   - user.oomd_omit="1" -> OOMD_PRIORITY_OMIT (-1000)
> + *   - user.oomd_avoid="1" -> OOMD_PRIORITY_AVOID (-500)
> + *   - user.oomd_priority="<int>" -> parsed value (out-of-range ignored)
> + * When multiple xattrs are set, the lowest (most protective) value wins.
> + * Non-root-owned cgroups have their xattrs ignored so unprivileged users
> + * cannot exempt delegated subtrees.
>   */

[ ... ]

>  /*
> - * Read the local root-owned xattr policy on @cgrp. Returns true and stores
> - * the policy in @out if an xattr is set, or false if unset (caller inherits
> - * parent policy). Caller must hold bpf_rcu_read_lock().
> + * Read the local root-owned priority on @cgrp in [-1000, 1000]:
> + *   - user.oomd_omit="1" -> OOMD_PRIORITY_OMIT (-1000)
> + *   - user.oomd_avoid="1" -> OOMD_PRIORITY_AVOID (-500)
> + *   - user.oomd_priority="<int>" -> parsed value (out-of-range ignored)
> + * When multiple xattrs are set, the lowest (most protective) value wins.
> + *
> + * Returns true and stores the priority in @out when set, or false if unset
> + * (caller inherits parent priority). Caller must hold bpf_rcu_read_lock().
>   */

This isn't a bug, but the xattr-to-priority mapping is written out twice in
this one header, in the file header comment and in the comment above
oomd_cgroup_priority().  The same list also appears in the header of
oomd_cgroup_selection.bpf.h, in oomd_priority.h and in the header of
oomd_reactive.bpf.c.

Could the mapping be documented once, say above oomd_cgroup_priority() or in
oomd_priority.h, with the other comments pointing to it?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============5446347302283228338==--

