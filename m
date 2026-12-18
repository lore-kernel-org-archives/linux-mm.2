Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67DE1606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mc2iCUAu
Received: by kanga.kvack.org (Postfix)
	id 4E7406B073D; Thu, 17 Dec 2026 19:24:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 477946B073E; Thu, 17 Dec 2026 19:24:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 386C76B073F; Thu, 17 Dec 2026 19:24:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 077626B073D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:24:12 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 37243C0526
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:11 +0000 (UTC)
X-FDA: 85555206702.05.6C149D9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 9FE6940009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:09 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mc2iCUAu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553449;
	b=ffq0v2q7aM2kcne27tSNzeLWBRFE+o/Hr9tSO4X/68ODnlnviEVg5XqjxKkHgEYCHtYEoa
	eQRCpT590plkfCNBvhR7Kkwq/owgB1EWi30uTT8l5q+tkvtl1VQ9zpepBwTA4lCT3BPhIR
	Vc3lb0LsVjFAVAoGiYJ7nkp9iqdph6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553449;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HIhVaKhn7KyjkcfttBP6th8Y2dyS4IIeuLS0rAQLRpQ=;
	b=nwz/0tCGagEUN5kw0BvszDvRRyS2Sb4mEYBlrmuonpCy307vQCVFEr8o8iiADYFu1+f2uj
	OlKkwGp+8LHcD3E00oI1QjDzHZDeVPumXpWaGtlYHvKWqz2EeSNMjQBGjvJjtmIGv9mDoA
	tlBV/vnWmitB4RgZJlu4wwD3jpZJSCk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mc2iCUAu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3DA7761E54;
	Fri, 18 Dec 2026 00:24:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A8A1F000DB;
	Fri, 18 Dec 2026 00:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553449;
	bh=HIhVaKhn7KyjkcfttBP6th8Y2dyS4IIeuLS0rAQLRpQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mc2iCUAuC8Qr7BdtDvvlb8YANw9T9rOCiLXUr/qUwouH0dkrkvVDyD+wgIgsolGJL
	 /G8IDcD8P/Pz5lAjTYWFO8rM5Xwp4qjKS/j4AADQU3hbEMu8s9K0yYwJNpWFmCLl7H
	 tnqQVw2bopX9jJpPhYJM7QI2Lc31A9IG2hIIrhqYuryR9zjEp/G7sFbT/jkEgJ1tJ9
	 xwOfjD7TdDKAu5+oSMP8oYUZJyQ3ImOtUtw1ZRrf3orXnRw/QtsjIbJjqmYADjt9j3
	 s8TlHHoKvIMknTWb48/a3akwBN/Cc70DiHAB3bfpO2PN8iF+tORYwRZEKcVAoEa10O
	 bME5DfupfLLyw==
