Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3649606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPCuC55w
Received: by kanga.kvack.org (Postfix)
	id B4DE66B05B3; Mon, 14 Dec 2026 21:58:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B23F06B05B5; Mon, 14 Dec 2026 21:58:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A66016B05B6; Mon, 14 Dec 2026 21:58:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 45B1F6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:45 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2C2581205F3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:44 +0000 (UTC)
X-FDA: 85544709768.06.7A8FC1C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7F30E100009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:42 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oPCuC55w;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303522;
	b=KpfDVypM/68IAKOGM91hs1cepnwTWcZCAN+VKotTLjQWEgCupipQ8V/64HWAe+6KohuL2d
	aXkjkZ2CI+i6SlEwjJe/4xsu2F/cFjhxnnDyao9T1Hb3E5a63hQ6wO522qA05MoYg6R5hY
	mVC+MHhJwxGCVY+EIsy3EuW74bqTCMY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303522;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fzRs1UXok7Ve/uSKXxKGCzbqFjjKExLmoJDbj7sOY3w=;
	b=N4OEbmBoTtP4GhPmcV9j6dpb/IbwYO/sNrR1HhT7jJ8Vc8lgskaZ0+im10iulnNg9L+B47
	9hL7j8APR8mY/qiZoxQ0bxiPHSMBXhNkjogW8IR82gXIum+l4Ixn0lJXBKtjo7pekFvCAw
	XBRQADq7Xh0sQABphloJJfQNeVR347Q=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oPCuC55w;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D25954041E;
	Tue, 15 Dec 2026 02:58:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 767B21F00936;
	Tue, 15 Dec 2026 02:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303521;
	bh=fzRs1UXok7Ve/uSKXxKGCzbqFjjKExLmoJDbj7sOY3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oPCuC55w5JXXKMNafoLXOSXbTbdUvptdYrZD/0O0N1B/PXYPe5ljhS7dWaNvhn/br
	 XeSp44z51xG+iHlDZkRIXdyJqVoJdJ+VlFYblIF+fExJKgH2YFTYMsT0GK8x/qW7vw
	 cXcXBNOy/AwMNdT4KDW5/fRXxOfHbivtSv73uVgPKgO5shLIBQtyn+NH+R2VnEOqXm
	 6aUmD1MclVXsVBwI6st3FgjZiMNsNNh0DULAI9nOIioBbvF34a6axrmbgIfQT0hoYe
	 AsHa5sISFtGK7NgAZBlQrJIHO3Q25esVfAS69dk7BDRqRN3v9At8qgteE4hzFLe2f3
	 fW5lfTPurfimA==
