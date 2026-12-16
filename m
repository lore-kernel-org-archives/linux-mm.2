Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A0FC606A32C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 03:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdMNr5wt
Received: by kanga.kvack.org (Postfix)
	id AEC3F6B00EF; Tue, 15 Dec 2026 22:55:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A94EE6B05B1; Tue, 15 Dec 2026 22:55:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 983AE6B05B2; Tue, 15 Dec 2026 22:55:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6C2B96B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:55:30 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E1951140890
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:55:29 +0000 (UTC)
X-FDA: 85548481578.17.7242A94
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 41A754000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:55:28 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EdMNr5wt;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797393328;
	b=6ClEa7C57Sq6BEwrtX6nhq7A+PmkkeEeYIzz4HkqAw/+KB/39spr9QUu8inAs71RokuLF9
	4yQqBe21nxFVv5jtDrIwGgdGMFJS4vXvMr89Uz/gS2WvpnKEh0U6pfD3iYLUWfM5Fh+MJO
	wjSdWzErjB52EojPeuBldHVJ0ywtbYw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797393328;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NVzkKsJ2mOnD7YVTV6XzOp6gR2aildVkNpkj+0CBPTE=;
	b=Uj/c2nJCG76GopG6ccRzFeOtH/lZO1gDgcbDhkZNZIXVrcQH5vXL19p5oxqnG9Nq+lkZZH
	OxP27130ZisNREQww4z9yAgOOvC2pLALTSidmA30+OBY74nv5lO1CHyPwIfND3Rk4lhgvP
	pToUMjLI92pXcBoOyOfL+sSkKJOs4iw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EdMNr5wt;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D055761EDA;
	Wed, 16 Dec 2026 03:55:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316FA1F00936;
	Wed, 16 Dec 2026 03:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393326;
	bh=NVzkKsJ2mOnD7YVTV6XzOp6gR2aildVkNpkj+0CBPTE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EdMNr5wt1nrHSwk+j9G7MgXSbvjuTRnOzlzLZq/Qw16Ofcc376PBO0M77IU5eaY5H
	 0apq/0pWJXyPCenznozrRB3qRy78WJL6HKXdGdhk3KeeJnrgn7jZHu81dsxoDTg5eD
	 NS0pXgYFsnOpdunu9HnzcwPiKY92Ne9UfS3UOLwWXMGKajNO3mHCXWUKK/RFkb2cir
	 h7JLzhgX2hhv1Fe5qQVRHy8/LSYW55qnzSEDCvhIMDYpewOF26EwQxgNjkxAfo492N
	 w0FoDupANhGyQtGb0uVTPlg4vZAs+QdyAJomirlcy64d08UqVro4uMi32N4vU/wefk
	 ceF0U0J86jEcg==
Message-ID: <sashiko-outbox-272020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test uprobes and fork()
 with busy mmap_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SlAgS29icnluIChDcm93ZFN0cmlrZSk=?= <jp.kobryn@linux.dev>, bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com, peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: alexei.starovoitov@gmail.com, eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org, hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org, x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com, andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com, linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216034126.786115-5-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <20261216034126.786115-5-jp.kobryn@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 03:55:23 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 41A754000A
