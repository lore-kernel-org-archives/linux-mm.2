Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAC3D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgaDtwTg
Received: by kanga.kvack.org (Postfix)
	id DFDB16B05C7; Thu, 17 Dec 2026 02:09:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D86F76B05C8; Thu, 17 Dec 2026 02:09:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4EE56B05C9; Thu, 17 Dec 2026 02:09:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9EDE16B05C7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:09:42 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 38CF3A781A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:09:42 +0000 (UTC)
X-FDA: 85552599804.02.8E7FA3A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 93A8F4000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:09:40 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DgaDtwTg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797491380;
	b=8jWOubgW+CavtnqGWn5nb7eVseEj+wHTo3gEyoL47TNbr8/Alv2Dm3Vo+DSEuAvXFSXNIi
	+/lEPxE/8ylw26kd3/aOpmgGCwbrD/PquXqZ6VaLxeFshEbtUrsETjB9Sq2PRLVex3p0g7
	+mraK6Mj6O7mZMQyeUKg/+yP3F2hotw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797491380;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HcuTaohJ7OrHDZpk/IEgaQ2fYyiI0pX1bb4tHwrATAo=;
	b=ENjjsO0lQ+xQWE8XLT+xrwJEW8UhcmRU+jJ2SEjBfwqcXPzRH2k1LsOs8OduxrolMU6P/9
	v/H7t8F8NdHxfLfEui1R+E1tSu1j5kN3QD6V+qRq9nOwBxoeXZtrKeFx+DxQPVUvpElL+5
	CU/DQg7R8fySFJM2U0rb2JjwuaHFwQ4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DgaDtwTg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 162E260CE6;
	Thu, 17 Dec 2026 07:09:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B351F00936;
	Thu, 17 Dec 2026 07:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491379;
	bh=HcuTaohJ7OrHDZpk/IEgaQ2fYyiI0pX1bb4tHwrATAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgaDtwTgjQv8uvzi1VQQ2C70WPBTIgbNytM2cXstG6WEKEoFPdAr4fGgBe4JLoQOo
	 WiIMZEMMZHjJc7XY5ZDjzfrfsQMiXVm2VO+kuCvhvNnSZVRqDBhOcVcumCRr44v0Rr
	 M+nj5Eu/geT28h3fPVeekyrc6A2V46qcXfXz1LT0VXxJpft9Zwu5/7DUC3JZxefQrf
	 BolI+lbdce9WJNiS10j0jFVdkNj4Dx4aii17cQCG2rj76KsaLnFermmEyT5rXbKBlp
	 GFPkjovK4Lp2IuXCHANXR5kHNJRpYYmuAOpG/U7XdxoqMc2B19LHCUAnCoPKl49T4E
	 80liZcZIcVdGw==
