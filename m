Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1B6A606A32D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxV1un7i
Received: by kanga.kvack.org (Postfix)
	id EF7AC6B05C5; Mon, 14 Dec 2026 21:59:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E81EC6B05C7; Mon, 14 Dec 2026 21:59:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6D106B05C5; Mon, 14 Dec 2026 21:59:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A73F26B05C5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:59:13 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 725221605AF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:08 +0000 (UTC)
X-FDA: 85544710776.10.BDA2A53
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id CE1EB20005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:06 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MxV1un7i;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303547;
	b=p9EQqO3mwnOY4nD+KYk23wnQuxjERlLPHQxkMWSL4ocTKMOnTc0ZwQImdZ0Xv+dzSk3Y8y
	U4IE+dqrHiGs2xd9IyyBmqQy4WMmdwNl18q1bjKlzg5LHyvADKCC4Xgd5enLc+frQkKr+r
	JWAk/rCJG3zxmQGOJq+E8L87w0VRyeg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303547;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dLa+EfdJnRrOY4cQNV0ki+tb1mZR0HX7JqhyKOg846M=;
	b=kvLCuPwvq/WFJHHfrMHdz9txR3tqPXoYMCC1ufi4cVgCWRCJT58jld2kHYDDdci4lC8Km9
	sCBSyuIxH2SDLLAjMycRYGG2R4iinWcea9jf+EhCfFkD76ExWucEqOYgBDpSbj+BRpMVig
	n1RglqdHyTIfrFgGvb0U16WDJkJSfCg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MxV1un7i;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2617E45215;
	Tue, 15 Dec 2026 02:59:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2EEC1F01564;
	Tue, 15 Dec 2026 02:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303546;
	bh=dLa+EfdJnRrOY4cQNV0ki+tb1mZR0HX7JqhyKOg846M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MxV1un7icunH3fsJHC5sjlyeb74naj1gBiQHWHcO6Vr2Gxbc1f/yTWD0B9GRVWqXf
	 HsPcSKubCDpW5RK7k74aP9EAWIWbGe2D9tDWQ58IhKkNJQN3sXv1TXd1/l5S9497Ou
	 63is1EAXHnRonO2Cg0chhiGU5htWRnfAHrcK9yPFh/CFbHMIaAna0OwU8HdIeDJogX
	 ZV3diyhp9EbsGeNweDvBK9U5ZiTT4x6C+tc1tc9doXdDEoA6DnjOUZG5ncM07PK7/P
	 B320gRwPwqR8tjyF/29ngZCmligIQaknarQ7qIOkR58F1vgfclVhCYd0zC3NU1mg78
	 mrOUumBFImvug==
Message-ID: <sashiko-outbox-269870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 20/21] selftests/mm: add private unreserved
 allocation rollback HugeTLB test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, "Aveline Noir" <jm5905938@gmail.com>, "Chris Mason" <mason@kernel.org>, "David
 Carlier" <devnexen@gmail.com>, "Gregory Price" <gourry@gourry.net>, "Hanxiang
 Xu" <xuhx@hust.edu.cn>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jianyue Wu" <wujianyue000@gmail.com>, "Jinmeng
 Zhou" <zhoujinmeng@bytedance.com>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "Josef
 Bacik" <josef@toxicpanda.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kaitao
 Cheng" <kaitao.cheng@linux.dev>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Lisa Wang" <wyihan@google.com>, "Usama Arif" <usama.arif@linux.dev>, "Wupeng
 Ma" <mawupeng1@huawei.com>, "Zhao Li" <enderaoelyther@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-20-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-20-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:59:04 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CE1EB20005
