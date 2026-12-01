Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74BF8606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiXTpvuO
Received: by kanga.kvack.org (Postfix)
	id BB6906B064F; Tue,  1 Dec 2026 12:23:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8F0F6B0651; Tue,  1 Dec 2026 12:23:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7D3D6B0654; Tue,  1 Dec 2026 12:23:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 64B1B6B064F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:23:10 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E4CC71A0E7C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:23:09 +0000 (UTC)
X-FDA: 85496084898.06.632232D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 4FEA340018
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:23:08 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HiXTpvuO;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796145788;
	b=xBSsZIHuYWqIocZB6aosi+x5I8hUm7BLJcNe1abhjknhzwvIogC/j05JHa75WvvC0jHQ3e
	NoYx7dUr4mrXbxZQYqogOtxfZ9XgFoRXEu2/TE2qXV4olKxDEcwj/RdzhLa1sIjsWebQ22
	ljpqXZ+s3CdZQaPSinmQAcyg75gMgFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796145788;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZP23kDJm11MbH4p8vQCtXlbDDmjSYdc43iaIapJZv68=;
	b=wq1EwZAIPnvDvxmuCTFK6A5mzX1Xgl31c0rFHkxCQxpEjMbx5VAWVSunfa5U564YkkLUbU
	4dpiwa27XquDNi2kWeVhcCfMMCWrl/jLaAZcsQJr5WgnGoUkJcMd4eq9RYh+26Tbca55dV
	RjdHx+H3PuOqdPfxdfCPNYORfZjh2Zs=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HiXTpvuO;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E0AB16263E;
	Tue,  1 Dec 2026 17:23:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2E9F1F000C1;
	Tue,  1 Dec 2026 17:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145787;
	bh=ZP23kDJm11MbH4p8vQCtXlbDDmjSYdc43iaIapJZv68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HiXTpvuOzbzMerIZEOJ1jzNcpRmLXOiY6ZE9zbboUtd4kSStbq9DG48RSakbL/OIC
	 Z3rCBPSzZJTzY/nsewKROZd/m31EybIh5PuRwZ61b9lluUbRMhrX7KvE2Oig08pec+
	 0vcgGDHvULoTIE5cw8YelDk3QzWBhwjXPD4WzzsxIG2t/6JkVymXUSAmQz25ItuAZl
	 0ObQILMPoYlPrC4FIMJ5hZ2me8sYPEIJ0lEW7qiNOkMAXv2WmA9i1x8LEPxTaipa6d
	 uQN9nKBd6ybZ88owXHNNvYx+FSojLpeAgToGBJeTm/lekqNzOhJojrhGo9k5dI735u
	 jv4QV+TCKZ4gA==
Message-ID: <sashiko-outbox-243824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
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
Cc: linux-mm@kvack.org, kvm@vger.kernel.org, "Sohil Mehta" <sohil.mehta@intel.com>
In-Reply-To: <20261130-dummy_ptxp3-v3-12-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-12-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:23:03 +0000
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4FEA340018
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 7iype89a5pwcenz3iukmenu4ihrjtcck
X-HE-Tag: 1796145788-854426
X-HE-Meta: U2FsdGVkX19QNuazTtO/eK2V2PrPzCjNFUkDZknziZ9VZWyrpBlnl12HTXq4uSYG+GFlrWxb/CbepknBmDLPBlcFqGLj6aEGjsv9CCLE2CauC4qH/bRE12SReerv/bO8xMvVA4yWnIIcTmMJ92/mw+vyGpH2QGM5jqiAUfxBYJyfgv1HbnWlft9YribcENLsHpJ2gxla1vf87cDU/LQRjAUm/e1ksmKbEecPEQunhCSXErca7otquvBUhOtgQ/zoETWuA8gqCurIIUig0tgxUMgq1RG1hob644ezlIqpz6Bjyi61W13QdLj4jTF33C6Mi8w37HLNCf12aI2RosYzMGfuIsqledCu2rQBXD2OybVaDWZT70sTKPWdbP8JlmK5SRS1Bku4QqgUpRhGEd33VKq7hi0vB12vCyPEVsbnTQCakv0U8sxeMKZX0tIFhMgqJvW5OdZVa+J00KBXuJ5G8n4ach7f1abjXLG6GJtXMeFzbcrCKiyi0xsyTwbiJBOWX0Zdc2hIKkpunmY/Iwyefm6b6u6xETFG890TDQuS+S4zcrp5LPd2jyGf/YhqhDXdxD06fM1/TofGwAvEtYDdr98FNsSk+aQSbaZtUy7q+AypmEERfXOvpLbKW1k76xT0K1oaSUi/QeMFB1RlX/Q0jMmk5zh59XVhSE0hNHMb41zVKyJRwO/9BLCetKb+RrAzyu9N2xtaEr3yvfN8psTXT1VqyPBh9pwWrpK6y2Q5qBKlGtYzc+k//ch8/gt/Tx1olhzLtM2BgK7a+LO6x3Y6sWyYrD/pyiATgfu9pVXttSC2vsCPIoUSiqcGnKtHMQKgHQm+JV7v08Ymu5blvfGbk9GMtyFBV0bRSPdpWj8Lz/d3Cd+29tlK7aNVPRbaNdsR5RvQ/vZNtfhdBirSXwY3Ku5s5bTPsInvHIz/nH5yqDcoYECtzeHhsH27kf3iKxbFECsq7Uv2oSXYBq0I30r
 6zMZw02z
 CVDzflnB3B8vo2RPHx+zuO0iTgZ0iyEhhScurHCgdOcBXFhle0Mb9le4ZMdO2U3SgM9ELF3/DH10SH/54u9b52mJWS/Oqw+6TwCiDvIkuFy4q1Z852ZlfmUJcya+I6V3VyUOACNK8tKp+zzkxekliTuczqWcCG+n+N2ZUWVo+9b6LJQF5ReJzvxl6MysqgnCuO8GR/rWOu+13VYCXuUZy+lunRQL62YOjoWpqai2aBCKIc2EeS7fDw5rDZi93U5wMIU3l1lCHZ78W6fKrTRW9FD05qzWrO/z3jSRMO34VbpM4IfHLfDy+EfrIElN7HeyfPDz5BPfmR7pb+/X80WIsIBWYq8U6hDuEtcKSQR/Y6kK1UxRxXDnqhdJpnAb8g02zeRcPYjhK35xPrGp032C20G0tt/8u9oV0+12hiWlS+WWJw0niNtd652Qh6Io5URlB8I+qi8ui0ueS5Pe7+iLy/fa6715zOEdHmCRdAcpPOajxcFeLCGKbVy6z+ZHEbV7uI6cQq+u2CCW24IA9Dbh9slksc4MOKnM+8oj044WjDDvq54I/LY37qHvuu/OmtQljC3GkiI6Tx+MtmmPIYF0vV/NAUuYaoD3gVnmU4dRKGsFezngdwsJSNaYquYT4Eu1q5ecrZjoCGN4qHYilUntA80sjzTeHy+YRXkeB/FO08hIQrvkWAsNcCDtwSU7HLWWax5OLLPE86iCZ4MTmAvjZNYJ17mhQ9Ewn9FAstXqEBlwcEb4pY014pvrNi9A9sQZt5yK6vK2KXFiFyRmoUM7eoYkPQrDiNz60RaLeSb9c2CDCyZ9ONPR4QAxJWP5IUIb9SruDXIvY0h2P5XM1Kv4fQ1SRtQtiGrI0LxOd2b+D4d/Ddvocu1+deq/O5UEuGTyXGnGvXU04y72/aow=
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
- [High] x86/mm: broken >1G fallback in populate_pud() with
  direct_gbpages_enabled()
