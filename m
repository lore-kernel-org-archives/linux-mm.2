Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD7F0606A335
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0x6yiZo
Received: by kanga.kvack.org (Postfix)
	id 32C036B05BA; Thu, 10 Dec 2026 22:26:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DC346B05BB; Thu, 10 Dec 2026 22:26:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 219566B05BC; Thu, 10 Dec 2026 22:26:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D127D6B05BA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:31 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2FA3180879
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:31 +0000 (UTC)
X-FDA: 85530264582.07.EFC4038
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8190380005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:29 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a0x6yiZo;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959589;
	b=2i/D/akpWKSVPmJ66NbGIw05dJycZcgbF+7/rR0vbyynKF93AZvfJzLH6BG0DIzinhSX7p
	+S5v1n9AJ8cdLqWUg1KTySqIRXchJA2pSaYdL+KBJwWrQpsae40RjqipEb+AgHqaMs0aqP
	Um3heGY4Kt6ATugPe0/IKo0w7gITvKw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959589;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uzuoJXOUddKIwfQIyvKC0LXrCU7dwVL5V5aux0jkOvA=;
	b=0WJAHhDmYv58DBfc+sCKYyBW2uRjWHiJEatnU7zim/cN1vb4UPlDedTGqEKbof3K8xHKSa
	qntz4LoSZ9FUj+FGij0sgGMHkN5Z8qzoZQsjGfW1Y9druK4ntHOFURIQSf4fr2bBe7nWX3
	MQ7cEjIZFvsbIYpzjZAvLC38Zk4NbdQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a0x6yiZo;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5490160F94;
	Fri, 11 Dec 2026 03:26:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56D051F0092B;
	Fri, 11 Dec 2026 03:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959589;
	bh=uzuoJXOUddKIwfQIyvKC0LXrCU7dwVL5V5aux0jkOvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a0x6yiZokaSrMjbgNNmMxPhOIkhOt2R4kX1SK4uqHkna0P0jx3mwhFoS2rcDv3ikx
	 bbG2cmS1U1S3l/g7JvYwAGp3+gm95ddtpJQTY0RmAS2UhD1fXUA9qI6iOVhgd6NxvL
	 xghHscXo5pJ4YuOyEvzFRpeYLRPhKkqljqbi6YZax0U66p0bl8wszwPgNMLoxUzCVt
	 of/UgRp6YJSbo3ThJYnzBVIRQlft8754Ud2zppinWer7CUNt6FSidNVNSxCoGWWggc
	 q7Maf/T00NhVoXtbtbZ5Ojyo486a/NzS/JbRdCGaGtOri8hmkjaLmvUj1WF1MDcV6b
	 vXIx2knKKC07A==