Message-ID: <sashiko-outbox-274661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 4/6] selftests/bpf: add a prog_tests
 runner for memcg_ops_lockholder
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "John Fastabend" <john.fastabend@gmail.com>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "JP
 Kobryn" <jp.kobryn@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, davem@davemloft.net, "Jakub Kicinski" <kuba@kernel.org>, "Jesper
 Dangaard Brouer" <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "KP
 Singh" <kpsingh@kernel.org>, "Tao Chen" <chen.dylane@linux.dev>, "Mykyta
 Yatsenko" <yatsenko@meta.com>, "Leon Hwang" <leon.hwang@linux.dev>, "Anton
 Protopopov" <a.s.protopopov@gmail.com>, "Amery Hung" <ameryhung@gmail.com>, "Tobias
 Klauser" <tklauser@distanz.ch>, "Eyal Birger" <eyal.birger@gmail.com>, "Rong
 Tao" <rongtao@cestc.cn>, "Hao Luo" <haoluo@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Jeff Xu" <jeffxu@chromium.org>, mkoutny@suse.com, "Jan
 Hendrik Farr" <kernel@jfarr.cc>, "Christian Brauner" <brauner@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Brian Gerst" <brgerst@gmail.com>, "Masahiro
 Yamada" <masahiroy@kernel.org>, "Willem de Bruijn" <willemb@google.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Paul Chaignon" <paul.chaignon@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Geliang Tang" <geliang@kernel.org>, bpf@vger.kernel.org, linux-mm@kvack.org
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <58259e8c149d4128232d73fdced3a1f9899de2d3.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <58259e8c149d4128232d73fdced3a1f9899de2d3.1797488932.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:09:36 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: i958f7783uo1tk8jz1hahpro3b96xtej
X-Rspamd-Queue-Id: 93A8F4000A
X-HE-Tag: 1797491380-812122
X-HE-Meta: U2FsdGVkX197q94HoPPQfZgIM09hQx33/sGTnonvBJO98QXp3ZVcMfakCRVxj1pwasGY3mCdvgmro1VqV35l7XG/+sLlcfvxWdlm0paiooCJqhhc40FMJbNRollXwGJhY/JZDUznI/2GpAHMcvO08rhDcSTkKoq9y8QhLxxHt4f7nX8O0XzQjPl53mC4/WY7AXpGW9IUjfW7XxyoNdZbrFkjAF/wiX1tWwwrUAOImsR4jHbd2V1IFC8ym4D/Ex9ZNjdv5jS9X5qc6chh1hyLskEwVbAgUhHTdLNwSTbiI32mvACcRE+rLcNMzNXRy0lk28uVemXLOzp2Gc8ayGm14wl00ZcZy6Rmpvr1oDUQ4ujLAyaB4wXn+odVhIot88Hx1ap4P+aOhbJSRV3eBaadJHbZxNrCIzVGE/Dw/L+drT3gRpr1zQpcvOrB/FRYovpqqgultncS8fWpCvtKLrsEcyQX+Ycu3j35nVyIU5e9cd9/vqHZLyOfYKQxJmKPkGmB8k8MZMNe4ZgzlOO77KqTfhavSVzw9tIx6i0Mw2DUhKvnPzlbP+IGZSqDMq84FxGeLGLOiM41wDFHF+zbPUyW4yrx7+GAiu/otWwX1U7bm6Ejwd4kqkpvPD9qUWWXBMRUmILm1bTfjP6MqmVE4Wi3Ni8ptCSxPEjS1ZiGUxul6hNYe02q2Ki9BItz/Zfelh5g9ej5jH/YZ2vyftXduGoCWtMLuAe/Ke4oA1zfGzEHXvvd2BVdSyJwuAs0b9Lvy2uKTq9dOQCAqBXCScab6fEayGV8rtpKfY+XW8yPlY9M6w5ZrDeIvzM3v2nR2kO1acLqaZ378/Xp1XcrM6hWa+IbIZOAOwIWzlvm0RpKKMqw6WIrqxmFbHfdUqNDdgfR+xU9pGlYN7H4z74TWqiUiTDqeicOje3PuBw5XG+6/lEy9cnorm9TNwZks6PGC5+7Az5RYHxh5RlE3cd3KK3D2MF
 zYB/p/sj
 obJe2dc1JQOXBxI6VH/IX5IbQyQ3j5wevnnTTvY34wBWpKbcnGB5WnMVKeWROREaf1b6e7YU6++v7sLP1tBnkSKY6Ku0hKA/KO5YIXqBRKRYijLhnM4zec0pRsWb9mVeRs4CQQVCVb7JcyDRZyw1JFVGcMjpbjslbblq/MDHZCsE8YtdNc47tYarCpgHbOO8UGZSNpCpc7q8Gi5wnv/XOPwL0Nn4kBeary7I758sd5rR71ezEYTSHWYV8gd39tAl8a42I5CALHVObzzoFWyzoaSMqcNSv2em7sk2nwsorxtu1ZTO4eYgcD8qskcyM4g53b3D8M9A016OqwPSjqb9Zt7ggLIuU5lSJr7WlRemEuyUXaDgk0gcRz/0z2QMFFMM+BuSqo02JILvxMfoKmPCeATo/gt/Ij1+a1CGxV3HTNRpm1TFFdE7JjF7kZiLrIXVPVPXqJAvApvjVw/elz52Vqk20bPksN3cM9O6CvWlkFisuSKI+0Z0RyI0P4+8aQTWiarvkDvp5BPeLkm0fQvsW0DrJ15PN26OfjV9noHWrtjR4rJR/5mQdWDoayBUy+n+ZcEPYvNsYuazOniXa1p4gfaZvA9gFYaUyMiC5x98XcZfZrL8dZGRglpVa1Ji4eQw1egCAvayiZ3MMjUBXWUUzsXFv83EVlSpCfb5NCzeXH9dWvVGzR0JidtJ7Zz392VdspivRMOekb8VUBH8xEEPhh/bRxTXkdwbzrCxseZIy2wodnF35DChslRlBK6ifumbWqFh7bURcNd849vu8vyPbQbbTlrJkqRxaQ2/G9UGdseT3rVsY8DBc3UGrFufkL4XpkJPD/Crwqx+k8bPhHVUbMb0MzPpiJ7ABUQ0iowj3EJxXm/4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] selftests/bpf: hardcoded 4K page sizing in breach_and_churn()
  fails on 64K