--

commit 79c8ba44eb682b178b3e4466183d231cfc6a3a55
Author: Dave Hansen <dave.hansen@linux.intel.com>

x86/mm: Introduce helper for checking direct map 1G page support

This commit introduces direct_gbpages_enabled() to check
CONFIG_X86_DIRECT_GBPAGES, X86_FEATURE_GBPAGES, and direct_gbpages, and
replaces existing direct_gbpages and X86_FEATURE_GBPAGES checks with it.

Link: https://lore.kernel.org/all/20260902-dummy_ptxp3-v3-15-5d8f5b17c25c@a=
rm.com/ [1]

> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> index b1d5c5a0ffb41..f27811e6e00bd 100644
> --- a/arch/x86/mm/pat/set_memory.c
> +++ b/arch/x86/mm/pat/set_memory.c

[ ... ]

> @@ -1737,7 +1737,7 @@ static int populate_pud(struct cpa_data *cpa, unsig=
ned long start, p4d_t *p4d,
>  	/*
>  	 * Map everything starting from the Gb boundary, possibly with 1G pages
>  	 */
> -	while (boot_cpu_has(X86_FEATURE_GBPAGES) && end - start >=3D PUD_SIZE) {
> +	while (direct_gbpages_enabled() && end - start >=3D PUD_SIZE) {
>  		set_pud(pud, pud_mkhuge(pfn_pud(cpa->pfn,
>  				   canon_pgprot(pud_pgprot))));
> =20

[Severity: High]
Can this corrupt the page tables in populate_pud() when direct_gbpages is
disabled (for example with nogbpages or debug_pagealloc=3Don) and a mapping
in an alternate PGD such as efi_mm.pgd spans more than PUD_SIZE past a 1G
boundary?

When direct_gbpages_enabled() is false, the 1G loop is skipped with
end - start >=3D PUD_SIZE.  The trailing leftover block then looks up only
the single PUD entry at start and passes the entire remaining [start, end)
range to populate_pmd():

arch/x86/mm/pat/set_memory.c:populate_pud() {
    ...
	/* Map trailing leftover */
	if (start < end) {
		long tmp;

		pud =3D pud_offset(p4d, start);
		if (pud_none(*pud))
			if (alloc_pmd_page(pud))
				return -1;

		tmp =3D populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
				   pud, pgprot);
    ...
}

populate_pmd() never advances pud across PUD_SIZE boundaries.  Once start
crosses the next 1G boundary, pmd_offset(pud, start) wraps pmd_index(start)
within the first PUD's PMD page, overwriting its earlier PMD entries while
leaving subsequent PUD entries unmapped.  If a trailing 4K tail follows,
pmd_none(*pmd) is false on the overwritten 2M leaf PMD and populate_pte()
writes PTE entries directly into the mapped physical page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-dummy_ptxp=
3-v3-0-456081a8ed0e@arm.com?part=3D12

