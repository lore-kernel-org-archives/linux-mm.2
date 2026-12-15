Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F27EB606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiE7hxCi
Received: by kanga.kvack.org (Postfix)
	id CAE166B05B2; Mon, 14 Dec 2026 21:58:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C84C46B05B3; Mon, 14 Dec 2026 21:58:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC3146B05B4; Mon, 14 Dec 2026 21:58:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 002986B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:41 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 30E7540E9D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:41 +0000 (UTC)
X-FDA: 85544709642.18.2918FA8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6DAE31C0010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:39 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oiE7hxCi;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303519;
	b=cXc0J3ftXl1h3swNJdzAMhM9JFXz3/apJ5ynK0UbDDuHa/32YVmWHipwCZ26+Ou96Ox7zQ
	tziBaO4ChUO0Jo9+BlIRtQJdxWeecvdCeMOlT5WDjEwe/V1pgRexM2JiQIrL+0K7BLFQY9
	MVvQGnirXW4MQvSSwBajTvkRzAqYUxY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303519;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6a3LRHaOOHY4aSE2wJe8RORZvmAuA26W01JpovGS07w=;
	b=nuhKCt4ajeDKollijsvecpHkfnh99VH0c4gopG7G2IqwvNZbQ6fLCqJiROIhFg9u9zxE0F
	2KEZ9ty+pCQtjLJwfo4JoyfNqQtYolDJNH+4UYk/Hu7Hb64ztmomCNeLAZEpXJ37B9T0v9
	LLpvjspE+jrH2vdSeUM9Iv6LQeOMyio=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oiE7hxCi;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5BD0E4142F;
	Tue, 15 Dec 2026 02:58:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29951F01564;
	Tue, 15 Dec 2026 02:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303518;
	bh=6a3LRHaOOHY4aSE2wJe8RORZvmAuA26W01JpovGS07w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oiE7hxCiNj7ZPSpuUOmbZy1c6jhMQUZubr90N3yTEx3LH7oOGtX38imz1+BDOHhjR
	 GmH9kiwfzmiJ/XxGS2CCpmjMTAFGflEaOB4YHQLxcC4o1E3lGJF1I3paEmr6rHmiTv
	 Se+z3Q12PcaoHIZHx47s5I/98mPa591Barp5hzJUUQp0RPhaoT+dhWUVW2rQRdPq3W
	 y/EYhVYBp0aG860w8Wo2loUEVfsC9gF2QnI6IlInInBCBFORXHxdv7hELGXhEBCa07
	 eoi3H/dYbV81Lc0QL03CDCHxcI3qeCoUgSZSOTvNJfRH67fViAbc8A6yy0fWes9YYt
	 yM/oL7TXaQg7Q==
