Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DF90606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex5tJMhB
Received: by kanga.kvack.org (Postfix)
	id 661826B05B1; Wed,  9 Dec 2026 13:59:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 638EC6B05B6; Wed,  9 Dec 2026 13:59:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54E416B05BE; Wed,  9 Dec 2026 13:59:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2C566B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:59:40 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 82FB880317
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:59:40 +0000 (UTC)
X-FDA: 85525358520.21.6E98173
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id B780F18000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:59:38 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ex5tJMhB;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842778;
	b=iyZsWtpS2wobpJHr4x+8HmPkcm6h0spheB/Ayoc8E/UG2W8TJpesLojPTi7JrshGg/v6y8
	tIpd+jts2SX2QKgMb1r2Lz1h5k5rexFJBMVCUlWcZcScnsDySPDkK7UGGGQnudyfRX/gSV
	pCjkcxvaI746amLgX+VanJaPIVtFTeM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842778;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=11SaqtkYqwwPEAOed7BgkqlI/e/kjHJ15YCmTQVylVM=;
	b=EIagZZpzsLVD+SS0WGC784UKkcRPcID8H76Kx1gQgbHA8s/Nad2BuOJ2T8+c3KlDdbedoO
	qw0XTJGWocf9adI66lRbgEY4fRVf3GBunyddh7kpFIQ0e5qTtYxE8pWqJ+5f6N0C2r4Xos
	15EZXr+yX0/vjxIfPtyEez14bgu+cR8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ex5tJMhB;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4E3D360E5C;
	Wed,  9 Dec 2026 18:59:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578F21F00936;
	Wed,  9 Dec 2026 18:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842778;
	bh=11SaqtkYqwwPEAOed7BgkqlI/e/kjHJ15YCmTQVylVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ex5tJMhBL1ODc7iI/DqFjb8dSL+H6MSHCemrgoB6HrTFN2jXzTIVI0j01phCDCROO
	 R+UZT+es58u+Og/bwLDSXakOeL82npaw2lrHqXUWoC1xYQjsRUpDyBbIAQhCPhKYfk
	 1cTSroob9VWGd/bDasQWXDEAdZ0UcupegzVaglOBGqmnjsbX7AB2n/8+MmmtmAtyYq
	 kDm4yb3cJlahpB2DM7/Vyx9E0+46mvBYBVHAqTd7eSREibo2n+yDEpHyo5S+QT5/LM
	 +Zcl6/FjjsmYTiOorUe5j0yHh6/zb/hSlR7ygyr33WXGlFpdJibvq6abTQfTRQnmk1
	 xxEuFORRXxhqA==
Message-ID: <sashiko-outbox-259408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 12/13] selftests/bpf: Add systemd-oomd style
 OOM policy test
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
In-Reply-To: <20261209183232.2129429-13-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-13-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:59:34 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: B780F18000F
X-Rspamd-Server: rspam03
X-Stat-Signature: kenftrg44jxfiw5gch5mz14zs3ooq7af
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796842778-628607
X-HE-Meta: U2FsdGVkX18ECBYA7vEkZdCqoeuqnwWLSYO75XWi8rGkN5Uc4tphX+Kzq4x9WGGtcvD6y1cfIBi4iX4V2HIA0pcBpE+6NC8yNkBYUwbYsVF38inHswPa+M90ktttPRYeW6LeneYze1AIgghdze6ABRxSIpHi6sxcpyMYEsoDo8FQvF74k/i4AaA53leFOveyYh9v5i665EvxhbjieULM+44uDrpBe0IOhmXb9VgszO9gtclepJSWhgyqmzWAIQ3heRz3ZCJfZKBpajunT6EAVy4Erhy6x7ikhtGyCvTitPMdokyByLy53g9j0KKY9KFtLy+EE+tmSIJOE/Uv4C+3OJOVUhFouA3Q36ToF1ubrw0voK/Irt2vVHSNtBBeA36zSJ/oIPM117VK3+8IDxKCSQUom04909mkfzFfAkoW12FWoj6dqtj71qcAxDOohaplmoGv/lHCcmmdwpzUcHlIybzl9GZbQE/TnHyTiymFmVFojrX6etafOcfV2lgAM9eUNZGjFwBk1ct4UCsBl4GLZFOua1JRuvaFrYugcOJ2H9Y92ncGYsJCIEv23jwBK4LMUrwYqb5XRuLZrvOj89Z77Bx5M3hRAAQv9qKJymGvcwJL60XzooX6jj7fuaIVaxU6K532anyLFv6UnNdoR/reYJ1KAJYlQ/0+4xBXDei8/B6e8sAVftMzI4V00xrwvhUrZSty9NOK6qKDrmH+/cgjoAdCcErsK/Fn1kXiS7IpGZWz2wvx7fs2oyYCZIifXFjlMYg72yImctmI8IpOCazycU3dqBrdshdyv+FefRmnToQKm5f7qD92DSX3C1kuv9cIVG+aWT0WA7UTLoEQ6Zv8MAbRGSJ36CvJ+E+GIJx4ZqtvJ1KHFoQkSe+WKTJH6zffdYS2cB3VijERh+ZsSJWtvl2464u6+k8HntVrbbNI/bzVNaQeyvYlplukaw+DYbavj+AcEplS9Ey4/ogj33h
 8XFPV2g5
 E+ozUocsVAv7vJCDeRkpBk4TZ1vDD85U3aHDltDNQVfoL3bFEEC/tDhqyAbGiu0IbYdEfmMI9BM6o7V71Za0MpEsuHTsPoD7ELwaCg7ABRM6gAH8CbDunKAc6oeRkMSte3icvjAcf/bLHo2hYdjFiYFaP94adQAyM2y0fLsyRwrhXufIchbhyMikdi2tlT+4ZPOjThdO5RO6nDJQGv3oaCGagWoszuSyKP5HnvwZK8PwYBmdyEIbhy+ikdqN66uKargo+FJ/C4hchmreiRQKH2mEnXVjC07qcIdxD4Ig7hddYp0q0QGRPy/4xrGbbhlbGQVjbL6I78nVsRP9mYzT9E1CGgTpcPTPq0AaToDp0XA5qh90muYhDv/tL2bNz/Dhs1wbPR4WNFzl/kV3HkSHmKUrCqmsPQ1nCQXOxv2V+sNVBu6r/E8ekb5K7fk8es5i+tfAbuadq0/h2blW1K8HPo7iG4//mndrYqlJQQN4K0hB5I2o6Ls5dvTUFnOKSrQdsu03uHQePowucV135UbUfHeCfivPFJ/QGnwEsFB0DyADYLr6zourhMAPzbrLXX1x4nG+MM+lcRNSA1c8lWInJPi/HAmLRP680lhn1KenObUyHYrympJZ0Bm2v84ZAZjDiPeYE7lrsraMx963b5h35cAY9a5kM2yYlMEDY/dn4HxXgdB4emFHnjqD4fSLmHYoJpR3AVb93pk6FiXa+dvmpRPLmCburKOu6twxo7p8QmyVPTdywqKsOC5wdeCOSNWKZMtLZP2iEauyu47arHzKCk1/20xbfiY/466iw9YhcMCuRAorgvmTmy7ud+RIKTu8on4HVJKlV0/7s7DwJsf6F4abSKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] bpf: oomd_detach_locked() detaches root cgroup BPF link
  asynchronously
