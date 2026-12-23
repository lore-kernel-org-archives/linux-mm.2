Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8350E606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 14:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzvHRhi6
Received: by kanga.kvack.org (Postfix)
	id 979416B05B8; Wed, 23 Dec 2026 09:37:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 94FA16B05B9; Wed, 23 Dec 2026 09:37:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 866596B05BB; Wed, 23 Dec 2026 09:37:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5A4DC6B05B9
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:37:57 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C3F15160734
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:37:56 +0000 (UTC)
X-FDA: 85575502152.30.566DAC7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 23CC780016
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:37:54 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bzvHRhi6;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798036675;
	b=hEVPWdSaSUMAFsGmu4dWTeFFgb+fZ2yoEn/mbIGmUi07pZd5FgECu8GqtWhQuXAtMRwJmW
	OvKqaOrdRJ7NWWorwW85dyGlF7MkltemhwVWtLuUdQTvtxrPsEwu51NyUWnoQ+VafBD7bE
	rHQgbSVRMTA2ef+bdI007WUsdy1j9zE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798036675;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WHgTCmBnsoTs9tIH5P/jTWpdiss9P8qUN10JWy/1i4U=;
	b=6jGBQu1bOBcRh9h+8fpvQFA2JZ91d+Bo6o2RpiGxFzMs4axncLuoztrJQAXtVsGSfdi/ow
	0FDG3ffiKbXteEp3pjwP7ggF1SJzP74WBagbwQB4zUOZ6m+RqVeEC7JwSfyi3r1I1wU42k
	p/HC0LXP9v/jci79P9sX6Rl/d5t+X8k=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bzvHRhi6;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE6FD60622;
	Wed, 23 Dec 2026 14:37:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47EC1F000D9;
	Wed, 23 Dec 2026 14:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036674;
	bh=WHgTCmBnsoTs9tIH5P/jTWpdiss9P8qUN10JWy/1i4U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bzvHRhi67SsfQYpz16NHdbZ0+uJFjAGfyqhmrJVMdqJhfT+Ozr9a1ye6HPcNeunCU
	 po3pR+DWxKaZNqH9zxiT8X2ZdlpNHWPlyPoe3QIQKO/dnz1/sr/VdHd32wSV9z29Nc
	 KDZovtTez56QP20FdHIWHHBMfSdeuld7xAWqF6EfjCaMIDqaP4GfXZtxIqZcByE8Rc
	 pEaNisA0nRVTZ7gQuWSbZ+ed8dHvghnL+4YhHtNhpHvGXF/hwR7VScXdYRl/WgFuhV
	 9CeRamugghewS2N7fC93bKbx3Bi1kzPOqPPEc4v8aLeunQPD/w5VaHa3hIyyNqRseQ
	 LUqIh2+66MoCw==
Message-ID: <sashiko-outbox-286290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] selftests/mm: add hugetlb UFFDIO_COPY vs mmap()
 reservation race test
Reply-To: sashiko-reviews@lists.linux.dev
To: tom <tom.fw8687@gmail.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Andy Whitcroft" <apw@shadowen.org>, linux-mm@kvack.org
In-Reply-To: <20261222143648.13115-3-tom.fw8687@gmail.com>
References: <20261222143648.13115-1-tom.fw8687@gmail.com>
 <20261222143648.13115-3-tom.fw8687@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 14:37:53 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 23CC780016