Message-ID: <sashiko-outbox-269851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 02/21] selftests/mm: add basic HugeTLB reservation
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
In-Reply-To: <20261213-hugetlb-accounting-v1-2-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-2-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:36 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6DAE31C0010
X-Rspam-User:
X-Stat-Signature: oshcifi8gd5ipgz4ctkmho588ts5pn78
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303519-32816
X-HE-Meta: U2FsdGVkX1/WRnsCAsOCZ4VcKqvUiG4UUdWg74GabjcmSlHC/IZk9uInMQgyQHNHl4PHrpzeHm2Snvo28PBeiTDgALaGx25NxerV8b02az/sQKU/LGj8B6JPkGEW6VSQ66Wse0ueZFWrTJDGG0g+qpH9eBA0yn1BFNUoTds+jcZMevqLSR/O/lkcqebn2fyPtVZvZ4KYNub/5T6jKJ9nzFC7x0/OWg7goVKek+bi7zIgmPRuihDx74sGWLzFnq9NR5Oa+LaeZnXFMM641Zueol514RQXgHA1oPebwHaYCkleQDlTfmJehU5ZMcyxP6hXAdpt2Bd0cJLPYFBMKuVNmgehis6Af7ZBprzQFViRdWt2rNCcCHxCGiDxFFhduNMSaXz4AsUKYJazItYkOt0riJLEO2U2/Aq74O51PwRgDZma8PUFj0u/Sz/H6sdUVJN2Ev6as+WFMhEV5FhmOU7mFeXF6mGuAlwvyy5I25fZ+GxEfBWPKvitHY1E7eiPt4uqtEQ+AQYKRl9RTEcS9xJvJDyZPKHNkaEJdjSg/bkBeW5w6j20MIJ46DSl5U33mxMducKaxxARVMZJQOe/jHVwrjHZBxRspAvmi+ecbBv4YSHFUlt/ap81NK7qcgcvBOl/pEp6qebnWXSb1rHil0qOMji9N+t+Ga2yahVUdzZH/xVQ3mJk4K/lBIInQ6H/+nDlonL0pWgJRtF3Lwtf7RdWltG0TjK3BQ6sOhkceE0TE76Lo4BLl4lnPpf2nIdRdiuo9nVRt7t+EEpsQkchwgZ1Wgk8RY1rLnC7KS3NqzvH77z4IeaF5gRZgUfrbHJInRV+/rGuubDCEPMziRAXlYDy7A0eJS0R7TxzctNUPjuO8VWB/gQshxKgX3zSj6lQjEBo7DjIgS8kreRD2KxVMmSsVPD4WOcWyw9EaQ5c7dYOeqpAFlG2aQHas2PA8YIiK3aSsWGJmnkLCdwJDUqRWUG
 xhWEg0az
 nT7VWjBwNLm0924lGkUX4gipQKOkBJ7g/qsw7GzsigulS4EBwAbQWyJY1sY1cN2zOSixxAjcGd8uFER2gKg9Bi2IHkClyPZJob7pwrztXGK8eFShEee8FjcpkZgeQ+xiHADRRwBdtKsuJtFHLN0gFfG3WbX6ylIvKaji8itDmzMcScEeXYx5i6e4JAFx10WjCAwxB+gVEBNiTyHTQQnWMlyIVIMAfIZqZD9Eu7TfhJB3Srh1XEOd9M58yLg5W1UBUygvbBEhA9+LUkBAe2tI2pH8/v76QB21NoeGH7y9hM6KSyEykNmNcSoqsVdeyzj67gLwkc1jMm/PbD0EYg/7yowB8HIY/lCvXzHZwCYoL2XRRkqoJkjaxoplRDcM1t7sB5IJBMTfkzicc2Vl09/1TA2KIk3eojCfOILq7IKFk767wwauBY3TghxhC4hNK6BWF8hQ4UU3VKYTfVsn8OjpSI2Oyf4Nj2TcPNfKlBqyCD6rUhAbtGCg2966YuYV0xE8nkGNmXSN0E5wLIFYjTKzTX4op/YASIkqahHcHBtdSVZxosGnYdmm3hikbk95y8J5SUButszpcFVM19J68NrkrJO+xGD6rlvrEGeQmhQA3j90RZQJqiqLvkLV7lUnYc3UCL3SvKqpKe9WYSXYV3oW/3iEPBhkdSWD6yQOlp/5MyXYLhO8bnnuCzOEJDM6wnvv+3ZWeOl/MzE0lLneFi9oIKFPC1UN8nuuLTngnlY6RRPASfE1T38gdCwxxeOg4/gXqyLHWxu5yqsOEUADXA+0p9xMP0nqeDGQByT0GytNmAxC32nIRhpChl9UcxxfPQjeatwhSIMMTwLivRcgBMvd0JFybWv+GRcL3p5gJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/mm: FIXTURE_SETUP() leaks modified HugeTLB sysfs on
  skip/fail
- [Medium] selftests/mm: 32-bit statfs() fails with EOVERFLOW on
  unlimited subpools
- [Low] selftests/mm: unhandled -EINVAL in kernel_init_system_state()
--

commit a0c284aef30bda7c038e12112cdf5aeaa05f8c9e
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add basic HugeTLB reservation accounting test

This commit adds a HugeTLB reservation accounting selftest that pairs a
userspace reference model with real hugetlbfs operations and checks
userspace-visible counters across five subpool mount configurations.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/too=
ls/testing/selftests/mm/hugetlb_accounting_kernel.c
> new file mode 100644
> index 0000000000000..1367b6d2ee3cd
> --- /dev/null
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c

