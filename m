Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 450E4606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S18EFTn6
Received: by kanga.kvack.org (Postfix)
	id 4C1366B05B3; Wed,  9 Dec 2026 13:49:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44AD16B05B4; Wed,  9 Dec 2026 13:49:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EC3D6B05B6; Wed,  9 Dec 2026 13:49:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0B3506B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:49:26 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 87244C04EB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:49:25 +0000 (UTC)
X-FDA: 85525332690.01.6296A5D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id C2F081A000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:49:23 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S18EFTn6;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842163;
	b=c/jTGNJWywtL+RXU8m4NXH+e15ONi3O/sDWi9YtQFf3SwAGgl5RfELEzO92oqJrzsLmwB0
	luOSvjjwZB9xfLFQR+jrjB0FMabT8zXFSbpuWObpMAkCD3st9EpFSOp2DtvOYjA/RrAqzH
	nBtnl/r6TLqXZ1swxjQp/ZswcDzdUjw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842163;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IQ+QZt//H6TZu3RovIe5cQdoMeCt4QKFuG0K0HLZLoI=;
	b=VX+GBlqHpxU2jqrYeTZxHeidUaPUf/RdVKFGi8ucKFh4xJ2+4Y47yYUIDMTzBttAPE3PoQ
	gRdWGyXn8Y0SGJ4TQQO2UVcCslZEXjCPCwhzzqrnbVVPuUkZu0DCNHXB3ETbtT1ZxTFAOO
	/mzyKassX0mLm+vYWLI+n3e00YD8EkM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S18EFTn6;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 596B76122C;
	Wed,  9 Dec 2026 18:49:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D74DD1F0092B;
	Wed,  9 Dec 2026 18:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842163;
	bh=IQ+QZt//H6TZu3RovIe5cQdoMeCt4QKFuG0K0HLZLoI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S18EFTn6pSlLfq966VCdfN2X8e1WXLn7z4fMBCaj2YvUr1XfjJIunIjzrWfEGb2ra
	 725bBUuwBzqyrVx11DvHY5hjwvJLZ0k5tQUu0nP695zeB+yuZ5tQtF8Ckr22zTfdRZ
	 CdSYk0O51ZbBUmqlk95BMA21SxfC2wBws6NKaPCKeEVBAwE0myheCzBQ9qUL1gJ2BP
	 ylxRNmvOsn24VupH2W6A2sphhiyicruR2azgOmTR/riCQW+FunoN7ibZxtsYXDBJtt
	 rpY7TQU8dBL9u/KCmVi0Et/DS5I29HUpjoR0dANb15MyOF0XkRF6uDFOHsxqU4/iMR
	 UXmXAEL9N6DFw==
Message-ID: <sashiko-outbox-259387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 05/13] mm, bpf: introduce
 bpf_oom_kill_process() BPF kfunc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, "Lian Wang" <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261209183232.2129429-6-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-6-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:49:21 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C2F081A000D