X-Stat-Signature: qeq6smj4uu8n4yddeugkd7g4sypbpuhk
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303546-969794
X-HE-Meta: U2FsdGVkX184XtQVRgDPOYeXeCnm0FqDHljbJXO5iKpqJI5io7LvxKstYvmhim5kZdrWG1zcfmxZOhUJlME9W4J8KL98aE42VYs6jJrZNrWWpGoI4ugFKOWOIsg0hsIrXmlZ+6nUyFehvUZbG7WAfopWurPwMVcrcAU3QCrHnpD6QptnP01m9aub2TAIf+2H+9/R994blA7cNb/XEYUby7qYHp9dVZUmVF8dBcncmWqWEoAmugG1pbV4zra85vKNZSGQH+VPHHK5QGHbETz2gPCW87/wdG/8bVo3bSuZA7hY86/LJ2OYmXH6XW0rDcdYAJSckuie9LYhbMotNCS/RiSZnFs1uBB4dUEUm+TiTi/xWiP5tWtLa0nMD+bxP1OZE+lG2D+Xt3qy8Cu18JqYAUShfrRNBoTnkQFS0ECZppuAwlGF+l6Pk87kWiEKp0C+gT8GSAmOpWulY3Q+FQerFFwlu6lLi29t5BLI5XZeRFv4ASWChSRonSqu5Jvy+J9J5oMHkA4dwwmav06cEERRpWgxBVmPuVqVysL6SThVuTlh+wzO1FSZKcfUIYdOkCaY13BoLYeZhJgLhVjNolZZUqc8ulQP0DLTLdPL9mcgK5o1DgZCpiWJCW7NDXKIp6HtK7Rj/gba7xD994yqotGolpOONxtKOr2yGtIEhcbAxTCiod1HgLyXw+X1PRanFqf4I6hQAzxxJPIbZtea6Z5q0yDnxNGxV78beuQg+TRXimXRVVMnV2eOVEDSaEg8QHyc8gmpQ5EgqJnMlAtl0vqVRJXZPjOqRIUnddFdZzSE2Rmz5QczcbwIgmkp3JoWqktxquen18epIQx3qElFJse/Equ4TsQhKHpr1FeIma0SD0B8jTag2negVYsgq+Ytq3u9uU92kTAdxKq1dI/uIDRMpOETfnzSX/lkCrGcKwCXzXzEA/524igkJCHdD+1jR1KORv43HjeqO1O5BM3EeCF
 qaTSulLm
 xd1T41AXoby8qaJlYhLHaSlSsRBAtzPHHqT/ggdX9nVHeXCdt8l7Dv+aKPwgefF7H7/ONyUKOGBGp/fgSs5jJw0jW1hvN3ij8fPtEzZM9PH89bwIXYm6HyMG4RlKC/ZKgsMwG5HsO/KmNHRh64DqT7ONLrYrsAVOWBSo93MqEm6lVH4dMv/pXASofB1foC+nqhhd28Q6yKhALqiQdr5VR7bPsgXGFykW5GLhE69/D+axEOPi36f9bGz2Dq5YDQUTkip6T0IXSm9Qom2CIqpfHzdECSDEHiwAvfQqH6zZBsjJEVhWPdVo27BjwGIwgmaFwkJIkACqK8QIi//bJKS39M5k/8Y8uy33bMWqUU6O+T414DbQnmes+fr9Rxsozb7f4fYj7rS+UeCfQODlU3dcHX03J0gzHfhNhCd+bNeMuwFNTriTd9u2Tx3g9U7Y2JXG3/sUEzTLAWm3+G+ptSGbK1WxHR1QaH0dMgQI8Ezge0rZoR2dNj7Zor+VdEw746CsBdDOHdSvCA3DKZNffmnoKYIp+5LEgA8mPqxQCoZpiT94wmMXkrzER06EzcnbnNoYQMt3biBHbhCVzjJNhnry6m1kGoZnL0bcQ2cjiqxjeQ7vYoz1b5ZMEEiBjLykBxuF2jA6Y4vjfD3jjO1k1DFGC6wwGimJ3ISRyjeYwxHwkpVNLnvzAUPj43pkMwDQdk5Q+X5mYGNtiGjLEFP+X5EM7T52Zt1ZBe+lHPh+7RYdEgee4LiQCPBORzRjTjK/kE3mqex0oBDEc6GtVjbnbITnShjVvkyqgYoKgwXTkB5z/mitae8UIE/2OiyXU4Qfgo+sPjyKhoEfzPLozadbw34JUgs0ME/pujFFw9z9b9DHyGORobhLgZx1FGl4/Qg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/mm: new rollback test fails without mm/hugetlb.c
  prerequisite fix
- [Medium] selftests/mm: SIGBUS in CoW write bypasses teardown and leaks
  mounts/sysfs
- [Medium] selftests/mm: fixed 1000-iter CoW loop risks timeout on large
  hugepages
- [Low] selftests/mm: missing worker barrier and CPU/VMA-lock check in
  rollback test
- [Low] selftests/mm: early ASSERT bail leaks hugetlbfs mount in
  rollback test
--

commit dbcb58f16d83e39651afc18f401103193c12fd48
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add private unreserved allocation rollback HugeTLB test

This commit adds the private_unreserved_alloc_rollback test to
hugetlb_accounting_test.c to verify that a retried copy-on-write fault on
a MAP_PRIVATE | MAP_NORESERVE mapping returns subpool reservations instead
of leaking global reservations.

Link: https://lore.kernel.org/all/20261116-fixes_hugetlb-v2-13-4dd9e94ea9ac=
@kernel.org/

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index 0328040680c13..fb74cd88ed98c 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c

[ ... ]

> @@ -953,4 +955,79 @@ TEST_F(accounting, unallocate_to_reserve_pinned)
>  	ASSERT_KERNEL_MATCHES_MODEL();
>  }
> =20
> +#define COW_RACE_ITERS 1000

