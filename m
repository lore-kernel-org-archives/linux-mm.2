Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1BA2606B570
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsVBvufo
Received: by kanga.kvack.org (Postfix)
	id 740D16B062F; Wed, 16 Dec 2026 15:06:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7182B6B0631; Wed, 16 Dec 2026 15:06:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62F386B0632; Wed, 16 Dec 2026 15:06:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3F9596B062F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:06:12 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D39521A0AE4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:06:11 +0000 (UTC)
X-FDA: 85550927742.10.C4DFFC6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 1D2AB140011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:06:09 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SsVBvufo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451570;
	b=m022U1gLyjShQ1/tZl2xX0CWOMhDs7farkUS8Ca9E08ljaLrPtz6R9ui9Vlh0FIk/GUYM+
	BbdFHs3E3WvvSWrljuj8zX3FqhbsM/Skn+wtCRhogIN3ecdRgnsVwRusfbEH/kSAYh3x+g
	UU3tuqkgRAiRtIYUK9UW6o31YSnwMY4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451570;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6nl08th6fzj2d24IGQanUNx0fFwJxzTItIfgBLGSn0s=;
	b=L0sz4a+lrcB1kEbw2WTuiiGQA5v2jRdneKd39zoWpP+qjZnPQZjMhn3zj5vgSm+j/0Gd6v
	/sPgd8DY7Y4yqq11EABNIPMKZMoCoXyiDAD/a27Br4wNLl09dovgU8AWGBTwsUrLHrJhdk
	aoCG2skLnQWSWhyw6OleVAuPw8QOhag=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SsVBvufo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4BB16186C;
	Wed, 16 Dec 2026 20:06:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655351F01565;
	Wed, 16 Dec 2026 20:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451569;
	bh=6nl08th6fzj2d24IGQanUNx0fFwJxzTItIfgBLGSn0s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SsVBvufoDREvhcv8ykQwS2z2Zlr868xYzzOKvh4yCcKrf5TObnfN1ObiNtQhpXtki
	 OLB6QZOvsLmpEsAdz9o1gBmhbwiaVCAHiGdhQgSQKJLSTNc1ckF84MLu+CTCWr/ron
	 5UKoHIzjfJO+FLt8zqvkCm7fuE9LHnWesqynfDDF3R33Vygn2y6HHRSJYWA+zz/BPq
	 cwhdf8DATZmNrQDDmGk5oVaMN4YgYbjW329igb5rKACYjndi+awqGm8mXfhT4hLsS2
	 aQrHaXdKXyGQE8JKqKOWYKklrdQkryYGExse04BEWUmC6nEhLb9zBOvMMBcYW0zqd0
	 RE0G3A9PNQi1A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:11 +0100
Subject: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2389; i=david@kernel.org;
 h=from:subject:message-id; bh=CmYDqx3DxGtoEJVfGsilCsQAhCoWbSqdsOZiaT7mjkU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jWIvLJ2+rlQtUXyTdqsgISq5S7BK84c5G14KviHq
 UnzStrrjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACYiqMLwv1x9F8MG5mdvTb6z
 tm812jZT9FfBooViSh5JQcsEPFXuPGRkeHWrQTHk/eJUWU+HsmWtffrSW4SWXdZne3U5nOdHz7t
 dHAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: q5wuczrojksejkz639ta1qxmrwnmcaec