Content-Type: multipart/mixed; boundary="===============1213583714573923640=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <0e39eb14dd0134258522aff0b42b07552d3e7689b125b944d174aaa96bdcafac@mail.kernel.org>
In-Reply-To: <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
References: <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 09/36] bpf, cgroup: default target_fd 0 to caller cgroup ns root for struct_ops
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:04 +0000 (UTC)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wjdoj5fbzcememjnf69dde4xnec6t3ka
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9FE6940009
X-HE-Tag: 1797553449-760844
X-HE-Meta: U2FsdGVkX1+1F0C7EMxaeezK0WGU9G7b0d1WTX7Hhts41Of0kkxlRS2uEWhCDg+b4PZ5XXP0kdmVZ8A1HkhLX82FTaL7TSNh/Z1bW1Z6pgRFqsW3vrG+YOyy0Ze6xIGRh+G3xN1J6LSxsB3PtaegYMhm2+6g/VHbrs3IaM/6qQ7/moxrJq8kPHRzVST5TV7th1Co0QRv+m3jINXWgKVj0pQrXv0M11kvPYGf7DK3nVnc6zrf6hqHVjSQ3hDFkln99SMr501fxJGnl9kUepLE3AEB4pFXa2lgWBOMDaUkk/hVegBu/9lODH7xHpdIEinkvx3niBOA89HxbXq9n8KofmNdgv6eiv0D3hSHV0VlVXTg1FSmRrG5JkkGLWWNF5yPEoaAvRIj23YJ9qggtARR61gTJPUqtRb4QCVu1bkAvIrJ6KtOUKPrUzMQqEJRVVYQn6Zn9OvmXBAzuLZTizjbdB798vOXMi3zdHF6RFbFKsj3+XsPw30o6z2O5K3cnZz30SmKTdmvYcAW7ahEOO3uEbk/l9/LR7IVLi4ICpg7f0TDbA3Q9kIO+NNFllTKN1VXRRvdsacmmPEUgRgBrR8Ph38wQ+uFNwB2xY98DA5pnrP0mu0Ru+bL/YXtUdo8x6HSJR8MODp0gVBNBQkXyRi31XQYWcmpqpiTAUr3PnTnMtqDst4/+4xOa3pZhJ0m8jaYGYfzz/cRV2wM9zuA9eVqusCEMmudcuEhoV1MJpDlCvw6jLNAmO7a0e2pdqHB8Q+PD4xobkbuY6S4Sf6OgW696ySaSacAdSucxMiTV5pC+30Qv1a0txOhQ7HydR+QZI3edyf7mNugxQdVK0TN5KpG2rXfdwjxCExoLdPUKyR45D+4WM4nKHICUbmRWlf164QLlZDG7baWNdx2DS8ghHkhnVf+HnI+9/B9EC54jJLippIhhLE76F4njheLrsr9evHx+qoy94ZdMKNi6d9EULv
 yEDtMGPU
 u7FtMCQ9GIAfVpqzaTj7TtUVn7jiiqlGKc5z4X8NLjDlFlNAW5fd+2pEHWZCIeBTQCOCht2nZWs2w4p1uA6OkMPmyAsO/P3R7ayyFRhftyR27y8T785A/EIxbrnSvCB0RBGXIUNUXQ5/mFDnWi30F330fIreaGVkdwucwvo0x5wjASftfFfB2waC5vQA7JvPcscnAcs31N8FdTPuWdbJeIuLYOLWayJ4nGAPtnVszXJEc5FKra6YFDMu2cvVyChYBmLTeyznn1f4PXvdCYURdneNk87WHiOWJKmBTg+P2vhwlfZbsLNKEzKDdC46LUedhd9C5WHrLne2ILQIkiZe974CheLLQDKYKbpXdENNHVKCKbOE7MnSVNH8gerGQQpkTT/9fbv8DAOnhW2m2utR2Hjqfyo8oM1zCBD36IfnliEfSpwiAlDv5lh0Ms5x2vPL6F01xmSGE/xfD2J1oGGyeaWTUJu3xjk26PnM3+ktrcJKKd7nTbFwd52M3PW8Jw61HxDp6HHqaXS+EcNPkGj7+jBbzvFjwEHSDzYYK3Ijv/lujrpdyBdIzBIAr1hycB+6P0y6zYmPS8tfr1bVnAiZU2KQgyvVjTQNr2M7eIR7yfAJeWUkPqpOiCQLLTbzRhr2Yka146IX3/dBd76ZJ6wJxoFVnC0iXJbhoHHgkNDn9aLqRnWJP6mo/SZdM9ZF2QDxW7vJDj+qndUWY3FTo9QSKVy87CUePNNiINIS9oqjUDzTbBKnxTBE7uCJ60GeORUFhhbzfHbXcOKWQVfgRd61fyh7yV7XefbDgUUcLYJi9vr4nqHGrFT+MkifR7w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1213583714573923640==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, cgroup: default target_fd 0 to caller cgroup ns root for struct_ops

TL;DR:
- Redefining target_fd 0 in an already-shipped UAPI may silently attach
  struct_ops to the namespace root (all TCP, system-wide OOM) or fail with
  -EPERM
- Commit message omits the CAP_SYS_ADMIN requirement and its rationale

