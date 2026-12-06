Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2C9E606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEPnzcGZ
Received: by kanga.kvack.org (Postfix)
	id 75F886B05B8; Sat,  5 Dec 2026 20:26:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69A976B05B9; Sat,  5 Dec 2026 20:26:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 563176B05BA; Sat,  5 Dec 2026 20:26:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1316A6B05B8
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:26:37 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3B938C04A7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:26:36 +0000 (UTC)
X-FDA: 85511818392.24.97A6EFB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 94E0816000D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:26:34 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=WEPnzcGZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796520394;
	b=CqhthHEb49gWFpIVJcqNzcJ2qcYnz9Fdszoz38ulirTGBXlrp0N9C7nYhmNTTDj1ddW3Qa
	uTUeUxjnHiK8cPws37PdNMyhJox+LuLLCde39zw2UU2E04qf46zP7EL7ZcurmtwEstvdkH
	zI38VRxP6GxA8hdGXcXQolvIv2o1YlM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796520394;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z6lTEvcrrR3pC2xwCktUJFimuG5RX/w2ZdzqEWjDvFE=;
	b=1RYvzrRzRpxjPJqjHpDS7skKhbfYtF+xWtKYJG1Cf6V4mNHT4cg8Moq2XqIUDWy5nHbmVY
	J/dVxCwZvIXW2Nd2GHlQaoy/n3oD8wa9VctKwugx/ujbZZ0+C4fXIuANSrNxZvESOJN0II
	lr3/Jq9RMjfTeMn/INidx8CATYkGBjI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=WEPnzcGZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DBEAD408B2;
	Sun,  6 Dec 2026 01:26:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CD9E1F0092B;
	Sun,  6 Dec 2026 01:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796520393;
	bh=z6lTEvcrrR3pC2xwCktUJFimuG5RX/w2ZdzqEWjDvFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WEPnzcGZ0KuI+XeNayYaDj71/tIbPVGJQCJmTdwsvIgNIqDqFDyeo/E4NdUYFiPsd
	 ZwG7sQOl1jEiuiJU/Zod1zBw8ui0vwslA46x6ZhnxKXhIbzxdPARUsLLBIlYPxiP4j
	 iLIku/ide5/++iRNIlIkHKHgJ9xiQ2KF9cONliDOZDZByOzq5shM9UiBq/w14wB5i/
	 ChfMOfLS4k/OLmqeqLae6VyFPoH1bJcDwCrjKC5o0KK6xdvIgzo8MNZY+BsC8i2Dm0
	 rASTP+fDSoAtVGSlwHh5v7PRh8PdbxCl16cVYVgJ/5nV+Tn54JPPCZQF2Gsyou6RWM
	 7mIJATHQxtZAA==
Message-ID: <sashiko-outbox-252035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 8/9] lib/test: memcpy_kunit: add copy_page() and
 copy_mc_page() tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, catalin.marinas@arm.com, will@kernel.org, akpm@linux-foundation.org, rafael@kernel.org
Cc: mark.rutland@arm.com, james.morse@arm.com, robin.murphy@arm.com,
	nikumbh.adi@gmail.com, tony.luck@intel.com, guohanjun@huawei.com,
	mchehab@kernel.org, lenb@kernel.org, xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com, tianruidong@linux.alibaba.com,
	tongweilin@linux.alibaba.com, baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
	david@kernel.org, liam@infradead.org, vbabka@kernel.org,
	rppt@kernel.org, mhocko@suse.com, ljs@kernel.org, surenb@google.com,
	shivankg@amd.com, wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com, ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com, nao.horiguchi@gmail.com, ziy@nvidia.com,
	tujinjiang@huawei.com, mgorman@techsingularity.net,
	kaitao.cheng@linux.dev, chengkaitao@kylinos.cn,
	muchun.song@linux.dev, nico.pache@linux.dev, ryan.roberts@arm.com,
	dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
	usama.arif@linux.dev, kas@kernel.org, kees@kernel.org,
	andreyknvl@gmail.com, dvyukov@google.com, gli@kvack.org,
	der@google.com, ryabinin.a.a@gmail.com, vincenzo.frascino@arm.com,
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
	dave.hansen@linux.intel.com, hpa@zytor.com, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	ritesh.list@gmail.com, sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org, naveen.n.rao@linux.ibm.com,
	linux-mm@kvack.org, kasan-dev@googlegroups.com, x86@kernel.org