Message-ID: <sashiko-outbox-262497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/18] selftests/mm: Add HugeTLB vmemmap optimization
 stress test
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-14-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-14-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:28 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 8190380005
X-Rspamd-Server: rspam03
X-Stat-Signature: dq1en7n91ztw91xqr94ue3i3kdgff3ik
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796959589-739172
X-HE-Meta: U2FsdGVkX19/yXrudSoku5/XtRGtGFtrabSxRUTA9jqaKcxOVS0iUljzFXs4qX6K1d9caKGHy4NJuGpDg7twm1dykgpXEki105LYrjyC7d7o3FGWfCgd1eu8vCpQX0VMYN475c6M9xWroNLUfuZp2nXetm+i73UcGM34kiWC9O9dGfKcI8VlEJE2pXWNGpfD5Iskt+dTiyzgzOKmVzeh9t2KnnB6ftC3Th+pTPERceQJw19LVvxrAOZjiMFznkUwnflRbmBsBsiWTF9PeRaA8mA5cNMefzEq4BzJd3d3XWF7+H7bQQFskCL9eMEkkl0DItj60NL9zyudvHMznW67h82LBSTe6JzKAhR0XcaSor4A/n3HHxy3I7euKB2eyT+q4etv99xF1zSaMtcB4w2G5RAFa96dpmCp4g5r1BGIVL9Vow+915F6bttjaMXDlRibBFchgKDl39IlMS4QCBy8oaP5ZpixQZ/X+iTfW4LBfkHbNU8ugwjG07t9Csrm3y+mllIghtJMOIpVunsCghxnizMoHnjICSgynqHbzkAci/QRyR2YLb1hBWUP6U6xRJirHCy14h8uELXzap9WTW1/esWVyIzxdfI4ye17OzV3bGHJmgohyui62q+f9s8gCm9y0rIa57MmovEMiUdYSo0jbkhl2nUBgZxi8n8hK6I4oL6i8ALyuLZL2UCh4lyDTpT7hQPgrGh0Ifjm9KhYAZgTqkRmxPoecnUJdBtUCoatiTQyXW/xhz9OQy1pQymUX41IkJ03Pi1WcCrof4cDzX3ADnLAMxKIA4iafWBlqWJZtVcZ/1siTpWsCYPuofELcGqUmBvHP8rJHPodYj+rSehfzb+zonDFJrq8TVbUsprszaVqPXG2Mf88J9w+CSnjHxdo4nH73NQdoBIOdPsGObAm45JiAkkBEOgMAub0j3njN9OUZjiPoyIz1/8OYqMrfwYQJnc1ztj0qWFr9YS+S47
 l10FWIhc
 KaDyoZKFbb3aB5/qsyJMgZgDEIC32zvYb92rEj0oUFP3nPZkdMGkXP2z4ri7XUtFLj7TOvU0g6ErFpxkH77hrILNwBF8nCSHHoGWYr4vNCi7Y39XD4pYHgDFKgJ6ZGDPBem1mQWeVdNq3Kzrh/KFqVTNkGTctOsnPN8uFzkhFAicqHVTFB9haOHEFWgBKppfXacJr/YmVHju7yqwlN0zV1wOhyYsBlUbhkEuZq2ONaFXD0zEGpKYAY8SUllCbXOs8X04asOthI3epfxYgfd54PSvF2JLgKLAKBZilrwyqUfbAnI2JLCiTdPqY9+qAc/jd+99PzoJHSmsjvsebs8Pjzg8h3H6TKfJuNYmCtRAbuQHNNZxKSfxn4OXsxngWJBYtC7baQVayGNsM9S/YXUqF3EUnVDJLSrhS+AhaukWnKCqSDVdDOCUVrMKiWKaFlqLu3eo6adS4bzfd4MDR2TKbIW2dsImoj+X69BaGWClrq+f2NX5EzpRgVFJgPkEk6Ra76wXWUl0kZzsYG7ye9BL1ebFuN0tjcESIoDRWRp+YxfxEL8IVJaekYEWQjUzKbqLzOXyQmokAgRlex6t59bBeYfCyyu2Ymkb4Eg/knIrb3gTZekSmadIBmXMeX36NkkhxsHLNGacXf0Wi8z7yfLDrAqCjJBejAbLByo4Ycwx2AJqM9M/9ewUaU1Zo7dLbf4hEz2XsZnmfHeh4zGaNohq4xUOYmNsbSvnhYlHZ0z6xzm7Cqqm/wZXyO4hQjh7V+TUkuS/5FfAq/C4xa7c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] selftests/mm: hardcoded nr=3D16 hugepages unscaled by hugepage
  size or RAM
- [Low] selftests/mm: accounting_phase() fails instead of skipping
  without hugepages
- [Low] selftests/mm: exact memmap checks fail with non-empty pool or
  altmap
- [Low] selftests/mm: pre-existing fail_hugetlb_vmemmap_pte not disabled
  before test
- [Low] selftests/mm: stop_workers() does not wait for process groups
  after SIGKILL
- [Low] selftests/mm: hugetlb_vmemmap missing from run_vmtests.sh
  low-memory cleanup
- [Low] selftests/mm: run_vmtests.sh runs hugetlb_vmemmap_stress.sh for
  120s+ default
--

commit 5c42949da4b99c742fde4357b0764f5c6be145b4
Author: James Houghton <jthoughton@google.com>

selftests/mm: Add HugeTLB vmemmap optimization stress test

This commit adds hugetlb_vmemmap_stress.sh to verify HugeTLB vmemmap
optimization accounting and stress concurrent struct page readers,
compaction, and PTE fault injection, and wires it into run_vmtests.sh
under a new hugetlb_vmemmap category.

> diff --git a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh b/tools=
/testing/selftests/mm/hugetlb_vmemmap_stress.sh
> new file mode 100755
> index 0000000000000..8d373b5bea290
> --- /dev/null
> +++ b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
> @@ -0,0 +1,408 @@

[ ... ]

> +size_kb=3D
> +nr=3D16

[Severity: Medium]
Should nr scale with the hugepage size and available memory rather than
being fixed at 16?

On arm64 64KB-page kernels, the default hugepage size is 512 MiB, so
nr=3D16 requests 8 GiB of contiguous memory.  On VMs with 8 GiB or less of
memory, churn() then writes target_nr in a tight loop for the entire
stress phase, driving sustained direct reclaim and compaction storms.

> +duration=3D60

[Severity: Low]
Is 60 seconds per phase too long for the default run_vmtests.sh
invocation?

With two stress phases (and tools/testing/selftests/mm/config enabling
fault injection by default), this adds at least 120 seconds plus worker
teardown and drain retries to a suite whose timeout in
tools/testing/selftests/mm/settings is 900 seconds.  Passing a shorter
-t duration from run_vmtests.sh, like transhuge-stress -d 20, would keep
automated runs within budget.

[ ... ]

> +	if [ "$alive" -eq 1 ]; then
> +		log "WARNING: workers still running, killing them"
> +		for pid in "${pids[@]}"; do
> +			kill -KILL -- "-$pid" 2>/dev/null
> +		done
> +	fi
> +	# Reap the workers only once they are gone, so that this cannot block.
> +	wait "${pids[@]}" 2>/dev/null
> +	pids=3D()
> +}

