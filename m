Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 583B2606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5tOmgX3
Received: by kanga.kvack.org (Postfix)
	id 7CBBB6B05F2; Wed,  2 Dec 2026 04:20:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79CF76B0606; Wed,  2 Dec 2026 04:20:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D91C6B0646; Wed,  2 Dec 2026 04:20:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EED2B6B05F2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:20:33 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7EB66A023B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:33 +0000 (UTC)
X-FDA: 85498497546.20.83807A8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id E0D5810000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:31 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E5tOmgX3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796203232;
	b=6uvS5vBwKj4rD0EjEP3YY1iNdVejOZMwpBIAXPDuXU6gHLMTx6xH8lAYru9/Aeab+HgLTt
	XfzCpEAutuaNUOscmwyAV7deZrunuGV6a9lGKoAehiu81fzdS/quwh2rI77T6Vm7K4FrTY
	DWZ4mPmPcXysxQWQpkxtjtwif+n6RnY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203232;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NDjP6e+ejj/J2AR8t29tZpGabrTkWQXHs6GYBorUp9U=;
	b=YbZ2fTd58mG8K8hAlBeyrfBALzJ5UcwQc15Si9RRKHyBm7ibnu8E4HMikdz0Yql0LB0xPN
	8xFhyPqfN6Gen4FnmC4hx3zz2e547RZVF9gUoDYXT7fFgoNfdGTfTDuAY/EucCTe8Pq63F
	RvMnVvaFVPG//XXsjNdbCWZ5oyV40RY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E5tOmgX3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 192184360F;
	Wed,  2 Dec 2026 09:20:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44BDA1F00893;
	Wed,  2 Dec 2026 09:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203230;
	bh=NDjP6e+ejj/J2AR8t29tZpGabrTkWQXHs6GYBorUp9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E5tOmgX3VEApGw2kpngtd4UVNgRk14LCC3tVHSg7pRQFY2+3fFPx8Bh4NUiHPmfs1
	 gMb0SbDu9hyjnA6LKBAjaNKJcBx9TWab2eDNcaI0eXctVQigV97PRIkenNEshDLb5C
	 iXU0jgtkGGTfXYLxL66GXEVZtatTpYouAVOj0gwIJgMZPqW9GidGd0GQLyZH+FF8Gp
	 AQMyJXj8zKQirZE+dn6D3lflAEW7J/HhKsV1DMW2v0QYwFhO1KKazFOGBOfoSROui5
	 b47SB9fuBGrLL5qyBa7Hxudw3hxT+dC2MpxHCKDl0wUhekVacoIx1AvAohvm2mV5up
	 zj4aapA4lO9/g==