In-Reply-To: <20261205012435.1406255-9-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
 <20261205012435.1406255-9-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 01:26:31 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 94E0816000D
X-Stat-Signature: kc873xfpzbuch3e9t3b1g1e8mh3grh8r
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796520394-740249
X-HE-Meta: U2FsdGVkX182iAq4C97GJ63MNvmZzOfFl4FRFCQn4RVsJGwow6hExJko2OhNYUlEMmdpSIh7d1tNs1nDPjO0UVDPqTMOD1L1UUiD5TytNYSqgm+/fB5Tsij/6pxWKa7i24DCVgPgB1vC06NYASzHagSPo0yxl+9GEC8eRVO9OsuXsR51AvkiLr8mxaVFP0u3F6T30QoCKdrtEoISzOTyMO+pl2Is54KArkltqoIxuVmHKtFBXi/9d5SFcSJBg8GLgukQlJySBWU1/4AvQwTQz+H7KQYdlAm+I2mn7Ro0z4Ex6pyFOI/qjv3NSNblle2aL1q4TG7jtc2PV/b9L323mu/uYazVJHaEQ54xI+oAdpkZbkOIuKy/Ss7+BAlbyE5DeRmPzn8TwZE+VvwphRYu1xPlBwraNT/EPjidZdu7RvLsQP31r/sUQy1qW5F48Uu1nRDjTjGc8hrSEG1qnxOgddPeXtyWVag/OLbwwJybDZvbsA2GUEIuIugBe4dq3ow3cZCRtyqxY5ucOYqNzsNqQ6dPnxVEb5ew8bhRIYFVaP+vR4TBcgJpjKFCgGviHKNUZdU7v66ERPOZwa5+hg7pMBN6e13jHVj10hPJx3l3dMr7ciT+DM4B99jZ5H2zYViGlXAO+SY9NwUNumGmJrfqlEb7R2Nz+ZWwahYRfR3clUdWXWRVa6bkQe2ENZjO2gBk+4a7kcGGnM2q0CulWS+2wOmhKQkmqncqoDhGxI2gL4QSS0YWjaEldxd1Geq5OABpDyNNT6Uoc2k0VA9NjRoZYHwXfn7PNvcmCmzoTfe5S4hAaMZzQ0rxRQuIVOwsJUZVPvl+osB133bdEb5csRGMU3HSMHEetxgR7UdwlKAx9b+GK4Xr2lJOh82rEvJ0ySR8Sn18oJsiemX3+MliLTJoPE7obvuBnovFYiRUaE2sQQ7fNW12Fw92TlHj0fk3Hp6W44v8O68De56YDZtwJ3D
 wgMHDfSE
 7gED/NgW86BOF54Io4EiXQ2joZDW8EyByAsPiOb+Q5fbwHpD0WM7bbU8diglzeiljM1U1UkGsL+mNVpmUK9QurAwy2pbkWDTUWxN3h/GCzJFEiT+bzoTb0piymtk9y8haUDa6BmZHW9BHGPInINr89twy5532CESeP2b4VbtIKrrS5Llq6nIWbi7KUhFvk6h5yqdHr67BQorXjcDxti6l51tvM3lTWavPXGzFHe9a9J3/ssXTfqL/lgWc9VPBcLJmtktjTuvVK/BPslDau/QImnmQDDcoaT2bOJpvcR1XeH8P6WcqyuH82mOYiVXfwtiCIeCSvfm3Zm5aKtIWCEtJI93ttSqk9qSjLHQz5LOLeRtT1R2+41wK5jnNa2JNpfRyb9gy777nN9X91TddCu84cMU7dPZsyAoLF5B/tQGhMpMQSKdLEMCpnLuF80ZCliim6a9hnqiyceFql7Kbr9qAwc6H7534Pip7cbYi2/f5LLDs8UE8A5Lxs0TjvogJOzNZG8FmTyrivut3eTfchsY7wKeUna4a8EKpV+00n9Q6X5+z9lzJq7yINCk3PQyV+zE4YtBdFnUg7cyGsj1FWJs9qKIyEvuwFXQBWR6ywGk/sHFEdxI/12X7fpFKATpWPtYuS+3lOIZG56TLOGU5JM7Q5jhjCqFYbc+CGQ7VY1pHILKZ31kaSPWfyJDTTzDUoZ/hi4+qucce5QervTXoOUzuTrwf0NrLTvgfDodZ6ON3S9OA/9K/U+x15ERKCXloSk1f4gWBxvFbFnbJ4bNLIjECcflIjiKOMrZhxkGAt6NBm3Q73o5LMZAGg+gJjl7TNCgNY8YFFF+wKJ5nApyXmIdrL64eNYYqzWX64ZtF64nU2av8uYnJ9zCXweZUVlCeAK5xmoFXeafx3ST71ElLAmm5a2vRwQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] lib/tests: static 4-page BSS and redundant page_pattern in
  memcpy_kunit
