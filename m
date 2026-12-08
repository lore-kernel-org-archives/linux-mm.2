Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9E8A606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSVfaYw/
Received: by kanga.kvack.org (Postfix)
	id 52AF06B05B7; Tue,  8 Dec 2026 08:45:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B4736B05B8; Tue,  8 Dec 2026 08:45:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 37C5A6B05B9; Tue,  8 Dec 2026 08:45:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F24296B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:45:57 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7B09CA0B97
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:45:57 +0000 (UTC)
X-FDA: 85520939154.30.C6D2EDC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id C8468120005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:45:55 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="dSVfaYw/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796737556;
	b=a9on9N5BRLOuDwwUSJG7YJSKETAJSbieAmVHVi2U9M+2d2CQLQlaaGOh9MIfgENQGWZNMh
	nllf35RjM17xekDEZNttDna0WhGuy9I/yzbCfAUVT+a59cLala8Z1x85rb54fGiy0OAfZl
	KThvnejYr9p7eSp2mnla10bMwigu4lo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796737556;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SXt9QmysJlFgIRU26gIlH8f3y4zMeMKe98VbxOql1dM=;
	b=tmu4sITHW8YiBwRGUqNaGGssRyNNiEqQF3+H1mKp/nZcAGicV51ccwq4LrT8tW1E2OqJfR
	9GR68qaa+BYuu01l52kZ+7gIIw/0AN66znnVdABsOMewfBp6i93EpKAdOA8nzV6HNY4n4i
	mdGuxZTVVOQcWMFkUcx/Z8KqU+SKj4U=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="dSVfaYw/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A7EA741865;
	Tue,  8 Dec 2026 13:45:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 654511F0092B;
	Tue,  8 Dec 2026 13:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737554;
	bh=SXt9QmysJlFgIRU26gIlH8f3y4zMeMKe98VbxOql1dM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dSVfaYw/DvtQi77farUiIuwOA7CRTjHmc9in3HIjbHb8vt9gsHHXgTB2b2xHqXaNr
	 7ls1nNRsVVE4w7ilK3B5dXKHq9g9IhYATjiKjlEB1KYJjOCftZdKqFxPBQEt6boLK8
	 O44rG6UTDFLLMWNk9RB6mgPBLQefVvXRPL+MnmrRvy84rNvVJVYf2zCDRi7pJZnoAG
	 ce4H415u/3Gc0ucsI3gOKr/MTLGCNzZ0StNG1dHqWyRW71vVPLPklnX7dCFcLBNFCG
	 NlELzYDilb7XM+oKuaWb5m36uEG3LzhOAs5iCCJaNMvDA9KjroGQYNHY9lm8nKeksz
	 +a464UNy7H+OA==
Message-ID: <sashiko-outbox-256662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matt Fleming" <matt@readmodwrite.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Marco
 Elver" <elver@google.com>
Cc: "Alexander Potapenko" <glider@google.com>, "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Oscar Salvador" <osalvador@suse.de>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "David Rientjes" <rientjes@google.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Catalin Marinas" <catalin.marinas@arm.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Jani Nikula" <jani.nikula@intel.com>, "Jan
 Kiszka" <jan.kiszka@siemens.com>, "Kieran Bingham" <kbingham@kernel.org>, "Omar
 Sandoval" <osandov@osandov.com>, "Caleb Kan" <calebkan1106@gmail.com>, linux-mm@kvack.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
