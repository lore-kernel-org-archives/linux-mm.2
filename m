Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99D54606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 10:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfSnMqde
Received: by kanga.kvack.org (Postfix)
	id B41C56B05B1; Tue, 22 Dec 2026 05:44:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF2276B05B2; Tue, 22 Dec 2026 05:44:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E19C6B05B3; Tue, 22 Dec 2026 05:44:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 35BB36B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:44:32 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9D5B5161754
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:44:31 +0000 (UTC)
X-FDA: 85571285142.22.E2DF9CA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id D237F20011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:44:29 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bfSnMqde;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797936270;
	b=QYtE4Zf2OeY97oeAWcd40pkezQJ07q3miZpXIeU03jMLcZK980Nx65qzv7BEZRgB5EwXmD
	YopC5VfVfXE4nlzzhvvXj3cHSbVPBFEYTxbOdWi7byn/hVkuG/T2Js95Y7Kdj/JQ5gedJZ
	vfaGFi5U4pmjfdvPjFTfBl2ceb28Bv8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797936270;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lFg2QmwK08JUnT1tyIdeOxf8ix/ET3AHquLb5Y+Mu0Q=;
	b=SbHmgnb8atI6m0AfnNxn1PiWO9L4CYOV85w7Z+FckG+Eyg+GA7O9gPTbp56zISU9ejWfXY
	c+d5sUYp+9y1XjrrO8z/MhExnLG3M0TH6w5m3AiTXIh9SLEaWC9SX8WuzuO7Mh4D8nQvvD
	w9YDuVPXD9RP84sfX3nFJ3ouj8WAWfQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bfSnMqde;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 143F9411AE;
	Tue, 22 Dec 2026 10:44:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 588A71F000DB;
	Tue, 22 Dec 2026 10:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936269;
	bh=lFg2QmwK08JUnT1tyIdeOxf8ix/ET3AHquLb5Y+Mu0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bfSnMqdey+qeGZ+2jCIotbjDyYyXiRHS/PDxG/tUmPJVBDzEkP/8kI6ZP1SJDu5Pc
	 +OEmDXj7ZxpAUG+TIwxGoJLJxQmOtRDAuqJhVU+eADjrbwNF7GUr5bv3nd4gvhzNOQ
	 +K6IsnC1s8CvFD6ybsB2ZYP6AFp7FxYkzE19PwnNGD0ghQwtUP34eQrwwlCpmokh1E
	 14I/XI/y+dAoCllT38yR2/9QrGc7yobBEMk6vMCBzBESTYLRv4UTMXr2f4EkVXFJ01
	 4CL966o5B0xU93e1Zw0TweSch3u1Pe2Sg1l1+ueIEvo5ZaOPwjOCSG1gg4Q2G1sWvB
	 R07ZGlQJEF92A==
Message-ID: <sashiko-outbox-284165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] x86/mm: treat PROT_NONE PUD entries as present in
 pud_present()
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
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-3-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
 <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-3-ad2d165c88a4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:44:25 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D237F20011
