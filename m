Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BD27606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 10:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEOQ1uQ9
Received: by kanga.kvack.org (Postfix)
	id 798696B05B3; Tue, 22 Dec 2026 05:44:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F9BF6B05B4; Tue, 22 Dec 2026 05:44:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54D506B05B5; Tue, 22 Dec 2026 05:44:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2F1046B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:44:39 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A1A4441825
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:44:38 +0000 (UTC)
X-FDA: 85571285436.18.E649771
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 07AAE1C000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:44:36 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WEOQ1uQ9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797936277;
	b=UC0RT6rg82yLa5216hllnJLUGE8RscI+OPZOKmmYoPkl51usVBgo+0GbBlp7PMARU7u6uU
	SUl2uksdHjNVsVB0Jfey4lgrcIR0jsM4AuouS+wOqCdhaiXHigIcP1lBp4niHrP1qv7sDr
	dAk8DLajyUA5K95SXIkXC9JETwqEM1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797936277;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sw7I8aASrT3JOmgEGHa8/M9IeO6zboG22zPEvsqGkQc=;
	b=2S0ctRrQ4mdUTNBZV9U7yaYsPTDwWU0C8MVn94bzsm9fqgdRL9D5xJRZldLjsTadoLLoEO
	KeVkjVITGgJEWaa1GWCPa23GXuqyr4w59swMppUrzjkUW70ysbfQpUMtGuBnB2ThjGq8zz
	DhFXeOx4/1ytp+jbzYN1iBpbw6BN3R0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WEOQ1uQ9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 87865620B2;
	Tue, 22 Dec 2026 10:44:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCBA81F000DA;
	Tue, 22 Dec 2026 10:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936276;
	bh=Sw7I8aASrT3JOmgEGHa8/M9IeO6zboG22zPEvsqGkQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WEOQ1uQ9YKljP2/iIfcOlcZM45jkZBz1Bukdprye0ZZD4XkJWLs2JdsvEwgz9N5G8
	 FE+DGoewBe4Uwx3S8Y2o7gzjgrhP+rmMpZMLuc6P9ehNnOeRYTiMl2lg8sW4KR7zDa
	 lagTs8R2RHeaAFpCZMpSfmJS3UH2ORFknwWa3jMlSwpDxsLVLMAxntKjBMza7Zwx8o
	 Fg6uF+4bRmu+uJLwWtfDbaJM0xcFg4vowwWzw3jibd6jP1vd9BaGy7UCQUOyu85ND/
	 hvEsPpMyjAOcS3GuvKpRyUaCQHwKbtWX4s5irXlKqzvEaNGr10aXZ+r3Xkq8qtvOQJ
	 XdmL0BTNvaA5A==
Message-ID: <sashiko-outbox-284167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] mm/debug_vm_pgtable: add pud_protnone_tests()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "John Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>,
 =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Guillaume
 Morin" <guillaume@morinfr.org>, "Anshuman Khandual" <anshuman.khandual@arm.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Huacai
 Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JP?=
 =?utf-8?b?VVAp?= <chleroy@kernel.org>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkg?=
 =?utf-8?b?KElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Gerald Schaefer" <gerald.schaefer@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Martin
 Schwidefsky" <schwidefsky@de.ibm.com>, "Arnd Bergmann" <arnd@arndb.de>, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-5-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
 <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-5-ad2d165c88a4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:44:31 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: kyoz6br1o6zxua33nce7br9pedfumtno
