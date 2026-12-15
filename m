Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB269606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuHpbn6P
Received: by kanga.kvack.org (Postfix)
	id 9037E6B05C3; Mon, 14 Dec 2026 21:59:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B5E56B05C4; Mon, 14 Dec 2026 21:59:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A6166B05C5; Mon, 14 Dec 2026 21:59:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2D40E6B05C3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:59:07 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9A6F8C03AD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:06 +0000 (UTC)
X-FDA: 85544710692.17.30C3D39
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 0115D2000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:04 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EuHpbn6P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303545;
	b=hoeT2QcerzhcwdCMnsaidyxrCt/5a/UxCj4i9U3sIuZc9/7f6E+MGmRL7IfYqigkkSzy9L
	X62e0445qNB8Ve6WG3FqnBIXEdcKYeA0W4WvvsesWW8WAKr3rS3F3OzFXUGg1h8mVKhzee
	rMEK3arRsyISE4j9rSb91Snhyiue3sU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303545;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KotsVOvXpBsVJBzdRxdEZFLnDyiCTWV12/c/C5Wfp+E=;
	b=O+r/DRNTcw/MXgUVs5FxEjO2GeUTTbcYgzdp2Y1HffgpoPxi8HJS4fIeApMRjq3v1a/RPG
	I7MG1M0jfNBWHHFZD1lbcPAaSC3SEdqrCa0/1z43BFGhio4DzbrzzrMwYhpIPusYJFezX2
	/fFhBHRhlZ5zw9TZ9n0xtndMyx4LbWQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EuHpbn6P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A94756192C;
	Tue, 15 Dec 2026 02:59:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EE321F00936;
	Tue, 15 Dec 2026 02:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303544;
	bh=KotsVOvXpBsVJBzdRxdEZFLnDyiCTWV12/c/C5Wfp+E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EuHpbn6PpxmssoTaj1g0i/f/4S4h+8wJkMl0a+ybzmRlKFjDwfG1/AEKvskvf2eaV
	 hirYZtXlg3a9to8pEa/79PA4ts28QzRtUdA94XbiSJPYC2C8ldWVCpdOZvW27S/2Cf
	 UxRtAJrjWQZ+JJbSw/jOT6njXl74k7/UuQEnMg430lWJ6m/imnXGbumN18RRic9sra
	 3sLH7M2AO8D18pL8lfh2SCfeIkAsftI+hX9F6haqEzpLM4DIkrEnEAthZq22Dmem6o
	 f9hCgKerDyNXRIrGQtxSNifI2GPmBCeufasgI200oIrO2IyXgY8Vg7K1XPoHEbtZwg
	 Z7kjsS2O3rs+w==
Message-ID: <sashiko-outbox-269869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 19/21] selftests/mm: add pinned
 unallocate-to-reserve HugeTLB test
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
In-Reply-To: <20261213-hugetlb-accounting-v1-19-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-19-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:59:02 +0000
X-Stat-Signature: bo3m5f1bfsxq5gjqoq8n4sexfsufpa1m
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0115D2000B
X-HE-Tag: 1797303544-506070
X-HE-Meta: U2FsdGVkX19BO/rG1HKRQlInfyIFVEx/3wc7II6QxXXp9UX9R4TRpC6H2Rv72b7ERIOoplW8IQyA1PDgOQwChZxs8L4KpADqh+1KRjOnIFgySzcQhZ8nOYjy2n7sPkn8HKqcJBAlW0RN+o3o78Mk3cg3ZEbsgoKbkK7V1PfzqMGwnp8psZZDYvLQ071OX1QUXamWJFqe9uNBDMDn3XP6t9u0DRXVCC50FsnjIVtgkNqzgQvU0+GRoabZdNmS3kuEgA/yJvq8ogBgBY1qDEaqcoT1tzFdoa6xa7woJA1aVU2Qp4AblOAg66I2iU2fFQM1ZheCD5wn8oTpFdJCpLIcRMzVwsQG9emuqJawKqwe4vqeN1MZ3fu1r4ohtmBvq/6J4HIih9jKYcWe6v38Lj3QsNnnx9z94c9xhkM04V1f/fKSOgOt9a6FlDGPgovZzX0uDv+ppViwDRpf/dP7DWy4EAP3Momw/NXb0aOtsdPpVtpNrqCvRSIgObnWdbyOOafEK2hX/ehdKSMKXQN0C2hfmr+hBdU1eA/zXqnmKt1kNSrXxeoQnD2sNyVGRRtC4ZRRNuKSwOLPT0AgwCbsCm2p9K9BNh7rKrmIki8/4p37r7ueE06WdJE+G2fah9Wqp4YUiECdvwyjAihw1VdXJ8LIIRlqlOhCuGGzPWH/Q6rFpsa467+dLj0S70k8/LhDxGrseZZ72Wi+Y6qvFvbT5e+wVCqf18U1XhfQfKWR7dVK4/rsnvl/PIVMcK/rrdoulpVHvIq53LGSuciiOyYcWxINJ1iaToyracDpgzmCX70Y9qq86ajcTcTf/8GyiWikoB5KLKJaqfzv7UGYVNAq0qLtv+8s/8tuAhKH5uMavp8N7COqidHzWeilkmZVdPmSk8SoWzr0wygjouifo9Ke0ThSa7g3aTcMRGzKTowtrfsWC/6MrGGG3uZC6QCFkw9EkmrbJxDF/ok/Be0z4tTxLmt
 e9xCMeFo
 KY4mdqphd6SJkeMVKDKKBnkFfbWdfLeiMhiCpxsECU8tpEeuPcoB7rUhLQuZSNjU1mgP0cf7lKVofgQg7H1s0pRYcMrCcCqUkOwXO8eGbtlXK/fIArw3mQn6AtvyCBCCNtSOWiLDc07EhhE5eosMwKFl+1+Fc8frC2jeYAF/OBhThbSUa57oB3TM9BNaXig+iw33/s8iHbl56uMHqo+rDGYMBRNZoPO6ehrQpBI2VVZuJZVM24l1lMD3M8Ua7MJFz9r1Kv7ngIByIG+9ZtKtZtySVgNqBS1auB5twXigjOROucnt7Xc2vM0mX/1g+AgS7okqlLiXP3rUYnTONo3HuZmMZ/p4Y+3n1ghh5yzku2Ma6vngXnpvnC8RVA5cVKW9Uy+89yQsWQFRczDNyzv6Ow1ClX/UAqwjgcR+ngXDY5ls1USQA/ht/8ITBIrbibb9hp/VdMiPeDmVcHl/Scxn+qR1QhbpM8lUKupXaUcd2pJ/EVRHarO1e5UUBW9cr5TNPk9dyfSFcKw2P+n4RAWS2FgdYaGPCGKQhtYHAtSlH/jgbWZenrYQeRahfN84VyKAsd51FpXz8ZzQV5LGOhwoBbXFE8aArN/3gsM6B0wY/ExK2Z3eHCbUi8IG58uqei7ZSs717opfrtQ4fe6k5bVORQzG6uxMmJYNg+9HVo5pjOp/beRinScKGCeWhXlzXRb/O461jq5Xj/FfAP/0uJby/barqeugWRzmDGSD77Waxw+X3aqA4XfxppgEZeTTfARhsdokIyfzfu9WfFXsj/hH3pAinodsmHPwgM1hX50iWjEZpGWN2StWxOsuGQWAN+eY6mjO/xZClTgg3BvJRdhZxvnUMP0SknqMwdpB4LhDrSY0VYywJENIQjhnx4A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/mm: unallocate_to_reserve_pinned fails on unfixed
  kernel
