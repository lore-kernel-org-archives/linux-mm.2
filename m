Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4C49606A685
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mggPK/J5
Received: by kanga.kvack.org (Postfix)
	id C59816B00EF; Thu,  3 Dec 2026 04:17:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C31D76B05B1; Thu,  3 Dec 2026 04:17:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B20126B05B4; Thu,  3 Dec 2026 04:17:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 89DB56B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:17:38 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0E5681605C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:17:38 +0000 (UTC)
X-FDA: 85502118996.10.1644B8D
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2AD2680004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:17:36 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="mggPK/J5";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf02.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796289456;
	b=lnnYkVGx4E5M2Fug+Z3ZEZYq6PZ+lVsGzRDOQgjD1a2fbKtOxXYAD1gBICJuzq1LhD39/w
	Gvbshfs95d0m9rFKco+zJwx9C4DGSfR6ZpyXQQjkN27EbK1Hdwwpxn/dmEy+7YAIZT5ncz
	zbb45k8zjfegs69XBrkgiiQx9EuRxKA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796289456;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w7A6fR7/nNIbq+UyjK+SX1/c7MhzJqQABQ4UkZtt4c4=;
	b=X78zKrbbB/VAuZc8kwxDjRwBuTlgrOU0xeL965lxjjkMa4oAC3pyXCo/3PtvcV7C9a5fsP
	wuC/VoW+27eGlDgQqASoN3rd+9zarhrvFHriFdh1b1EYHxU1zxj47XUPtzw9qWiq/4tLJm
	NA8I0TwJwlRhnXQCo4c7FdSTn6Lgibk=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="mggPK/J5";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf02.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1F7BF1516;
	Thu,  3 Dec 2026 01:17:32 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 98D873F7D8;
	Thu,  3 Dec 2026 01:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796289454; bh=wn0QPp5e2FDfU+52FzAnqCdr1Evhp2Wrdv71ictr4KM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mggPK/J5V5JoMJrm+18aO25CDS880B0aFPLOrSwMUH3JTBK94PV4VgWftspaXEfjF
	 5e3ZJ4Smjqw088meeo5E9yCIRmqWV2V3rx/yjPlRuVIcM2PFcPE4gf+QeqZCJtO7Ox
	 DEkm8JdX/bVtyLNKMxxu3IwHX9L3MvwH3gdP8GhQ=
Date: Thu, 3 Dec 2026 09:17:22 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Dave Hansen <dave.hansen@intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
	sashiko-reviews@lists.linux.dev,
	Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org,
	kvm@vger.kernel.org, Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
Message-ID: <axEzokrHgG-UP5Qi@e129823.arm.com>
References: <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
 <axB5fhoV2W9lZmZy@e129823.arm.com>
 <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
 <axCX__5GSm1nGo5t@e129823.arm.com>
 <737e6641-12fa-41b8-a87a-e64032483ced@intel.com>
 <9854d654-b076-4627-81f0-1c594f140a4c@kernel.org>
 <e571530b-afe0-4706-b94c-ca9e64c70c74@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e571530b-afe0-4706-b94c-ca9e64c70c74@kernel.org>