- [Medium] selftests/bpf: unpinned anonymous overage swapped out in
  breach_and_churn()
- [Medium] selftests/bpf: hook attachment order race in
  test_memcg_ops_lockholder()
- [Medium] bpf: parallel test_memcg_ops_lockholder() races with global
  rwsem hooks
- [Low] selftests/bpf: missing inotify skip handling and
  CONFIG_INOTIFY_USER config
- [Low] selftests/bpf: memory.high reset before report_cgroup() and
  signal omitted
- [Low] selftests/bpf: child stderr lost under test_progs stdio hijack
  and _exit()
- [Low] bpf: race on .bss reads before link detach in
  test_memcg_ops_lockholder()
- [Low] bpf: parent stays in over-high cgroup in
  test_memcg_ops_lockholder()
--

commit 91a89e9a20e2b65b238cc320b192c19d02cdd57d
Author: Hui Zhu <zhuhui@kylinos.cn>

selftests/bpf: add a prog_tests runner for memcg_ops_lockholder

This commit adds a BPF prog_tests runner that puts a cgroup over
memory.high, triggers fsnotify charges from the kernfs notify worker while
holding cgroupfs locks, and verifies that the memcg_ops_lockholder policy
defers inline enforcement.

> diff --git a/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.=
c b/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c
> new file mode 100644
> index 0000000000000..4fdf2294f44c4
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c

[ ... ]

> +#define MEM_HIGH	"1M"
> +#define OVERAGE_SZ	(8UL << 20)
> +#define RETOUCH_SZ	(2UL << 20)
> +#define NR_WATCHES	64

[Severity: Medium]
Will these hardcoded 4K-based sizes cause the test to time out and fail on
64K-page kernels?

MEMCG_CHARGE_BATCH is 64 pages (4 MiB on 64K pages), so faulting RETOUCH_SZ
(32 pages) only triggers a single try_charge_memcg() stock miss and leaves
current->memcg_nr_pages_over_high at 64, which does not exceed
MEMCG_CHARGE_BATCH.  Likewise, __obj_cgroup_charge() rounds each obj_stock
miss up to PAGE_SIZE (64 KiB), so 64 inotify watches (~9 KiB per
notification) cannot drain the per-cpu obj_stock to reach a second
try_charge_memcg() miss.  As a result, bpf_memcg_high_defer() is never
invoked and the parent polls for 20 seconds before failing on deferrals.
Scaling the sizes with sysconf(_SC_PAGESIZE) would avoid this.

[ ... ]

> +	for (i =3D 0; i < NR_WATCHES; i++) {
> +		fd =3D inotify_init1(IN_NONBLOCK);
> +		if (fd < 0)
> +			break;
> +		for (j =3D 0; j < ARRAY_SIZE(files); j++) {
> +			if (inotify_add_watch(fd, files[j], IN_MODIFY) >=3D 0)
> +				continue;
> +			fprintf(stderr, "child: watch %s: %s\n", files[j],
> +				strerror(errno));
> +			return -1;
> +		}
> +		/* Left open on purpose: the fds die with this task. */
> +	}
> +
> +	if (i < MIN_WATCHES) {
> +		fprintf(stderr, "child: only %d inotify instances: %s\n", i,
> +			strerror(errno));
> +		return -1;
> +	}

