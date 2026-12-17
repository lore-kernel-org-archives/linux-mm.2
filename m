Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BE9A606A336
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNyO/fst
Received: by kanga.kvack.org (Postfix)
	id 061776B070F; Thu, 17 Dec 2026 18:52:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 031226B0711; Thu, 17 Dec 2026 18:52:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB1306B0712; Thu, 17 Dec 2026 18:52:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C8F4D6B070F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:52:04 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5122C160486
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:52:04 +0000 (UTC)
X-FDA: 85555125768.09.F888D3D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id B053EA0019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:52:02 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bNyO/fst";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551522;
	b=y16XFik8uOrOR2G+MqkEo++/TlopTOLy5Rxf00NfZXAQqzzzdreQX4LGw1Aydj9siOI4uP
	+Uan6XDznpJFat7nnlgeqsSyv8x93Qqz9L7dj9ZlX5lkWgAWk+giE7JCpB1h96hILhFyvm
	xG2c1rufxQ1rJYW1MnbcGKxnqWzqcAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551522;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g62uRgcih6C9IkbKzKwjfZ3PGWfCh8Vksb5s+YXuC14=;
	b=gOAGHf4Iz2DKIVIl6v3YTAE47YSok+zLaIk6G18Q5JLpsVmdqI9nzxglwyUcp5WBx2YG/x
	2Y8DEVWTXxmMP6z5J9hawr/lT02mcWbQu1YQ+/GYVzqtLqf/Ch4MWKvZTjyUjJkKI+Xt6t
	ursptSvcs9KKH0zGLTpvmaX3hbodDw4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bNyO/fst";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 34E1A618B2;
	Thu, 17 Dec 2026 23:52:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686AC1F000D9;
	Thu, 17 Dec 2026 23:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551521;
	bh=g62uRgcih6C9IkbKzKwjfZ3PGWfCh8Vksb5s+YXuC14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bNyO/fstyAI2e2DCUv61QUn+hnsnh2JkLDhXmflQsoMtp+y/QbpDjy4P7i8FhYrrl
	 huVUOFa2k2ux907hBbxK4frO3wrZLScAnJl4dxBUCL2o4R9kunP2wJ4DXEFI87riGk
	 MrXCWrWNlZEpFf6XomC62Ijt37M9ix/3rua02fOEYYC5WyDLwxnC897okbzJ5xZyKG
	 WSplwQgvoVwzW/A4aobEwbxuwqPR/oHliEXxKBY+03a1uDgfzRYJ+VSaLP5ugOog+c
	 DfDqz+wZTBqQTgUzptTp5dHbUrza2bHlbRQ/02Hfl5Mz3+7UFfCefN0INMp7CY3W4g
	 UrwOHlmAvJ1sg==
Message-ID: <sashiko-outbox-276422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 25/36] sched/psi: add a tracepoint to
 psi_avgs_work()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:52:00 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qbakofm941g4xtdru1yteo6sio8a363t
