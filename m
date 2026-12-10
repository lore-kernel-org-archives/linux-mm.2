Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AC7F606A6A7
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU6XeiKL
Received: by kanga.kvack.org (Postfix)
	id 6C3846B0892; Thu, 10 Dec 2026 10:38:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69BDA6B0893; Thu, 10 Dec 2026 10:38:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D8446B0894; Thu, 10 Dec 2026 10:38:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 350F46B0892
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:38:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B9F6FA83E8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:38:51 +0000 (UTC)
X-FDA: 85528481262.25.C874613
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1A40D80007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:38:49 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aU6XeiKL;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796917130;
	b=dDRjC59Gt5IiXmGif4ButOwiW1OB3oBJo6rBUo+rQPWmfFXVZQYSYpXe81TBkgEHgRDMYn
	Hi382hduEDPArUa0RriZ3ZZ/De2mTczT8mmTTmNozAWUrHNWDsvxaqLp2dGrYXYoyFuFdg
	dX3SjMJBMlG15wwC27g5spaqzdgJKFg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796917130;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7tFpdPmNloCsTyDtSIhSQWk5HZjZFqNUcHFWv1sRBS0=;
	b=yXb/vxyHMKx7XiAhcnXoDR/+E217RRQpdILgQ29xJTpkuYiH7lszjrc/3KdiYfCF/R5N92
	HnlJ7zAoG/UJUwmqbNvD/lIFDFEu/nDcDOYV7B+eZ21NpqtJZoEKSCaoOmCVjXgbpv115q
	jm1d69KpN4WVt5nCAKc9iSN5gPJlQuw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aU6XeiKL;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2951B45F5A;
	Thu, 10 Dec 2026 15:38:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A6931F0092B;
	Thu, 10 Dec 2026 15:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917129;
	bh=7tFpdPmNloCsTyDtSIhSQWk5HZjZFqNUcHFWv1sRBS0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aU6XeiKL/5pF42Z9jYwWngHWfRYAiSgwEi4bM2jIKcD7myoiBbOOBXKsw3PENW2dz
	 1gHpYWMd+5BZvEFzbewMWz9W6m4hJEISHoS/S2QyQWatniv+AeMTjExl18inT36H8y
	 5Y5KMmNUNAyphLSFdY80Cm7yY2hzTAMB+cCbhP0FG8Z7Z4VzMoFEdYq/IGpdx4bMet
	 Ubvn9+nIDkOzcdl02BF9rETlTcBUSaSCZeKojw9CnTia1ieIjP3y+fJL+8H1s742KG
	 ApXk0oqJ872+bDF/jX6RVZb6czdiMMzphWBk8AVyUEbQZ5Sle/ew9uJNc/AeeICTXr
	 rnJsfHTPf482A==
Message-ID: <sashiko-outbox-261482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <yphbchou0911@gmail.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Dave Hansen" <dave.hansen@linux.intel.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "H . Peter
 Anvin" <hpa@zytor.com>, x86@kernel.org, "Arnd Bergmann" <arnd@arndb.de>, "Ching-Chun
 Huang" <jserv@ccns.ncku.edu.tw>, "Chia-Ping Tsai" <chia7712@gmail.com>, chengyang.chou@mediatek.com, "Tejun
 Heo" <tj@kernel.org>