- [Medium] selftests/mm: min_only variant false-passes in
  unallocate_to_reserve_pinned
--

commit 966f6b47d2790cb376f0f04f5a0545086da3bf2e
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add pinned unallocate-to-reserve HugeTLB test

This commit adds the unallocate_to_reserve_pinned test to
hugetlb_accounting_test.c to verify that unallocating a pinned private
hugepage does not restore a reservation across the five subpool variants.

Link: https://lore.kernel.org/all/20261116-fixes_hugetlb-v2-14-4dd9e94ea9ac=
@kernel.org/

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index c32bdef856419..0328040680c13 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
> @@ -906,4 +906,51 @@ TEST_F(accounting, unallocate_to_reserve)
>  	ASSERT_KERNEL_MATCHES_MODEL();
>  }
> =20
> +/*
> + * Test unallocating a pinned private folio. Unallocating a pinned folio
> + * must not restore a reservation because the physical folio remains in =
use
> + * until the pin is dropped.
> + */
> +TEST_F(accounting, unallocate_to_reserve_pinned)
> +{

[ ... ]

> +	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
> +	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
> +	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +	ASSERT_EQ(kernel_pin_pages(&self->ksys, 1), 0);
> +	ASSERT_EQ(action_pin_pages(&self->sys, 1), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();

[Severity: Medium]
Can reserving only 1 page let the min_only subpool variant silently pass
even when the kernel reservation-restoration bug is present?

For min_only (min_hpages =3D 2, max_hpages =3D -1), 1 page stays below
min_hpages.  When MADV_DONTNEED erroneously restores the reservation and
sets HPageRestoreReserve, closing the mapping calls
hugepage_subpool_put_pages(spool, 1).

Because max_hpages =3D=3D -1 and spool->rsv_hpages + 1 <=3D spool->min_hpag=
es,
hugepage_subpool_put_pages() absorbs the extra page into spool->rsv_hpages
and returns 0, so h->resv_huge_pages still matches the model.

Releasing the detached pin before unmount then lets free_huge_folio()
increment h->resv_huge_pages from 1 to 2, reconciling the discrepancy.
Reserving and pinning more than variant->min_hpages pages (such as
max(variant->min_hpages, 0L) + 1) would expose the bug on min_only.

> +
> +	/* Pinned unallocate-to-reserve must not restore reservation. */
> +	ASSERT_EQ(kernel_unallocate_to_reserve(&self->ksys, 1), 0);
> +	ASSERT_EQ(action_unallocate_to_reserve(&self->sys, 1), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +
> +	/* Closing VMA detaches the pinned folio. */
> +	ASSERT_EQ(kernel_destroy_resv_map(&self->ksys), 0);
> +	ASSERT_EQ(action_destroy_resv_map(&self->sys), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();

[Severity: Medium]
Does adding this test break hugetlb_accounting_test in run_vmtests.sh and
git bisect because the corresponding mm/hugetlb.c fix is not in this tree?

In hugetlb_unmap_range(), MADV_DONTNEED on the pinned private folio sees
!folio_mapped(folio), sets HPageRestoreReserve, and restores the
reservation.  When kernel_destroy_resv_map() unmaps it,
hugetlb_vm_op_close() returns that reservation to an empty reserve count.

This underflows h->resv_huge_pages (and prematurely decrements
spool->used_hpages), failing ASSERT_KERNEL_MATCHES_MODEL() on no_subpool,
min_zero, max_only, and min_and_max.

Aborting here also skips kernel_unpin_detached_pages(), so fixture
teardown unmounts the subpool before unpinning and triggers a second
temporary underflow on min_and_max.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D19