X-Rspam-User:
X-Stat-Signature: zacdmrpu3xtbzn7u1z667wmi3dyyj1ce
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797393328-449098
X-HE-Meta: U2FsdGVkX18ohC1DsCcqTSdgjY7k7JVe+nqEXkDmRy5beV29ekhJhQSeQYj13y/kLE8zwajCUopaJVFL41qkLzWXFkxzOVjNRQTLpa2l4b5qTLBMvKT2jTBI5s8HoPzIPBiD5lPA8CQ/WYsbAj2kHMDJbmxRTV8cIQkxktjLt1ncrUeTw2AT7e0QVUF8B9fEtL+8PPKVTu4g6Vokw8S0P5Wy8QoNLdaLLEazZdS49pKX57SGmquU4hj7360J9jImzI8mByfHx67HQe7sWLnUUxMm4e/u1b9sbz1JkikcxutfwKyie1BvdDFZO4f5jYofnipmo5Iqs+EXwCFTID6V1ZP0ZG5/7XQ2+gBwRrChS+iuewrQGGqN6UnCIaHk6/PTrECNbfAGmoU34HRKelKyLrG9ReIpMpobMMxA7AbUpS/VBJmOtwDXt7ja7gqFsTgtkj5O3ZADSBMGUiy9aVIUA26IyboEEwqBq5TiaXDPW0JAp3RYrlfmJXYcsU0rEK4xwBv4M2LdxRJc+MbXGHzYhDMuDmRNoJEHzjw7F6uIGBx0S3OM8Hqjf2XqduuZ9PKl3PJcHKTno4+f/KEqtnGEBv6bvALwC6CsFoYtm3/0OJwP8tTk9uiapy9Ly2G8d5zFKno4DIJ1uBfSWzeeKd8+8MQKTBnusUPdScx9pqYQRaLEMtx8HthgVC1XaSlWXAtUqV+6sdAKvIoEOydYWCk88w+X+olyaawVWxNlc6cIUYawqOq4fXKoFB6MYd+h90htUZM5KqFFeGs+iT3ajGDWMPyUIK5PUkwlUlDU03MFlqZw6XGWkMBB4DxmbaZvC2/jhSujxsp7Yn/fq4cOCg/tlUOHPxT5WO8F2AxaxhU3uctATFjUDhtbOf9XRdWsWXMJxfClPkRFGmrI7Uy2IurSc/xkcvdIqHNK71Twb/0IuaJua7f5D+SoGbJNjV4nlLHyE06aFeWg4XK/QdtrV10
 ghvdbjhj
 haCYhJVNwp8YklcpYZGTlT7YEO6Seno7XYNvJz3xCddfVh9mPr5tAakPSwpH4P9V1OIY24A7AlR+gJCRHg6XFmLlqE4ynTcG1yrFxCLFu0HFPpf5WyR2Rdp2lka0SmJcxbabWiHAVMubf0ZqKgU3tXHBl5Xc93lCeT/OmUa16I24GbOrzbcmQRADhWpP763RWptC/5pb9D1IoRrSGwXRyHJRHotl/KarA8KOPOU0gQUoGSbGL1Vqyq6HOP6+k92mz8u1S7ydiPwi08osB114xayIkkXsyyYuilt0V1qZ2RKVCYrNBfekbd5ccy53+IWZD2rv4j3k1o4CC34R9SJiwzE183j+PXynMr2rfs1pgtmOETxWaToxwezIAoY33NAaGVBX2YNkkoVEpn6kyk00au2ZFXzfZv/zb9C01rMEjVTv9/pbdSdYfnl+P5+uFQOWZBSVC9sIM9eazOhgkUwp9fnJwjJZ7Q4cpOaYwMamW+GxaRxqQzSWghcH8nKQGVKA7sm37pSIJTEsqO1JI8mKVQl6FIzMWOLECLTPpLtC8R7XZfo32IIU3iZo84hN9HxMdgT5ti71BGpyVI9s0k7mI80j5CdhI7w36/btShQYk9HOzeLrLccG64RFQglI9q0f3xRwsNlYMxK6Y7pthHZZfylBrXT3fvHtF9V/GuqeAzYSCfIjSBUliiYD3HNHDYP6/9UyZFyPOTYZ5qU2kNDQtPTVe9ofQnvz0lwqEwiqF84QBf2aObyIe6Kv1Cd3yFnuDLrj5DrHiWrxPkbPFbN8gMDrO7XBUzKR2QH/MGtYPlHuFjH1n9MOGurWFKo7BWvY1JMrl6PjeqkSipcOijU0/70KfAwTz5fJ0tXOV+blbp/kV8IBZljYHKDM5RtAcYAkVhX+1+YsXX0eeyRuF1xdjh+d5nNN5CQV/LRMtpVB+LrRRLEo38JmsLyjA1Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] selftests/bpf: detacher stall and fork deadlock in
  test_fork_inherit()
- [Medium] selftests/bpf: missing MADV_DONTNEED skews hold_ns in
  hold_mmap_lock()
- [Low] bpf: multi-line comment style violation in test_fork_inherit()
- [Low] selftests/bpf: 32-bit AREA_MAX and size overflow in
  hold_mmap_lock()
- [Low] selftests/bpf: unadjusted insn read in start_busy_process() and
  child()
- [Low] selftests/bpf: unchecked division by zero in hold_mmap_lock()
- [Low] selftests/bpf: ignored MADV_POPULATE_READ error in
  hold_mmap_lock()
- [Low] selftests/bpf: error paths set sh->ready bypassing
  start_busy_process() check