[Severity: Medium]
Can a fixed COW_RACE_ITERS of 1000 exceed the 30-second kselftest_harness
timeout on targets with large default hugepages?

Each iteration's write fault copies the full self->hpage_size hugepage in
hugetlb_wp() via copy_user_large_folio().  On arm64 with
CONFIG_ARM64_64K_PAGES (512 MiB default hugepages), 1000 iterations copies
512 GiB per variant.  When TEST_TIMEOUT_DEFAULT expires, __wait_for_test()
sends SIGKILL to the process group, skipping FIXTURE_TEARDOWN(accounting)
and leaking the hugetlbfs mount and sysfs pool settings so later tests
skip with -EBUSY.

Bounding the loop by a time budget or scaling the iteration count with
self->hpage_size would avoid timing out on large hugepage sizes.

[ ... ]

> +TEST_F(accounting, private_unreserved_alloc_rollback)
> +{
> +	struct mmap_lock_hammer_ctx ctx;
> +	pthread_t worker;
> +	void *addr;
> +	long i;

[Severity: Medium]
Should this test be ordered after the mm/hugetlb.c fix it is testing?

Neither this commit nor the rest of the series fixes
restore_reserve_on_error() for MAP_PRIVATE | MAP_NORESERVE mappings, where
vma_resv_map(vma) is NULL.  When __vmf_anon_prepare() returns
VM_FAULT_RETRY under FAULT_FLAG_VMA_LOCK, restore_reserve_on_error()
leaves hugetlb_restore_reserve set, so free_huge_folio() skips
hugepage_subpool_put_pages() and increments h->resv_huge_pages.

Because run_vmtests.sh runs hugetlb_accounting_test unconditionally, this
fails on the min_only and min_and_max variants and leaks global
reservations that survive unmount, breaking CI and bisection.

[ ... ]

> +	ctx.stop =3D false;
> +	ASSERT_EQ(pthread_create(&worker, NULL, mmap_lock_hammer_fn, &ctx), 0);

[Severity: Low]
Can private_unreserved_alloc_rollback() pass without ever triggering the
hugetlb_wp() retry path?

The loop starts right after pthread_create() with no barrier or ready flag
confirming mmap_lock_hammer_fn() is running, and the test never checks
sysconf(_SC_NPROCESSORS_ONLN) >=3D 2.  On uniprocessor systems or
architectures without FAULT_FLAG_VMA_LOCK, __vmf_anon_prepare() will not
contend on mmap_read_trylock(), so the test silently passes even if the
kernel bug is present.

Waiting for the worker to start and calling SKIP() with a reason on
single-CPU systems would avoid vacuous passes.

> +
> +	for (i =3D 0; i < COW_RACE_ITERS; i++) {
> +		addr =3D mmap(NULL, self->hpage_size, PROT_READ | PROT_WRITE,
> +			    MAP_PRIVATE | MAP_NORESERVE, self->ksys.rm->fd, 0);
> +		ASSERT_NE(addr, MAP_FAILED);
> +
> +		ASSERT_EQ(READ_ONCE(*(char *)addr), 0);
> +		WRITE_ONCE(*(char *)addr, 1);

[Severity: Medium]
Does a SIGBUS on this write bypass FIXTURE_TEARDOWN(accounting) and leave
the hugetlbfs mount and sysfs pool settings leaked?

When __alloc_hugetlb_folio() returns -ENOSPC (such as on the min_and_max
variant when the subpool leak this test checks for hits max_hpages),
hugetlb_wp() returns VM_FAULT_SIGBUS and kills the test grandchild.
Because the suite uses child-side FIXTURE_TEARDOWN(accounting) rather than
FIXTURE_TEARDOWN_PARENT(accounting), teardown never runs, leaving the
host mount, pinned min_hpages reservations, and modified nr_hugepages /
nr_overcommit_hugepages settings behind so later tests skip with -EBUSY.

Using FIXTURE_TEARDOWN_PARENT(accounting) or handling SIGBUS would ensure
cleanup still runs on fault failure.

> +
> +		ASSERT_EQ(munmap(addr, self->hpage_size), 0);
> +	}

[Severity: Low]
If an ASSERT inside this loop fails while addr is mapped, does inline
teardown leak the hugetlbfs mount?

Because addr is not tracked in self->ksys.rm->mapped_addr, an ASSERT
failure runs FIXTURE_TEARDOWN(accounting) via __bail() while addr still
holds a reference to the hugetlbfs file (and while worker is still
running).  kernel_umount_subpool() then fails umount() with -EBUSY,
orphaning the host mount and pinning min_hpages reservations so later
tests skip with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D20