X-Rspamd-Server: rspam03
X-Stat-Signature: appt5wjtuft8g6bcmqz9tbnjudznao3w
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798036674-724857
X-HE-Meta: U2FsdGVkX1/Spz1woK7bCDY5vLZckCb4xWzjOgVn9qdZut19/w4tiplvNEjYw1Ig3T5kM77Qi70fqDi1vJnAmA8+D2s/bRN1LpfsW4dRTFBEbRfsUSkPdXm7LXkpaZ5CEj823b4fUs2vPTODvL0mNanpVF8tvrH6dVhKkne/pyjC/+IqNFfX77j2H7sWUVlKM2N6EFZnVABDomg+er2mPacA2AN0vbwrYXHqXJwnnGxj4R/QSVEY9KPZateehDNKil1JT7H5GgAzbTTiIIMULVB14Qe6O7l4F2sN14g038Tq+E/r9iKR5ZXcVYjbQfPRTWv2BufQTt8h5w8jYCvae+NDm2CEJ0N3MmpednU58hHgvtmqQmzN9Pw4Lzwkv624T0me6g5z7y3wu3djQL+R2I3lOb3Sf+OvgHb3/QQ/n5a/f020Ya9C3fOw0ShaCHBF5RW2tE8y5uLpK8a7+XB5U4h8xxg2iWT5QHHr6rt+6heRATJpd/wjOnTIQFJYa02v98D0cok5W9b1mlNMMIJDP/UddyvDrBwINeufPzzYYeOsB0gXNf0AFn5JG7NZKGU+xyhfEiZcarS42T6ROtVy2P6pUgERfOyU9BFocH/uM1p9oRdqd7C8y/R2/ShFop+t5Js8BTDtyPqQ50PuQYAF5sl/qIedRQ63uud4yZf8W35uNcR08/ei5A01ii8sbP5zVrn1+S88Fz4dANBeaRNJgY9tmO66FUt1Fr0rTHutih6YGOJE+weRLID5UJBmzt6GKQ/30JtrXQgLXyTDClGcxN9TvhMqxT0EGGZjDWWPSqDWuSccTvT8stVfHJQuU2EDHT9tn46944jrL1rNEGLSijGB/xhp95lN3mTvoidD4XyDTUpiN0Rzwwp7Ennw3yfvO0HgOuCRn5eWYxbbpVDuCoqz3xqfohGL7KS417iLUrB9Qv8HlNaVGDXeTvYyq6BmwwOikdXxIJrHhM4i4hy
 iZBkmxRJ
 6lUNynompTslwBJ41RuKUYaZpbCiUX7LQFM7Jw2goO30Bri5OKhtwl1xk9EVrCjKaaqBfmM83Tuxk6yf5HevjZdV/LNcY0c3Qwk9t+WjsZ/hIAf7/+KcgvqOHymfBG5QDEVssxu2A+sk5JWJERi2i8vandYKF3w81lS8zHTAaVAmobuu0hACutBeucYutiMCHQyW9n2uB7qcGpfkx9GBijGRXAima7nNQqahgC050VijoCHgjq1QkfddgWFsTiueXBoVOcuVgmc/AJcpCTSOJbMlaqq1nqR/QxOZq4fUgkShv7yOeZP3bP7TW1sXU7IBWrY4AqP6OfuMRXSFzi6nZfuT0x3DqU790XWFdYKTMFcJNfAwMD0dfKQsW0KAdolNcBGeSL0dmmxqsHdEW/UPpli8HHk4SRuFqoRsoOL4ZrUHjhXkpBs8XZXAB2zHhZuNt/LnzCkT9LBKYyoakpuhh72+bwNnhsBGiiUFjVa/4anx5Bs/TZLDz6NxeOu0OpkSgURCGU6UkaHr3k0wfSIa0wUSud3hTbyfpzCjV/j68Zkl6qBShLXIlrkb/8+mqqrJoEJp7YS4ykna91R9fA8Oy4aXkBXLEk+JUB+8dd0gVbHpL442C8tsmMPWPWuadIqnSpu2f5bC0kQ406G4rSWVfGuH5RTG2ccWqeVMruxPEzr5E3GyRFYvKyFmibk86A4ZK3keaLNJugX93YUTCb51BgMAAMPgua18h6bLCDRtdHPzULrqwP1tNllXCaTOh/MfBoNysR+tqbRbPJUbpTDuZbb2NQBibW8yMxMv0lquUDsjZi3yoaD/xeVEMM5/xi4E1EYDtrtGyLqgj2E3zBH+EYgeXucpG/Jc+d5e4jLstBYvf3Uq1tKRxQfmw7btCEIJDNAQcdQEIERj7mxU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] selftests/mm: hugetlb_uffd_resv_race skips under
  run_vmtests.sh without setup
- [Medium] selftests/mm: wrong free hugepage check and MAP_FAILED false
  pass
- [Medium] selftests/mm: 100k per-iteration thread/meminfo cycles risk
  suite timeout
- [Low] selftests/mm: one_iteration() calls ksft_exit_skip() after
  ksft_set_plan()
- [Low] selftests/mm: read_meminfo() error wraps to unsigned size_t in
  main()
- [Low] selftests/mm: unchecked negative read_meminfo() return for
  HugePages_Rsvd
- [Low] selftests/mm: unused write-only atomic variable done in
  hugetlb_uffd_resv_race
- [Low] selftests/mm: unvalidated argv[1] in main() allows 0-iteration
  false PASS
