Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7106C606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGPQavJm
Received: by kanga.kvack.org (Postfix)
	id 1632A6B05BA; Mon, 14 Dec 2026 21:58:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 139F96B05BB; Mon, 14 Dec 2026 21:58:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 076C66B05BC; Mon, 14 Dec 2026 21:58:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 490A56B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:54 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 91F151205F3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:53 +0000 (UTC)
X-FDA: 85544710146.09.4EC5D65
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id EE1681A0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:51 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lGPQavJm;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303532;
	b=OpArX3UmYTINf4xfiab6O8AGMbCb+XGAdRP6dKr1NWWBf+bNZUBq6Dx8RW+5MflwAgMYGn
	+stX6Oe8tHVZuDPVl7Aqa4WyFre9CtPyIg+unVgmS2dStRf/Utqe8TIhlO+TEiczN5GLBv
	JWyIsmEZ+P4NAgmhPHSXsK/LgEFPAME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303532;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DSFVqCuJrwCKhyC5yPfsLVl8kZMOJq/nRvasdA3NB0c=;
	b=v2MbAwyKJVCPpcCj006O884GJ6JFkhQZr3aRIuhzNoROqO0Gmmo8Fa76DPAQXxIC58N+Cm
	XWs56o4NbGBym6KwMvjXvFTSj9nsVcZwXdoiVzReN2U8crYGXGowTXAdAqlNoMhMS8J94m
	JrcCc+TliXJxnw2AXUXtz36Kmfb5Fj4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lGPQavJm;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99E006192C;
	Tue, 15 Dec 2026 02:58:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F701F00936;
	Tue, 15 Dec 2026 02:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303531;
	bh=DSFVqCuJrwCKhyC5yPfsLVl8kZMOJq/nRvasdA3NB0c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lGPQavJmRVtLvUbt4ZVkVvAB8MmA+ah5/BOnOdJF+InMJOxiCG20wz8z9ph0DI7wT
	 nxhgY9X35mGyTLg0z2jilafjLjzvlO/ldxXyBz0oTvOLfJWQs6cOfazMmROzGfUqZz
	 B2IWGRrEUaDKhM/+qz4DqZk0LkQD40skUwwwZ0ehd0+++yQahMFUavLqTkdASKwXEV
	 wqbqZWRvzGUFG8J+ogYGQbKkhyNvrCq2ikx1evDKOCCFdzS2Q/MrLnB0K0+7bR/P6n
	 UZi3AGKjV2pzF2uv+fUSpGCbUjpXLDz5Gj/UBHf8y0St+RaSuaCYKPa1hzL2eP5KYh
	 Oh89kHonSF0wQ==
Message-ID: <sashiko-outbox-269862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 12/21] selftests/mm: add partial free of unreserved
 HugeTLB allocation test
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
In-Reply-To: <20261213-hugetlb-accounting-v1-12-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-12-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:49 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EE1681A0012
X-Rspam-User:
X-Stat-Signature: sf46rgomrndcyscrkccpxonukzqsbcku
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303531-360580
X-HE-Meta: U2FsdGVkX18zYP3KPy4Pw7Y0ckys7BDsAFLbGEyT5xx7ZRjwof0gylD20g0VhyFHLiuXDCo4wjDsaWt+EIVBzqMlo5QdRJaYAO/ECtdDu9E0Thgp3pCSzHvaAppnp/K/zJxQBMJUeXL+c3LpN1HLGeK6OB2m8AQdbQpOo5xG/kb6d4k7vZRQAh1d4rT1A6Vvt3mLzKumy9kISbygZKbrngl2F9OB4BnGZDTEjO0WAoxnxEbMHiCOfCeidlyk4P64RwRvNe4jznjF/0bXUiwhx4cYxk+m1XL/XPJPuPzJzcplgWD0WUVuzVG/O1GDhgvvX9/PdXxwycykMfTTzBp3ZUrylAfenlvw+yCopNbEl7S11zKinMbmZgtOck6Bw4J9cwkCCtUZDLPKYluQit4oaIIbzFleBLzmSjGJP69meL6qdYf26sAY6UUCHM9AWTprLw85VZftdrPJpN4NxYFNnuJDha/KdlJFzvyqD0b6Owky2rQbVManBpDfCCdc+BlUEL+7rIW/usGhbvHI6LvX7yfCRknqD6CPuXAZvwbZcsD8MtC059l4fPjAv0R0HQ5vBonCA6Ji2gYNyY+/NGXjEHchGkNTjYpCCozK5700PB6mdqf/lELFNtG8RQwiM0Rco5jdnmF1DkbY5kdZp3JXteA/KNnvIF+B6LX+/Z4JwEa+SkKwLbJto/DA/WvVXa15IUSWwrDwoH1Q60Ci454FE65EQsgJHgugAQdTaDjfa3PlKFX19XE27h6qGeUA8AWCrcCYZYkHVj2SuM0ycLuvTz3QHBLdo0Cf1k8pw2tw/xAMj5sloyHfx73E0KeLOZqRDQaUMCidikNbTTMvodvG3XNm7s7xvmvQjSs6FMHnZpNkmBKOOwLqhhq4FIqY/WvRWC66BocZxzUVW65QANcKnrOKhF0dkjDHNsJDbM0kG1Fd6SzfL+UD8vhiVrljJT0ZQGF6OlabXF7JGIEG7xj
 WIl0GRwE
 fiwqo9nYUPBSQituTiO0m+NFW3IS4U8yMgnH5asMht3SdNRbHDVMSjFu/IxekQR95ELpWJeH9kzKS5jPEOiW5YmYgCXegdNWIbgtymFRy+LbOTp9q5pOXjvxID/eWqIFL5OeLS8XXqZQANAzKMMsq040ETFxRb/PnBCifuBRN811mgTPpiAEJkeLVxfl5tnwkjzi9r6swN2bftgCtLa4qrEbVtbLG1mT6esjUhfLlL+2i/aOIFequhleF4RuLuAAD1CC1gL/oLUM+u4+0/16Xw3+2ZZ6epPvccMg0LixB3mbKWLUCZ7Rg7mMyiX8qxLfhr9VPiJ7vVBIpwdwECn7HiMJhh3wF74xm9Z/C/qQT3H8M/cLhh0shISdfe5TPlEmPdO6FMcpfRMX2CbRrM+JuMnsm+vh+nwGxCjCtLy8fTHGgX1gXLO41cn4anfE+RITFA4PyLx1oYb8ptFKhvsli6pNu8VijtRNVnWXXHR6FyyjZXqBtSR4A8RpUyv7UphnaV/l0H46x3lzkY+Y4YYI+2vkvE9JRlGDgGXFiL71L58FFrRMBr/igOtht221cr31SLbG+KyZFmVPfHDhaJBp4nC61s7eK4FLWhYDp0ZlbUBBNimXn9Y8YK9hPHV3rViPr+XNb0Y9YJXujvmK7eAA/1pZX3H9POabdz0cL9E/fuggJ4PU/tmGOr07/rFdArkNnLksor9V7sbmIlBfsfu/laFkva2abwGaeEe76lboSvSmsrR+I+i0RVD3rhAyWafVujH11FSGKFxnCEzxY0quyOSRet58gf+I1HfHh0Vvfs3cWABeyaZ8F7zALjf7MpzDeV3Nx8RmpXePsBZDxcK0vfbsr13lpKXvVNpIXRgUqPsmr8QfTyIcAzsuHkql4lcmQ04b9aomvTkhDbD8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/mm: unreserved_partial_free fails on min_only
  without kernel fix
