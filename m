Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD7A9606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bqu9J5fB
Received: by kanga.kvack.org (Postfix)
	id 99F5D6B05BC; Mon, 14 Dec 2026 21:58:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 950E46B05BD; Mon, 14 Dec 2026 21:58:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83E576B05BE; Mon, 14 Dec 2026 21:58:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3D4306B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 762E2C05F4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:55 +0000 (UTC)
X-FDA: 85544710230.12.29FEBE4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id CEF894000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:53 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bqu9J5fB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303534;
	b=XKf3Thtrba2m3tiuSVJpHflgLVoGeRER+0YwmOFMzPTUmpxSr9vUOencRIlM3/FS/EEHcb
	dFm+0YvztGBqmDnOC1XEoPRl5+llHGVGVDxiezQupnslqX0Qx7RBvT/okxhzJcgh46RckT
	NfbJr9GxNDpVY6PBhqOzvzLO8TsKuL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303534;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SpbHMK7UUTnHn2TZOA4gpDdeXakeT2ZayH7wtrDkZek=;
	b=KmDQpOW7IX5UQc8yu+2NCwxwIlR5hS9wCgZ90L6TJZ3/w1Leh54CWtcX3bIPp7j8UL4wge
	ShZjMPl+j8O/ir3myCOg1vE64gHpvmPnRngRIXoxO6rkbv6VR3m6wIa6hQoklIOtaMfR7a
	9tPzRIojjRah/7iGD5hL4TS864a0dK8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bqu9J5fB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2F6C140224;
	Tue, 15 Dec 2026 02:58:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C76791F00936;
	Tue, 15 Dec 2026 02:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303533;
	bh=SpbHMK7UUTnHn2TZOA4gpDdeXakeT2ZayH7wtrDkZek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bqu9J5fBAVDjZHA9hikKo27HN17iIL81IkjGGgdiGr6ynsVHfl1piSa/XB0TUM14t
	 SGbNCi6V1C35aPD61hm+3klTSjhapxRNOjH4G5iSemfkhRlYUdP+IIh4W+AnOpfZp8
	 mLJ3xxm37lkv4d+IYR54jWUsLcykw+LgtNQKtwVER3wsRqqS1gdi5yUaGhTcS1NPVI
	 T7Vl8L810gaaPzDQ0Ve7tFVd9L2M/w3XBNKukNQsYUqhepSXXhx/7rInsOUrkb3+ig
	 FKcRfAtoaO/NKkyERZin55fSi1vc0BkYu8y0guIo2rnC3/6rJTyBxlbIABWlMIJCd9
	 vWCzYwkGIOYvg==
Message-ID: <sashiko-outbox-269864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 14/21] selftests/mm: add global-OOM unreserved
 allocation HugeTLB test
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
In-Reply-To: <20261213-hugetlb-accounting-v1-14-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-14-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:51 +0000
X-Rspamd-Queue-Id: CEF894000E
X-Stat-Signature: em44849cfjmsdsxt1gqmdz5w4s3rt8ae
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797303533-821210
X-HE-Meta: U2FsdGVkX18Utwr9WZEnB8qG98D0xZ7w0caDBCmwDH5OzWbG2oUMsccBo6ec+7F6IIIqZnibnv8HCERjs4IOpdQRe0dAPa9pwsV0TShrIcZRSYXsi84S3PE6xb5WeYUj85sNvvLuh77es4hWnXdTkpN77siOHhIZRRh//mjdLXZtf/4UvG5xOMX+DU5IXKTLgzzTLCP/3oUxq0R92CC05uKNvEsRquExnVSUiOz/HzsVVo2MT2vMBHlxuPV/2cK4Ug4iMVo0ekhKPfOZxuDemBlKWRMLzMmsIKfNH3UzCMgqT/0JvkL/bsUqegyJRSWu6IlwRSpOylnPQaVs35CpVC8DXzG5qoAnzNMz1IXQEC6r6qYVQyQrc8EJhHwQ1ytSL/uhm+BmS9mjmKsF0ntIobun2RVT9ZiZRILjSCkWF2wlgsXItSiB6rZX9Z6BhBHaAseO/J3tSQhHu3+nl19Rig0xa0xg1FXQ8CO5SUpF1TmfICwBZhmLdn4kf/tQi8nvf2jBsZhtT+PBS3VNH5EZZ8bBatGN9NvjeAntVj5gXYA5TIzXBfp6IhU0I1PsdwtzWom7zBUnHSCI4TTEzWLeKBFeapaLH+JjF1M2sxJwKaRVBbjJc+cbKmZWE11LEEKipEiFkdV5qDMpwA15Sgv7PnV1giJmRezkctEU537LFZipJJeL2sZ+H4TS4ax3HFztY9e+o1G+K7mPILxWiGLmeHVb+g9OFR1ehIEBkeG1WkJxbh0s3t5F+ytURvcsjo3o3JJraNhoeiNpe/yUPlUZCA2WUeJWvoKUp82XPYV5rhKhqFAEZtZ2VNOusgQ7goPWXx49yWcyvBYXvjeL1b++yDrPO4TaI7kUq6RRke+qbcx+xAKnCLFzVov/WYyCQDnNjsQjgfj3uB9ZqVHh9SFxaqpi7KPcdqy9gXN3I35bdOyVLBPOgiDvlhz7jkO4q7fQr8rttF+2Dpq7wChnCvx
 oiiu3LgA
 Xzaxyocuy4dTV7bJwKLXa8f99LTBpCa2X1kZZH9z5NOjc8mcqgJmt6XfW6DPfxP5zWeHC/H2o8pbtXhdriQcy0SIDa1EkIkrowke9Fv1nzKJIBxt+Old62441gqZPB+4Z8JPYPvNEd3Lj6Pp2YU3hAUGzHLIzZF5+0Yr2gzbNhOSc9qMoOPBHLdHewcvYwsG3CwqW6NyPSPdoeF6DMNEf7xVpLNAQ+9ffQLa9c3srayAJpl1ebCEYqy0y/2W3vCYyklHwxGbIPqywpiAgk+VzMmImVuV4Mi/U1b6NvL8sUje3gYC3N0MBJigFU6l9muz+r6sLbBTrImrvoPfrKMEIR0OMczRwlesDufzkuN9M83QKZFUd+DyudG20f7Ko+FJ1GbLLxdOeuxJ/hlma2Dpd/vxnpJzWC2B/8k+mvqUAq9CBg9VjEw/w4PdkIkUIw/vaSzr3BK2TmgieJt7Mny+d5L6saOJpv6V3YL2lEPvTUkp3bf2zygkTz5bF+Fff070LQl7rie+n7vr+yveOALbpL8m+M3ulMygbkroMjaPQAFHJKLjue76kfY95mR/8GHPoMTSp4WJGucRK/z5ufa2Q3Y+rMF+SdALlZOZW7JO8lXI1n9SEelQ5JZd0Isv+3WJEbz60kRdCYY//38V4tUMCqp2ylJdUSCBLHYqMixZ+oomrJw+i56QxfD0xgtCpJxrD0pIy9QB6+xqraQ7nFXwfL7CrgG9tEzM+RqDCEEjsAR98LiNkE8WxSKuHIpNyp0OmsuiOvWelPinCvR0eNPaGTQYbCjUlCWFDdvHUPb8tRGBQn5nXxPpekBpvhgrhr/GEdDVPeellmoDaUNmbrW4rml4/ErwXXO2bixIa0YOMkTE88Sn+8eCXX+072uIQk+R8RGPOneCsgK3aczk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/mm: new unreserved_alloc_global_oom test added
  without kernel fix
