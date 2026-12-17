Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2AD8606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0TWM4rr
Received: by kanga.kvack.org (Postfix)
	id 73D406B05C1; Thu, 17 Dec 2026 02:39:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6ED7C6B05C2; Thu, 17 Dec 2026 02:39:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B4C06B05C4; Thu, 17 Dec 2026 02:39:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3694D6B05C1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:39:23 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 54C738022B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:22 +0000 (UTC)
X-FDA: 85552674564.24.19071FC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9A693180016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:20 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R0TWM4rr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493160;
	b=U2PJrsApV/qODvr1I297CgTJMuexAyLjnzoWch2l5lVlx22oujfEtvc48FtFeUzXt1mKnn
	Yg9m04+XqC+sXOv+fBYo3oTr5mjfZlCmbAXuDeT1cDfHS7XKW8V6nqcZp1ThJC1xgTrIXz
	Z5kFiG/ytKBSrmYOtjeYiGHO+riEMyQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493160;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JCxhyxCHhBHRdDcriR/F6Fd+nj9VyRBAaWd8qQUydYo=;
	b=qIFUOAKn0xz96vJmLO99ILN3JFO/nMlSAq2QXNylpgL2yipqmrMQmSl9lW7iWSeGa1HK6m
	aBI4tnVr1BX5GuifxF0cfOcEMtqm35pdbNCVOzt9r+efi7Qmk/hbCGLHU+BZcjoT0xzwL1
	LeGXKJISZqh9scyMJswBV+ZsdPzR1CM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R0TWM4rr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E4797401A2;
	Thu, 17 Dec 2026 07:39:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C4E61F01564;
	Thu, 17 Dec 2026 07:39:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493159;
	bh=JCxhyxCHhBHRdDcriR/F6Fd+nj9VyRBAaWd8qQUydYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0TWM4rrTmo7WJGLeqGefMhOGbmAxg8mBjBzj0HcQz7gipRyiRip8FJpv8eZcsRNe
	 +nTT4Z8kHKs9hljAhvVDVFvFJ15D5DcmqMMcqfwjGCpVqok5PLRyCtkbvqMvnkAFLz
	 WFyaAaOmBNbSd0D8fM2+cpeHPFSifqOASdKR9UXlwv/h8Js2wD70piAaJT9cbmmGNn
	 cel0ezv4q/g8P2pi/cTLlOhLxoq0munyIkDZ90wPOMasqmwDEDGrNafxMtzo9GOY1c
	 41J35UwuF9kgBAwUJxc36lnPiVpVFM8E9an3nqKex2QESF6WRxnB8nr+9U1hRLxPgW
	 Y5ajcEwKC2UDA==
