Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E7E2606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7Z5ho1n
Received: by kanga.kvack.org (Postfix)
	id F02526B062F; Tue,  1 Dec 2026 12:49:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB2406B0664; Tue,  1 Dec 2026 12:49:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA1CC6B0665; Tue,  1 Dec 2026 12:49:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 77B256B062F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:49:29 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 14B5B1C49F6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:49:29 +0000 (UTC)
X-FDA: 85496151258.03.6A72E82
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 62EC54000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:49:27 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l7Z5ho1n;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147367;
	b=ZOkmtn/Ppmx1gX1kYcoDDyVqUyHMB70/NPJaTfjbLgSZOBmJWUxtkROrQsIjSabwkZtCLG
	KxQoj4vCxhk+oeenYFpj70kE3yUn7Kvm5m1PtS+Iaw91aeKrKFOTY37CVwzn6C41IMpI6K
	ZASDKS6H99jh1yRLSOJWAEGnGZDo5+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147367;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vn6NMYMU4y9bALkOiHRCQsrAWQgLxWkOMQFMyFB+taI=;
	b=fYXoQOwPqgm8r/YhooimS1p56NXO0ZSSo2zRGnSHLI2ZYH6PhrmeXRc2vX3HNmopeTDNb2
	pvvoY3od+JZ+t/GOmrmpuHK0bAHWEspdzt0/KNTXdpgMonDNyJrlZHzujy60RrWl3bzEd/
	25EiMtcqdQp8O4jo+W+Nd1DQine5nh8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l7Z5ho1n;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D16836061C;
	Tue,  1 Dec 2026 17:49:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00BCB1F0089B;
	Tue,  1 Dec 2026 17:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147366;
	bh=vn6NMYMU4y9bALkOiHRCQsrAWQgLxWkOMQFMyFB+taI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l7Z5ho1nKPqrrUmKvOLx/gOEItgmi03tvgRNK3ZW7ipyeeqBlfEWS6hpPXrUIvaEC
	 5kYkROYqro46lMaUdowuiF5bevyibVkgXDgYOSSxE353XAVbf+bOn2n/XitMYBePsy
	 MpZCT+GrXtZsI6ImXYgORPsrd2No0cW8i8nYzlQEO/2H/xS0hseI6pL1aY+WWAbfDS
	 AgvrwGz22hBTzZpvnyhuyJwh3t+R2WONfIruKtECW7N7Tiq2kfKP5wNgf5P/09gmAi
	 zezQguf9Q9JRTsl2vIdDJPsaS+FZuQoVNEyxeVQNk8+wTCuxyQhD19+hJItf2Pqy/y
	 oOodZM+4hVhng==
Message-ID: <sashiko-outbox-243885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/20] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeoreum Yun" <yeoreum.yun@arm.com>, "Russell King" <linux@armlinux.org.uk>, "Huacai
 Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Tianrui Zhao" <zhaotianrui@loongson.cn>, "Bibo
 Mao" <maobibo@loongson.cn>, "Anup Patel" <anup@brainfault.org>, "Atish
 Patra" <atish.patra@linux.dev>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Jonas Bonn" <jonas@southpole.se>, "Stefan
 Kristiansson" <stefan.kristiansson@saunalahti.fi>, "Stafford Horne" <shorne@gmail.com>