Message-ID: <sashiko-outbox-269854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 04/21] selftests/mm: add partial unreserve HugeTLB
 accounting test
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
In-Reply-To: <20261213-hugetlb-accounting-v1-4-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-4-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:40 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7F30E100009
X-Stat-Signature: hfkea1rmukerakg8ekxjk1q93st5ywto
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303522-812885
X-HE-Meta: U2FsdGVkX18exhS9fajmwNqfsexjOtzDveqg/qUiIid9sq5zazd3tCMFXQAGfAgYGz4OO5DTympQSgXN1BwybeckkcEw5wF0eYFvoKUtsYTtfhtO7IjAvM6MBFiVlEDV4sJ2rbjIabXef53kxb50ftGI3KCjKse8ta3B7L8SXu1l+POQ01NOzhuB58Mv87lpab79CFFEyPgrevKlgPq7HLSjOBczNtVt5TaQd9jSrmEC9D5n0Tu62gdCrbUu/GAm/8jnErr0mYmuYaNlqcwMT8ieFi6kIKcd8qd1oC0VSxvg98qEwsSR8lxSR9ncvLHizcac3GlTXfHD/ZFGgXq58Bx5vxcMcddMG0tKWs71f2jmYOnF+Vw1eGoE6b8TPbRhY9DT0lsD65kazyevemF54m4cHDWaG8QpDRgzyIRl6XHc3vySx7tS8GD78iT9vppykXNcvuyVfuqLlTlv8un7OsGI/rcc48WFQ1ziKnF47f3hV+ieQuG7SW9Wa7J3CJj9xu269+VdOG+wPzo4SObol+QOS4zrXbX4PGL4QU5ShuWHOjlQ7hwsJPbrDMiLjvwocERf/IABOCqaOX6ZbtmZyDoQcSHDBtTe5OobJ1lil8WVLdl4ZhMMotFVQV95IYFQCRufA/H0ndYm7zJ8NjLW0yTbLsHZF7jn+hb9Z6Axdr3mbRK2D7qnH8HucJJCfAaX+9U7XYGAyF5qz5vppKvTuJmzI4K8YMMdAxGwqg0cVibpwnkrkxMSKT6GiHi3rBGkqywsW0IJY5segbpukyOaxf9TYhGamOLMtjU0B6z2N7URUjhz2cgnZEQg/8YuNJPX+lT9+PUQDRKAUEJ+wsyOHPJp+rKqSPhaRMrov+h0qrw02P9aYgsotv2D2HxBT3mEBdbSSOSi6d3tjlGPJF7TqoXHAtQSBH+hFjk0MwL5MqXS1sYNPcA/t0t7xj4azBZSA6eWgHw1/c3V1OMKso5
 oOT7E6f0
 85DVzIwA27Hb8ToMg4IE8pH/7HmLDe/Zz9Z7YeaAFWQLWDc1kPO4+jAIMkKF04ekPWlNHwM8gf+9sMnL6oZmin4YBJstWsnScl83OXztlgjVrDWYJtgMvNUmPDOxVhhuV35gAjPDhM+zFzG9lcv/uWFy3vXrWmNRUpRobcoXIy+3O3VjFyyI8tSyW2R7NwfrRk/ntpf+8HE3Hk2HQ4Q/emszdkmntZpLVC7jEOpCpbZhD6ZV1e/PjzdMEfKY6tdzal4m+2AVWJZY7UwPlTyJVn6bw9qOU4EdjDJsdLbTBa0hCop+Lw+/qHm/upOt8Ihv6rcX8Vq54nKwcul02QkLNCR/JB4Lcr35UxDENPENWU5d6J+rKobYhKKwfh3qbOhWVjCD2vc5hMGtxKKKFb4uQc83Z5LL5a452Pc+/vI2BuNAUTN9Mjs1Mfb5/IAuD+0bn6P2bwnv7sUTEsd8fK1noIdWgK/6jscqoFkwPIuKdY58ciFtDzh7raf/GiiSVN8KgmXjk7CBtEQXwADvVxFcqrVSWIhHhakaySp//Zx0nCHm+Hxdt1+i2BtoP/kwTaJfGuEZCsMTRxAJ1VS6FteU5z0fqgLax2W5h0Dm76r9VUcz0GRs2uPrchD3OEHbTthKPNy529x3i6vPRRIJzYnOJf8AXj1cMhG2ex3TokehsMDSiz3zIzT1FeZVI7mT7mu7deOw+WWE0LGOSboU2b1WfBD/QWa9Vk6JWXpArWS7mgHmOGBCFowuEzJHft6JmhbO3Ouujwho8I89MQhZTHyKWd/ZbQYMVtBmUFwncRv/tusszL8q3/GwfWw7tCPSfysISOjfc2oww46ZnimrWtYGhZMh09PfgA3g9EOzLM39UBg0htuc4Iecn05shcG0PzozA+2Z318UdrXI+Mnc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/mm: partial_unreserve fails without prerequisite
  mm/hugetlb.c fix
- [Medium] selftests/mm: FIXTURE_SETUP() leaks global HugeTLB sysfs on
  skip or abort
--

commit 36932db9ad04ca946f00593934ea0c1aa7c85edb
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add partial unreserve HugeTLB accounting test

This commit adds a partial_unreserve test case to hugetlb_accounting_test.c
that reserves pages above a subpool's minimum-size floor, partially
unreserves some of them, and checks kernel HugeTLB accounting against the
userspace model across all five subpool variants.