[ ... ]

> +int kernel_init_system_state(struct kernel_system_state *ksys,
> +			     unsigned long hpage_size, long nr_hugepages)
> +{
> +	unsigned long surplus;
> +	int err;
> +
> +	memset(ksys, 0, sizeof(*ksys));
> +
> +	err =3D write_hugetlb_sysfs(hpage_size, "nr_overcommit_hugepages", 0);
> +	if (err)
> +		return err;

[Severity: Low]
Can write_hugetlb_sysfs() fail with -EINVAL here on systems whose default
hugepage size is a non-runtime gigantic page?

In mm/hugetlb_sysfs.c, nr_overcommit_hugepages_store() returns -EINVAL
when hstate_is_gigantic_no_runtime(h) is true, even when writing 0.
Unlike hugetlb_set_nr_pages(), which uses write_num_ignore_einval(),
this propagates -EINVAL to FIXTURE_SETUP(), failing ASSERT_EQ(ret, 0).

Skipping the write when nr_overcommit_hugepages is already 0, or using
write_num_ignore_einval() followed by a readback check, would let the test
run when boot-allocated hugepages exist or skip cleanly otherwise.

[ ... ]

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> new file mode 100644
> index 0000000000000..5b07ed9addd39
> --- /dev/null
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c

[ ... ]

> +	if (ksys->spool && ksys->spool->mounted) {
> +		const struct model_subpool *spool =3D sys->spool;
> +		struct statfs sfs;
> +
> +		ASSERT_EQ(statfs(ksys->spool->mount_dir, &sfs), 0);

[Severity: Medium]
Will this statfs() call fail with EOVERFLOW on 32-bit userspace builds for
the min_zero and min_only variants?

When max_hpages is -1, hugetlbfs_statfs() assigns signed long -1 into the
u64 f_blocks, f_bfree, and f_bavail fields of struct kstatfs, setting all
upper 32 bits.  Without _FILE_OFFSET_BITS=3D64, 32-bit statfs() hits the
4-byte f_blocks check in do_statfs_native() and returns -EOVERFLOW.

Using statfs64() with struct statfs64, or building with
_FILE_OFFSET_BITS=3D64, avoids the 32-bit overflow check.

[ ... ]

> +FIXTURE_SETUP(accounting)
> +{

[ ... ]

> +	self->orig_nr_hugepages =3D hugetlb_nr_pages(self->hpage_size);
> +	ASSERT_EQ(read_hugetlb_sysfs(self->hpage_size,
> +				     "nr_overcommit_hugepages",
> +				     &self->orig_overcommit), 0);
> +	self->settings_saved =3D true;
> +
> +	ret =3D kernel_init_system_state(&self->ksys, self->hpage_size,
> +				       TEST_NR_HUGEPAGES);
> +	if (ret =3D=3D -EBUSY)
> +		SKIP(return, "Could not obtain clean %ld-page HugeTLB pool",
> +		     TEST_NR_HUGEPAGES);
> +	ASSERT_EQ(ret, 0);
> +
> +	ASSERT_EQ(model_init_system_state(&self->sys, TEST_NR_HUGEPAGES), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +}

[Severity: Medium]
Are the saved HugeTLB sysfs settings left clobbered if FIXTURE_SETUP()
skips or fails an assertion after kernel_init_system_state()?

In kselftest_harness.h, *_metadata->no_teardown stays true until setup
returns with exit_code =3D=3D 0, so SKIP() or a failed ASSERT_* inside
FIXTURE_SETUP() never runs FIXTURE_TEARDOWN(accounting).

Because kernel_init_system_state() zeroes nr_overcommit_hugepages and
updates nr_hugepages before checking pool cleanliness and returning
-EBUSY, those global settings stay modified for later fixture variants
(which then snapshot them as original) and later tests in run_vmtests.sh.

Rolling back the sysfs writes on the setup skip and failure paths would
keep the host state intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D2