[Severity: Low]
Does stop_workers() wait for worker grandchildren to exit after sending
SIGKILL?

If a worker subshell exits on SIGTERM while a child command (such as dd
in kpage_reader() or the hotplugger() offline shell) remains alive in
the same process group, it is reparented to init.  On the fallback path,
wait "${pids[@]}" only reaps the direct subshells and returns without
waiting for those reparented grandchildren to finish exiting, letting
them race with reonline_blocks(), fa_disable(), and drain().  Polling
kill -0 -- "-$pid" again after SIGKILL would close that window.

[ ... ]

> +accounting_phase() {
> +	local base got added after expect
> +
> +	log "phase accounting"
> +	base=3D$(memmap_total)
> +	got=3D$(set_nr "$target_nr")
> +	added=3D$(( got - orig_nr ))
> +	if [ "$added" -le 0 ]; then
> +		fail "accounting: could not allocate any ${size_kb}kB hugepages"
> +		return
> +	fi

[Severity: Low]
Should this skip with KSFT_SKIP instead of failing when no hugepages can
be allocated?

Sibling hugetlb selftests (such as hugetlb_fault_after_madv.c) treat
inability to allocate hugepages as a missing environment prerequisite
and exit with KSFT_SKIP.  Because accounting_phase() only calls fail()
and returns, the script also goes on to run both 60-second stress phases
with no hugepages allocated, printing misleading pass results before
exiting with KSFT_FAIL.

> +	[ "$added" -eq "$nr" ] || log "accounting: only allocated $added of $nr"
> +
> +	after=3D$(memmap_total)
> +	expect=3D$(( base - added * freed_per_folio ))
> +	if [ "$after" -ne "$expect" ]; then
> +		fail "accounting: memmap pages $after after optimizing" \
> +			"$added folios, expected $expect (baseline $base)"
> +	else
> +		pass "accounting: optimize freed $(( base - after ))" \
> +			"vmemmap pages"
> +	fi
> +
> +	drain || return
> +	after=3D$(memmap_total)
> +	if [ "$after" -ne "$base" ]; then
> +		fail "accounting: memmap pages $after after restore," \
> +			"expected $base"
> +	else
> +		pass "accounting: restore"
> +	fi
> +}

[Severity: Low]
Can these exact memmap_total checks (and the matching check in
stress_phase()) fail falsely when orig_nr is non-zero or when hugepages
are backed by self-hosted vmemmap memory?

When orig_nr > 0, shrinking back to orig_nr in drain() does not
distinguish pre-existing folios from newly allocated ones, so
unoptimized or partially-optimized folios left after fault injection (or
after enabling HVO from orig_hvo=3D0) leave after !=3D base.  Separately,
vmemmap_pmd_entry() intentionally skips HVO with -ENOTSUPP for
PageVmemmapSelfHosted() folios from memory_hotplug.memmap_on_memory,
which breaks the exact optimize assertion even on an empty pool.

[ ... ]

> +accounting_phase
> +stress_phase stress ""
> +stress_phase pte-inject fail_hugetlb_vmemmap_pte

[Severity: Low]
Should fail_hugetlb_vmemmap_pte be disabled before starting
accounting_phase and the non-injection stress phase?

Because setup_fail_hugetlb_vmemmap_pte() allows enabling PTE fault
injection from the kernel command line (or it may remain enabled after
an interrupted run), and fa_disable() is only called after a
fault-injection phase or in cleanup(), pre-existing fault injection
causes accounting_phase() to hit injected failures and fail its exact
memmap checks.

> diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/se=
lftests/mm/run_vmtests.sh
> index 973cb715b3266..f439affe5d705 100755
> --- a/tools/testing/selftests/mm/run_vmtests.sh
> +++ b/tools/testing/selftests/mm/run_vmtests.sh

[ ... ]

> @@ -327,6 +329,8 @@ echo "$enable_soft_offline" > /proc/sys/vm/enable_sof=
t_offline
>  CATEGORY=3D"hugetlb" run_test ./hugetlb-read-hwpoison
>  fi
> =20
> +CATEGORY=3D"hugetlb_vmemmap" run_test ./hugetlb_vmemmap_stress.sh
> +
>  if [ $VADDR64 -ne 0 ]; then
>  	# va high address boundary switch test
>  	CATEGORY=3D"hugevm" run_test bash ./va_high_addr_switch.sh

[Severity: Low]
Should hugetlb_vmemmap also be added to the low-memory cleanup check in
run_test()?

run_test() drops caches and runs compaction when MemAvailable is below
256 MiB only for categories "thp" and "hugetlb", so hugetlb_vmemmap
skips that preparation on memory-constrained systems even though
hugetlb_vmemmap_stress.sh allocates hugepages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D13