>     bpf, cgroup: default target_fd 0 to caller cgroup ns root for struct_ops
>
>     When a target fd is not provided (0) in cgroup_bpf_struct_ops_attach(),
>     use the root of the caller's cgroup namespace instead of interpreting
>     the 0 as an fd.
>
>     This lets bpftool's generated light-skeleton attach helper attach
>     preloaded cgroup struct_ops policies through the standard
>     BPF_LINK_CREATE path without needing to look up the fd of the root
>     cgroup.
>
>     Based on a prototype patch from Alexei Starovoitov.
>
>     Suggested-by: Alexei Starovoitov <ast@kernel.org>
>     Signed-off-by: Ben Gardon <bgardon@google.com>

The commit message does not mention that target_fd == 0 now fails with
-EPERM unless the caller has CAP_SYS_ADMIN, and gives no reason for that
requirement.

capable() checks against init_user_ns, but the target it guards is
namespace-relative: cgroup_get_from_path("/") resolves the root of the
caller's cgroup namespace.

The explicit-fd path to the same cgroup has no such check.  A caller holding
a BPF token can create the struct_ops map (map_create_alloc() checks
bpf_token_capable(token, CAP_BPF)), open its namespace root directory and
pass that fd, and neither bpf_struct_ops_link_create() nor
cgroup_bpf_struct_ops_attach() checks a capability on that path.  The same
caller in a user namespace gets -EPERM for target_fd == 0.

Could the changelog state the CAP_SYS_ADMIN requirement and why it is
checked in init_user_ns?  If the intent is only to prevent an accidental
namespace-wide attach through bpf_map__attach_struct_ops() (which always
passes 0), the changelog should say so.

> diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
> index dba22e99197d..7e0cb8390bdb 100644
> --- a/kernel/bpf/cgroup.c
> +++ b/kernel/bpf/cgroup.c

[ ... ]

> @@ -3266,7 +3266,15 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
>  		return err;
>  	}
>
> -	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
> +	/* If no target_fd is given, use the root of the caller's cgroup namespace */
> +	if (attr->link_create.target_fd) {
> +		cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
> +	} else if (!capable(CAP_SYS_ADMIN)) {
> +		err = -EPERM;
> +		goto cleanup;
> +	} else {
> +		cgrp = cgroup_get_from_path("/");
> +	}

Is it ok to change the meaning of target_fd == 0 for an existing UAPI?

Cgroup struct_ops attach through BPF_LINK_CREATE (369d9dcd8fb8 "bpf: Add
infrastructure to support attaching struct_ops to cgroups", with bpf_tcp_ops
from 5ac77ae32940 as an in-tree user) is already in v7.4-rc1.  There,
link_create.target_fd == 0 is resolved like any other descriptor, via
cgroup_get_from_fd(0), and fd 0 is a valid descriptor.

A process that has closed stdin and then opens a cgroup2 directory gets fd
0, and libbpf passes an application-supplied cgroup fd through unchanged:

bpf_map__attach_cgroup_opts()
  bpf_link_create(map->fd, cgroup_fd, BPF_STRUCT_OPS, ...)

libbpf's ensure_good_fd() covers only fds that libbpf creates itself.

With this patch, the same call:

- succeeds for a CAP_SYS_ADMIN caller, but attaches the struct_ops to the
  root of the caller's cgroup namespace instead of the requested cgroup.
  For bpf_tcp_ops that means every TCP socket; for bpf_oom_ops, system-wide
  OOM handling.

- fails with -EPERM for a caller without CAP_SYS_ADMIN, where it worked
  before.

This also leaves BPF_LINK_CREATE with two meanings for one field.
cgroup_bpf_link_attach() still does
cgroup_get_from_fd(attr->link_create.target_fd) with no zero special case,
so target_fd == 0 is fd 0 when a cgroup prog link is created and "namespace
root" when a cgroup struct_ops link is created.

The commit message says 0 is no longer interpreted as an fd, but does not
address that this value already shipped in a release with fd semantics.

Would an explicit flag in link_create.flags be a better fit, the way
BPF_F_TOKEN_FD makes token_fd optional without giving up fd 0?  Requiring
callers to pass the namespace root fd would also avoid the silent
retargeting.  bpf_iter_attach_cgroup() does treat cgroup_fd == 0 as
cgroup_get_from_path("/"), but that iterator had the sentinel from its first
release.

No later commit in the series changes this, and later commits (the oomd
preload loaders and test_oomd_reactive) rely on the target_fd == 0
semantics.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============1213583714573923640==--