In-Reply-To: <20261209153749.15475-1-yphbchou0911@gmail.com>
References: <20261209153749.15475-1-yphbchou0911@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:38:47 +0000
X-Stat-Signature: mqdgu8aq19q4txunokfqc7zija49mtjd
X-Rspam-User:
X-Rspamd-Queue-Id: 1A40D80007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796917129-687862
X-HE-Meta: U2FsdGVkX1+40kLOs14hCB2URyLXjjWHM+AWW94jX2iXF67XgCJ93ChmasfDxijGr2FG2Bf76l/juUg6h221BZA8suUH0BL1leAp1f03uUMqTbTJgZq46xyKL9iE9/eGFPxJeU7KmdR/KC2nvxRIMGjfRC0VVZPAHKS9H/7OHlchyOOUxtJ9yM2rXYkJbSepYmIir1amoVEHx3rGAAcEmD6U42W6IACvkXDV9XHD94aaitqBsFXsk580ZZu/6PtKlILUDFjQNCr2UhENddVjK+65gj8YvPjHI3M4VBsrmiLHV6MlQh7+hFFzES2K3OEjOB2E9JcilqnwlYI2lPLpvBOMBslYbug0LBH2MgNMwXyOxSeACKO3L5ggRseyXIdyx/FOa6amYruuOVfEWWwkyky3xwR0uzN7M9tfdtKdiw0Wpn0DVvHz61FQczn+cnLmH2NFLgunnI278DYJSILfY7E5auBJUYQfOinb9Fmn73JBX/H48o8r9v7oHbkL7Qo+0wsuPYpHW0gChayB4R8n7i09tOHBWT5QVjUTgYf0PcjRBO86be1AymduM9xVtt0KaHsItfABOTI1kyi1+BSHc4c5IgLhyRmlSm/Yxa976lE3m1bVxMM+SVWZL2x5Cl1GyIJK41L1/OIQvHNg0PlreImVFTpLPuwI6Ojlo86On4jUVJiqaEsgISE0mKKrK313NV8Ox+y7a7mh+IfVScSfBxe+ronSRZAIWb+VpItEnDDx5e0IidyZXGA2/nkKj2k68VF+93MOZNa5L19IsYRmVCdYp+t/07K0eTcSqEIZeEiRRrf1XKeInhku2HXkCKpr7DDdtVXed3nFmHb9awWk8XkTLzjUungC0ouXUT+MH4iCo+VAFoKtgFW6OIlCLFn5Aeq2GJc3z+5hz6XOAisPr0gmCRbrM7+WzFKy4l+lSPYVlJk06sEg2sLu0RctL/mFZl/SBiFiLtDqyCoBMHJ
 ISiv/qTB
 Fpu4qFJAJq69JYhOpolYye/9TraZWQETZOmwr+h7l2t9YUC88mwHciwaNwS9/uwjtV7iwLcrIuqf3bQfV/wBhGYJAiqC450Z8FkpwUplDA0nuBzzjzDJ7UDc0htq+BkXUDQHXwsreMbZSzK3hGB2/U5ybBn4YT/TOYhPe4H+nTyz8/3dMw0KBSJ5eCWZ9cSYCt/rJ/MjCuzllxwJFNr58TlHj5bjP6GeU/I5Bgq2ssD/v+qSg9P3DQqgV9yufQln7oKBMEBh+AwDyqzfZaa+2tcQfX4HQfGjs83QCDIRVp8qIFVDxjZ60doVIj4PVeCn9FmZx7AllcCCpOvCRnr72/3TumUHNJH/DHDD44G5v+vOLHDy/0xBPrvS4wm/ZkjTzsCWUDYK8H0Lbe8DwFSBTke0wUhO22lRMmH77FAs5AyUlFte9ARDAe7EH33Xkg+wd/b//ZoK3j0tpPnuT+0oI9AVOaQVjwyCoa6LddRh1WBFsZHqkhEm80Bcoq42mrbwMJydASwC3Hnqy7mObpnUv3bPtpLjYh1rHBr5Ot2mj/LcZcjloTtlphFUROS7iU2+hUtmc2gV/9uINkjkDMzY0AiXDTaObQC8TsmhnAWReoVnrLUpUodJpCYR4DxO46HhS83HK+CjzbuaK8L4vHJDMDc+vso2c2mtvDTctSVlvPFLM7Qq8NoP++BX8TEZzI86hyaE0iLRjweFozUJVRPDq1qwwturp+HuPacUzA1s0yxcwEqpayAL8f1Viargty21Fddb3c/i3KUDmzk0Y8iQkth266g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/numa: debug_cpumask_set_cpu() left non-static with unused
  prototype
--

commit c433b32010efc776fa872cf59c25ecf8432e13c8
Author: Cheng-Yang Chou <yphbchou0911@gmail.com>

mm/fake-numa: map each CPU only to its own node

This commit changes NUMA emulation so each CPU is added only to the cpumask
of its own node instead of every emulated node on the same physical node,
and removes the now-unused emulation cpumask helpers.

> diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> index ced66e68a68e6..55d0fe9cd0b27 100644
> --- a/arch/x86/mm/numa.c
> +++ b/arch/x86/mm/numa.c

[ ... ]

> @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node=
, bool enable)
>  	return;
>  }
> =20
> -# ifndef CONFIG_NUMA_EMU
>  static void numa_set_cpumask(int cpu, bool enable)
>  {
>  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);

[Severity: Low]
Should debug_cpumask_set_cpu() now be made static (or folded into
numa_set_cpumask()), and its declaration removed from
arch/x86/include/asm/numa.h?

With mm/numa_emulation.c no longer calling debug_cpumask_set_cpu(),
numa_set_cpumask() in arch/x86/mm/numa.c is its only remaining caller.
The matching declaration in include/asm-generic/numa.h was removed, so
the x86 prototype in arch/x86/include/asm/numa.h is now unused as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209153749.1547=
5-1-yphbchou0911@gmail.com?part=3D1

