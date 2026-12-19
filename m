Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3120C606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 04:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rEf3RSlA
Received: by kanga.kvack.org (Postfix)
	id E08ED6B05C2; Fri, 18 Dec 2026 23:36:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D91CB6B05C3; Fri, 18 Dec 2026 23:36:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C324C6B05C4; Fri, 18 Dec 2026 23:36:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 959B26B05C2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:36:17 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0918B1A0B8C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:36:17 +0000 (UTC)
X-FDA: 85559470794.13.801FD38
Received: from mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	by imf31.hostedemail.com (Postfix) with ESMTP id 88C8C20006
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:36:14 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rEf3RSlA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.226 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797654975;
	b=pmOC5UrJCrvHiwvWGucfvZ3SVaU9OI+/JCQaq8GP976CtAvTZ7xXATS7rSCdmVgyuLGIs7
	UBy4ej2m3yhf5920ZE4jeHbQTixtvE9uEQIftPoPRr9MNJ4p1yqB3daE9jAgMlvDCQdgAY
	DFxFyCQ6ihRzcGaVmmu4S2H+G7wM/Nk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797654975;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YauMlUTfbQIJJEP5ADCjpYMuf70AAogtatsa+VBo56g=;
	b=TjUxRUkvdu2nhW+gLqavxbAjczWL19HiIR/AGLpfoAs7MOmmlR/T3Up5i6oC3aSRrcSy59
	nDbwxOGu2oW04kr3TkRvNETYt2WVl630/5P544uLoBcwiX7iJPNBSL3E7kjuqfQB6c/k2p
	WfWNaXXKSRSmL7B22ENoRkv+IbowXdQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rEf3RSlA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.226 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=8hWznOgI86bun+2l8heSiplnhw2/5eZmgm5p8IJttME=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797654965; v=1; x=1798259765;
 b=rEf3RSlAQXg1C+E0XUjKXqYiGpwS61ntNvfrhS1/x3jOp1yfx79qA6+L3f7h+ucN0A2LCh0p
 bKIyOX+2ADvZ85g9No88ULLHU8bxg3o8esVvFR7sHXOahvP3LpHTxdZxsrdyBAWPnP+Bb/9u3hn
 H1yWn3o/GCEJ5NnOn4Dun3DI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e1de1ef9ee30833b;
	Sat, 19 Dec 2026 04:36:04 +0000
