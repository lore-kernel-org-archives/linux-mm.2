Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 197E6606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mx24D9fY
Received: by kanga.kvack.org (Postfix)
	id E94846B05C2; Tue,  8 Dec 2026 21:29:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6C536B05C3; Tue,  8 Dec 2026 21:29:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA9066B05C4; Tue,  8 Dec 2026 21:29:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BB3B36B05C2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:29:25 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 765171A02B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:29:24 +0000 (UTC)
X-FDA: 85522863048.16.6626785
Received: from mta0.migadu.com (out-25.mta0.migadu.com [91.218.175.25])
	by imf01.hostedemail.com (Postfix) with ESMTP id 24E8540003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:29:21 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mx24D9fY;
	spf=pass (imf01.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.25 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796783362;
	b=JEIuFMZ8jICK5wDm3RETeyJm/BlMQtck2WmzeFVuq0HI1Vyj2u06UVrdB0LRuhnDBk5+ZR
	SA4hidTVLG+nHb6cr9joJZcgnjUF5fK2D35mFKS6r6kK+KZzqOdmOa1z1oVjGU7z8L/CI+
	hRn2BH+5+F8QKT8AM/ar9e9ekkOySRg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796783362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZjVjtKJvYqJ37YSGkXA6/FDRmfeD1p52YePldTTs5ew=;
	b=MO8E3ZkIYNmOVhzcvQMQemidHLbZ7knlQnrZxfpDgybRMnV/qhiExQaSpax07GMFlP258C
	CSAS5Sq+By2907aS/eW3YWVgTf7+Q+reTF0fKPeTl1sIgLgiXQMVgHsdjx0v1Sa2e8H7oJ
	LyyaF63Sgkrej8lnrt85XvoP4nmMZ2Y=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mx24D9fY;
	spf=pass (imf01.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.25 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=gwvdT4/9/rMhRjRoAO2qTRIwd1lMMeQwZxvdAcD9wSc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783360; v=1; x=1797388160;
 b=mx24D9fY+yt9ztphqwVLQ1G0sX0NkPPmL11dhxb0EAGJ9dEaVbAkKWYLWoHc4e2NDKgVoN2O
 iadJZs4st3GGBZx+uTLHrQRfAjfic74phd1P/wOY11dEqNaux3qaGwS1EgmQ0rojFIQoWCP/xyN
 ueUg1/poygsRcZm7yY0EuLyY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ea39f9c6386df981;
	Wed, 09 Dec 2026 02:29:20 +0000
X-Mizu-Trace-ID: ea39f9c6386df981
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/3] mm/hugetlb_vmemmap: add arch hooks for live kernel
 page table replacements
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-257883@kernel.org>
Date: Wed, 9 Dec 2026 10:29:05 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <A6551D6C-E468-4B32-9E43-615CD0F4C336@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-2-hca@linux.ibm.com>
 <sashiko-outbox-257883@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: q1jbhiynjp96whckykbj4eunjpf3rwri
X-Rspam-User:
X-Rspamd-Queue-Id: 24E8540003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796783361-13632
X-HE-Meta: U2FsdGVkX19c/ti7uBh+bsjdhXgaVORgEJZ04VLUznBhqFpIYACqKLY0bhJtP45FdopN8vMwVaJype8GAciZus7lnbNrWCksb2fp1zngoC+MlmqZNJK/DuYKJc3h8bJ4S10xed299LOrwsuAXlwZ+mk/HBSPuG6rCaf/Oup2CawMYObEBhtgo/jbafdre2Y1z/bmKuLFHIetAV7b0N3yJEyaHYoV/JLvARICg3l0vSYaDg5Civ802nqBnT76XU856LExuGx7KoTjfMqdD+Ny85j6u3Np03J/2xu3DMqhxkHIDFvRiHB/5o2A4ZK66+n8lFJssFDLK6poFVzH+bCIE5ZMPIhgknxFspQQaBmfNiHANQyJcYr/unNaOVvbuVHWh2aSgYm1hzUjW0rS+qMl0Wmfpir3uuH4KPglfGS86rFuZXysSJX0i4Wk+JOxjojfU9tIBQ7eImwayJInjO0pB5VLU4JH8EmqQb8UEq1irez8/ddy1k32FM4VNTNNBbY5WnL7HUJhNMyfEU/iiHY1nlQRJDxbnx/kJsRxHARhV1rTtEuqzOfyx80b025tgLi+gIH8tKG/BeNeejz7xqHd/kNn0GwEvCZToyUtf1IagNoqh1wq1WofhbPPKsyNhdP2WjdafzqWvlVlyXFr7BUu3OwhD5Q3Qx6gyd6OjlAKdHjswPQj5NQRTrSr7PFOjQA199O1VYJiI/F8+mUTYj3WohqzHi3R7mNNHWTZxzlFVmUkWSovpeEfvpFUfXWpLI2zeqADRA614dxyJGJBJUIa/VnoiIeFvFVA1HIo1Ch4IerzCTM3q/eooyjeXTvaEE3D1fyisqq9SrG9/slJADXpJWjdKHeTaUlAnMJ9/w/13HxCH92aiIkhg+qBo4ByhfnXR7zG7zHzDKSN+EUuLQ8Jb5NEbguMqsKRSPqm2OV4a95qU85ZNXbkOtOTYOp931oKoTnFcNgm6XyTu4uoI0o
 PNKWj2yz
 1UJgYHgx37LkKHrOd6qVrlrUXitJbcPy2gfEy+tWExXZ2O2+XznT9jR4INr/H5SRZJQiTQTfQ3w2JARn0tuL+q5/m4xCVAUd05J+PUx5G/ESfraI9bqGEzCf1echehOmyndb78ECM1OG9CIrc+nUji0zQkrIeIqEhLp/2j5SFMzkS1jyaDtFhxZU0QInuSsO23sYYNkRKQSK9o12yM08yGwZ994nSI81jhBFKSl2cQD9FRXrWubGg5qGZzJbsqe2PifjJB+E4441pZEIp2TGDUuylWTPChu/hLtkSlhKnYah6Dn11Go+hboXiRLxG2woVFH7+VeBi/LB8cOZxcut3LXRwtiIhJd8nscPMoZhr61CAslavwyUmJf2mfQPK6QTKSKplK229Fum+G7E2GThmxp436sB5qZcZ5G9tApe2/CChNe5QIRbEKS9eFSwPFVLFDjZvphQRPV17AAAHGRltUQPhG06DMJ3fiBN6vIqyM4M0sdwESFV1zCPSDlQCGaBHj4HCBD7rXnx95+k62WchpQGjHRitOUrkW4hN2QUDY+lGJpXJ71n8/gQo0vA9/cPnUM6qhaJNrVGVWRnMTDfw4/t4sGlEwH6BihB803aRtxqh+Yc/VTJYZkZgtprMDCYyC+bC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 9, 2026, at 10:27, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: document locking context for arch_vmemmap_replace_pte() =
and
>  _pmd()
> --
>=20
> commit 516ebddcf0ca81b19e74d12159882e4a56d09676
> Author: Heiko Carstens <hca@linux.ibm.com>
>=20
> mm/hugetlb_vmemmap: add arch hooks for live kernel page table =
replacements
>=20
> This commit introduces overridable arch_vmemmap_replace_pmd() and
> arch_vmemmap_replace_pte() macros in include/linux/pgtable.h and =
switches
> HVO PMD splitting and PTE remapping/restoring to use them.
>=20
>> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
>> index 66d369870a740..654486210ad6c 100644
>> --- a/include/linux/pgtable.h
>> +++ b/include/linux/pgtable.h
>> @@ -458,6 +458,22 @@ static inline void set_ptes(struct mm_struct =
*mm, unsigned long addr,
>> #endif
>> #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, =
1)
>>=20
>> +/*
>> + * arch_vmemmap_replace_pte() and arch_vmemmap_replace_pmd() are =
called by
>> + * HugeTLB Vmemmap Optimization (HVO) to replace live kernel page =
table entries.
>> + *
>> + * Architectures that do not permit direct valid-to-valid page table =
entry
>> + * transitions (e.g. s390) must override these macros to perform the
>> + * replacement correctly.
>> + */
>> +#ifndef arch_vmemmap_replace_pte
>> +#define arch_vmemmap_replace_pte(mm, addr, ptep, pte) set_pte_at(mm, =
addr, ptep, pte)
>> +#endif
>> +
>> +#ifndef arch_vmemmap_replace_pmd
>> +#define arch_vmemmap_replace_pmd(mm, addr, pmdp, ptep) =
pmd_populate_kernel(mm, pmdp, ptep)
>> +#endif
>=20
> [Severity: Low]
> Should this comment document the locking and execution contexts for
> arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?

No. Please ignore this. I don't like this suggestion.

>=20
> The two hooks have asymmetric locking contracts that differ from
> set_ptes() directly above, which requires the caller to hold the page
> table lock.
>=20
> vmemmap_split_pmd() calls arch_vmemmap_replace_pmd() under both
> mmap_read_lock(&init_mm) and init_mm.page_table_lock, so overrides run
> in atomic context and must not sleep or re-acquire
> init_mm.page_table_lock.
>=20
> vmemmap_remap_pte() and vmemmap_restore_pte() call
> arch_vmemmap_replace_pte() via walk_kernel_page_table_range() with =
only
> mmap_read_lock(&init_mm) held and no page table lock, so concurrent =
HVO
> operations can run it in parallel on sibling PTEs in the same page.
>=20
> Documenting these contracts, and that callers still handle deferred =
TLB
> flushing if an override does not flush implicitly, would help prevent
> sleep-in-atomic bugs, deadlocks, or races in future arch overrides.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261208133219.1559914-1-hca@linux.ibm.com?=
part=3D1