X-Rspam-User:
X-Stat-Signature: trgysmh1ba6f73iwsfpj8o4cjhgnr3tq
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797936269-365830
X-HE-Meta: U2FsdGVkX18Mw70+a6jhwSiIEl5ixu1gF730bYkSqhl1irytt+U5FC11wW6b9uY88FnF9YHrYJYEbV55xDu2g2GabxPzAUnsrwngfxWAu8EHvU1wPv5YZ3VsVk192SdYQsPN0siFETCxOMGCR5JVSNGAq6Py3xHQbY5ejL3e0Kl7J0g0rSnDHWcCUXvsYLFTboqYMXenIKJv6labaJ5xyJ4QQy6qr4gkpR360AdONuWjjgMW8Vj1Z3Ni1HjZd0xuVNI83dlj1HkkPLk47dxZt7aOKftl96xzxS2DMiUjnJDzj16ay+T7WehthjDQQf7ZuugVkm2UCCXITFhU4p43atEd0B2SzDRNgLL6yLGKcn7GL7IGo6dl1YRGOOkWCsqf3Q2w+x2Ujo5balK8Kolm3RQ4PChEckrAjCQfWICYPbTbA2Hk+e3p54bTryYEAgk/SJZsVWs5m0snOVxX8H0VJgfBuNr+vGc/GS5/NLqyroogl7PI3KOLdAKo8CGAU6cH/TXhNOAGOXMvCRVD2b67BKTjzRFTzqYlzPuPNGOhAVI86fwj1W0n/mZ+8lmeecE0t8V1Vnx0nrcY8AhNdaCIsjyZOU9np56Meqnv5i8qxoRo57aeKsiNhPa9oXCk/7jAPMHTB+560OrS0RddczA0qqDjpbw+yyubPYtCcVnQxVbzF9WJS+EEbTXfzglpu/6teCMOKnjIWKztMd+XamFj+iHsx8SkCUt6eVtxvGhwgO3Lgz0K6AcLH2o6IWm1I0toYTlsiUrZsJhKAe0kjmcEdUAbPAONkhWwhrx4Oy85zl4dGKQaqpfzSWEaviEA5d01PSVK8feFWIzWH2UDuTH59p7Nb/JUgm654cjad8ygKvk0A2HLclB/DQpM5DNUMzKXTAIwQnitzucIe8jJHJsbym/r/t9/5ZEl/qMJGF5ZVPxd9fk/Wb7hevi0GiHKqJOHrqIbRSoknySkS45owuw
 xpEc0YeY
 MsxrJt3pZm2NzNXXdzzJGYUtT6owEsKfmE9/YbCmkjnzB8c8l59eBDHYGVggN2uc9dyeh2UWTxoeNB+pIKUWa/zPgPlls1yuuglJkS9wraSMibMgLcYXKIYzpwOSJ1dWquq2EJCo/taqT2NjDSyJ2YyTr3BFm16dRa9XOp7vJe3VGOIdjUxOkWjvtmLzIRFyUp1ZHK0i+bAuxR1IhMdFFgRY5Ooo8OXLwPOFI1WcryUsyxsiywsnNicvWwLjt0OXpcgneJP4ikhsRoHnrGbJRwrj72IyajOKjjavOOSrWVyFnH6Upt5FhFjn8QqJQEjvfCWKYmkZbtyjJfrG8gxi8hNF+Df9RrbXi6ghSqFg8d27cq3yX7H2jRWbNaV7BFkluu57GnQJrQ63Ntrs6q41LUWo+FjoACP/a+ZphRJdCnt84TtRBzCQTsv5W0U43z2cTzHOLH3Me82QWjMc7AjUW2fyv0F6QbLgHIipqonz/I6NJ15NJR7vTPrPiAytC5zxXqaJ7siqBP81QrMEsRahS2l61qsXjsrutU9uRFQpFrwhaETRhCc2Z9LjQotMHsHs4fALFj77aDff1TUKX89Tn9IwONHXzfNeXNC6IHQAU0iPhgjOun7giRLIQZQBtI06pvTJUhar/9gWl62n8XNheCVoc8QxjJK452uItTqF27DeGBzWcgkHsjmeUxkHgb+6L296z1vk47msHc96oc77kFyT8tKMOgZJV/Q/wESLLsAD1cYWn93W0WQrqh5+y5vdUMokTPYkmPL75dmNYUvUdP0GJFu+b5zLa2uWJZkx0ack6LCA6d0DKecE0J8NvlKDYWj5jhdVQPWl4LXpd03EcdCleX86Ebs2bQR8VyP/VRGx2ej/NRJhcMo36V+rxvvRDHUqPNfCeJLqJax4b4zk64QDIS2vusvrgrheUSf4Wrtv+xbaxI3oKIqypkg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: follow_pfnmap_start() exposes PROT_NONE 1 GiB PUDs on x86
--

commit c853f1672dfbb5ab5251bd6e292d91c43e892a60
Author: Pavee Zheng <pavee.zheng@gmail.com>

x86/mm: treat PROT_NONE PUD entries as present in pud_present()

This commit updates x86's pud_present() to test _PAGE_PROTNONE in addition
to _PAGE_PRESENT so that PROT_NONE PUD leaf entries are treated as present.

> diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtabl=
e.h
> index c321dc41aedd4..526d32b697889 100644
> --- a/arch/x86/include/asm/pgtable.h
> +++ b/arch/x86/include/asm/pgtable.h
> @@ -1054,7 +1054,7 @@ static inline int pud_none(pud_t pud)
> =20
>  static inline int pud_present(pud_t pud)
>  {
> -	return pud_flags(pud) & _PAGE_PRESENT;
> +	return pud_flags(pud) & (_PAGE_PRESENT | _PAGE_PROTNONE);
>  }
> =20
>  static inline pmd_t *pud_pgtable(pud_t pud)

[Severity: High]
Does this allow follow_pfnmap_start() to expose PROT_NONE 1 GiB PFNMAP PUD
leaves on x86?

When a 1 GiB VM_IO | VM_PFNMAP mapping (such as a passed-through PCI BAR
installed via vmf_insert_pfn_pud()) is revoked with mprotect(PROT_NONE) on
a non-L1TF x86_64 host, change_huge_pud() installs a PUD leaf with
_PAGE_PROTNONE set and _PAGE_PRESENT clear.

With pud_present() returning true for _PAGE_PROTNONE, follow_pfnmap_start()
accepts that leaf because it checks pud_present() and pud_leaf() without
checking pud_protnone().

On a KVM guest read fault, hva_to_pfn_remapped() then skips
fixup_user_fault() and returns the physical PFN, while
host_pfn_mapping_level() returns PG_LEVEL_1G.  This regression lets a guest
map and read the 1 GiB host MMIO range after mprotect(PROT_NONE).

Should follow_pfnmap_start() and host_pfn_mapping_level() reject
pud_protnone() entries before pud_present() includes _PAGE_PROTNONE?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-patch-fix-=
mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com?part=3D3

