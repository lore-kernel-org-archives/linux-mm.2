Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AD2360A260E
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBsMSXpX
Received: by kanga.kvack.org (Postfix)
	id 9172A6B05BD; Tue, 15 Dec 2026 05:43:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A5DE6B05BE; Tue, 15 Dec 2026 05:43:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BB176B05BF; Tue, 15 Dec 2026 05:43:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D1E86B05BE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:43:34 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CFC3A140ECF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:43:33 +0000 (UTC)
X-FDA: 85545881106.18.AEC20F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 30C5A20010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:43:32 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kBsMSXpX;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331412;
	b=iZ5jiP38hws32+nnBk/5+RKJEvH0sm2Jwt8UeQKgLPht9M++70yk9QFlOK7wxGg3OZYfe5
	zRW5OOqOVpS+ulfpUZKMzoOrgdzguu+WtsGO+7dS67EnoLxiy0hBivk+OUH072IKY98vS9
	/jiESNoqoxERUfdMqphqO+pqQ89Py5I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331412;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E02YhbE9/t8wsMWAenBaibC9EZ8kVF/OTYHCgWphtkQ=;
	b=LTBSAZTavhgbElVgY3m+QNj9OXNsEIglgYdB+SmuqF0PF/umQ67RExnqU0NCqPFRFXipUU
	tJn53R58lyrAX8HyXyGIG6j1dIX5gqaG35ePfzuXaUhzCfQpIXNwkZPhTEUGrya/1reoN6
	YAtItLrtSqdBr8gN8CmBiV7VCYPC/54=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kBsMSXpX;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8229A42AD7;
	Tue, 15 Dec 2026 10:43:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2961F00936;
	Tue, 15 Dec 2026 10:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331411;
	bh=E02YhbE9/t8wsMWAenBaibC9EZ8kVF/OTYHCgWphtkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kBsMSXpXIta6HFdLbnC5ODeFhoCrkz0UUNiY5nw0gonH4sHZad1UNo6B6K513r4UT
	 qxwZ62DcQPchJra7PAyNM7uHREoYO3eGMhN2GmDWbRbXp97u2rKOs6NzJa4Jik3o5Z
	 EzLkkarn9r4YSkhjz2rztQJR05IpjTE7na9QZ1f7/D6A0ldQxvh+fdF9pkJmm761oS
	 dcgEmF4g+HrzikwUJF7aF7HVnLU96jr/Tl6E7L8u2Yz+31sePX4PnaV8yAfHFpAstI
	 AmmbhpIFjviGaQ6PdmBaqi/PLqEozMNYQde+bT5SA5+0n4OPvqjVlPqEqarYndCoay
	 j9K5ft1dgyg0A==
Message-ID: <sashiko-outbox-270413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] selftests/ksm: add test for
 only_merge_zero_pages
Reply-To: sashiko-reviews@lists.linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev, david@kernel.org, linux-mm@kvack.org
In-Reply-To: <20261214104306.403988-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
 <20261214104306.403988-1-xu.xin@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:43:30 +0000