X-Mizu-Trace-ID: e1de1ef9ee30833b
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries of all processes
Date: Sat, 19 Dec 2026 12:35:58 +0800
Message-ID: <20261219043558.18010-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 88C8C20006
X-Stat-Signature: h1bp7xkk1m3s35pwr1fpwya6yytnu67g
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797654974-157836
X-HE-Meta: U2FsdGVkX1++U2d9mtSyelxWLMh4c8Nd+0cmnqbyEii8qBL0wRZS37MAOpxGHE0CKexLAuJWtcSvT33vAC5unFibojt6A2sEMK4JZIR47ZyXt7YDwKdxpHe9qO5FGWr777GpDHT9i0xfDZvwHnvClCqsSXQX4yJrz9Sr8la5cykeIz+pNadS8gcGWJ659M2/HhFAnukd8qTfSHCB5HQDkc+Iyh2q5/LqerzkSsfgi8V6ktvhy0UvV8B8K0T4grCYcFw2YZFJAULv+b7IMWveLESNbf9BE8x0T3n7L8Rx4IsQPCsw+nXe6GKfRuuhx85ZCo93CIDq5AH1rbpfJR+468S+BgX//7k2Dr0OSAhrprzQdr1WUqKInEMxOTkyefWJuRkChwf8lARfDdoCc2rH4n071FGhUI0WIvVfSln9Uihn1w2WIKFhu3C8MSlDrUB8najXIIOxogf7Ew+E2h7mDqEmflv0VLXqgJIGCNvFyMHKoYOw+Zxn3RFlhl4H8rn6wi0aTZzaPHp17gskNP7UOD4Ddqr92a7eYWmYkQUaCxQFvg9qn9e1M+wycqSA3DFCC8npO/R98cjwopjSH4J9dkTDz5mHq+JA+ouvGoDaxO8mHoJGx6G3cEFTmki3OYclut++3K2oO4vHGBkW91cZhAttXx0n/G7gUUI/wLu6JboMIucqQPIFEeW/bg3e+uWLyWCJgZBJ+TJthooM87vxe7tEQ1m7HjB7XwmNYi0HSP7Jij2l8A1V3zOylab5mmajJJwRyVi24TcEIGPYAnxCyttzAqXEBe5bj7oKIBkLbtxsavKoGkDxaJJqS3nt6cDJUJMTFonLWP6Y68R1z8ueQWaekgiuybZUgnI14V/4GYB9Pgg3TxFGPx6Bexe1TQlznWtFStoVJbQCTSkZwkTrOGvgm/qVZUHtrgZP+TTAv6CNVRIU6u1abBOnOcVKwnU/3mFFE391ni+UZJq7tBL
 QrGzyGuK
 JgOMCWJaQwYpKDtNH/EsEeQgKBMmxnDQoBDTehNQw8lhxvTDxwCZMTaU4VuZiMN5ZiK7JUGEAqbhfndbBRlv/1aANTC+saV4HZpWQfnliZlmXzp5tvMUwVkfjHJ5Q+YmXYk/gaRgmwPfRAMyLH1sk4w8OPBqfiNe5CHvmf0nOIsB7asgQ+vI4dNm2qSoomcuvj2mWTBM75+g697+kUfj8DC1drMCJuAuUTSl8Zbaf866rqJU3fTxnK4mzHsuboTrPslmAlTpiRJ3me2Ff2fjaYvuPMA+o7jtZKWuH9MQ5Oeqwsir1RwoVPf21rImwyEyE1awUMVr3H7f5GpnXigQrFvKEl/WanWzPMM1tFxdIZdLsaIiyI3JS0IvDbMNaXXytdRgF7jRiww1KbyQyU0CnEacUuyLMrE6nKLcVob+OWP931YJNfZRKn/rj5aRbuDjKAcyif/VuXNrDlIcCRw5nCys+9Gp9HAy3R1xHS6Gk/lnTCHwgIBx+vkm9CHr8G21zWJmPsX031T+wIA4RzPvnCDD5pgS8+8WqfJ0Ryhx18BcEMKMySKlLRBsydLHsWosANCvG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:02PM +0100, David Hildenbrand (Arm) wrote:
[...]
>+static bool migrate_vma_split_pmd_one(struct folio *folio,
>+		struct vm_area_struct *vma, unsigned long addr, void *arg)
>+{
>+	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, addr,
>+			      PVMW_SYNC | PVMW_MIGRATION);
>+
>+	if (page_vma_mapped_walk(&pvmw)) {
>+		if (!pvmw.pte)
>+			split_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, false);

Hmm ... I was wondering whether we'd need freeze=true :)

But no, we're already dealing with a PMD migration entry, so we'll get PTE
migration entries regardless (and we'd end up with an extra put_page()
otherwise).

Also, aren't we missing MMU notifier invalidations now that we bypass
__split_huge_pmd()? But I guess we already took care of that when unmapping
the folio.

Same for TLB flushes. For present PMDs we already flush via
pmdp_invalidate().

>+		page_vma_mapped_walk_done(&pvmw);
>+	}
>+	return true;
>+}
>+
> static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
>-					    unsigned long idx, unsigned long addr,
>-					    struct folio *folio)
>+		unsigned long idx, struct folio *folio)
> {
>+	struct rmap_walk_control rwc = {
>+		.rmap_one = migrate_vma_split_pmd_one,
>+	};
> 	unsigned long i;
> 	unsigned long pfn;
> 	unsigned long flags;
> 	int ret = 0;
> 
>-	split_huge_pmd_address(migrate->vma, addr, false);
>+	/* Process all PMD migration entries installed by try_to_migrate(). */
>+	rmap_walk(folio, &rwc);

For a moment I thought we'd have to undo the PMD splits on failure. But
then, remove_migration_ptes() will simply remap the THP using PTEs (which
is perfectly fine).

Nothing else jumped out at me,

Reviewed-by: Lance Yang <lance.yang@linux.dev>

Cheers, Lance