- [Medium] bpf: load_oomd_skel() races on calling process fd table
  during sysfs enable
- [Medium] selftests/bpf: unbounded waitpid() in run_builtin_oomd_test()
  can hang runner
- [Low] selftests/bpf: commit message omits builtin_oomd test and config
  changes
- [Low] selftests/bpf: reaped worker PID not cleared in
  run_and_wait_for_oom()
- [Low] selftests/bpf: duplicate CONFIG_BPF_PRELOAD=3Dy across arch config
  fragments
- [Low] selftests/bpf: silent test__skip() on open() error in
  run_builtin_oomd_test()
--

commit 4c194ecede70113a63832dd2ad309441f401f792
Author: Roman Gushchin <roman.gushchin@linux.dev>

> selftests/bpf: Add systemd-oomd style OOM policy test
>
> Add a BPF OOM policy example that mirrors the core candidate selection
> rules used by systemd-oomd.
>
> The policy treats leaf cgroups and memory.oom.group cgroups as candidates.
> User-space ManagedOOMPreference-style inputs, are supplied through a cgro=
up-id
> keyed map. The policy excludes "omit" candidates, demotes "avoid" candida=
tes,
> and ranks the rest by memory.stat pgscan delta with memory.current as the=
 tie
> breaker.
>
> The selftest:
> 1. builds a small systemd-like hierarchy with various types of memory hol=
ders:
>   a. omitted
>   b. avoided
>   c. normal
>   d. oom_score_adj=3D-1000
> 2. attaches the policy through cgroup struct_ops
> 3. forces a memcg OOM
> 4. verifies that the selected cgroup, selected task, skipped-candidate
>    accounting, and BPF OOM status match expectations.
>
> Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
> Signed-off-by: Ben Gardon <bgardon@google.com>

[Severity: Low]
Should the commit message also describe the builtin_oomd subtest, the reuse
of kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c, and enabling
CONFIG_BPF_PRELOAD and CONFIG_BPF_PRELOAD_OOMD in tools/testing/selftests/b=
pf/config?
Those changes are currently mentioned only in the v4 -> v5 changelog below
the --- separator, which is stripped when the patch is applied.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests=
/bpf/config
> index ce0db4be4d260..b388dfd77fb5d 100644
> --- a/tools/testing/selftests/bpf/config
> +++ b/tools/testing/selftests/bpf/config
> @@ -143,3 +143,5 @@ CONFIG_SMC_HS_CTRL_BPF=3Dy
>  CONFIG_DIBS=3Dy
>  CONFIG_DIBS_LO=3Dy
>  CONFIG_PM_WAKELOCKS=3Dy
> +CONFIG_BPF_PRELOAD=3Dy
> +CONFIG_BPF_PRELOAD_OOMD=3Dy