X-Rspamd-Queue-Id: 1D2AB140011
X-HE-Tag: 1797451569-249506
X-HE-Meta: U2FsdGVkX18HhjPaf/dFW5/O1ClXfxk0oVspKoE3A8UUfx4XdWsg5a8bON9eOR56iwwkKeDdYBSJE6Cw/JSgfta7XCS4RI9zlHedP4OEtAiqjAdCm8wxubsukdlaIT1h5asfk2O5VIzCNsjnLdRKS2yCbjDoWDKRWVodgT7ka/DL7p0VDY/7Oe1PSLcY7ByCWgkU1OGju3BA9qgOc8wnZsOa9z4lhm4D6QdaaF2Mp8MjM6izRsGSi0Bct50fwn0BREaOffEaH3yvkWmk7mA8+oh0iaQ4Ys7OcZn8mzbCpeLcGHMguP65UuKCB5dDjGfLqONeQ5WQBAP8EcnFe1weOZbljngtN5tcdHVXKuvBSLJeQhlTvY2nCWrtfLSsF6c2uhFmBZNDFjqVcHKrHvebkIHWut8VYWmEWIg64jGZo4TTp8ifngUFpdqcnELOnxnH732CUyF0+PV/HelTCBQp3UOeH8wZgDNdvd2KN+SNeLzJfq64SK5d/cXPv+DXV6xZb7FkriTrlgLLc9/Oa/z0JfXDcHvCm6NRsuWr/U7dspXRr9meIx6pLLexQklAUXwU+qYhI+o292e6odIHEabeHKfa2qQhpex5fQtIVIMsnK5/1KX+f/2WuvTKEvQHgMsZrvDqxSVKRxwe+hnHgYUnLoZcpS7sxHpgSKMYUk2RYJrMs3MM8pHq+uE7fNFWEueIvTtSxJazY/PVysEoB47lmUUQ1Tuk9Yn8OdMJqDwchPvPd6xz0/a3GvzPFMNPW93oCT4rXnCT6oNSpb+t/00t2BOFK5zSwS4JbNsfHdCY/2oahkOhhoBDCGXLMZ+QVN5nL3+FnuoZCOZL8mf+9IZ00NYYsXZTMZ5BSJo5n84WBo1H9kVTLVcaMdDJdrnINEDF92vOXCtDSGRYzZxpqbG2w9K1pykTwvZM0nGgQx58qidIOshsPyCPz9hyD/VVG74EleN400pycfgfXA91I9/
 quYKGbsW
 JmmIIOiaIMr4nS8yrtlUBTxeNfTlI6CQIvEDuTsp9PkEmAZCdhuk+LgzCi19hd7jXZ0DcHMlRF9moTjAUcM85H659/rzyhMgcDoyIxZuwncJhl2kT0hD69nCL7NZQIJqhGa5/qRSRu15DJbSctE3uh2OGVvf3ixbI6JLFbcErjFPi28KmQGdRCy8uQuHdMaovJTQ76yYBUgNwUFaimSaU5vCbFAHh4NVX+yucELCrQDByhIFudUIOwRiCMqrlnwqFc+hkVODBYgy/UkDp7DSSbPmlM4ncNB5BL97XQxat8gf8IPfSr5aMQt9PfHP8skzJztusp5slpFshqgAQl0M73l+DqnXahf0IyzIi8Fg5FMJ2sV5t3FoK01jxbr6xf2NyS1Uf7lqH2OMMX4fYVcH6PmN5FCvHk/722QqXuutQgPEFz0Qz7JLsVj7K5nXlyEHDp1HeiCd/cahoM/3RaN3RYltbXQKjk3ofl79gmY0lK3zkZv3JJ66QbC4Zt0THIxWVBWA7uK9jMiL/hHqWc74rdv8yGPlyxP27qR4z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GUP-fast must not grab secretmem folios, as they do not have a direct map.
Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
folio without a mapping as not being secretmem, assuming that secretmem
folios always have a mapping.

However, truncation clears folio->mapping while GUP-fast might already
hold a folio reference, and secretmem only restores the direct map
afterwards, in ->free_folio(). Consequently, GUP-fast can return a
secretmem page that is not in the direct map, and the kernel can oops
when accessing it. This only triggers if IPIs during TLB flush do not sync
with GUP-fast.

Let's fix it by detecting concurrent unmapping+truncation by looking at
the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
and fall back to the slow path.

This has low urgency, as the race window is tiny. Still CC stable, as
unprivileged users can trigger it and it is easy to backport.

Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 86a9447d3ca91..b3a914ff041f0 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2922,13 +2922,16 @@ static bool gup_fast_folio_allowed(struct folio *folio, unsigned int flags)
 	 * determine whether the folio is file-backed, so a long-term writable
 	 * pin must fall back to the slow path.
 	 *
-	 * Otherwise, a NULL mapping proves this is not a secretmem folio
-	 * (secretmem folios always have a valid mapping to the secretmem
-	 * inode's address_space), so in that case, we can continue with the
-	 * fast path.
+	 * Otherwise, a folio that is still mapped cannot be a secretmem folio,
+	 * as truncation unmaps folios before clearing their mapping.
 	 */
-	if (!mapping)
-		return !reject_file_backed;
+	if (!mapping) {
+		if (reject_file_backed)
+			return false;
+		/* Pairs with the fully-ordered atomic in __folio_remove_rmap(). */
+		smp_rmb();
+		return folio_mapped(folio);
+	}
 
 	/* Anonymous folios pose no problem. */
 	mapping_flags = (unsigned long)mapping & FOLIO_MAPPING_FLAGS;

-- 
2.56.1