- [Low] selftests/bpf: uninitialized status read in test_fork_inherit()
- [Low] selftests/bpf: TOCTOU race in wait_for_hold() between in_hold
  and hold_seq
--

commit 12190e62c629386c790dd35be733eb9b270de961
Author: Alexei Starovoitov <ast@kernel.org>

selftests/bpf: Test uprobes and fork() with busy mmap_lock

This commit adds a serial BPF selftest exercising uprobe attach, detach,
and fork() behavior while a process holds its mmap_lock busy with
MADV_POPULATE_READ.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c b/to=
ols/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
> new file mode 100644
> index 0000000000000..b82f80d17e99a
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
> @@ -0,0 +1,575 @@

[ ... ]

> +#define AREA_MAX	(64UL << 30)
> +#define AREA_MIN	(64UL << 20)

[Severity: Low]
Will AREA_MAX overflow to 0 on 32-bit architectures?  64UL << 30 wraps
modulo 2^32 when unsigned long is 32 bits, causing mmap() in
hold_mmap_lock() to fail with EINVAL and breaking the four subtests that
call start_busy_process().

In hold_mmap_lock(), size *=3D sh->hold_ms * 1000000ULL / t + 1 can also
wrap 32-bit size_t before the size > AREA_MAX clamp.

[ ... ]

> +	t =3D now_ns();
> +	if (madvise(area, size, MADV_POPULATE_READ))
> +		goto err;
> +	t =3D now_ns() - t;
> +	size *=3D sh->hold_ms * 1000000ULL / t + 1;
> +	if (size > AREA_MAX)
> +		size =3D AREA_MAX;

[Severity: Low]
Can this divide by zero if CLOCK_MONOTONIC does not advance during the
calibration madvise()?  On a coarse clocksource or large page-size system
where t evaluates to 0, this raises SIGFPE and kills busy_process before
initialization finishes.

> +
> +	while (!LOAD(sh->stop)) {
> +		STORE(sh->in_hold, 1);
> +		t =3D now_ns();
> +		madvise(area, size, MADV_POPULATE_READ);

[Severity: Low]
Should this check the return value of madvise(area, size,
MADV_POPULATE_READ)?  After size is scaled up to 64 GiB, page-table
allocation on a memory-constrained system can fail with ENOMEM, which is
silently ignored here while publishing a truncated sh->hold_ns and
sh->ready =3D 1 instead of recording an error in sh->errors.

> +		/* before anything that can fault and wait for fork() */
> +		INC(sh->hold_seq);
> +		STORE(sh->hold_ns, now_ns() - t);
> +		STORE(sh->in_hold, 0);
> +		madvise(area, size, MADV_DONTNEED);
> +		STORE(sh->ready, 1);
> +	}

[Severity: Medium]
Does leaving [area, area + AREA_MIN) populated after calibration skew the
first sh->hold_ns measurement?

Without an madvise(area, AREA_MIN, MADV_DONTNEED) before the while loop,
the first iteration runs MADV_POPULATE_READ over already-mapped zero
pages when size stays at AREA_MIN (for example on slow or debug kernels),
completing in microseconds and publishing that tiny sh->hold_ns with
sh->ready =3D 1.  test_fork_not_blocked() and test_attach_not_blocked()
then sleep for sh->hold_ns / 2000 or / 4000, allowing silent false
passes.

[ ... ]

> +	attached =3D LOAD(sh->attached);
> +	bp =3D memcmp((void *)uprobe_busy_mm_func, sh->insn, sizeof(sh->insn));

[Severity: Low]
Will memcmp() at (void *)uprobe_busy_mm_func miss the breakpoint on
PPC64 ELFv2?  get_uprobe_offset() skips an 8-byte global entry prologue
when present, so start_busy_process() and child() snapshot and compare
offset +0 while the kernel installs the breakpoint at +8, causing
fork_multi and fork_perf to fail.

In addition, reading 4 bytes at uprobe_busy_mm_func reads past a 1-byte
ret (x86_64) or 2-byte c.ret (RISC-V) into adjacent .text bytes.

[ ... ]

> +	while (!LOAD(sh->ready) && !busy_process_failed(pid) && now_ns() - t < =
TIMEOUT_NS)
> +		usleep(1000);
> +	if (!ASSERT_TRUE(LOAD(sh->ready), "busy_process_ready")) {
> +		kill(pid, SIGKILL);
> +		waitpid(pid, NULL, 0);
> +		munmap(sh, sizeof(*sh));
> +		return -1;
> +	}