- [Low] selftests/mm: tight busy-spin in thread_b() starves main() on
  1-vCPU
--

commit 74c750b7031ae61cc0f1cdef2545cff407326c50
Author: tom <tom.fw8687@gmail.com>

selftests/mm: add hugetlb UFFDIO_COPY vs mmap() reservation race test

This commit adds a hugetlb selftest that races a failing UFFDIO_COPY
against a concurrent MAP_SHARED mmap() to check that the mapping's
hugepage reservation is not dropped, and wires it into the mm selftest
Makefile and run_vmtests.sh.

> diff --git a/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c b/tools/=
testing/selftests/mm/hugetlb_uffd_resv_race.c
> new file mode 100644
> index 0000000000000..175d4cdfaa8b6
> --- /dev/null
> +++ b/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c

[ ... ]

> +static size_t hpsz;
> +static int memfd;
> +static atomic_int go;
> +static atomic_int done;

[Severity: Low]
Is done still needed here?  one_iteration() resets it and thread_b() writes
to it with memory_order_release, but nothing ever reads it because
pthread_join() already synchronizes thread completion.  The <sched.h>
include at the top of the file is also unused.

[ ... ]

> +/* Thread B: the racing mmap(MAP_SHARED) that reserves idx 0. */
> +static void *thread_b(void *arg)
> +{
> +	(void)arg;
> +	while (!atomic_load_explicit(&go, memory_order_acquire))
> +		;

[Severity: Low]
Can this tight busy-wait starve the main thread on a 1-vCPU VM or
oversubscribed host?

one_iteration() creates thread_b() before setting go to 1, so if thread_b()
is scheduled first it spins without sched_yield() or a blocking barrier
until forced preemption, burning a scheduler timeslice per occurrence
across up to 100,000 iterations.  Using pthread_barrier_wait() or calling
sched_yield() in the loop would avoid the stall.

[ ... ]

> +	uffd =3D syscall(SYS_userfaultfd, O_CLOEXEC | UFFD_USER_MODE_ONLY);
> +	if (uffd < 0)
> +		ksft_exit_skip("userfaultfd not available: %s\n",
> +			       strerror(errno));
> +	if (ioctl(uffd, UFFDIO_API, &api))
> +		ksft_exit_fail_perror("UFFDIO_API");
> +	reg.range.start =3D (unsigned long)dst;
> +	reg.range.len =3D hpsz;
> +	if (ioctl(uffd, UFFDIO_REGISTER, &reg)) {
> +		if (errno =3D=3D EINVAL)
> +			ksft_exit_skip("userfaultfd does not support hugetlb\n");
> +		ksft_exit_fail_perror("UFFDIO_REGISTER");
> +	}

[Severity: Low]
Should these ksft_exit_skip() checks move before ksft_set_plan(1) in
main()?

kselftest.h notes that calling ksft_exit_skip() after a TAP plan has been
printed misuses the API.  Probing userfaultfd and hugetlb UFFDIO_REGISTER
support once before ksft_set_plan(1) would also ensure that any late
SYS_userfaultfd failure on a subsequent iteration is reported as a failure
rather than a skip.

[ ... ]

> +	if (map_b !=3D MAP_FAILED) {
> +		*rsvd =3D read_meminfo("HugePages_Rsvd");
> +		ok =3D *rsvd =3D=3D base_rsvd + 1;
> +		munmap(map_b, hpsz);
> +	}

[Severity: Low]
Can a read_meminfo() failure here or in main() be mistaken for a
reservation bug?

read_meminfo() returns -1 if /proc/meminfo cannot be opened or the key is
missing.  Without checking for < 0, a -1 return in one_iteration() fails
the *rsvd =3D=3D base_rsvd + 1 check as if the kernel dropped the reservati=
on,
and a -1 base_rsvd in main() shifts the expected value to 0.

[ ... ]

> +int main(int argc, char **argv)
> +{
> +	long iters =3D argc > 1 ? atol(argv[1]) : 100000;

[Severity: Low]
Can an invalid argv[1] make the test report a pass without running any
iterations?

Passing 0, a negative number, or a non-numeric string such as -h makes
atol() return <=3D 0, so the iteration loop never executes and main() falls
through to ksft_test_result_pass().  Parsing with strtol() and rejecting
non-positive values or trailing characters would avoid silent false passes.

> +	long base_rsvd, rsvd, free_pages;
> +
> +	ksft_print_header();
> +
> +	hpsz =3D read_meminfo("Hugepagesize") * 1024;

[Severity: Low]
Does a read_meminfo("Hugepagesize") error wrap around when assigned to
unsigned size_t hpsz?

When /proc/meminfo lacks Hugepagesize (for example on kernels without
CONFIG_HUGETLB_PAGE), read_meminfo() returns -1, so (-1L) * 1024 wraps to a
large non-zero size_t.  That defeats the !hpsz check below and prints a
bogus Hugepagesize in the skip message; checking the signed return for <=3D=
 0
first (or using default_huge_page_size()) avoids the wraparound.

> +	free_pages =3D read_meminfo("HugePages_Free");
> +	base_rsvd =3D read_meminfo("HugePages_Rsvd");
> +	if (!hpsz || free_pages < 2)
> +		ksft_exit_skip("need >=3D 2 free hugepages (Hugepagesize=3D%zu, free=
=3D%ld)\n",
> +			       hpsz, free_pages);

[Severity: Medium]
Should this prerequisite check subtract base_rsvd from free_pages, and
should one_iteration() fail when thread_b()'s mmap() returns MAP_FAILED?

In the kernel, HugePages_Free includes HugePages_Rsvd
(available_huge_pages() computes free_huge_pages - resv_huge_pages), while
each iteration needs two unreserved hugepages simultaneously: one for
thread_b()'s MAP_SHARED reservation and one for UFFDIO_COPY's folio
allocation.

When HugePages_Free >=3D 2 but fewer than two pages are unreserved, main()
does not skip.  If thread_b() reserves first, UFFDIO_COPY fails with ENOMEM
instead of EFAULT and causes a spurious failure; if UFFDIO_COPY allocates
first and thread_b()'s mmap() returns MAP_FAILED, one_iteration() skips the
HugePages_Rsvd check while ok stays true, silently turning mmap() failures
into a passing iteration.

[ ... ]

> +	for (long i =3D 0; i < iters; i++) {
> +		if (!one_iteration(base_rsvd, &rsvd)) {
> +			ksft_print_msg("iteration %ld: HugePages_Rsvd %ld, expected %ld\n",
> +				       i, rsvd, base_rsvd + 1);
> +			ksft_test_result_fail("%s\n", TEST_NAME);
> +			ksft_finished();
> +		}
> +	}

[Severity: Medium]
Could 100,000 full setup/teardown iterations push ksft_hugetlb.sh past its
900-second suite timeout on debug or slower kernels?

Every iteration creates and joins a fresh pthread, maps and unmaps the
immutable PROT_NONE src region, creates and registers new memfd and
userfaultfd instances, and parses /proc/meminfo (recomputing global VM
statistics each time instead of reading resv_hugepages from sysfs).

Reusing a persistent worker thread, mapping src once in main(), reading the
sysfs resv_hugepages counter via hugetlb_nr_resv_pages(), and using a
smaller default iteration count or time cap would keep runtime bounded.

> diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/se=
lftests/mm/run_vmtests.sh
> index 973cb715b3266..e458b254e622f 100755
> --- a/tools/testing/selftests/mm/run_vmtests.sh
> +++ b/tools/testing/selftests/mm/run_vmtests.sh
> @@ -275,6 +275,7 @@ CATEGORY=3D"hugetlb" run_test ./hugetlb-madvise
>  CATEGORY=3D"hugetlb" run_test ./hugetlb_dio
>  CATEGORY=3D"hugetlb" run_test ./hugetlb_fault_after_madv
>  CATEGORY=3D"hugetlb" run_test ./hugetlb_madv_vs_map
> +CATEGORY=3D"hugetlb" run_test ./hugetlb_uffd_resv_race

[Severity: Medium]
Will this test unconditionally skip under run_vmtests.sh on default systems
where nr_hugepages is 0?

run_vmtests.sh does not pre-allocate hugepages for the hugetlb category,
and hugetlb_uffd_resv_race only checks HugePages_Free without provisioning
hugepages.  tools/testing/selftests/mm/Makefile already links
hugepage_settings.c and vm_util.c into every TEST_GEN_FILES binary, so the
test can call hugetlb_setup_default() (which checks existing free hugepages
first and restores nr_hugepages on exit) and reuse default_huge_page_size()
and hugetlb_nr_resv_pages() instead of hand-rolling read_meminfo().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222143648.1311=
5-1-tom.fw8687@gmail.com?part=3D2