- [Low] selftests/mm: unreserved_alloc_global_oom() leaks outside mmap
  on assert fail
--

commit 1968d3ba7e064b28ad7489119649faaf9b7d6e62
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add global-OOM unreserved allocation HugeTLB test

This commit adds the unreserved_alloc_global_oom test to
hugetlb_accounting_test.c to verify that a failed unreserved allocation
under global HugeTLB exhaustion leaves subpool quota and global accounting
unchanged.

Link: https://lore.kernel.org/all/20260428113037.88766-2-enderaoelyther@gma=
il.com/
Link: https://lore.kernel.org/all/20260515202902.461539-1-devnexen@gmail.co=
m/

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index 45ec8d4890c9a..4ed0f4b184e92 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c

[ ... ]

> @@ -662,4 +663,66 @@ TEST_F(accounting, unreserved_alloc_oom)
>  	ASSERT_KERNEL_MATCHES_MODEL();
>  }
> =20
> +/*
> + * Test unreserved allocation failing due to global HugeTLB exhaustion w=
hile
> + * the subpool still has quota available (used_hpages < max_hpages) and =
its
> + * minimum reserve floor is already drained. On failure, alloc_hugetlb_f=
olio()
> + * must undo the subpool usage charge taken before global allocation fai=
led.
> + */
> +TEST_F(accounting, unreserved_alloc_global_oom)
> +{

[ ... ]

> +	/* Exhaust all remaining global hugepages outside the subpool. */
> +	outside_len =3D (size_t)outside_pages * self->hpage_size;
> +	outside =3D mmap(NULL, outside_len, PROT_READ | PROT_WRITE,
> +		       MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
> +	ASSERT_NE(outside, MAP_FAILED);
> +
> +	/*
> +	 * Subpool quota still has room (used_hpages < max_hpages), so
> +	 * hugepage_subpool_get_pages() succeeds and global allocation fails.
> +	 */
> +	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 1), -ENOSPC);
> +
> +	ASSERT_EQ(munmap(outside, outside_len), 0);

[Severity: Low]
Does a failed assertion here leave the outside mapping alive across
FIXTURE_TEARDOWN(accounting)?

When ASSERT_EQ() fails, __bail() runs teardown before abort(), skipping
munmap(outside, outside_len).  Teardown then checks hugetlb_nr_resv_pages()
and shrinks the pool back to orig_nr_hugepages while outside still holds
global reservations, causing a spurious failure and surplus hugepages.

Saving the return value of kernel_allocate_unreserved_pages() and
unmapping outside before ASSERT_EQ() avoids this.

> +	ASSERT_KERNEL_MATCHES_MODEL();

[Severity: Medium]
Does this test fail unconditionally without the kernel fix in
mm/hugetlb.c?

Neither this commit nor the rest of the series updates
__alloc_hugetlb_folio(), where out_subpool_put still gates subpool
rollback on !gbl_chg:

mm/hugetlb.c:__alloc_hugetlb_folio() {
    ...
out_subpool_put:
	if (map_chg && !gbl_chg) {
		gbl_reserve =3D hugepage_subpool_put_pages(spool, 1);
		hugetlb_acct_memory(h, -gbl_reserve);
	}
    ...
}

On the max_only and min_and_max variants, the failed unreserved allocation
leaves spool->used_hpages incremented, so ASSERT_KERNEL_MATCHES_MODEL()
fails on the statfs() f_bfree mismatch and breaks run_vmtests.sh and git
bisect.

During min_and_max teardown, subpool_is_free() also sees
spool->used_hpages =3D=3D 1 and skips releasing the subpool, permanently
leaking struct hugepage_subpool and a global reservation until reboot so
later HugeTLB tests fail with -EBUSY.

The __alloc_hugetlb_folio() fix should land before or together with this
test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D14