X-Rspamd-Queue-Id: B053EA0019
X-HE-Tag: 1797551522-73236
X-HE-Meta: U2FsdGVkX1+PGFgIMGYmpsYH33AcbDATxdvQSb0pvtz5h9nKhjFmR0D+B/PU68GTRX/lgxQPQlr7WQkcXKoMS6uVtAxHC2trI8+ysPLw7PlltuPChwnWlsjAux1YQNtKN1vZMT13kK5Nh602AxVaw+W80IrfxLbB8neNRCH5wH2PLXCNJJw1Xj1LtDNlPjbtF5u7TsyHqxRP8s4DfepPmbPPUQA0nlNzwEa6cabvKrLOKg3TCR0btDuYE0FDJ+h1ezj37+DfdvCUOqqQ0j/JvchtA5ylKkCVeRkoGEEafVnIUbHKITlGli8WJaL8WHd4NZSPajBlgJRIeRzvSrUgv4bNkzxUFpB6tQsrTrTZGcLVcUP9o6sx+kITcmzOfqoOfNEt8dbkrJP2l/Xdq1H/ugkgkGNnE3PCOm1VplJXFHvsPUlu6ysb0IVVZyQ6x9nh5LEj32RUF5yrwgxQFlXjiUUsVCQkZTgSkygxXcOUQc0/N7rxHb4g2edvWXeIr68bRmfB6Nq8TDKIOfNlb1DM8fqEBnk+GfaAVOOcI0zbmE2gksJSud2saFuv7HB/WtMO+QaKMyT//kGg6VW0D8000yzbKRLkHG4xX3sGXRTsrSonlBiuBIdL7AZWrcBuPdfqMS18FqmGLlZAzcWZLxyWWx8GNUry0g5T1PG63vZKT6SYDjBcmbAtyZIq1EQkT91ySiAGEzw7ILDz9Th0y+1RbutAcEpq4nb5We6FOcMws182NgmKsv2pyvyeVbCoR0p65Q2NUf7ThZezgLccgtKn6uQY2JQbH41mzY87kNQMkXbR0/FZupTxq3NmAq07t/ZG4BjNIfx3gYNYPzYWMzOP7Br36UCFQLbUCmgppYYjDCyuUt0ugtIPXJwei2RY0FRw6CDrqltQ2Lz84nmBOjf7zs0xxcI3QOyGt+o82utM345l1AH/8Nfm5uuYNiGezonPL2ZaFd9/XqIMWED5KDa
 fx7cZSpQ
 R5rL/XyDk1+vIwp1tzkZY2qWkhDlRAoUDIQZU989RXkP8bezUGk/U2YzgTZOGTB17uMwTODrMZgsh5J2nj3yTvKXEq4YXDo0KpTjN5lWhdIqDstviXhzQhh8yGwvPCgUHP1bHXpv35xwqNnl3Gj6OdAIFBQpvDJXjrabqECgyGPKJycMrJBTkCCEf/uJQiRlQhosSlNHkfqZEu0VwG2A99ccjMY9M1OykEykx8Fiik18UT8xQpTEAhT7ZzCBPegIFaJiIyqjdae4v7R4cZtGEp7XzkTtnwOd2QDkijpVyv8N1ama08Seej6eDy+EshfqoHPOFLMoVF9fbQ2dsjx1ymbe/IKsLAKntaDfdo9QXaMakChmIIkHzeuh6L4h+2PcafQB7D7uit7ATEKJrMCEnW4A2lm8az1dNHkBhEDdwi9/5v+A1+beVy8FX4L2eDJXjypmsNqFZ9eoKKPzTR8XJxJ80+Ki/e0/32vW6Qn3LjsunA1VbzRN5Ssu0Ky2Xb/NVPoKr0Z5YZ8fpNvvOlc4gSHovXDihIn/npuM1QyPyd6L7VUbI1vfmesF1K6j7jpceg/KARuBdS4Fis4sATBuMj9M+97pjfn+W2rVyHOJ3QNUSObdyLB/BpYcUmU6OX2wQ3Pnrr1+pr6H4Pzyf8Yu5pn9MAlprfQZMUB6n++V7f/wH8Xpe+qod8tGHh5k9o/AWXPE69oC9OB7aba1TQGScSHdrr08ds/SXWi+q48gq8lsEXVOCKEpEyLj6RQRMV3mGEMNvkFGVywXbaTT4E/LO0InZ1LCKwfT6r6hh/BxorUFXE1SP+2c1Z4il8lWkzpbWIG+/a96rFWjSroq0AQQKSCv/oZSnDn7wnElHwbzh8YeFeNpgq6GISvK51Yp5dh5nM/O5+VHUBetRJcA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/psi: commit message omits psi_cgroup_free() reordering in
  cgroup.c
--

commit 9869c791c0e7e618161b35de37265825a4fc2f5d
Author: Roman Gushchin <roman.gushchin@linux.dev>

> sched/psi: add a tracepoint to psi_avgs_work()
>
> Add a bare tracepoint to psi_avgs_work() to allow BPF programs to
> monitor memory pressure.
>
> Add include/trace/events/psi.h to the PSI entry in MAINTAINERS.
>
> Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
> Co-developed-by: Ben Gardon <bgardon@google.com>
> Signed-off-by: Ben Gardon <bgardon@google.com>

[Severity: Low]
Should the commit message mention the teardown reordering in
kernel/cgroup/cgroup.c?

css_free_rwork_fn() moves psi_cgroup_free(cgrp) before
cgroup_put(cgroup_parent(cgrp)) so psi_avgs_work() probes cannot see a
freed parent->psi via group->parent while the parent is freed on another
CPU.

Documenting this cgroup lifetime change in the commit message would help
reviewers and anyone bisecting or backporting the patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D25