Message-ID: <sashiko-outbox-245270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/18] hugetlb_vmemmap: Always flush TLB if needed
 upon PTE remapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261201150801.2239894-3-jthoughton@google.com>
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-3-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:20:29 +0000
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: E0D5810000C
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: n1b8chqwpr96eebdygqmuizatrita1h1
X-HE-Tag: 1796203231-567132
X-HE-Meta: U2FsdGVkX1/5ci1CIoTD86G+p83FkRzB0dzX7dB4q5YPjybx0qq47QxeaWs/Xb4/Lv/JlY/9cktn2/pIozx56dKDZSLtEmVjbHHGzCoLoOWL+8lmWBnB7IVd/hn/iW4VoyuhAQLjbGnSzXnfxlijZQtXpECZxLT3N7rAkOG0vXVp6+mtUAQ4WEWzWIw5EM2NrqjWxnt8oJyjx6BEvHxAFVFfUbCQqZZ7wxsWXrkNDAKaxMMA+MIpibEm19pDlQ9WIBSV7r4/W08/Pp1xFm5kshCMMcjd0LTSFHWNRIiEpFsoxSwUbLP3TuCrrL39oMhmwVEzQguoksR/1clq4BIHX+nb59cbeB2A5YlkakIfmqb2NU9vInCgenaK9Z5TzmsxjL2Brhc3K3nhb5K/bKYDBFuwNC02FBME5SgXQkgpx0h+Z8FZUWQaTjYx7oBDzAYFczOs4tzK+I1cEuD1/2bBain8UrT2Ht3jWcHulE5M7nhvbFXpfuzFQzJDcmdHCbSKcpmSFwm41bdmUAv9d+i1DUkiC0z6HmDoSKPDOeEqLm46THYWahic+eOhSznOXS6Bac5PvuCD1EXUY2PQ7S22Uf7WTO5BzSWAcajA+OktXav+Fl+0vJubIy+w5t+eQArxNAbO+ML4BGkQE0pC1N5S90tEEHDER9d9aQmW8mwzaDN3uPKS1u31Li6Yka07QsUwFTzMluk9PIhjwF6nzSm6gjTG1z4lzdiwyGHGbdpMwHYO0SdjnnV8ZrLuBnFMJ3RrVThb13+HACQ+QiiMGu5BidvcKSTlVYuiFWJhMVIposHlx/WvfVGh0C7p9SUOiUKc4XCKWjrsgsQ5hIFtjdLvQW0qp6S9z2acD90shoVD0BscYuLCWDYpIPQVOm1dU/OipyaPyIf3WcVdoIzhzM+NWe/ZpKCPPDLdHo2eTVhGe5FVJMctDL1MAYlv5JmXKUEUmZmSeRUXGtIiIpwSNDU
 hCmc3l23
 WOFrCELPm2BL4BTD6hoX+RFJzTa9IcdoJILEaNP4trjritASdhVdc72NOoiN6K0N0AXPZ6XKoQTffMIRpGKqc6uo6tao8S3kU9uAB9PhWI0h49spwFF17FqrxY2i2ZtOLulpsSZGbnFj2h3BiskKkVKknDQ1kHoFrRb1C3P32SU9Eko4oROu2UNfMFXR57lXDdx1ZfxrHAWfvLqsu9PGEXeU318CVF93GTSAAFZaThYffcg9JPMaGN/Rsnocw/96BH69tI3RUSjy9IWubIpXQ9gCWk6pEyhFTwAjJJ0pnltlLT/E4ecUFS/P7iE6mK4GTUR6FnGhuMep0g8JHxGkNmUWbQuUa7hU5b/PiaXbnYvOUMJJ/qEOmbjoypNbBuWRT8WnUFsQ9Efp4Gj0LcjUt8Rn11f+zeofravOP+s7cvVKC5Qim4EmN7tcqMBsfM8sMTSr4BEedD7Z8Qcn3gnJ3seVioWHWdcx8TKQ4IVa3nH3EAk1A1mbpkLNfCYAnGc/4sPRTz0a+KEU2mSDpPXiQkiD2ZKcXnbACnh2ohtiGvdchMqVxg/wrqNLadIsEFVTSzgQn1/BdSYPrMH21slfWSWJATrtMJrq/3LMSAQ/tPAeB70B2dfEBMSFFU8qbWnQmhMUz1nOSVbs0g9aA3rtaX+2LqfqaifySXuia1JED29rsUx3Xp47j6aKqoqp4TorOhTr+ovmuxjmTxW9Kt0x0ApjnzD2qp4DTkZq0QKnizEiZO6juEAdVS2l2Q0ms4ypE7UP5ccRkw/uVjgiYRy+/AJ60B72Ce/+5vY6doVnouvs9pZa0phzuxTZTn2mAVylkRLJLFk4iSYWGoOZEMHZohcayR7SOQxiXAh+7pQ+GONhOJa0mGbUdMCc6gJZoMXuJOHnv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/hugetlb_vmemmap: partial HVO state retained in
  vmemmap_remap_range()
--

commit c2897cd265b1fd91de3160f5c85081502ce0ae01
Author: James Houghton <jthoughton@google.com>

hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping

This commit updates vmemmap_remap_range() to flush the TLB for the
walked subrange even when walk_kernel_page_table_range_lockless()
returns an error after partially remapping the vmemmap.

> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 09b9fd83c1985..a4727558cc573 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -163,13 +163,13 @@ static int vmemmap_remap_range(unsigned long start,=
 unsigned long end,
> =20
>  	ret =3D walk_kernel_page_table_range_lockless(start, end, &vmemmap_rema=
p_ops,
>  						    NULL, walk);
> -	if (ret)
> -		return ret;
> =20
> -	if (walk->remap_pte && !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
> -		flush_tlb_kernel_range(start, end);
> +	if (walk->remap_pte && walk->nr_walked &&
> +	    !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
> +		flush_tlb_kernel_range(start,
> +				       start + walk->nr_walked * PAGE_SIZE);
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]
As reported by Muchun Song on v2 [1], does this change and the follow-up
patches in the series still retain partially optimized vmemmap states
instead of preserving all-or-nothing HVO semantics?

Subsequent patches in the series still cap vmemmap_update_pte() to 16
cmpxchg attempts and leave folios in a partially optimized state
(VMEMMAP_REMAP_INCOMPLETE) when PTE updates or rollback restorations
fail, rather than making vmemmap_update_pte() retry until it succeeds so
partial optimization handling is unnecessary.

[1] https://lore.kernel.org/r/B8A44041-1516-4405-976D-534AA2412A49@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201150801.2239=
894-1-jthoughton@google.com?part=3D2