[Severity: Low]
Should inotify_init1() failing with ENOSYS or EMFILE skip the test instead
of failing it?

When CONFIG_INOTIFY_USER is disabled or fs.inotify.max_user_instances
leaves fewer than MIN_WATCHES instances available, watch_memory_events()
returns -1, the child calls _exit(1), and the parent fails on
ASSERT_GT(skel->bss->deferrals, 0ULL, "deferrals") without checking for a
skip exit code.  Using a dedicated exit code to call test__skip() with a
reason string would match kselftest policy, and CONFIG_INOTIFY_USER=3Dy
should also be added to tools/testing/selftests/bpf/config.

[ ... ]

> +	if (fchdir(cgfd)) {
> +		fprintf(stderr, "child: fchdir: %s\n", strerror(errno));
> +		_exit(1);
> +	}

[Severity: Low]
Are these child fprintf(stderr, ...) diagnostics lost under test_progs?

In default and parallel (-j) runs, test_progs redirects stdout and stderr
via open_memstream() to a parent-owned in-memory buffer.  After fork(), the
child writes to its private copy-on-write buffer and exits with _exit(1)
without flushing, so every error message in watch_memory_events() and
breach_and_churn() is silently discarded and all failure paths collapse to
exit status 1.

[ ... ]

> +	mem =3D mmap(NULL, OVERAGE_SZ, PROT_READ | PROT_WRITE,
> +		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +	if (mem =3D=3D MAP_FAILED) {
> +		fprintf(stderr, "child: mmap: %s\n", strerror(errno));
> +		_exit(1);
> +	}
> +	memset(mem, 0xa5, OVERAGE_SZ);
> +
> +	/*
> +	 * The helpers name the workdir after the pid of the test, so from a
> +	 * child it takes the _parent() variant to find the same one.
> +	 */
> +	if (write_cgroup_file_parent(CGROUP_PATH, "memory.high", MEM_HIGH)) {
> +		fprintf(stderr, "child: cannot set memory.high\n");
> +		_exit(1);
> +	}

[Severity: Medium]
Can this anonymous overage be swapped out when swap is enabled on the host?

Neither memory.swap.max is set to 0 nor are the pages pinned with mlock().
When memory.high is lowered to 1M, memory_high_write() synchronously calls
try_to_free_mem_cgroup_pages() with MEMCG_RECLAIM_MAY_SWAP, swapping out
the anonymous pages down to memory.high, and reclaim_high() does the same
after the retouch.  Once memory.current drops below memory.high,
kernfs_notify_workfn() never sees an over-high breach and the test times
out after 20 seconds with zero deferrals.

[ ... ]

> +void test_memcg_ops_lockholder(void)

[Severity: Medium]
Should this be serial_test_memcg_ops_lockholder() instead of a parallel
test?

Under test_progs -j, this test attaches nine global rw_semaphore
fentry/fexit trampolines and an unscoped
fentry/__mem_cgroup_handle_over_high hook (over_high_enter) while ops_link
only covers CGROUP_PATH.  Concurrent workers touching cgroupfs can hit the
attach window and leak per-task lock depth, or trigger over_high_enter()
from another cgroup and increment violations, causing flaky failures as
well as system-wide rw_semaphore trampoline overhead across parallel
workers.

[ ... ]

> +	cgfd =3D test__join_cgroup(CGROUP_PATH);
> +	if (!ASSERT_GE(cgfd, 0, "join_cgroup"))
> +		return;

[Severity: Low]
Does keeping the parent test_progs process inside CGROUP_PATH expose it to
the same 2-second memory.high throttle?

After fork(), copy-on-write faults or allocations during polling and
teardown (such as write_cgroup_file() resetting memory.high to max) charge
CGROUP_PATH while it is over its 1M limit, sending the parent into
__mem_cgroup_handle_over_high() for up to MEMCG_MAX_HIGH_DELAY_JIFFIES.
Creating the cgroup with create_and_get_cgroup() and moving only the child
into it, as serial_test_arena_memcg() does, would keep the parent out of
the throttled cgroup.

[ ... ]

> +	/* The hooks and the syscall program: only the hooks get attached. */
> +	bpf_object__for_each_program(prog, skel->obj) {
> +		if (bpf_program__type(prog) !=3D BPF_PROG_TYPE_TRACING)
> +			continue;
> +
> +		if (!ASSERT_LT(nr_links, MAX_LINKS, "nr_links"))
> +			goto done;
> +
> +		links[nr_links] =3D bpf_program__attach(prog);
> +		if (!ASSERT_OK_PTR(links[nr_links], bpf_program__name(prog)))
> +			goto done;
> +		nr_links++;
> +	}
> +
> +	ops_link =3D bpf_map__attach_cgroup_opts(skel->maps.kernfs_lockholder,
> +					       cgfd, NULL);
> +	if (!ASSERT_OK_PTR(ops_link, "attach_ops"))
> +		goto done;

[Severity: Medium]
Can attaching the tracing hooks in ELF section order leak per-task lock
depth and trigger spurious violations or false deferrals?

In progs/memcg_ops_lockholder.c, the seven fexit/down_* hooks precede
fentry/up_read, fentry/up_write, and over_high_enter.  Because each
bpf_program__attach() is a separate syscall, another task can acquire and
release a tracked kernfs rwsem in the gap between attaching down_* and
up_*:

CPU0 (test_progs)                  CPU1 (concurrent task)
bpf_program__attach(down_*)
                                   down_read(kernfs_rwsem)
                                     note_acquire() -> st->depth =3D 1
                                   up_read(kernfs_rwsem)
                                     (up_read_enter not attached yet)
bpf_program__attach(up_*)
                                   __mem_cgroup_handle_over_high()
                                     over_high_enter()  <-- st->depth > 0

That task permanently keeps st->depth > 0 even without holding any lock,
which causes either spurious violations or false deferrals.  Attaching
up_read_enter and up_write_enter before the down_* hooks avoids this since
note_release() already ignores unmatched releases.  Similarly,
over_high_enter is attached before ops_link, so global violation counting
starts before the deferral policy is active; attaching ops_link before
over_high_enter closes that window.

[ ... ]

> +	write_cgroup_file(CGROUP_PATH, "memory.high", "max");
> +
> +	if (!ASSERT_GT(skel->bss->deferrals, 0ULL, "deferrals")) {
> +		report_cgroup(status, exited && WIFEXITED(status));

[Severity: Low]
Does resetting memory.high to max here defeat the diagnostic in
report_cgroup()?

report_cgroup() reads memory.high to show whether pressure was active, so
calling write_cgroup_file() first makes it always print memory.high=3Dmax.
Also, passing exited && WIFEXITED(status) drops the termination signal if
the child died unexpectedly with WIFSIGNALED(status).

[ ... ]

> +	/* A holder that reached inline enforcement means the policy failed. */
> +	ASSERT_EQ(skel->bss->violations, 0ULL, "violations");
> +	/* An untracked holder would have passed for the wrong reason. */
> +	ASSERT_EQ(skel->bss->mark_failures, 0ULL, "mark_failures");
> +
> +done:
> +	bpf_link__destroy(ops_link);
> +	for (i =3D 0; i < nr_links; i++)
> +		bpf_link__destroy(links[i]);

[Severity: Low]
Should the tracing links be detached before asserting violations and
mark_failures?

The polling loop exits on the first deferral while kernfs_notify_workfn()
may still be delivering inotify events and updating the .bss counters via
__sync_fetch_and_add(), so checking violations and mark_failures before
destroying links[] (and destroying ops_link before links[]) can miss late
updates or race with active hooks.  The plain non-atomic load of
skel->bss->deferrals in the polling loop also races with those concurrent
kernel atomics, since bpftool strips qualifiers from .bss skeleton fields;
using __atomic_load_n() while polling and detaching the tracing links
before ops_link and the final assertions would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D4

