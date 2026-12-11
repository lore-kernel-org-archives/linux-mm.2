Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A606606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNPUgD8F
Received: by kanga.kvack.org (Postfix)
	id F3A1E6B05B6; Thu, 10 Dec 2026 22:26:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE9DD6B05B7; Thu, 10 Dec 2026 22:26:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD8C36B05B8; Thu, 10 Dec 2026 22:26:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A2D9D6B05B6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:28 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F0ABD140874
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:27 +0000 (UTC)
X-FDA: 85530264414.14.0FD3B4A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5A71B1C0003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:26 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HNPUgD8F;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959586;
	b=NGgr+uutE7t01pJcXrCfdauloasYcQp1lSSzcf6Ku8czMKGfcA9cuSW5vVih7MmqWp0aoh
	pszGDT7Wta2F57lITAYbrYYpA0qBNKxrq74LE4B7aVk3s8GOhbY7liOUSaBq6OPiPtI/QN
	3hQIdOvT4cx/K40oMnD0Sy3Nug68L6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959586;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P3UfQMs+8ySHLOXujkwbV4svOeS4WkQqUT3BCfo2Y80=;
	b=LJyyJachAW+kCRHH8JkRUDB9hJ+YnUm8aszC3fighKntrUUHhS2/pSqqaUUooKdcgEpdFi
	uCwNj86pkhYflFe413WyXPzxXQhIH5CIrwAGLXjgnoc6KtFG1KewVkArx0EAYg2KAa10p9
	88QHWV2uUrho3QnY6dxOuSXBG5kppmA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HNPUgD8F;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D0AC1623C9;
	Fri, 11 Dec 2026 03:26:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9DB61F0092B;
	Fri, 11 Dec 2026 03:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959585;
	bh=P3UfQMs+8ySHLOXujkwbV4svOeS4WkQqUT3BCfo2Y80=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HNPUgD8FSpx5OgqCh1Z2b3LFYH5/nGdxUnGeOpPXzvfgpTVIgGxeiRfyesmFFvPZH
	 aJKLqC/hUgARHHS9RwrKJA4Jm6/BclgKWQfoMvi9IuiZZsfVfrXY6Oijo9iGa/AmhJ
	 zQtRk8tC6Va2HOFPpmCOLiuPy4dqkZn+EkXVs8Ckg7+KKiCd+I4HkcZPxLQVf8c6dL
	 XVhNRSFzQ9ilRo0YI1E7K3k8tmvqOQo+Xw8gVqm9Il09Z7tyjOWme2wNIh1t1F2tV1
	 JUXLN5v8CEbcxLlx3A1J4RuHDiApSQM29I4ljKsAu51YGoRPFU9nCaVyloReXmspZf
	 SYPUuIKmATPHg==