Message-ID: <sashiko-outbox-274716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 24/28] mm/memory: compute vmf.pmd after checking the PUD
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:39:16 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9A693180016
X-Stat-Signature: 9fbni1yb1j78yyb78uimxdd1k8n5ubna
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797493160-95741
X-HE-Meta: U2FsdGVkX1++driNjJgX+I7R8WHxtmIdrLofrumAXk0U4sDvPjYgYatLe7rMwN0JFtFfs4NEldPIBRQfFVvAl8mICA9IkJQ5M4bF/LmvePvByfQgM4ui9y40zPYEaA0NWmPoRm5sm3fpRT6rbNjnRaaB/MT8WgYkFt/7eFpKT4rPH9JkCdSu97XUADB0ePXjncLhPESHl12SXMFTTGEgm4aP71TAyPoC0WQ3HROk15O+RhasQEsWE9M0Yg38lvXnUeenGuIMxIpjmtGhSsERGhCel4gG7/CtKe2jtiVpZmTNKzC/rKV6rVv6G3HKnFoJXL+6IvKmQMSyNQn3zpJ4Lamo3ucjp3gyGZ0g51qlVFFk5l+c1rKfphp+KoGLJ1u+NeIohapoWHzXg+XSUZ4qna7DL0jJ6lWbo1CYcwG7NT0QBZk1F2NeYJ6/26krdycFaLKgsPmBzNEdBhrqJprj4oMYthcwNLup7slF+gJ+StNHw1QKEQEP5J+wIw1bxljtChjrmzBSmRX4hR5CDrCbRjwmoOGlt2TT0Ju97IoBjAbeJzIzZVTXS1+yvjP6msDi1CBjKzON3rzMiwc8IcQeBx+s6BinOCJCGYsXurMD7c0h+KOlnqiyDyYHQ7Ta/estW6n8FHPEPuqN/lR/Jqs0nSvATQl1gLXtlwSfalqt5Bz8bP6S5oc2Zpp89rng1dbF+hoM3yDO1m61GxF1wCl2KGjh+ljKKWhfjy250ace1FlyGy4fgNAxtgGuh0M7QfnekuYTBO795ahL4x1Y8R9YORPAkIIr/GWVCS9Q1RVNys9uWHYFfMYnkUiF5ZBKa80LY0YB41zVlZgT/kfEhqCjKoAooG2r5xVuW0+B8YZ3PycJctLh+ILz6JMygbvHHnh+Vly3fnCSPd6SB2xv6soczsbXKBK/XtXfNcX1UmK0opoTkOgzzmXcY+6bN/aRkaFr/iIy5aeNOrbECB03/ck
 kIrNTLsB
 /V85+jIWJHCCpKtLSjSLoklJWUW7m11revc7a70rQ/y4XAAx2IY92ULrCMUAsQL+ZHy9DZDfxWMXgu6h3T5D5GodBMch5mIKcfFn66FUSEAqfSPedHlBQ0Hm7q1iAiB1+zEiv3QZRHTF8zI0DW9I7JHFZwcmXB8q5Yg996pldk2MhplJfDnAecVS+ulWp+mHQaTuC1DbSnFpC23F27yq1gw6wCwi6TOyW5+582RaXt9/UTd/H1oeT9fOuvunZ7oNBFBrUh37utxQd+df0L5BOSdJd9pFt+Ky0ez5TYnvS+7dbWrg3M5SQcQgCP3ZZKcNt79dFtpayPBsS1n6x0oTTUpjrI424QwpcHY5vlkPxGOVmdpEsHgbDAvYb4ID/sGtGZHLGYhhMUxu1nbMVppugHMoqpqf8WEIYLNBB1UJcgrj4T2Zb2oQF6zg4kYeuw4KNXk++9XqYTEkmlwrUEPLEZbfAdR13S6oF/JEPu7GEyYOYgqd+Qd8H1xQ0frXOa2I6pcElzf7umGzP/AOxMSdteW8Vf/8bzdkFwUghd1t5QuGtExuJ9r3miHwasovQBhWEgw2pZiOtCDs4RDcoqvrU/XmkfJ6Zs45gdDFO4gfv7vY4pj3auAOcYtb3j6HuEXIppB81MeXkUbBdDuLJAORzwPVOL8jFtAVfUpwuzzxWPkRvMWG2S3tW7GfqahjaUakhg/AYfZ2hEyWATtwFK+O4H4u7kmfLTlWu1jnAD6OlIh3sBBYljw2Y1koqnnxf+yZPlihN6qZOJN9MJjMSr2UsdYSq9bHhSiNk0QgtY62S1fk5P80xjCfvwTVHZIOTmpMPCcxKQkP4XpZgrkrawr1H55RVAsOs2D2o8y3c+rPsru8r+nrM1SJUTMx3Nd0zJiszz627
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: pmd_offset() can reuse stale PUD load in
  __handle_mm_fault()
--

commit 5d7531d1b7d17566129b2c88b0ee7669bca0307a
Author: Chris Mason <mason@kernel.org>

mm/memory: compute vmf.pmd after checking the PUD

This commit moves the vmf.pmd calculation in __handle_mm_fault() after the
pud_trans_unstable() check so that vmf.pmd is computed only after confirming
the PUD entry points to a PMD table.

> diff --git a/mm/memory.c b/mm/memory.c
> index 94d9ef5135690..917dfcd041132 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -6886,14 +6886,15 @@ static vm_fault_t __handle_mm_fault(struct vm_are=
a_struct *vma,
>  		}
>  	}
> =20
> -	vmf.pmd =3D pmd_alloc(mm, vmf.pud, address);
> -	if (!vmf.pmd)
> +	if (!pmd_alloc(mm, vmf.pud, address))
>  		return VM_FAULT_OOM;
> =20
>  	/* Huge pud page fault raced with pmd_alloc? */
>  	if (pud_trans_unstable(vmf.pud))
>  		goto retry_pud;
> =20
> +	vmf.pmd =3D pmd_offset(vmf.pud, address);

[Severity: Medium]
Can the compiler still reuse the stale *vmf.pud load from pmd_alloc() when
computing pmd_offset(vmf.pud, address)?

When *vmf.pud holds a huge PUD leaf, pmd_alloc() skips __pmd_alloc() and
reads *vmf.pud via plain non-volatile loads in pud_none() and pmd_offset().
If a concurrent MADV_DONTNEED and racing fault replace the leaf with a PMD
table, pud_trans_unstable() sees the new PMD table and returns 0.

However, on x86_64, powerpc64, and riscv64, pud_trans_unstable() reads
*vmf.pud via pudp_get() (READ_ONCE()), which is a volatile load without a
compiler memory barrier.  pmd_offset() then performs another plain
non-volatile load of *vmf.pud.

Because a volatile load does not prevent reusing an earlier non-volatile
load, the compiler can reuse the stale PUD leaf value from pmd_alloc().
That defeats this fix and causes handle_pte_fault() to treat the leaf
backing memory as a PMD table, leading to an oops or memory corruption.

Computing vmf.pmd from a single pudp_get(vmf.pud) snapshot using
pmd_offset_lockless(), or adding a barrier() before pmd_offset(), would
prevent the compiler from reusing the pre-check load.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D24

