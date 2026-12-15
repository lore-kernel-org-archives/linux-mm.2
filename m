Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75C71606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUqSmxgW
Received: by kanga.kvack.org (Postfix)
	id 050D86B05B5; Mon, 14 Dec 2026 21:58:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 028E26B05B6; Mon, 14 Dec 2026 21:58:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA7006B05B7; Mon, 14 Dec 2026 21:58:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9EF7D6B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:46 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EADEEA81AD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:45 +0000 (UTC)
X-FDA: 85544709810.05.AB27A91
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 418C11C0011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:44 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EUqSmxgW;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303524;
	b=y+HEHa35OWuERgMpZTQiQh4lngTxFoO/RKAtxW7cjzFizofl5Iy1ETcAtPViqqBlLs5R09
	NoyrhHW4i1aczsTv9OK+x32diWkzX+bnOOVDQn+DgJCV2Z1dLQS/QtEfEdlAR8kFM2JDp9
	rQi9fZdeIsZ1wHO0xh6JRZNL8BrDhkU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303524;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a2y9KGBBIkhcb0xiZZOLk9VFzoa/L/jJlOmspjByzls=;
	b=eQYlGitrwYuaDNZ6pHrGqvd9Ogd7OhBgDbrON7aI1kgpkW8ixT2ktT4XsdtZxKx3ndfe0f
	DCU2URGoVFy8gESWvzKlLWQ8454t2a1igyLexK5Ot30XEduXUfv3Ze3xpxlzogZtANvGJF
	jqtNkkADuXxzv3mW3/DtHqxCA3OQM6o=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EUqSmxgW;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9650040C25;
	Tue, 15 Dec 2026 02:58:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38D991F01564;
	Tue, 15 Dec 2026 02:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303523;
	bh=a2y9KGBBIkhcb0xiZZOLk9VFzoa/L/jJlOmspjByzls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EUqSmxgW7sWd6VuEqaCev4Lv8aWoW86DQ1mu0ODjexTmYlL1JjsodOseA8XP4iVTt
	 7qg+h+tiIlVfwfygSrM220Se0MVXBTudrHyNIq5iPAiMZjkpVKOYtLWmnTtxscyqom
	 9xcgml5Jf+MA9x9rJZs1ovVyzNlso+ngdEO4c44xRmvxhdgf+QXGR65LG/OXdtLtfS
	 hun2lalLMLwuqncP3KlZdwSu15LU4F0/2DYG7E7WJE6l9ZjbqJ4LBzTwKjPpaqr6+5
	 gUGND9YNbuLAtaytnYFHnPbwVIGkWgtFHBitN3zwis1kFx3e0NhzJ+ewWwv8JjIZFO
	 7cu2hZT0RO7cw==
Message-ID: <sashiko-outbox-269855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 05/21] selftests/mm: add subpool reservation OOM
 HugeTLB accounting test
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
In-Reply-To: <20261213-hugetlb-accounting-v1-5-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-5-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:41 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 418C11C0011
X-Rspamd-Server: rspam03
X-Stat-Signature: utwjofo8kn348gtzcga6h71g95cfu546
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303524-894373
X-HE-Meta: U2FsdGVkX191MwEGpONntYEMWPKaMVSTmyqDsKJLWt+BaKRprL7090G9JKqVRaOOAjh3JKupMqj9BjhsHKD1MB/oziLovmhKioiH9mqYYrVaVsbgta24VF/YlU3NXuDuvpxqjpMMz/3Fm+ug5CENqYQ2FG9Hx+ssVYsoaDU36R8CQiXi1BM10ArXMWNcxojwvAVdoWI1g9g4XDja7KGy1AqITeGgCNfRan7+nGmby5N4qdLD9QOOm8Q7z+CQx0BaLaywJe5gMPdRJrZt4Is8mhT5pr0TdDbrstzR84T2eOiXq+tOEYIl4NBwOl8lVVaF44FwxNT5HupJChK0EZxEl3y+wkbIkN99oaCJgM2FCyHxz2SUdW2rJw7bObQGqwlEjBsgJOVr0LyufaagO0imaUx8/dgZOpXCdUo4wFWIZpCBTf0Bw8GD6IUBFZIQCiFk+19Qd+fH4Ur5M1IIGs4Pd6JXZuvA+SSzF/FnYcpQGtNPZ+hlhjc1kcLtGz40TDvzu51fJ4jyvxm/FHtzeb3ohghIoxA/iyXFlkOC8I586kyKb1zcZGvQ4YBOlFTN5q/XQz0zMn0FLQtrUZyn4SRvxGVr4OevS+4/nabITv4n6Lupmm6DU6OucYzdTYbSueYjdyOQi6MIumTUODwhak0lW2oLM5PlBXNwmAG/SOqN4qZ2r5iYoA2IuZp2Cb0eFW1WFsaEDIZjFskPD2dRxJ2rQSwxjcBqGJ39HNp+5eJy4AUfHkrM8xH2wgq6fV16jA6nrJ7vCT8Uo2df8uHd2HeqCO8GtkhdipgDN8YA3+eVonLp4ZaY3Kru4rNO1WdLHOZACiEwMmqAito5aQHUaa9dFEPwTtrq5Zoy5AZ/KYJ/afrKoRPrMw0N7LzPMeAVdazrEeCuICHKl3KB7s/Gn736KSZTCLhwdARAPJA43tH8AOCs9JW43od9bfx/xS4vV/UWHSdF9LBpJfcDadNeViT
 7xLJ6oZv
 TYkQfymISUwDOA6K3DTUz1o2P9DNkdYj2ymEBSc+ajKFexkHeLg6BnJIvzEYzh53q/27CyXsSvsI7lLQQl+LideCGVGw2dQP1qw26BydCzHt0fvHnJMiHn0zgPQK+9ewJz4XkSD5yTzuxl3exPjd9zpNX2aH5RUSZ91LoWnYlluUBp8LPtxxvEa+zIRRGCyPaxCM4jTyBx53Qk8cRzXvn49Z8CdQbx+mwR4x1epqTnHDHFDNL8MupDQKZjAhQXN1M5SwE7xaC+bF9rZiPlQFQ0YPNoOVvrEMl2jao3ww8LPsUA76Jsvzl28tQsTfqKk6TLsSITX3e3Xej02Cy5R+w835jkJKKOGdcTs7yiS431utY+Lehv7ZsYYqk6yiBoU+yYD6zT0jo7twAagCekQlNJ16TUvA2Vad+l52K/Ob96eNifcUH0a0+vc+UREpsEjjAvD00hDPvnQKDkDbVGeLFmuGmVSb5uGJ09Xfb17N4Bfv9wCJ8tY/63kEtFUoKTku2ex27CD678eL/X+IUQJQF9d1kwDrztQLHIZVYADOXSHLyq6pTXVuZHwgz2kpZJwzdyfT4RQKSmbnhN6N7T+/EAGF2tvFL8HWPzS2L0NJHHAPLKGEiRcEWlP64q9oHF8x4lRWJx8G3+mlAaB9khRi5bI0XaBWCbqFCyusEoGr6xI8L9wNBR9K4USY7H759tQWRCO4gznnaM6713BWMyUzfekfJ7oAxWzDxX1ASHhKdtSvauv5vaqPYR8nMxmEVn6LooESwiWmaS26umtRzX9YxAzpOAS2N+wGASsL6OyukoZ5dB5X0RcORg29HqUO/kJ52YZshdA/s7UDzvNnCuZYo7ErOISGFskwvyaiN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/mm: reserve_oom_preserves_state() misses capped
  global OOM
