Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D99E606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndMF3F4k
Received: by kanga.kvack.org (Postfix)
	id 0770C6B05B4; Mon, 14 Dec 2026 21:58:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04F386B05B5; Mon, 14 Dec 2026 21:58:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECEDF6B05B6; Mon, 14 Dec 2026 21:58:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 824D36B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:45 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E0425805F4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:42 +0000 (UTC)
X-FDA: 85544709684.05.8429BC8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 415EB4000D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:41 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ndMF3F4k;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303521;
	b=kd/jeZqc30AvgvTe4vKa9t7eQhDjwSTZcVZNmXRm1oU85BG4ANHZjDS01i50pZj2ERrjB5
	KC6Gvx1YqXik0DFl7lz+ScugZcawhcTzoMZkfjl/kGz3ETEaHbTmxYqi949uIFDQulcTb0
	5GyjPWKsCw83gh/LStp9fjbcqT0Lu5A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303521;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KYZH2Zn0oVoflsLg6KAe3Qosjx3OnRXwzZUj212pYl0=;
	b=qZc3hDT9NdR83zFF3qmxEPNKU0UVnH9XRAkgZFgzL4TA8XBoO46aRhq9Giw5Hp0hiQ/weJ
	YYse4EFHrZBzgkHmz9ISN6wBqnRzq9LtQwascsmIPIIF4S1DDE6RXwy5GrrCIS+x+Sc0nT
	VpYqgdvTbRPW5PPt452XE3qe2QSCgXk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ndMF3F4k;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4857A61152;
	Tue, 15 Dec 2026 02:58:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B41951F00936;
	Tue, 15 Dec 2026 02:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303520;
	bh=KYZH2Zn0oVoflsLg6KAe3Qosjx3OnRXwzZUj212pYl0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ndMF3F4koZLtIQ0cB6rnF5IeWMJK49YgF8UGS4i0Fa0iFKwj4CsAavtDPfXLIcQIF
	 iUYFIfTC25A80kaK2yCA+9sNUhcb4kltjQOXoOtEOi7Ie4bTbJ6cauER5HFC9QvDRa
	 XfCp/WfgGiO3R9Rk+AvGczAs3Y9lbVnmWkCCPT/elNXprj4QY8pi8qWr9ro4cvUF28
	 4t33SIR8Dox7lL0vGPptN2UwJF5CCToMAPQzEFE1Q/R4aCHcGbh4RVEH9utVeeWenQ
	 jJpWsvlH/17fLsXYl9WUU7NkInZnpIVLklNH9NmbHhFELKFuV6TGT3jRULZOLNI1xR
	 ab1vfaUSflO3A==