X-Rspamd-Queue-Id: 07AAE1C000E
X-HE-Tag: 1797936276-547386
X-HE-Meta: U2FsdGVkX1/8OYgyXXUfKksZRay7OhrGlZZvkV5EuzVikKNm/xZWgb7sJ2wBXFSht425sHW/2orb6jMBykKizQUg92Vuoq9qG2vxh4h+7FiWnC6P4xMQ0EeHri7fUzMeu3JYRkcKBi2Gciz+PfZ0HLvy7eukcwKXy4+tDlUoFw7sypKgDQwVMDKQQDGqIdJeNubT1dU6RUPRHhUJTO9tzdd+bFGHm5LDJy68GVu520bSMWAo/aVi11/MmpeYPIymPZVXqNIShV6DbXwNRpZRcNy770WhSDNA+uWLVjVwstKF5ddNSRfYoVAUi1gm2rRPpOIRKlKbaUm2QO9YWo3PumaE5LUG1KRHxS6OugF5IfUGEk/R9U2pmlEVO5av7Horn7hZLVPcFfKlWtmhclucses9eMVbZFn/2c+LDAtwNFvyfmg/QU2K1cG133FXu7xxdEfAJWcjLQ4oRT4moulDxc0feVYQTekhx+WhtorHDPpHf6t2Fu8CincG0H2EgK5RaZLJAx0XpRQdhaUCPW7pnAPjTzUqxE9v2f5lNYKSwJrd4PEueHU3PGW12lleR7ICDiO+hwro7ye0QROwAS0ZDetfj/Au7n9Vnkpmcn5jp4HwkGX2DgmZ6yowCUXAfCthgR+XIdZFRsdChlkuU2+xQV26jUh8fEuvy0hacZUGMPwl8LOuniVu2QnlLsB2rz8U3QwLEaEVgTLzI85yQ475mmkYfBUqtdbHn7e8UvRL8Al6yr+agX0hWJR4S8kYf9mtAsyZI9siH8ABeuMClYluxIRTfyOAyicUx5OZHOpEXvVwslbcOVU+S+pNhWBuhYaJbtZqUIxFzghyCLtNEgZrERBd7CdZLslhbI/DuXKaMfITXCrN0mGRzr7Mp2R1fVZBBNKN5cnNcZsfL4Zu3ylThvUAspq3PA8ioWxz9cVXF95bExbedGK2ddtubyeMS/FGVwmjT9/mMrOrw/+EqJu
 +gSAxINA
 +IgvvE4stR2j9VaDA/v2FBUtnkzKeuOJb0HzNcIOdowNrz8FLGfz0XlYHfVehMStU4sX6MCExRxSX8ElFSagOiah1tfDMfKhJyEsJMxT+Fd3NY1fdBP+Tcjg0MySFy81KjVcuRml+Y/4OhECcVySuMSAmXJfwvHoHSBVySjbG7l6XM7s+MVnk54ebaKBykzHRx7KxsBs214VW6v09EEws4jDvo1sEscoL0SeYNufsc/HAAwhJZIsRhms7FRjyBeW7fS7mpFk98cztr3LZyMyGLBO9UAIphjc6CIaFcs/Tc98+trcER52lJ9f9t5MtEWoQiGecRc6tDcEKWAu0lxYlaDOfgsp6XPjkPJWtWj9AbdvnRQa4fyQ91fIWRB0Bbw+5gQrhfVc8/fXw8jaSMxizT+XOZXHY1T6JoTnNt/n8hm906FT3bIYKL8ZlxG7Z1Xlq+mQk4tUnYYc+5a82+PwjzhDmD1u7T/+RJwK0J0QAvS5+caEny0yq66kGE9I6uR9u5ydVaxsnYb3EGrjSZbPwml04UKTjQXAKj5IpBeV6rocT0oDC+SgT21+PhtHK7faELgN7x482lfkC8emanZuwsLoNdw+OfSGwYyXwdyCZ3DNgz4N1cpPwXP4Cdr1MvJNJnX+QEy7ZOZysqa56607iXM7L9es9umKo1F9ahgSGoocxp5t54hDUfB023CL2zgzIXNPc3rr59QEc/93HiK+3FhEiuHkUeA8IeKqmAEqK1Ws8gerR/7wl7N+1MAch0ZKpImI43VVM1/juOwFhiz2QiH5yzeJDVgcpeD/W3UXAgA6dszYBukY5g7edjTGsKNwnr7M72kRAmneAXVnmJD3EdcxrcA5iCpPENtWlWlxY9PwQpxrvy6o58liW9MPloxDBUndZpxvPFsAhnw1ehUvJsYvwPjgA2eazff4lk/PJ8qLmLUsmQQo171VsHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing pud_protnone documentation in
  arch_pgtable_helpers.rst
--

commit c65b21a65db597929c600a5fcc0209098ad6622d
Author: Pavee Zheng <pavee.zheng@gmail.com>

mm/debug_vm_pgtable: add pud_protnone_tests()

This commit adds pud_protnone_tests() to mm/debug_vm_pgtable.c to check
that a PROT_NONE huge PUD entry satisfies pud_protnone(), pud_present(),
and pud_leaf().

> diff --git a/mm/debug_vm_pgtable.c b/mm/debug_vm_pgtable.c
> index 2875fd22d7bb0..403894df1c286 100644
> --- a/mm/debug_vm_pgtable.c
> +++ b/mm/debug_vm_pgtable.c
> @@ -696,8 +696,30 @@ static void __init pmd_protnone_tests(struct pgtable=
_debug_args *args)
>  	WARN_ON(!pmd_protnone(pmd));
>  	WARN_ON(!pmd_present(pmd));
>  }
> +
> +#ifdef CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD
> +static void __init pud_protnone_tests(struct pgtable_debug_args *args)
> +{
> +	pud_t pud;
> +
> +	if (!IS_ENABLED(CONFIG_ARCH_HAS_PTE_PROTNONE))
> +		return;
> +
> +	if (!has_transparent_pud_hugepage())
> +		return;
> +
> +	pr_debug("Validating PUD protnone\n");
> +	pud =3D pud_mkhuge(pfn_pud(args->fixed_pud_pfn, args->page_prot_none));
> +	WARN_ON(!pud_protnone(pud));
> +	WARN_ON(!pud_present(pud));
> +	WARN_ON(!pud_leaf(pud));
> +}

[Severity: Low]
Should this also add a pud_protnone entry to the PUD Page Table Helpers
table in Documentation/mm/arch_pgtable_helpers.rst?

Both mm/debug_vm_pgtable.c and Documentation/mm/arch_pgtable_helpers.rst
state that changes to the tests and the documentation must be kept in
sync, and the PTE and PMD tables already document pte_protnone and
pmd_protnone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-patch-fix-=
mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com?part=3D5