In-Reply-To: <20261207133807.3175503-9-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-9-matt@readmodwrite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:45:53 +0000
X-Stat-Signature: y989b9qfus4ekob3pt957z35jkffsybt
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DIET_1,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C8468120005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796737555-510175
X-HE-Meta: U2FsdGVkX19LIdAG1wTyCOWrjtc38xsGRSp5WPeLnHAP20wPe9OQ4xleGAC7GHI3dg27HxwFhHnUeudXLBxb4avINhhsOPzdEoLXT6wbmBAEMcCtXXNSeiLnKnJKLSyYT0j3hZarTiyB8lWzzuAiL/4KyC7Irulk7nFVojNF3eVCJeel//Filw/VhwmJVJfAH0gknx8ZojgCmXwTwAmVEw9oSC+YGwVGahvyMhm63u+IKVHuC7/lYD9ENgrppnnBks9+bOG2qPktJS4xgW1DU+xJbehGlQCr5s5XWQC1OR+cSZOZjIsOsAcGWBQe9EEjgVgYbXyK/ZK6xcwpgrd15zZtcL3QCsJO5GfVh52ujHodES30ZXZfzcSiW4OKo4Y+Zgisjt1pADn6PnppKLe/VdDbEc5mE9ZO4y+d8onIGnzjPpClO018tbPLJZect7yGl5C2ocdcF/JFBZyk4no3n9Qj+h+Beqg+UHWiIWbpjPX9mipNnto/ViLItIaEL0N5ovFybcQIZw7TBMqi0s+Re8ucBscXxvG80FgwJQSSkNp/+B5yE7tuqy6SvhEoo1Ntin36R4FfeNrcJdc9WN4Py41c8ulP1SInwhZe3aJxqhOJw5gvYcYDAEqXRDQll0cG235vjLJ4zXClLZVoVNYWIC3Ga8O6CK6pWk9w7B52jwXEB72MzM4AkcymqdYFG1yxrLakEiZeKc2e6bxecbk6HT9qoPPmeVt3cBN6NIFfGpt8Hooo/b7oPdhUjqVzjVoLt11p1/SOyEkOCJmGKfjVo8ufGC4vTitdFgz9z2gFMWQ0Pe/jmTQrH94mLzyPHmR+4yGWSB4XZM7xf0j7Uf+5V/BDBmX915gr4ahdySVn/KcDsAFePb/OjCLLOgf0LJmvqIEs4MXNvV6pdQ53WQo0w8aNhbT5csq6DtG6Mu3O1XpvV6I+tSahVXbQ3R7fldm86dvvzD9D+0jG1+1tH99
 XfYcwTkR
 Csq3XVbkv5D6DyiE9AXbPxPN9/j9YSxMeBXPb/9s1VhNSSqlzy0h0zdoktFcAhY+6s1m4a+WElCHGHPsVOjkhZMqPfoiNlDN/p7ZSXQzhdzpLR8dXVJZnZ4p9r9A0KGHD1EpoMylbxoo7pYuHKRlv9T1zU29bgQHhTyTkdu7ch8cCoFVOy4gIB9PLNNKcr9t+UxE5UOYTpANEaji5e1ll5mHXEewbecAQb7WdQirWHJTiK2MuZWK18IlZj4lVQxOuPUBAm02MSmHStUWGgCOeYtK4YjvBpZ1AzEpAT8+4uGXwQKEcZBFRm03KaLXIM1PUl9DMtcbugTLkle0NqTQTfMvC5b4yj8Tm64Lqnnsff7DMsnB6L6vFY4P+hsPKFL7Gdc9MBPZqcf1m/KNACMUjySEJMKO3w2dHV/7ccACbh8UijLvpNDKy/m/wTQ27IB47Xd94/hQMu3JgShBzIARgfdz6K2m5ObA43aweVJSX/kN1NQb/WMxk/Yn8HOUGdM2X3YKPJ/M5eG0NCaD/V8yHv78zrnDjET+UwLBlml7uyvQXIDAZgrfyV3omZECIYVid9WWSRiLdc83utGkWvpgsmf/dYTQEEOTrSM2/dmmcLXDQ/KYxVr8WR8bsp7obLdyWCQQiWoECJychjbCHsTKCuClJfSb7q/ScJZtPWVsn6q1b5e18ZMlXqdypRAhL2OcokzFqezKdbxLtNBQy/AXAVjjTen+HXi8/UXHHfuINi7oEbvVPz51uQy8K3mGJBG/msnwc/LBudgIeYEYigAjCWJE75f7e/R4QICxxuVyTFOO5v0CXT1HB18hvdXAnFi8FGwjQbXZu5CONAIRyWh6aTkuN3JRPL2VS/FHKaoNzz+pUNM0U3swC4iN+vw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] stackdepot: stackdepot_snprint_matches_stack_trace() fails to
  test truncation
--

commit 50312fd934476961ae0096bb2bb88d347f0ece34
Author: Matt Fleming <mfleming@cloudflare.com>

stackdepot: Remove stack_depot_fetch()

This commit removes stack_depot_fetch() and updates stack_depot_print()
and stack_depot_snprint() to use a private depot_print_fetch() helper.
It also adds a KUnit test verifying that stack_depot_snprint() matches
stack_trace_snprint(), including when output is truncated.

> diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
> index c82fd5aef9a73..70e787e64b3c5 100644
> --- a/lib/tests/stackdepot_kunit.c
> +++ b/lib/tests/stackdepot_kunit.c

[ ... ]

> @@ -57,9 +59,43 @@ static void stackdepot_fetch_into_rejects_missing_stac=
k(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
>  }
> =20
> +/* stack_depot_snprint() must match stack_trace_snprint(), with truncati=
on. */
> +static void stackdepot_snprint_matches_stack_trace(struct kunit *test)
> +{
> +	const unsigned int nr =3D min(40, CONFIG_STACKDEPOT_MAX_FRAMES);
> +	const size_t size =3D 4096;
> +	unsigned long entries[40];
> +	depot_stack_handle_t handle;
> +	char *got, *want;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < nr; i++)
> +		entries[i] =3D 0x301000UL + 0x1000UL * i;
> +	got =3D kunit_kzalloc(test, size, GFP_KERNEL);
> +	want =3D kunit_kzalloc(test, size, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, got);
> +	KUNIT_ASSERT_NOT_NULL(test, want);
> +
> +	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
> +	handle =3D stack_depot_save(entries, nr, GFP_KERNEL);
> +	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
> +
> +	KUNIT_EXPECT_EQ(test, stack_depot_snprint(handle, got, size, 2),
> +			stack_trace_snprint(want, size, entries, nr, 2));
> +	KUNIT_EXPECT_STREQ(test, got, want);
> +
> +	/* Truncate part-way through the trace. */
> +	memset(got, 0, size);
> +	memset(want, 0, size);
> +	KUNIT_EXPECT_EQ(test, stack_depot_snprint(handle, got, 700, 0),
> +			stack_trace_snprint(want, 700, entries, nr, 0));
> +	KUNIT_EXPECT_STREQ(test, got, want);

[Severity: Medium]
Does this 700-byte buffer actually truncate the formatted trace?

Under CONFIG_KALLSYMS=3Dy, 0x301000..0x328000 do not resolve to symbols,
so __sprint_symbol() formats them with "0x%lx" without leading zeros.
With spaces set to 0, all 40 frames take 400 bytes, so the subtest
passes without exercising truncation in stack_depot_snprint().

Even after commit "stackdepot: Store compressed frames in stack records"
uses _stext-relative addresses on CONFIG_64BIT, 32-bit builds and small
CONFIG_STACKDEPOT_MAX_FRAMES configs still stay under 700 bytes.

Computing the truncation size from the full formatted length (such as
full_len / 2) and checking that truncation occurred would cover all
configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207133807.3175=
503-1-matt@readmodwrite.com?part=3D8