- [Medium] selftests/mm: FIXTURE_SETUP(accounting) leaks sysfs settings
  on skip/fail
- [Low] selftests/mm: reserve_oom_preserves_state() only tests empty
  state
--

commit a13ebdc780599d7d4240f725e9bd06cd01db656b
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add subpool reservation OOM HugeTLB accounting test

This commit enforces the subpool maximum ceiling in action_reserve_pages()
and adds the reserve_oom_preserves_state test to verify that failed
reservations leave HugeTLB accounting counters unchanged.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index 678b500788d90..51ffdbf02cd6e 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
> @@ -295,4 +295,43 @@ TEST_F(accounting, partial_unreserve)
>  	ASSERT_KERNEL_MATCHES_MODEL();
>  }
> =20
> +/*
> + * Test reservation OOM. Rollback failing against either the subpool
> + * maximum ceiling or global availability should leave all counters inta=
ct.
> + */
> +TEST_F(accounting, reserve_oom_preserves_state)

[Severity: Medium]
Can FIXTURE_SETUP(accounting) (added in commit "selftests/mm: add basic
HugeTLB reservation accounting test") leave host nr_overcommit_hugepages
and nr_hugepages clobbered when setup skips or fails?

FIXTURE_SETUP(accounting) sets self->settings_saved =3D true and calls
kernel_init_system_state(), which zeroes nr_overcommit_hugepages and
updates nr_hugepages before checking whether the pool is clean and
returning -EBUSY.

In kselftest_harness.h, *_metadata->no_teardown stays true until setup
returns cleanly, so SKIP() or a failed ASSERT_* bypasses
FIXTURE_TEARDOWN(accounting) and leaves the host sysfs settings modified
for later variants and after the test exits.

Restoring the saved sysfs knobs on error in kernel_init_system_state()
(or before SKIP()) would prevent this.

[ ... ]

> +	if (variant->max_hpages !=3D -1) {
> +		long over_max =3D variant->max_hpages + 1;
> +
> +		ASSERT_EQ(kernel_reserve_pages(&self->ksys, over_max), -ENOMEM);
> +		ASSERT_EQ(action_reserve_pages(&self->sys, over_max), -ENOMEM);
> +		ASSERT_KERNEL_MATCHES_MODEL();
> +	}

[Severity: Low]
Should reserve_oom_preserves_state() reserve some pages before triggering
OOM so non-zero state preservation is exercised?

Both OOM attempts run with spool->used and rm->available equal to 0, so
the - spool->used term added in action_reserve_pages() is never tested
with a non-zero value, and preserving a partially drained min_size
reserve or an existing mapping across a failed extension goes untested.

> +
> +	ASSERT_EQ(kernel_reserve_pages(&self->ksys, TEST_NR_HUGEPAGES + 1),
> +		  -ENOMEM);
> +	ASSERT_EQ(action_reserve_pages(&self->sys, TEST_NR_HUGEPAGES + 1),
> +		  -ENOMEM);
> +	ASSERT_KERNEL_MATCHES_MODEL();

[Severity: Medium]
Does this second reservation actually test global availability OOM on the
max_only and min_and_max variants?

Both capped variants set max_hpages =3D 4 while TEST_NR_HUGEPAGES is 6, so
requesting TEST_NR_HUGEPAGES + 1 (7) pages fails on the subpool maximum
ceiling again in hugepage_subpool_get_pages() and action_reserve_pages()
without ever reaching hugetlb_acct_memory() or hstate_take_availability().

Contrary to the commit message, global availability OOM is unreachable
on either capped variant, leaving the out_put_pages rollback path in
mm/hugetlb.c:hugetlb_reserve_pages() that restores spool->used_hpages
when spool->max_hpages !=3D -1 untested.

Exhausting global hugepages outside the subpool (for example with an
anonymous MAP_HUGETLB mapping) before requesting pages within max_hpages
would cover that path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D5

