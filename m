Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93CDF606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOeLA9zr
Received: by kanga.kvack.org (Postfix)
	id 2E9D06B05C4; Mon, 14 Dec 2026 21:59:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29B8B6B05C5; Mon, 14 Dec 2026 21:59:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B18E6B05C6; Mon, 14 Dec 2026 21:59:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BAF326B05C4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:59:10 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 34221A062D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:10 +0000 (UTC)
X-FDA: 85544710860.10.24F35AC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 729FC20007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:08 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fOeLA9zr;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303548;
	b=elBToA2uefCVYMoyctunQ6uJ/+uUasg5eQMsos9c/cDgAXmzMn37RjPvmr3bdtxqbzHE86
	tdoC/085BAnWE4jqNxQ1pdFge1ewRjI4iqs+JCLbqGESEK2JIPHonsWGWqHLfalrVexKHs
	/w+QRQjHiklTDhdUEBjt1gDPerWRLuk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303548;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=McuNCwqI5ZIaYWIWLrHx3iFe+2kq16EuYs3amIYpcRU=;
	b=ifquNNkBZqIOB61f7KEcu6Hcex3OTanPE1+WJ4Zj5G0viQ0yf3Bv8tRDcjojkI4FHk+BIg
	vUtb8gnKX9/eyK9eMsgDWW8rPsplfGzDRz8WQDDTZaCvdUJCYaNh4z3bOMTwrk9uGgTZ1g
	el2yc9Br88IJH80Zp6c1KF6nbhlvEb8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fOeLA9zr;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BFE9A40AB4;
	Tue, 15 Dec 2026 02:59:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF371F00936;
	Tue, 15 Dec 2026 02:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303547;
	bh=McuNCwqI5ZIaYWIWLrHx3iFe+2kq16EuYs3amIYpcRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fOeLA9zre8ECqKvAGGJT6bJDogz6uu6rBMFLhjxheW79g2JlHfXhskwBFXEzfYrij
	 4H7GNYy34LH16J99I9DrntJX5lAs+6zHAO0c5dAD+pFtZRoULfy/IwQzOm4pRRTxmE
	 EqK9EqfpK6t6ajYPIKV04ejSlhPoELubQfGfTTCZRB1NBCjuYexX8bHXJ2vtrsZByx
	 Phh2vnxPZADZ52gHj2w/3bwLvm/fgEVtUm29tnyaaO/erJxBIiZygStAnq5yL+hZAI
	 qaPw81Rd0CiyJi2Im5jnclmWomRdvi+NaAW3p9D/wEddRGINDJ77jUO2JrQSNi+BBm
	 OiTdfpAAXa6JQ==