- [Low] lib/tests: init_page() rejects 0x00 edges instead of 0xA5
  destination fill
--

commit 690bd24ed06124a93662ef175f347a2c4a928eae
Author: Ruidong Tian <tianruidong@linux.alibaba.com>

lib/test: memcpy_kunit: add copy_page() and copy_mc_page() tests

This commit adds KUnit test cases for copy_page() and copy_mc_page() in
lib/tests/memcpy_kunit.c, using static page-aligned buffers to verify
page copy accuracy and guard against overflow into an adjacent page.

> diff --git a/lib/tests/memcpy_kunit.c b/lib/tests/memcpy_kunit.c
> index d36933554e464..8bcaaf9ab1ea7 100644
> --- a/lib/tests/memcpy_kunit.c
> +++ b/lib/tests/memcpy_kunit.c
> @@ -493,6 +493,67 @@ static void memmove_overlap_test(struct kunit *test)
>  	}
>  }
> =20
> +/* --- Page-sized copy tests --- */
> +
> +static u8 page_src[PAGE_SIZE] __aligned(PAGE_SIZE);
> +static u8 page_dst[PAGE_SIZE * 2] __aligned(PAGE_SIZE);
> +static u8 page_pattern[PAGE_SIZE] __aligned(PAGE_SIZE);

[Severity: Low]
Should page_src and page_dst be allocated dynamically for the test instead
of reserving 4 * PAGE_SIZE in static .bss?  When CONFIG_MEMCPY_KUNIT_TEST
is built in (such as with CONFIG_KUNIT_ALL_TESTS=3Dy), this pins up to
256 KiB on 64K-page kernels permanently after the test finishes.

Allocating pages dynamically (for example with alloc_pages() or
__get_free_pages()) also exercises direct-mapped memory rather than module
vmalloc BSS, where implementations such as MIPS copy_page() bypass their
primary DMA path and fall back to copy_page_cpu().

Also, page_pattern is redundant: checking the adjacent page with
memchr_inv(page_dst + PAGE_SIZE, 0xA5, PAGE_SIZE) removes both the buffer
and its memset().

> +
> +static void init_page(struct kunit *test)
> +{
> +	/* Get many bit patterns. */
> +	get_random_bytes(page_src, PAGE_SIZE);
> +
> +	/* Make sure we have non-zero edges. */
> +	set_random_nonzero(test, &page_src[0]);
> +	set_random_nonzero(test, &page_src[PAGE_SIZE - 1]);
> +
> +	memset(page_dst, 0xA5, ARRAY_SIZE(page_dst));
> +	memset(page_pattern, 0xA5, PAGE_SIZE);
> +}

[Severity: Low]
Can page_src[0] or page_src[PAGE_SIZE - 1] still match the 0xA5 fill in
page_dst?

set_random_nonzero() only rejects 0x00, which works for init_large()
because large_dst is zero-filled.  Since page_dst is filled with 0xA5, an
edge byte of 0xA5 would let an off-by-one copy omission pass memcmp().

Ensuring the edge bytes differ from 0xA5 (or zero-filling page_dst) would
avoid that gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205012435.1406=
255-1-jiangtianfeng@linux.alibaba.com?part=3D8