X-Stat-Signature: aitg9iufty7q53drkg6yjwfu17hwrcib
X-Rspam-User:
X-Rspamd-Queue-Id: 30C5A20010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797331412-258182
X-HE-Meta: U2FsdGVkX19Bi0xm6epqkjr9epkzoxGlClwJt1FcmnjKDAWFTqkS3VAYAPFHgHNhKA9Dt6eTtIQFOucjPwlkkxmnTblSW4Viy4HYmACJ35VAVjYi/VzHUFaIsYhHnEIb+DpHYB7YBhbuzmPQXWkPRI4qYfJsqvflsCHfSYfUveSoDZwaKK3m4d2KhPeaVfuiW86vzOitXPhV9ljt0QY9/DjTFDxAsqpqmEpOtRXq/PAdx41aspjqcb7Y2K5agHKjEMWUJyMFd/aOkqLNtDizRiN5IUABJzWOu0xpm+pcofUeZMOByxjIN73oDr6E9mcngFIqnGIN+qemArWrcvLRtKO9qyJGVUuyPUXhqCj8gC+Mc9/eot4IgO34ZWY11XY5kvTB9lkVc+hDE7swM7Pex7vCAtluuUqqp9HJJsNIer5dhWCZrzCg5JWHsisKhKDe8IbJTgcA1Nudo1lbKlVA0fJz9wrf8rybftXLea1FhQYIu+I4vaRuA+zgp/ipmXANhd92qWZozRZfGG+061qrdjh40NRu28ikyMJJZsAimjI5RZDQxfjp0ENa0z2OjUcxQAaSNa3sKyqwgwI67jupqJ6nlwSOCSKY9g1LpvntS769FBbAn6lytjIZoJ9myjuQnXDhDqTkhIzHIXrAiMG9oGh8+cyS0CgpGQEurxwLNVoXS4c6TiY1hRum4a4d14v9GXqwv3fltm3fm7nrI53HiipSQ+/xD78OdSm4eGwk9A3qotj8QA04IVOjn4NuP+tkoPfhaC5Yf8X5zQ/bGy/gT9Y8p1H0DL1fMp2wUgvbeJENSw9wFvLBBu7EkTPXBcIkvzxc+kPu/8y++wslhgUTp+57NhE/f1igd8IJUf8pTf8DKKENU3V+o/I6+jhqPXCgL4tMEmn7T1+YF9/FiNmsDO4w6+unPA5Znsvk3mCWKt+SAHmjENPIJED0TsXIjLnwidnDEahdErAk2FLgZSS
 zllIKrGn
 N/L1WHUGKesAX5yveyJmXD4BL4bt5HL+T9bofImhxxeYMKKU1Yh8HD/m3EFZm1Brzct5Ikf/MKd2CPRRa7MC7/xy6/nPzSmanH4xMBweipeBKOr898Ck4M9IEXJ/AZiT29ytAtiee38TR6Xzo3S3sRwXuk3zWszcM5jLNWYAVF0tfT+6cpea5uy9Fxl+wwkz5LVkZQso9hWdRoS62nPGeIqOrit0oCOcmJa4wpduj3tBFI1HuuoF9ytnfkPbPmYZJs1vpwofJU4JDIRyc9Dk+Z5tTY9x2U4ngXpPUd71zCuoSzYmL8VfPAFejquAg1+CGjdCfFOnwVpxl+trYv/HY3ga4nYeXVp8TffAIjd3WKhHOysTZbssiXWInf6k2z1Oi9OVCRrGWrSW5v4dh8bPmUE1ZCMmm7XBoDLWT5tvByOEES1WZ4/kP/+lXNz1p4GfAAeGVPKveCSshEG5Fetyspmx1p25HFLCrNLEu5r09/8+CfNu+EFeRKTgCTAhrNDHaDDw60jStg018prTtD+jtVjr7QCI6Bi1oly48rL6L7cbi8kAgCjbdAORU4Oqxt0gmxsueoMTPLyG4gjQ9U5QwSRLgQPYkMgAe7A2Uf+vYHkiZWAFvGrtmdoIwyccfnQtvrjF4njWAsKD4DDVpDYv+trO73J7Gj+vRwqn0UjqFM/hxIgi+TiBKdfnlPLloXukhqXPjj4u5fDkofNHsDaC6nEOF+Gp2xy/9SR1VCAafd1g+YRD2UPGIUMcuUn40/uCAnCkI2nR/giRRBojsYdIpLe8ySNZ1cCmBX5S3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: test_only_merge_zero_pages() clobbers host sysfs
  state
--

commit c17c46a004de9ee04c9962e8de7d5c349f575b60
Author: Xu Xin (vivo) <xu.xin@linux.dev>

selftests/ksm: add test for only_merge_zero_pages

This commit adds test_only_merge_zero_pages() to ksm_functional_tests.c to
verify that ksmd merges only zeroed pages when only_merge_zero_pages is
enabled.

> diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/te=
sting/selftests/mm/ksm_functional_tests.c
> index 1a4489972ce92..104405b369fdb 100644
> --- a/tools/testing/selftests/mm/ksm_functional_tests.c
> +++ b/tools/testing/selftests/mm/ksm_functional_tests.c
> @@ -816,6 +816,80 @@ static void test_merge_aged_pairs(void)
>  		ksft_print_msg("Restoring smart_scan failed\n");
>  }
> =20
> +static void test_only_merge_zero_pages(void)
> +{

[ ... ]

> +	if (write_sysfs("/sys/kernel/mm/ksm/only_merge_zero_pages", 1)) {
> +		ksft_test_result_skip("write \"/sys/kernel/mm/ksm/only_merge_zero_page=
s\" failed\n");
> +		return;
> +	}

[ ... ]

> +restore:
> +	write_sysfs("/sys/kernel/mm/ksm/only_merge_zero_pages", 0);
> +}

[Severity: Low]
Should test_only_merge_zero_pages() save and restore the previous value of
/sys/kernel/mm/ksm/only_merge_zero_pages instead of unconditionally writing
0 at the restore label?  Right now it clobbers a host that already had
only_merge_zero_pages set to 1.

Treating any write_sysfs() error as a skip also hides write failures on
supported kernels instead of probing support first like
test_merge_aged_pairs() does for smart_scan.  Ignoring a restore failure
can leave only_merge_zero_pages at 1, making use_zero_pages=3D0 return -EBU=
SY.

If only_merge_zero_pages is already 1 when the suite starts, earlier
non-zero merging tests fail and test_prctl_unmerge() returns without
clearing PR_SET_MEMORY_MERGE, causing test_only_merge_zero_pages() to fail
its zero_pages check.  Saving and disabling it during setup would avoid thi=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103817.4023=
52-1-xu.xin@linux.dev?part=3D6