Message-ID: <sashiko-outbox-269871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 21/21] selftests/mm: add shared unreserved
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
In-Reply-To: <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:59:06 +0000
X-Stat-Signature: cxddrgatsnpmfcynpi8ak57kxxkfbwwy
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 729FC20007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797303548-45920
X-HE-Meta: U2FsdGVkX1/88SlQ6bvWsU3O94Zq8B7aNH46UtW5/Rq+NVUn/jyGQI0NG9P9VZciQrETjhq+0/btEYcMzWmk3McM2XnAUgUfZhLZghZgBr/TD1n9vQN3I3NKjYWVwK6l3lppEjgX2RV0Q2vjkEW8ZrncrF+TRKo/GTrRbJoxqENLi2gfp4eWnMkW/GpE4rIIWUcZQoDaz7DUHAb7npiUhUzohg9/zMhrzbjbuSc9R9hAcIv+x1HKLEw9ZFgmWpfWVFiJhvIWnRnJVfVlwQ33oExwOlJFB96IZAtYADUwJK2o5jokmS4jlBnoVR/k9t/HdiLbkDTsNO0Ankn/jN1iJ1Yczf8NFmi2QNS4yP76mJRMVZmqD66QKQCrXEyasNY0p6LA71b1k644pNP0K/JEOUCerIuZZkRKRpUMzmmhJ+/IQxvO0gX49Hgnv0xyLebfGdOXbH9b6p0rqhCwowVOvBXhC4iz/KRNUNlQ3z6ojxeMGJRcY8tisURGC+fxS7+lG0QXr1AkD2/NEcdOmKMiLBT/HsA/lTDhIQk3aEgKVKuyAci1vDf0th3cU9RXsU4hx9Q0cGkkeL8vR1p7gK5aydORaWi7AQ0dB+SgSzVh8IZCPq5kpAp1OTRQJikpRSzBDTXXDYOb+yw/QhlddZuN4VPltOvccuunI8bqYmJVgakXBfTQpzOBjOp4StWErFx95W+bT1msr572zeUWEixVLFp2wRsqJU9O7L91VeKjvBHSYEUE+fgcAUIml8YnGp8sgLejmKW5q8L4DOdnlVzyMVT9tm2wPFOYCZnTop4Gez4mfQ9/rHldP2RZUoi42Vu5lw70i8SknCWSxyb6m/ZMZKAtxIsCsra1fIGy593AedF+epC+blundI2BtS7Ok+uTge361Sksv+Bqj9bgQWY5utKzlVs51HsOUPXZyGPmbeXeoyNk1/Fu3Vuguvjrs+xvOGvmSgEXOW8SE6+bR07
 GDOIEk9I
 9QUDqJdk4WcIf1MrJ031pQg+LFq73/RlUZT5LFoFVT1drPSep2ZUMeJloHI6WwtgFrGa8mKQh5no/2I7kTyRmah94OGqY9yrkLzRErWSIRmxrtn1noMp6c+rycL5JF397LqTae8rgRssyNHeMCFN2elS5yAC8cWtcvrIypk4f2mZ9aI9c+8NpU1q92RsGFIJsV7ZJtsiJ2rykA2pVAckNfBSq4B4UnJKXE/rrnscK/DA9PNT0NsqAjUAj+glYNiRzWXdSplPNAXb8RvhNVZwDIfJs6UAP0y0RajKmrxrBbaeieew4cB/GsRTriz/ZlgPdR4K9XjZY/vK7umxg/mmSz4Ocf4k1h8/x+i0TsBohFeMibq0bgO7e/wCfwcPzkCqcx8o1UTCh6M7/bX8YDAbOZzrNAzzLQznadKRRHoX8FL5VfzhK09qQ066iVMUEGebjHUmPtcwb/OhPqpYYz2NBiaE4ZiYTX1ChW8tYDkt7UEgGBSDbLs+Pcq73PNkYYorqPcb42DaP5GC+cGMqswkhW/q5X1gB6HNIKE1mgQ2MathofZqdwWWZUwxiiWhcHtRdG5Z6OrG4tg6LbN3YjfLFzwIyqM7Jn8DAGfZPHLXwCZZhTyPeEzAPkwdXwUdMiN7wwo8Kok+OWPOwyvlPuP1F3Yye8i7pNKLaBDdZ3YDOXMXn4GkRPcYDQFBw58r0IFmaJ2UINi70RgGDXxuJusMo2aIuT/6oyhrYdLXKhFDaCpOAMTVaS9XAob/spu/BuCITNDTCJ7tamrwMOuvc927OxSJrJNVnWDSoWqN4N5qEPIzU8SgVQnBiHqjUcXZyDLDpOEwtcrKJmXfAf9rhtPbxO8VRdZgGp5txXeP+wXXa4x4QhLsc3SgEblPkEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/mm: shared_unreserved_alloc_rollback() misses
  min_only leak
- [Medium] selftests/mm: ASSERT failure in
  shared_unreserved_alloc_rollback() leaks mount
- [Low] selftests/mm: commit message misdescribes
  restore_reserve_on_error() rollback
--

commit 5946cbc1864f7a1ddf15bdac6361e5dc2969c8a7
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add shared unreserved allocation rollback HugeTLB test

This commit adds the shared_unreserved_alloc_rollback selftest to
hugetlb_accounting_test.c to exercise HugeTLB allocation rollback on a
MAP_SHARED | MAP_NORESERVE mapping using failing UFFDIO_COPY calls.

Link: https://lore.kernel.org/all/20261208-hugetlb_fixes_2-v3-4-c58829b0625=
c@kernel.org/