--

commit c5e695849f421421355e73d8f655792cfec6d76c
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add partial free of unreserved HugeTLB allocation test

This commit adds the unreserved_partial_free test case to
hugetlb_accounting_test.c to verify partial freeing of unreservedly
allocated folios while another folio still satisfies part of the subpool
minimum-size floor.

Link: https://lore.kernel.org/all/20260907132055.26696-1-zhoujinmeng@byteda=
nce.com/
Link: https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-use=
d-v3-0-38aae9b5ccdd@google.com/

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index fd9b29389ed79..eeb4dac428d77 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
> @@ -576,4 +576,45 @@ TEST_F(accounting, unreserved_alloc_above_floor_and_=
free)
>  	ASSERT_KERNEL_MATCHES_MODEL();
>  }
> =20
> +/*
> + * Test partial freeing of unreservedly allocated folios while another f=
olio
> + * still satisfies part of the minimum-size floor. Subpool floor refill =
must
> + * be capped to the remaining deficit below min_size.
> + */
> +TEST_F(accounting, unreserved_partial_free)
> +{
> +	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
> +				       variant->max_hpages), 0);
> +	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
> +					variant->max_hpages), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +
> +	ASSERT_EQ(kernel_create_resv_map(&self->ksys), 0);
> +	ASSERT_EQ(action_create_resv_map(&self->sys), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +
> +	/* Allocate 3 pages unreserved (draws above min_hpages =3D=3D 2 floor).=
 */
> +	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 3), 0);
> +	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 3), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +
> +	/* Free 2 pages while 1 remains allocated: floor refill is capped. */
> +	ASSERT_EQ(kernel_free_pages(&self->ksys, 2), 0);
> +	ASSERT_EQ(action_free_pages(&self->sys, 2), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();

[Severity: Medium]
Does accounting.min_only.unreserved_partial_free fail here without the
prerequisite mm/hugetlb.c subpool accounting fix?

Under the min_only variant (min_hpages =3D 2, max_hpages =3D -1),
hugepage_subpool_get_pages() and hugepage_subpool_put_pages() in
mm/hugetlb.c only update spool->used_hpages when spool->max_hpages !=3D -1.

Because spool->used_hpages stays 0 across the 3-page allocation and
2-page free, both freed folios refill spool->rsv_hpages up to min_hpages
and leave resv_huge_pages at 2.

In contrast, subpool_return_availability() in the reference model tracks
spool->used =3D=3D 1 and expects resv_huge_pages to be 1, so
ASSERT_KERNEL_MATCHES_MODEL() fails and breaks mm kselftest runs and git
bisectability because the kernel fix is absent from this tree and series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D12