X-Rspamd-Queue-Id: 2AD2680004
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: 8e67dqqsechnkdy8koowhe5z1hto86z5
X-HE-Tag: 1796289456-950413
X-HE-Meta: U2FsdGVkX1/8Jzuz1I7m1e7JZjySNrLBiNScJqUJVSrZdjC1J/3zL7p8C1/hbuC0Bg/3Hqi/Rh4FRdsgWeyulHVYkyEqvbPqgUnqlW7RYjgEZyCb2jqlkXRTU+BCwq3CVkd61wztp9miUQ4XBumm02gFyjO2Ih+/1LyAXjF+ewbuuIg6AbnOWo/aPMZ4AQwPzoe7kFN+Jiy46SE+1kLxlQvsl6TOhqje7zivHCI6azx0vukqvHyP8b2AbcJPxLxYoBiJBGmo72xV//ACvSMFM8GjWLO2ZZIfbwE4BrHGAUvSX8rIKKdNab8dB4SHinwug17MpxGFwfX0zItMBPFy6MHjjUu/eN+5HhZejW8PN5DQuvjnABuyTiutbV29akwLp89q94NViwOuoHVWyLE4r0Yb2cAUYDUfVveQlXhTQ9S6HR6K0i6AmWU14jgBtFXnsqfgJXxv8fVisvUUoKiLcm/AGxEbNUfdfXDon9eINnG2063l20KvYYuKsvlWs56FHW4L9ATYGDgvWbkEPeez7EIFzhrzjOBRe6p+nFewtJysA5QMyzhLboOozXPciata0FdM/elbE5x7nyHo8DoUgaBANnWzFJ4qyjAcJcc6LzWlDXbZiwfmwDBShXJZK8o1D3Gsc4gBs/L3hnuCFBDMPLypdO478Fjy8SWCc1F04ZsTPNAqWIx+6A5J/dCQi/AbeFOSirrSUQd7nZbjwy668nQ0QoydeVoBXNjOGDPaZji9ExL9MM/tu3uH44VJxGcGx6ma//nKfXAFY/A1Nrv+LmW7AabzxT1r2GuDYCFG7TMYmDLgP9roUW1QZC05Wu8x5g02xXvjNwzeuBX6WcE9S2ZjtltipynqiZcqBre08eT1b3aIdDyLEqZTZdAlIqHnfkChQrVbUxbxVfylyxzJPSmWe1jVEHNshLag2NvCYv87N1FzBf5F8nw00hukwMonRo5COOQE8a7Uie0pdHC
 p0P6nFo3
 Zq3aGtZ1Cr0FkR0UnCkG/EcwtufnAIW2DJGvezCc1jr2RU6Y4sG+y8zxG/3URWJJ+hPfYOS+XOhK8lQrjLDOVexCgu38Xe4/A0rMFex3pQKjlsqpe9JRYMijfvGWS/+DpPdH960gN66Cnc1nbISCZMNALF2Jddo/WqwJzS9064S6XeaPqs32McrXjiZVjE92lQ9FlDmTCoHnWoZbrNFUrw2AKLoJ1Ttxq7Czr2Lv8tF5oVacQnrrPw6fn/Lbvx2nYxVXENTY3h8pk19uW8Yh/UiZZWZpba1gcyE1ToKHARje9tErkSiT99um1mORnTH88IvIqAQMm5GXIciAKMYB7bmfSSGSnF5E22+1x69nuEcH3dwF2NC3Cy6kkViIGka+njIMa4TGIXzbamG8tpfk7fhTHoccqdUxVp5cMmrhBWPju6RZdy7avYHmwbpZuknFht1IXMicJIW1flq/ydGpv89dM+0rOyoCijZ7dny7dJ4YbOIYYTto06vF3iUT13gqPH9/VCbMT6VrNeDFJ5knZmFxsM2T6cYOYwM5d2ony62LggYAN6QFELK5Kir0mr0TR06+H0+Rvn5UOPeObFcu526TVcrV3FM4T5H71
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:28:19PM +0100, David Hildenbrand (Arm) wrote:
> On 12/2/26 23:27, David Hildenbrand (Arm) wrote:
> > On 12/2/26 23:19, Dave Hansen wrote:
> >> On 12/2/26 14:13, Yeoreum Yun wrote:
> >>> Well, The problem is as we use direct_gbpages_enabled(), the
> >>> nogbpages options can affect this situation where sashiko complains.
> >>
> >> Sashiko is a tool. It spews irrelevant noise. Just like checkpatch.pl.
> >>
> >> We humans need to be on the lookout for that noise, and filter it out.
> >>
> >> Given that, I'll ask my question again: Does anyone *need* a fix for
> >> this? Can't it just be ignored for the purposes of this set?
> > 
> > I thought the original patch we had in was to make the compiler happy. Levi, do
> > I remember correctly?
> 
> Ah, or are we only talking about Sashiko's finding and not the entire patch #12?

We're talking about Sashiko's finding whether it's ignorable in
this patchset. Also I think orignal patch for #12 [1]
still has the same problem in case of boot_cpu doesn't have X86_FEATURE_GBPAGES.

while I'm investigating commit d367cef0a7f0 ("x86/mm/apt: Fix boot crash
when 1GB pages are not supported by the CPU"),
I can find his efi memory map[2] which triggers above problem:

  ...
  [    0.000000] efi:  ACPI 2.0=0x7924c014  ESRT=0x787b4218  SMBIOS=0x78859000
  ...
  [    0.000000] efi: mem30: [Boot Data          |   |  |  |  |  |  |   |WB|WT|WC|UC] range=[0x000000007924d000-0x000000007a000000) (13MB)
  [    0.000000] efi: mem31: [Conventional Memory|   |  |  |  |  |  |   |WB|WT|WC|UC] range=[0x0000000100000000-0x0000000180000000) (2048MB)
  [    0.000000] efi: mem32: [Memory Mapped I/O  |RUN|  |  |  |  |  |   |  |  |  |UC] range=[0x00000000e00f8000-0x00000000e00f9000) (0MB)
  [    0.000000] efi: mem33: [Memory Mapped I/O  |RUN|  |  |  |  |  |   |  |  |  |  ] range=[0x00000000fed01000-0x00000000fed02000) (0MB)
  ...

Since one area of *Conventional Memory* is 2GB, I think this problem could
be triggered when efi is mixed even in the latest one with the same
platform (Scotts' Intel Celeron N2820).

So for the Dave's question whether we *need* this fix. I think yes we
need it since commit d367cef0a7f0, seems only handle for first 1GB not
later 1GB area.

IOW, in the latest kernel using efi_is_mixed, this problem could happen
and the fix commit d367cef0a7f0 is not enough but I think it should
include with:

diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index b1d5c5a0ffb41..0470fa4bc97c8 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -1692,7 +1692,7 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
                        pgprot_t pgprot)
 {
        pud_t *pud;
-       unsigned long end;
+       unsigned long end, nend;
        long cur_pages = 0;
        pgprot_t pud_pgprot;

@@ -1748,7 +1748,7 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
        }

        /* Map trailing leftover */
-       if (start < end) {
+       for (; start < end; start = nend) {
                long tmp;

                pud = pud_offset(p4d, start);
@@ -1756,7 +1756,8 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
                        if (alloc_pmd_page(pud))
                                return -1;

-               tmp = populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
+               nend = pud_addr_end(start, end);
+               tmp = populate_pmd(cpa, start, nend, (nend - start) >> PAGE_SHIFT,
                                   pud, pgprot);
                if (tmp < 0)
                        return cur_pages;

Link: [1] https://lore.kernel.org/all/20260722-dummy_ptxp3-v2-14-d9e4bad31e0a@arm.com/
Link: [2] https://lore.kernel.org/all/1457888975.3884.9.camel@talk21.com/



-- 
Sincerely,
Yeoreum Yun