Message-ID: <sashiko-outbox-269852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 03/21] selftests/mm: add HugeTLB reservation
 extension and teardown test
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
In-Reply-To: <20261213-hugetlb-accounting-v1-3-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-3-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:38 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 415EB4000D
X-Rspam-User:
X-Stat-Signature: 7f69f3gu87uxwa3rx8hae1i4o81qih86
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303521-281788
X-HE-Meta: U2FsdGVkX190vnzh7loU1749Zv5Jvsg9C5/MpuOTv6jkDGCV5xTNMOF8Kcb0yCJ09stw/VBFHXMX96LovueGG73KegIJ+4ToaVuAxIt1BCaFJc5XZ8yKK/mP6NOco+lpMtm7KW0iPbaTe/KJlCrmEJGzixHvssSqy3WYpcCDSec+CGUuWC46m4rAIPoIW4PunTvkU3tnqy/x6IekV/LNvomYeZ7XJmHOKH5T2envlJKR6xTcOelGYdBpJ5fv5Ft2d09ikLpRCixZdrqkRmiZxJzBm7V8Qd9KSO+R3QIvxY6Wdb0Hu/WMHl2sAJJTIi7b3UlbwomQH59sL+9vrCdm4WVUKal6+8YMsWVOUX1ghnhA03fw4vYo8TUohbFe6lV4sUchIaYx/cSVavI6+duVj3bLrPIzHPyo8mFztEsdj+pSxr+dJPp5KazilWWUpu91SUN6NwPWpzRGBjMflxT20UI1IDjfOKi1qH69o36MZ6+wO/0iJbO1IjRoAsNgibwWraAnii2w5JotUA4YKEgTJxXqzU/8aSQcLO58IgYbsjsDjWkgl+y+teIT+s/NNwuHRWNKiQmzyX+Dm2mKK32NMPJQW7gSmrd7ax8r2MrDbH5NGemIgTUKcEMP2Lmv0aOu5coEcyxdYIKILwr6d1bhhbJPnIJ3yDgJ1C195XxxlrA9GQyGPZ25Q+9hH7mPrROxDw6Z7ASOt8dyP56ZNXnkSQMd0uyxhvleL3MIZInIMPPsru0k7RHfKUc6UssDZ8jR5TGflDc7mFNsYFwWenBF3hWg4iC686d0AIpJthoanu9BbJ4daii7yG4pJ4GU91eHJjv2dloCuDqxMbFGy/HhfhiHMDUPPEnGZl94yy2Zrub0CTw+5vXAVlGMlpYrl3UCCq66bnZLphgevuMmm1z7vEiEA2DHr707NORqG35AI8+ZWZq45nrEd7dRQHvyi7uk67MY/6VVOJrjoD4vDa/
 2s88qBOG
 vG4OYVuExmvw+5ofZ84HBCfQbqlFBrw4DKr4QACYpWzPr5DB1kfonuq6Tz7XNQi5ie7w+yWpAv1afE0gU57FAVmMhDhVNZpJarAW6kT7hkUqQIji8qimzdKnWyRV66+US2ldH9dP6bQ2mTrKxM1O5Edl+q+67fyQJHsM+fbdZanVb2rkpSKw4SPhB02uUU8rg8r5DILfPl+DVbgRjLs2cF9q3/v7yA7eaqm3vosVxKUTwWkuT6BppK8/Cj+2HAU/uHvdpXFl//1y+0xc3y00SdK0JEHk0TBi0nwyfwgAUGhs8D/G1EbzrsTKz68c3ACH9Sc63nNee0tdYcG/NkmCBRUdjLBQcX67xVkgEWEJXQUePSbOgzeWmP5YPVkpyiMkWnSN4bFffALxjpUiPFzZezzVM2qWYFp6UuZ+4RZQiQdU+xcowRgKdmu/uNGiQSJwr1Mm2uepgY27zfkS2hd8X6tj1zsraKhqLB+mR/yh8/6iHZUY1HEIsTytt13CpHf9hfXqr0J6DBRtucHKd9In6A5jRAIl4NfCgkvu08kRv0c8QF4k37Atnamh2lpZU6DjhhNX6IBe8Rp0HnkO9Gz/3GnYtMhvxGOjJiuY63E5QwfvWo90qOC2enK16Nal3bQkgvLLjK9QwxapWIzAI6xVSfCa1AmaekgSOSE7Y9y3Cz9kz3uh1mm6XqSkAbpWyAgy46oqxpKd+lOlWH9jMCdMF5ePfSoHuIdlf5nOzeOd0hFwBCGba5d5sizOu2MeE3XlUwSOOBdZUQksl4yY5xLnVjgbTTs62yqcsZsDDR5supK8YQHVaoxRH6ImmAX+jk9Ial2ZVV4pU62z0WlvEDOxE8tk3ZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/mm: accounting fixture setup leaks HugeTLB sysfs
  changes on skip
--

commit ca958dd375dcd7f6c4418e216345290174c6c100
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add HugeTLB reservation extension and teardown test

This commit adds the reserve_extend_and_destroy test case to
hugetlb_accounting_test.c to check HugeTLB reservation extension above the
subpool minimum-size floor and direct mapping teardown across all five
subpool variants.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index 5b07ed9addd39..415ee4ccc4002 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
> @@ -223,4 +223,39 @@ TEST_F(accounting, reserve_and_unreserve)
>  	ASSERT_KERNEL_MATCHES_MODEL();
>  }
> =20
> +/*
> + * Extending a reservation above the subpool min_size floor draws additi=
onal
> + * pages from the global pool, and destroying the mapping directly relea=
ses
> + * all reserved pages while restoring the subpool floor.
> + */
> +TEST_F(accounting, reserve_extend_and_destroy)

[Severity: Medium]
When FIXTURE_SETUP(accounting) skips on -EBUSY after
kernel_init_system_state() runs, does it leave nr_overcommit_hugepages and
nr_hugepages clobbered?

In commit "selftests/mm: add basic HugeTLB reservation accounting test",
kernel_init_system_state() zeroes nr_overcommit_hugepages and writes
TEST_NR_HUGEPAGES to nr_hugepages before checking whether the pool is clean.
If the pool is busy, it returns -EBUSY without restoring those sysfs values.

In tools/testing/selftests/kselftest_harness.h, __TEST_F_IMPL keeps
*_metadata->no_teardown set during setup and exits early on a non-zero
exit_code, so FIXTURE_TEARDOWN(accounting) never runs on SKIP() or a setup
assertion failure, leaving host HugeTLB sysfs settings overwritten.

Restoring the saved sysfs values on error in kernel_init_system_state() or
before calling SKIP() in FIXTURE_SETUP(accounting) would avoid leaking the
modified pool settings across tests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D3