[Severity: Low]
Do the error paths in hold_mmap_lock() and busy_process() defeat this
startup check by storing sh->ready =3D 1 after INC(sh->errors)?

When mmap(), calibration madvise(), or pthread_create() fails,
ASSERT_TRUE(LOAD(sh->ready), "busy_process_ready") still succeeds,
skipping cleanup here and leaving callers to fail with misleading
downstream assertions before stop_busy_process() reports sh->errors.
Checking !busy_process_failed(pid) or omitting STORE(sh->ready, 1) on
error avoids this.

[ ... ]

> +		if (!LOAD(sh->in_hold) || (in_fork && !LOAD(sh->in_fork))) {
> +			usleep(100);
> +			continue;
> +		}
> +		seq =3D LOAD(sh->hold_seq);
> +		/* let them get into the kernel */
> +		usleep(10000);
> +		if (LOAD(sh->hold_seq) =3D=3D seq && (!in_fork || LOAD(sh->in_fork)))
> +			return seq;

[Severity: Low]
Can wait_for_hold() return while hold_mmap_lock() is in MADV_DONTNEED and
sh->in_hold is already 0?

hold_mmap_lock()                    wait_for_hold()
----------------                    ---------------
                                    LOAD(sh->in_hold) =3D=3D 1
INC(sh->hold_seq) -> S + 1
STORE(sh->in_hold, 0)
madvise(..., MADV_DONTNEED)
                                    seq =3D LOAD(sh->hold_seq) // S + 1
                                    usleep(10000)
                                    LOAD(sh->hold_seq) =3D=3D S + 1
                                      <-- returns while in_hold =3D=3D 0

Because MADV_DONTNEED on a 300 ms calibrated mapping can take longer than
10 ms and releases mmap_lock without bumping sh->hold_seq, callers can
observe an unmonitored lock release and fail retry attempts.  Sampling
hold_seq before checking in_hold and re-checking in_hold after
usleep(10000) closes this window.

[ ... ]

> +	/* Register the region now so fork() will begin to emit
> +	 * userfaultfd event and wait on the detacher to consume it.
> +	 */

[Severity: Low]
BPF coding style puts the opening /* of a multi-line comment on its own
line, with the text starting on the next line.

> +	ASSERT_OK(ioctl(uffd, UFFDIO_REGISTER, &reg), "uffdio_register");
> +	child =3D fork();
> +	if (child =3D=3D 0) {
> +		uprobe_busy_mm_func();
> +		_exit(0);
> +	}

[Severity: Medium]
Can test_fork_inherit() deadlock in fork() or stall for 30 seconds in
waitpid(detacher)?

If detacher's poll(&pfd, 1, ...) returns early on EINTR and detacher
exits before child =3D fork(), the parent still holds its own uffd fd open:

detacher                            parent
--------                            ------
poll(&pfd, 1, ...) -> -1 (EINTR)
bpf_link__destroy(link)
_exit(...)
                                    ioctl(uffd, UFFDIO_REGISTER, &reg)
                                    fork()
                                      dup_userfaultfd_complete()
                                        userfaultfd_event_wait_completion()
                                          <-- blocks until SIGKILL

Because the parent still holds uffd open, ctx->released never becomes
true and fork() hangs permanently; closing uffd in the parent right after
UFFDIO_REGISTER prevents this.

In addition, UFFDIO_REGISTER or fork() failure falls through to
waitpid(detacher, ...) without killing detacher, stalling for the full
30-second poll timeout, and detacher lacks PR_SET_PDEATHSIG if the parent
dies unexpectedly.

> +	if (ASSERT_GT(child, 0, "fork_child")) {
> +		ASSERT_EQ(waitpid(child, &status, 0), child, "wait_child");
> +		ASSERT_OK(status, "child_status");
> +	}
> +	ASSERT_EQ(waitpid(detacher, &status, 0), detacher, "wait_detacher");
> +	ASSERT_OK(status, "detacher_status");

[Severity: Low]
Can ASSERT_OK(status, ...) read an uninitialized or stale stack variable
here?  status is declared uninitialized in test_fork_inherit(), and
ASSERT_EQ() logs and continues on failure, so a waitpid() error such as
EINTR leaves status untouched before ASSERT_OK() checks it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216034126.7861=
15-1-jp.kobryn@linux.dev?part=3D4