> When an unreserved shared mapping allocates a hugepage using a subpool
> minimum reservation and then fails before instantiating the page, the
> error path removes the reservation map entry while leaving the
> restore-reserve flag set on the folio. Freeing the folio then
> increments the global reservation count without returning the page to
> the subpool, draining subpool minimum reserves and leaking subpool
> usage and global reservations that survive unmount.

[Severity: Low]
Is this description of restore_reserve_on_error() accurate?

In mm/hugetlb.c, restore_reserve_on_error() only calls
vma_del_reservation() when folio_test_hugetlb_restore_reserve() is false.
When the flag is set and the entry is already committed, it calls
vma_end_reservation() and leaves the entry in inode->resv_map.

Unlinking the file later runs hugetlbfs_evict_inode() ->
remove_inode_hugepages() -> hugetlb_unreserve_pages(), which deletes the
lingering entry via region_del() and returns it to the subpool with
hugepage_subpool_put_pages(), so reservations do not survive unmount.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index fb74cd88ed98c..c8d5648203238 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c

[ ... ]

> +TEST_F(accounting, shared_unreserved_alloc_rollback)
> +{

[ ... ]

> +	fd =3D open(file_path, O_CREAT | O_RDWR, 0600);
> +	ASSERT_GE(fd, 0);
> +	ASSERT_EQ(ftruncate(fd, (off_t)self->hpage_size), 0);
> +
> +	addr =3D mmap(NULL, self->hpage_size, PROT_READ | PROT_WRITE,
> +		    MAP_SHARED | MAP_NORESERVE, fd, 0);
> +	ASSERT_NE(addr, MAP_FAILED);
> +	ASSERT_KERNEL_MATCHES_MODEL();

[Severity: Medium]
Can a failing ASSERT_* here or in the rollback loop below leak the
hugetlbfs mount and subpool reservations?

fd and addr are local variables not tracked in self->ksys.rm.  If an
ASSERT_* fails while they are live (including
ASSERT_KERNEL_MATCHES_MODEL() when the rollback bug triggers), __bail()
runs FIXTURE_TEARDOWN() synchronously before abort().

kernel_umount_subpool() then fails with -EBUSY, ignores the error, and
leaves the mount, /tmp directory, and min_size reservations behind.
Later tests then skip because resv_huge_pages is non-zero.

Tracking the file and mapping in fixture state, or using EXPECT_* with
local cleanup before returning, would avoid leaking the mount.

[ ... ]

> +	nr_rollbacks =3D variant->min_hpages > 0 ? variant->min_hpages : 1;
> +	for (i =3D 0; i < nr_rollbacks; i++) {
> +		uffd_copy.dst =3D (unsigned long)addr;
> +		uffd_copy.src =3D 0;
> +		uffd_copy.len =3D self->hpage_size;
> +		uffd_copy.mode =3D 0;
> +		ASSERT_EQ(ioctl(uffd, UFFDIO_COPY, &uffd_copy), -1);
> +		ASSERT_EQ(errno, EFAULT);
> +		ASSERT_KERNEL_MATCHES_MODEL();
> +	}
> +
> +	ASSERT_EQ(close(uffd), 0);
> +	ASSERT_EQ(munmap(addr, self->hpage_size), 0);
> +	ASSERT_EQ(close(fd), 0);
> +	ASSERT_EQ(unlink(file_path), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();

[Severity: Medium]
Does this loop detect the rollback leak on the min_only variant?

On iteration 0, restore_reserve_on_error() leaves [0, 1) in
inode->resv_map and free_huge_folio() restores h->resv_huge_pages.  On
min_only (max_hpages =3D=3D -1), statfs() reports -1, so
ASSERT_KERNEL_MATCHES_MODEL() passes despite spool->rsv_hpages draining.

Later iterations target the same addr, so vma_needs_reservation() sees
[0, 1) and skips hugepage_subpool_get_pages().  Unlinking file_path then
evicts the inode and returns the stray reservation to spool->rsv_hpages
before unmount, letting the min_only variant pass on an unpatched kernel.

Rolling back across distinct page offsets and probing remaining subpool
reserves before unlinking the file would expose the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D21