Message-ID: <sashiko-outbox-262492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/18] arm64: Add bbm_through_af capability
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-9-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-9-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:24 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: y61k6dwfoj5o9qhk5egh41ntm7f3hr1x
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5A71B1C0003
X-HE-Tag: 1796959586-862215
X-HE-Meta: U2FsdGVkX19J21E2GwkF7k4hyWBy91s2wUMl0eCVcC98KksxJ1qe2SoC2TU7oXGhbWWAYQV+0sNt2hucEwH1S5E0v9SWnrDIx1+sYp8CZTVMOQkqr6r4lQ2cmympuYuIb/bgIHlHOGu8oV6dp/4JgoyrKk+9LGCaubnA/xHfkLPSBkZqfS07qvuhzkw+ALEiPXk2Cb+Rc+HE0XbyN2/cs3xgbW5zLTpcmCwy++pSIezvwa30Fnu38onCihgRkYv1ZxQDtvulonP181OTvjtoeuIESvUpFIpH6qyYz5HqUaz1yq5BjY/yIzfbo8aqU+Qrkg2TD7yLLl6NxbtYpNC2+1i+3gMNRMKVLLUyrN8ZjW+7NxLuAiDfhktfxCCsdqYd8vn5zGCi3kvuR2uYr4JuIz7d7O2aE0jrX6H7szP7z1MNBc8pDp7Xm1p6kEPPOn7+sFBokTRVrtZy53yAPldP5XuOuL+n8437yRQGo7EPxxtgP/g6SNmj4sx6KzjEnWJmoNKfUg/pq2mUst3CwCwISqoDE1PUSvHpWJ119SECprV67nIrtCoEvZqeZh+docywGtAc5bQvnEwy4WY3gR/pn3kEfmox1N4apb+3VddhSuDRLZ9tvjutDMKRUIU85RTSWpyrZZCN3YddN9vAH41Btg0OHhlrk8mZ2rz8hEIYJUL/dVnwkdowJVHVl1fxzjl6umStuLN7ObL/3C+KgB+j9UbK8++OZhF66TjhDedFMD51HbtpV84iy+kZZjy46JrbJkh8plMna7GRLX4CiAg8/1rb6BO78bzEGRIv1gFRFSqSWPCJP2T5MlpPcBTbr4Ogu04WiFFkEwyjwWzetMF435dSiM7OMg0qFWCEuqKYqldLeF43Etn2NerxfoDCRlGgpADiy+dL8Z9/i7WRMxEAkpJA3BKfclSUgD3R24Grm/ydZwdFs8sMgz/7okZ6Qo8/7qgduVYi5VHzIW4dear
 fzsrORIu
 TNBpzHOenDDDj9EkM7rHlZKjusONe7JoKe6kaqaL6dTxWxbE+dHrV3YNwBj8dYL62ymzLQKrGjrtwmoD+9elWDlZs3Gt6DTJXY6kjMjY3WWQ7EhY3toAuDt3poyvWhsNrnyM+McGVSL3EG7EY2FozccJ8iK5Gfa7aPGQfR4fgIa+x/YPPoJ3qBCRDk6jZw6dSwLwYXg7HDkBb3LMghkKwm4NwvtIMgXaJL8ZXu/C24IADkRLboPeMacYXbTLACHF9oEMeXzYutj+Yi7GsQReqb4o6HxJKFayOFZ5v/rQtPGvBXs94ZPpUGIqF6PijVEvviKFUd1qJ762ATDQx6s36Vc5KYGJ08rDyOyuNLal1E3CiOO7wcvV9DLw1gZi/zatLpwn0B4EumQosvAk6igxpTKACo1glZK0DwKD7FGFv9I8M/96STs0hib0UxWfn1PonKKNiTr1ggQDVtrDiL0tKbWGI764XxSALRdo2cCFvET3vwfpR9SllaQTpVqWIjKKMpPpiNo/WupsqZ6z6J9ZUVKcoSdXOh7J3XWuNQE65HU4kB257rWqQQo1OyWvWfPKRPTgIGcnVNIBanbyxsWIcvx4W7UWRRsSc6RYkzQlYpcH93XxdrTdhkHaAd4L86Zdy2yQJD5kYinE/0kQOp98vfV/uW7zD+FOe597SfSvzV/2jmjGTXWX03Jsr+iiNVnbtTx0f1d9T/+DAIdxyTI75VItNdRUPik/b42OfUMVDciJnZt2QDEOodEljr8aNqubi6tSsrdjzt0SZJEldaFV11QpXmmL9g73BwceQ4/CykegLOicCJD0xWLRxfC5ScnmU3SIX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: duplicate hugetlb_free_vmemmap early_param() in
  cpufeature.c
--

commit 3d1c56b3fb8e893f9cf6f51be10943f4f14b0ace
Author: James Houghton <jthoughton@google.com>

arm64: Add bbm_through_af capability

This commit adds the ARM64_HAS_BBM_THROUGH_AF CPU capability for systems wi=
th
BBML3 and hardware Access Flag support when HVO is requested, and selects
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO on arm64.

> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeatur=
e.c
> index 866385b490eb7..5259c620c0ac8 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -2041,6 +2041,49 @@ static bool has_bbml3(const struct arm64_cpu_capab=
ilities *caps, int scope)
>  	return cpu_supports_bbml3();
>  }
> =20
> +/*
> + * Whether HVO has been requested with hugetlb_free_vmemmap=3D. This dup=
licates
> + * the parsing in mm/hugetlb_vmemmap.c, and the two must be kept in sync.
> + * Early parameters are parsed before the boot CPU's features are detect=
ed,
> + * and the HVO sysctl is read-only on arm64, so this reflects whether HV=
O is
> + * enabled for the lifetime of the system.
> + */
> +static bool hvo_requested __ro_after_init =3D
> +	IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
> +
> +#ifdef CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
> +static int __init hvo_requested_param(char *buf)
> +{
> +	return kstrtobool(buf, &hvo_requested);
> +}
> +early_param("hugetlb_free_vmemmap", hvo_requested_param);
> +#endif

[Severity: Low]
Can this query a read-only helper from mm/hugetlb_vmemmap.c instead of
registering a second early_param() for hugetlb_free_vmemmap?

mm/hugetlb_vmemmap.c is always built-in when
CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is enabled, and parse_early_param() in
setup_arch() already runs hugetlb_vmemmap_optimize_param() before
setup_boot_cpu_features() calls has_bbm_through_af().

Duplicating the default and parser requires keeping both files in sync.
Also, because do_early_param() calls every matching handler and logs a
warning for each non-zero return, passing a malformed hugetlb_free_vmemmap=
=3D
value emits duplicate "Malformed early option" warnings.

Exposing a helper to read vmemmap_optimize_enabled (stubbed to false when
CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is disabled) would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D8