Cc: linux-mm@kvack.org, kvm@vger.kernel.org, "Muhammad Usama Anjum" <usama.anjum@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-1-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-1-9dec1da6a49a@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:49:23 +0000
X-Stat-Signature: qzmtrxpg41undjc4pckzz68ieeng7bct
X-Rspamd-Queue-Id: 62EC54000A
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796147367-112857
X-HE-Meta: U2FsdGVkX19uPXr+6IDpvDf/ogwtNqPbkCdP2wKZ426dcFJYCIHjCFpH7oqbx0aawvgEKjxwd44qyPl+9SIatfgy3Ux0GScJl5OIWi/L2AixxivWT6Z6vPiGaFqlIigwf/iGovDg0p/plXqDpFr19QHvtfzbMAE4OuU/+qAMEUgtzyy4JNooP1C9TbzlBv84bW6OhAdLFbWuw2ofKo1VZCRhhtyU6aJImz2f4NqDWiTwICqsu30zVBOCAjcOjz4fhNi9uRmwdRvL13HywCd8eDReh1/njvzyM5OEGl1faTCn2O1/uexqwsEGxahOGOhQf/N8qaCT/3S74uXkpOKwMy9MqzZxqgEQqWOdAvauOuYYsTcPlFs5NRUUV9A3nYRq5WoWcEOVpW01+/XL5ekgweIxINziUL68uDSrGaWTBq3j/a4WJG5MlbvrkscMJshYIbeYhAvf340UkSY4WpWvCm8Wc08UZzp1O47Bwu3nDW8Z62+yf0xeHH5w9qC8WwAhhGmUXxDi8oOZ2YSbGXX6SeRqW2dqobe1d6BN0v8qQOoslAxs3yZLj71xz+y9vxfapomt4NUcTDagKvD2dKdYP+O4Lf4j7DQQa2hJbdbNfKzaKXZ90cDq64Cr8nHwj32Baoehi8KDc1xhSWPVJCHYSCoeFANrnCyHff/F5/zHCEDWuFpJzjM6mERaoGtIIvwzPiu8y0zHhFQvTZos1xAfvtkDZARxoGwWsPohYkaayISvEB1GuM6hxgUQvzCvOOLBJd6B17Iy17A3mBb17dN+3UEfruEAONiMY0RTG/AGsxrJh9pFmuo84fpCsrT7wqefKtGz1FZSppeehVQjk0CkFI9eog49JUyGOMx2Z2KjPpN5hBZvstd4dL9redVC9qx4GWjyJdKhB/fEUhZVPpYeKpK7nv1r1JVmP4QkutcaTHlvhuHywo+gRHx/CTB0QZCokS0LIyhOn1bqDYsHtiD
 Y+PcHfd4
 lZxqUhFfZr3gq5cSrM6HE1tHBmN1H+0e1wWI4ToGbeKdcJTJOje/YVOCDRYcVk1KavDJkCcxbmTFvDLK/LYLKi+GW6+YAo4NhwK7feoOVxUebPhwXvw0IV05qou6nUpSzt6W7IKowul1Myjio6zUqIWTi0izL9cKrnsd2BK5thSegOUHheDZuv0hf9um6Q44y5eW+niaNPZcCWjOOWGr1mXUzuOce5WtDmWvEvQM3NdDVwbKyPKHo4f5z7b1nBdCRZiMBv46lB4UQm8Xl8XZyVQXrCLL1Y6S8pM220hSsEUbV18VnS3IUCLrT2wNhlP/w8nv7XIt9oMoSDJI1ZE/XTFfpkQISY2MzKCDzSc0+qQ39DDGuhudIhFOoefb7lmBNerNKcYtKNh3u/798oQ7m2QVPKwK8F5eDMrzlex4T5jkgL+XV36zNPeEjVxRbtC+FcCp3iLe1xXdzdyXgv4AdzNucQplyXzlLhIHmNFbNpbFn/XEofCR6G0Cfyiu4QP5+kXWYw3L6VfQEPqzIrwAtKaXb0A7pqubD0Hy84+52a4otZRLlaEcBYSobm9hXIIsuTnQ9MqtjPJ+WAueWr4lLMpjl69otZ3hNmE2vp0daauQwlF7fmicn/hlC8gn3qazSRmrA8LwZpFYB7ityOeR5QFgXEmST4uhpDQ+8gGKOMHyrzeEFsnk+JxANeVCgBvoKwtiGiDIwPNUTD0+YK2Nc6BQ6mPk3CURgMOn/2ixnQKoaJzdXIWJYalwGSntD9SLkIwchexOht8UkY5xxwxXRaGB5H0NFyth2cmIUV5TV43AGJQFQzqtHq3DK1yHXkYijWVndcOjMWnDpgFD6Vuy2C5vZjTXHW+MqFT6tzycsaWsbs+nSpMu1ssVK1GRo3HlhuAnRg1C0PxcRjGX5TWnofU8pMdC5OGwU89ni
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/pgtable: malformed Fixes trailer and invalid SHA in commit
  message
- [Low] mm/pgtable: commit subject names pgd instead of pmd in
  offset_lockless list
--

commit 3b1d2e59bba595ca6fbc88297f617523c490c14d
Author: David Hildenbrand (Arm) <david@kernel.org>

> mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables

[Severity: Low]
As reported by David Hildenbrand (Arm) on v3 [1], the commit subject lists
(pgd|p4d|pud)_offset_lockless(), whereas the patch and changelog define
(p4d|pud|pmd)_offset_lockless().

> The default helpers fall back to (p4d|pud|pmd)_offset(), passing a pointer
> to the stack value.
>
> Let's provide variants that do exactly what (p4d|pud|pmd)_offset() do,
> but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
> pointer to the stack value like the default handlers would.
>
> While at it, drop the arm64 custom variant that did that. As it documents:
>
>         Note: reusing the original pointer means that we may
>         dereference the same (live) page-table entry multiple times.
>         This is safe because it is still only loaded once in the
>         context of each level and the CPU guarantees same-address
>         read-after-read ordering.
>
> No need to document this, as we will avoid the double-read next.
>
> Consequently, the rechecks in fast GUP now read the live entry instead
> of a stack copy when a page table level is folded at compile time, so
> concurrent changes are detected again. This affects the pud leaf
> recheck when the pud is folded (e.g., arm64 with 3 levels), and the pmd
> leaf recheck plus the pmd recheck in gup_fast_pte_range() when the pmd
> is folded (e.g., arm64 with 2 levels).
>
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c=
9@kernel.org/
> Cc: <stable@vger.kernel.org>
> Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table=
 folding")
> Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

[Severity: Low]
As reported by David Hildenbrand (Arm) on v3 [2], the Fixes: tag has a
duplicated prefix and a truncated commit SHA (d3f7b1bb2049 instead of
d3f7b1bb2040).  It should be:

  Fixes: d3f7b1bb2040 ("mm/gup: fix gup_fast with dynamic page table foldin=
g")

[1] https://lore.kernel.org/r/1a14468d-5764-419f-9ff6-cf75e5bd74a6@kernel.o=
rg
[2] https://lore.kernel.org/r/f6d66801-bed7-4dfd-8fc8-70ccc41c5f95@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-dummy_ptxp=
3-v4-0-9dec1da6a49a@arm.com?part=3D1