[Severity: Low]
CONFIG_BPF_PRELOAD=3Dy is already set in all five architecture-specific
fragments (config.x86_64, config.aarch64, config.ppc64el, config.riscv64,
and config.s390x).  Adding it here causes Kconfig override warnings when
vmtest.sh concatenates the fragments; should the duplicate entries be
removed from the config.<arch> files?

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd.c b/tools/t=
esting/selftests/bpf/prog_tests/test_oomd.c
> new file mode 100644
> index 0000000000000..ccff4fcb3d630
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd.c

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(cgroups); i++) {
> +		if (cgroups[i].worker.pid > 0) {
> +			if (!ASSERT_EQ(waitpid(cgroups[i].worker.pid, &status,
> +					       WNOHANG),
> +				       0, "non-target task survived"))
> +				return -1;
> +		}
> +	}

[Severity: Low]
If a non-target worker exited early, does waitpid(..., WNOHANG) reap it
without clearing cgroups[i].worker.pid?

On return, cleanup_workers() -> memory_holder_cleanup() calls
kill(w->pid, SIGKILL) whenever w->pid > 0, which can signal an unrelated
process if the PID is reused while test_progs runs as root.  Saving the
waitpid() return value and resetting worker.pid =3D -1 when reaped (as
test_oom.c does) avoids this.

[ ... ]

> +	fd =3D open(param, O_RDONLY);
> +	if (fd < 0) {
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
Should this log a reason before calling test__skip() and restrict skipping
to errno =3D=3D ENOENT?  test__skip() emits no diagnostic text on its own, =
and
skipping on any open() failure masks unexpected errors such as EACCES when
the sysfs parameter exists.

[ ... ]

> +	if (!ASSERT_OK(write_sysfs_param(param, "1"), "enable_builtin"))
> +		return;

[Severity: Medium]
Can enabling the built-in policy via sysfs race on current->files when the
writer shares its file descriptor table with another thread?

Writing "1" invokes oomd_enabled_set() -> oomd_enable_locked() ->
load_oomd_skel() in kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
directly in the calling userspace process's context:

CPU0 (sysfs writer)               CPU1 (sibling thread, CLONE_FILES)
oomd_enabled_set()
  load_oomd_skel()
    oomd_bpf__open_and_load()
      /* installs fds in current->files */
                                  dup2(other_map_fd, skel_fd)
    bpf_map_get(skel_fd)          <-- captures substituted map
    close_fd(skel_fd)             <-- closes sibling's fd

Because load_oomd_skel() looks up the temporary skeleton fds by numeric fd
and later closes them via close_and_clear_fd() -> close_fd(), a concurrent
thread sharing current->files can substitute a different BPF map into
oomd_ops_map, oomd_policies_map, or oomd_decisions_map, or have an
unrelated fd closed out from under it.

[ ... ]

> +	target_pid =3D target->worker.pid;
> +	if (!ASSERT_OK(memory_holder_start(&trigger->worker), "trigger_oom"))
> +		goto cleanup;
> +
> +	if (!ASSERT_EQ(waitpid(target_pid, &status, 0), target_pid, "wait_built=
in_target"))
> +		goto cleanup;

[Severity: Medium]
Can this waitpid() block forever if OOM kills a worker other than batch-a?

In run_builtin_oomd_test(), target points to cgroups[4] (batch-a.service),
which is spawned with expect_terminated =3D false and sits in
for (;;) sleep(1000) in memory_holder_spawn() once baseline allocation
completes.  If a regression causes the built-in policy or kernel OOM
fallback to kill batch-b (or any other worker), trigger dies or exits after
allocating, memory pressure ends, and waitpid(target_pid, &status, 0) never
returns.  That hangs test_progs until an external timeout kills it and
skips cleanup, leaving the built-in policy enabled and bpffs mounted.

[ ... ]

> +	ASSERT_OK(write_sysfs_param(param, "0"), "disable_builtin");

[Severity: Medium]
Does disabling the built-in policy return while the root cgroup BPF link is
still attached?

Writing "0" calls oomd_enabled_set() -> oomd_detach_locked() in
kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c, which only calls
bpf_link_put(oomd_link) and clears oomd_link =3D NULL.  bpf_link_put() defe=
rs
actual detachment (bpf_link_free() -> cgroup_struct_ops_link_dealloc()) to
system_wq:

CPU0 (sysfs writer)               kworker (system_wq)
oomd_enabled_set("0")
  oomd_detach_locked()
    bpf_link_put(oomd_link)
      schedule_work(&link->work)
    oomd_link =3D NULL
/* returns success */
next OOM or re-enable             <-- old link still attached
                                  bpf_link_put_deferred()
                                    cgroup_struct_ops_link_dealloc()

OOM events right after disabling (including later OOM tests in test_progs)
can still invoke the disabled built-in policy, and quickly re-enabling can
attach a duplicate link while the previous one is still active.  Calling
oomd_link->ops->detach(oomd_link) under oomd_lock before
bpf_link_put(oomd_link) detaches the link synchronously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D12