X-Rspam-User:
X-Stat-Signature: juwrbcqzmj6346r7h7f915t9y3y3p91t
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796842163-283992
X-HE-Meta: U2FsdGVkX1+C7vajKG0/skG6LYnP60Y3Sw/nLfthFhFGfb86qScvNcdXk0RpYXZksPyJehzRPogtLERGageHOlAWAaN8CLr8Et4Xp40p8jLc6zSdEZiTKOaAW82MXXqYBFwJoLM6WFZPujvFgqnRoDwoaDJejAbOOT/+onZo7HGI7XkeEKWlrofqypXPXOgw69maaMBvCu+4S6CIXt/fQYchaC9vt5HeqSYkYzFFj7599eszHeQYVG/WnEx9FOCjF6crDj83rEDQJC+xtvz9MscVIzQy+wJb+vNc9xaIFGQIgywwOy7OU6u3BdVWoYUcnI1A7vejoebx2jHCVtn1KZXgGGuDfI8/j/nv4ErZiJRgDXTjV7WM2OZOPu0qwAZUrMkyjt+bwLcoKal0NE0gWsOCffLl1lkW2ifmeLfP8iZQKxSZmSyR5YXGAMDwkztrRmEtMclZ1UM5eAVPhz7okLuzCGKDxQUukb5cTP5PCgwVthDTgiBe36o+l3GND0bc7fYx/YtLJXcnKOtaGCZQq3y8BG4tHYfAeTSWMHydcx5sTDhhz1XDbEM/vhGlb1CmEZPyDsb6pSIUo8xT/KfbNCKHRUH9d5xHmeeVlTARCeXVuIjYi9bexJj9sC1nlJ8vxF/KnzVNVq1a2GxtRScFrtWTKU0njqwXbhj3l7JEJf9eFa7ucNPJZCZY44eFWPxurC4v6zrntLfQH93aTZ9Mk8/EMPLrXaIVmyIu9cbvMy0Q12YHSslZPzA1aGVlDEPD/06Fim2wEq75+tPjt/lR5UN4gz+kisENzcxdRKP98NVuKP/2yepge40l9+w0/9ZiaRl+ldyXeWdw6RaZf3d7JHttCrNetWC1LoIlP5M/WMn3EiTkzAz8DyP5LlAlnzT1hRCN3TkUfygj3HMq2l+2ZuRxu23UARtA3ngHxLiRoj/Pfkw7FbTKoEUVEDhe2uj0GjPR1sCIAfd1Nxb06st
 3KSRspqn
 Eed6r9l2FrTS4pekg7Mz1J9c750xW55N9yfXo++7decE5YOoWhX4lRrbMyVgHg6CIP2umZgMaWz+GuuxrwESvPHzWUEjmVMGaf1TXf7eUm+Sayj1SqzIZjefH8kaZVQNtWZf3MDajMPnOgV7PGclwOy8YnA+GdMtPIFx/gTdbU183ONJO2CtCL86HipQ7Fo0UECghS0hxwXafvRMt83AWMUwW8PzQBXCD40IiSjsaYQeGewqlTiCW0wnjkqh/gp3HngMy7Kkr5+gKqILzW00K0tX6XEcKwjbWbtKjxM9+GM1uEwFJXdG9rkhylIzF1CYOIluo4gJo1GIOO6z6NqeIH5ix+xklBVjFU5wqtoPnc3OoFwsc5XU7GyOq0UySpNbtErkpSPdn5qAfiKJE34Z39TytiDmTscdkxErkTeQM1ZyqnJnjsC2BmS0uPFzoflNqNxYB0cif6n/j3jr1dQf0VS6gnGYy2ifcPrTOQM6Np0RV8forhwOcGVvf2ZPB7ec22fIV4JZ1pMZSXgH+GlJ6xOadL/YbAePaBpC9oq93u1Vw0pSgOvFj55gKIXSIJHJ1ioqkkibJ/n5qn8bK3MhUA6rREVUcg1qSvRz7omVXFxtnHQ3+LJLn8hHr95L1h005P+NMMSjbUF1KX0d3yIeE8lWasndO2ugoZO90FwN7kaNATauCLggEk/5heTAaC5MsCDeAa7r4fwnome+v7MRCSq6vn8gv9B3cZE4UtbXZTqqNUtnsufTkegFl2RA2cMdk99YqTR4RPaYWXpm9C8roIEXJ8QhyWXKR68QTrPM9PWTv216HMMA3cjdTWJE2i5fbCBU1EoZd9upIi1v/WJwCA3fCQ7yAWzkR+floOaq4PMskCHHpWsqlvConvzm+xhrNCedy274mgTF3k3Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm, bpf: bpf_oom_kill_process() omits in_vfork() -EBUSY from
  kernel-doc
--

commit 151a00eab179dcb6a720926b3db3aa1e09389f86
Author: Roman Gushchin <roman.gushchin@linux.dev>

mm, bpf: introduce bpf_oom_kill_process() BPF kfunc

This commit introduces the bpf_oom_kill_process() kfunc for bpf_oom_ops
programs to terminate a selected process through oom_kill_process() while
enforcing kernel safety checks.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index fa9088c965b63..3d1d11a690b16 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -1258,3 +1258,110 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, uns=
igned int, flags)

[ ... ]

> + * Kernel-enforced safety constraints:
> + * - Tasks exempt via oom_unkillable_task() (init and kernel threads) are
> + *   rejected with -EPERM.
> + * - Tasks with oom_score_adj =3D=3D OOM_SCORE_ADJ_MIN (-1000), or tasks
> + *   outside @oc->memcg's subtree during a memcg-scoped OOM, are rejected
> + *   with -EINVAL.
> + * - Tasks with no live mm or with MMF_OOM_SKIP set return -ESRCH.
> + *
> + * Return: 0 on success, or a negative errno on failure.
> + */

[ ... ]

> +	if (in_vfork(p)) {
> +		task_unlock(p);
> +		return -EBUSY;
> +	}

[Severity: Low]
Should the bpf_oom_kill_process() kernel-doc constraint list (and the
commit message) also mention that in_vfork() tasks are rejected with
-EBUSY?  All the other safety checks and return codes are listed there, so
callers reading the kernel-doc will miss the -EBUSY case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D5