Link: https://lore.kernel.org/all/20260907132055.26696-1-zhoujinmeng@byteda=
nce.com/
Link: https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-use=
d-v3-0-38aae9b5ccdd@google.com/

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index 415ee4ccc4002..678b500788d90 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
> @@ -258,4 +258,41 @@ TEST_F(accounting, reserve_extend_and_destroy)
>  	ASSERT_KERNEL_MATCHES_MODEL();
>  }
> =20
> +/*
> + * Test partial unreservation across all subpool variants. Dropping part=
 of a
> + * reservation while pages remain reserved must cap subpool minimum-size
> + * refills to the remaining deficit rather than leaking global reservati=
ons.
> + */
> +TEST_F(accounting, partial_unreserve)

[Severity: Medium]
Does FIXTURE_SETUP(accounting) leak modified global HugeTLB sysfs settings
when it skips on -EBUSY or fails an assertion?

In commit "selftests/mm: add basic HugeTLB reservation accounting test",
FIXTURE_SETUP(accounting) saves the original sysfs values and calls
kernel_init_system_state(), which writes 0 to nr_overcommit_hugepages and
TEST_NR_HUGEPAGES to nr_hugepages before checking whether the pool is clean.

When kernel_init_system_state() returns -EBUSY without rolling back those
writes, FIXTURE_SETUP(accounting) calls SKIP(), but kselftest_harness.h
suppresses FIXTURE_TEARDOWN() until setup returns with exit_code =3D=3D 0:

tools/testing/selftests/kselftest_harness.h:__TEST_F_IMPL() {
	...
	*_metadata->no_teardown =3D true;
	...
	if (child =3D=3D 0) {
		fixture_name##_setup(_metadata, self, variant->data);
		/* Let setup failure terminate early. */
		if (_metadata->exit_code)
			_exit(0);
		*_metadata->no_teardown =3D false;
	...
}

As a result, FIXTURE_TEARDOWN(accounting) never runs on setup skip or
failure, leaving the host's nr_overcommit_hugepages and nr_hugepages
permanently overwritten and corrupting the saved baseline for later variant=
s.
Restoring the saved sysfs settings before SKIP() or rolling them back on
error in kernel_init_system_state() would avoid this.

[ ... ]

> +	/* Reserve 3 pages (draws above min_size floor when min_hpages =3D=3D 2=
). */
> +	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 3), 0);
> +	ASSERT_EQ(action_reserve_pages(&self->sys, 3), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +
> +	/* Partial unreserve of 2 pages leaves 1 reserved and refills floor. */
> +	ASSERT_EQ(kernel_unreserve_pages(&self->ksys, 2), 0);
> +	ASSERT_EQ(action_unreserve_pages(&self->sys, 2), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();

[Severity: Medium]
Will partial_unreserve fail unconditionally on the min_only and min_and_max
variants without a prerequisite mm/hugetlb.c fix?

After reserving 3 pages and partially unreserving 2, kernel_unreserve_pages=
()
calls hugepage_subpool_put_pages(spool, 2):

mm/hugetlb.c:hugepage_subpool_put_pages() {
	...
	if (spool->max_hpages !=3D -1)		/* maximum size accounting */
		spool->used_hpages -=3D delta;

	 /* minimum size accounting */
	if (spool->min_hpages !=3D -1 && spool->used_hpages < spool->min_hpages) {
		if (spool->rsv_hpages + delta <=3D spool->min_hpages)
			ret =3D 0;
		else
			ret =3D spool->rsv_hpages + delta - spool->min_hpages;

		spool->rsv_hpages +=3D delta;
		if (spool->rsv_hpages > spool->min_hpages)
			spool->rsv_hpages =3D spool->min_hpages;
	}
	...
}

hugepage_subpool_put_pages() still caps spool->rsv_hpages against min_hpages
instead of min_hpages - used_hpages (and skips used_hpages when
max_hpages =3D=3D -1), refilling spool->rsv_hpages to 2 and leaving kernel
resv_hugepages at 3.  Meanwhile, subpool_return_availability() caps the
refill to min_hpages - used (1), expecting model_resv_hugepages() to be 2.

Without the corresponding mm/hugetlb.c fix in this tree or later in the
series, ASSERT_KERNEL_MATCHES_MODEL() fails deterministically (3 !=3D 2) on
both variants, breaking tools/testing/selftests/mm and git bisect.  Should
this test be ordered after or paired with the mm/hugetlb.c fix?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D4

