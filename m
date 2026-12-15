Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E60D606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTmleUet
Received: by kanga.kvack.org (Postfix)
	id 824366B05B3; Tue, 15 Dec 2026 09:03:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D5126B05B4; Tue, 15 Dec 2026 09:03:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69DDD6B05B5; Tue, 15 Dec 2026 09:03:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 07F006B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:03:58 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 907F51A03FA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:03:57 +0000 (UTC)
X-FDA: 85546386114.20.8EB1DB4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id E497E14000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:03:55 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PTmleUet;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343436;
	b=dtr+a2Xhar5/7jWRXCxDUkVWp7t7pig9xTU2d5m7m7eJBPTrIqC7BU2MeEO1hizf7YYAD9
	DaQyd6ytPB3Vuoi2GahzHSPKqu+qEfxc+gjoUYqmGop8EDeWwJIss2gXkJHGGCvqO3jOJ5
	X5nVLBBYjX1amJkYi29QzVd/f1CzMTA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343436;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WS08WmePfmkJeEDtHLqe+6zYjoXeTdtSKkBAlAau11w=;
	b=OMKFmihUZ3k74rVltFFXok+ULGbqMz+6XDgxpM/iDOdk5Pi7wcbonUBtRET/IOuSnumz/x
	DesXbOgKGxoVVJ0LXvIYyP1+YMlsmHPjx2oGTbxlkfcZmy4uYWXwcYjJFIDt0ypcWR6Mt0
	UvBEfKKhjjtBl3JsewYK0ny+CxrWpzs=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PTmleUet;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 608BE62492;
	Tue, 15 Dec 2026 14:03:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E25E1F00936;
	Tue, 15 Dec 2026 14:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343435;
	bh=WS08WmePfmkJeEDtHLqe+6zYjoXeTdtSKkBAlAau11w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PTmleUetEF5iKkh54yreBEh9rSn0+UDKVKgJp5w5+HrTH8icItFMaC1P/aVXxhfBH
	 yaWarpcRMPJCaCgtO68eNPqgJY1WVVUAV3KZopWA3PTY0OXLDnIRdO/GCgGynkZdEY
	 z85lWuEQOse1J5tHqA9qYQLNpAP9P54s6HTGI2xadVRWkwEAfdWO05CDrqNNhVGshS
	 TzHsw6JwhEucAY8pTzKhUqbS8LOZrLO/8a83kfXbnV1oqpWCNJkyjBkEvHDfnHm+Yd
	 0q/CLtx9zu8RkFe36OLiISdJg/pdjDLo0S85lErWBXUAWLVHIC8G263fLGpb/pdMp6
	 pUtKlfXyAZl/A==
Message-ID: <sashiko-outbox-270751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/11] hibernation: clear PG_reported before saving
 image
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Dan
 Williams" <dan.j.williams@intel.com>, "Dave Hansen" <dave.hansen@intel.com>, "David
 Hildenbrand" <david@redhat.com>, "Konrad Rzeszutek Wilk" <konrad.wilk@oracle.com>, "Luiz
 Capitulino" <lcapitulino@redhat.com>, "Michal Hocko" <mhocko@kernel.org>, "Nitesh
 Narayan Lal" <nitesh@redhat.com>, "Oscar Salvador" <osalvador@suse.de>, "Pankaj
 Gupta" <pagupta@redhat.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Rik
 van Riel" <riel@surriel.com>, "Vlastimil Babka" <vbabka@suse.cz>, "Wei Wang" <wei.w.wang@intel.com>, "Yang
 Zhang" <yang.zhang.wz@gmail.com>, "wei qi" <weiqi4@huawei.com>, "Rafael J.
 Wysocki" <rafael@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Len Brown" <lenb@kernel.org>, "Alexander
 Duyck" <alexander.h.duyck@linux.intel.com>, "Mel Gorman" <mgorman@techsingularity.net>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <6bc7abf52926173ef5a085c2cac09fc99fe0cd4c.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <6bc7abf52926173ef5a085c2cac09fc99fe0cd4c.1797256779.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:03:53 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E497E14000F
X-Stat-Signature: 3nuw4y37u9feyigqkbegzepotq885rfh
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797343435-894071
X-HE-Meta: U2FsdGVkX1+Up1Wykv4FC6A40tuPp7JkFKuwTYmu49MFfH+mc92lGApRc9W011EOZ6/3rM9HYKroiufrauhGTD5vqULSu5x1z09taks6Bpefa1UfhIVUknjxt9rmpS5600h5cWtqN08qXTzN70Cuo/q9lsXOC9gSmLG7rNBaoNQEgoT0vc9fz7fnBb7gnKS9a99mgD+Xn+aKcGxl+HnIqvBmF5b+pQO3wCD0KyC0CkVpr5uBpbsAgmEL9RXeOv5qVNP4P+mcMj3az2dN/phWQ4FU5NXNz9UL4baPBdnTYbRh3dMnjQ4rZ3CJFIy7P5sIeMtRE30MqwEJLBE9F/qIpnw0ZOAhm2d9B76C+Dcs65RhC+/VJjjO2dkXksxsP6uVU52Fuc6hdPngTHYQZun98gUCUxsleGIo+pvnL0V695Gyq5OsWbn8oJBgPWL8dXRag9QbBgNH7mqNVHxOx6R4Ee/2ixGDO5iEz915rRGIAvn1ahtJgZo+GHNISxEmgMgrCOE7sLtw4DMLmUKtZuK5SyW/ZDYWx898AaTVIYDIEEywr7z6oh4hgfI+bzTbKS39mk5LXp2XKZhJ+CI3M9OCetSnsX5npx9fDR3kxERPniDHtyqCvjqdKYun743UF1QtsSbVyiyLtOAubtn1uEou+WfPxEt8vqYJcI7rOtBA7vYBXCsQfwLu5rqEGeXFcASiKKGgTyHuD0vGgKU5sTp5HNw2iyjj/+Pv5JeXu9RljzFbPwpjWDRSaMKd5vDXzeyShdOC2UHExSUcUC66FYVVP3/ucCmZv4dFSVafb8xJkXn/IU7mdtff48KwOs/Pw6rW9o4/0MPk/2oc1wGlWHlGgZ+QxW9DP2bk5D6fW96x7sitEP+UI6yv9cLaZsfke8GSO6HamoNYmK0X9qs2JPZAk5fPqGeexijBQTQIlyLak4SnWwX8vxrwTW5EB5rtux4TgH8hANL5q4iTcNmLSRJ
 JZ6RBfSU
 jMhooRg0We48ser9jYFXcVTwlpnGvFsDaHlzH6dqw18gsfuaGY5d2YCsrW1ZEyCMXYlpq1jqarrnpw2tVR2dLooVBn3/pN2uq12BVPzwPtaCnlY1ltKSgXrmEsajQfKBWDlIj9hsLpu3N8DvRnEz/yVRCSGci6T11n8TvODcEABxA13J2eGIbbfT9ZMIUaHb7+ud+FaPE3VBG4dLdECL3nO7GVBgoSpOVEUKI0vRq+KLkKPgMGWuGNwlTbBDqeoqw96V9UEo7Qdbr9vii5nb9df+QsY6GF2prK5Fmz3um4AbZxFCTCnPb4+kmJ0zBLacBYe/bOB40IRE5vtVKVQLqxCTeV0I+D84PGbm2UV8ydURqqF3Gqi1UXdaBvY6gQp+HVSeaarDogkM4uRJaR+DVV4+q/eKf/HX1OY6bR+vEozgcfwYnEcctehAd/ZjpB75agqopGAn/NBbmLHfShMgI/uV/XjGHYGOZ8VPTawk85iZgJKwBHgyIb6Pde5nKKTabAcu3JFdseq2b7UsRdkVdOJgqtToq+YI17Lt6dm6RhGWvT/qvbFauIohpMb+QdGTywprVY3u5q03PidFHvT0oPNJQWAZY1nUXNY4+2Dv+ZB259D9uBfPk49X/MB4GCOo/lPVZB3GjzlYOEmyfGAWZfqg7tcJ10MJYoF6TEb54BeEgEtbwNXN1jP2oROvhb+m8eJrM9wO0IFTvhkXsyPv8FrZxPtK9cAiYDUwEhLVi4rVOuW2PHKTi7jWON1b77f5TbiBz/HCBYnyjGZEH/2alaNnOrFOGmVQM1y/SBFY3LWXu5Ls/m+qLjkr8ojz7CJ1qkEmnh2EWm9rLA+DPRsU8SgtTGYgyx5nFZQrLRKavciTVBAWKd83hY9zusHlckPOgSGIQs7QvYqpcjdAGnGyUfF+NrSlSn+4IwoTPY7I1pn7Sgi3GjFEnoydZSA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PM: hibernate: mark_free_pages() calls undefined
  ClearPageReported()
- [Medium] PM: hibernate: cleared PG_reported pages lack post-resume
  reporting notify
- [Medium] PM: hibernate: mark_free_pages() clears PG_reported before
  freeze and on abort
- [Low] PM: hibernate: mark_free_pages() unconditionally dirties free
  page->flags
--

commit 16f974d35de8ca1a74cacaeaab9c505630f1e62e
Author: Michael S. Tsirkin <mst@redhat.com>

hibernation: clear PG_reported before saving image

This commit clears PG_reported on free buddy pages in mark_free_pages() so
free pages excluded from the hibernation image can be re-reported after
resume.

> diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> index d5dba0e50b2eb..2b32d882da5c4 100644
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c
> @@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
>  		list_for_each_entry(page, free_list, buddy_list) {
>  			unsigned long i;
> =20
> +			/*
> +			 * Free page contents are not preserved across hibernation.
> +			 */
> +			ClearPageReported(page);

[Severity: High]
Does ClearPageReported() exist?  include/linux/page-flags.h declares this
flag with __PAGEFLAG(Reported, reported, PF_NO_COMPOUND), which only defines
PageReported(), __SetPageReported(), and __ClearPageReported().

This breaks compilation when CONFIG_HIBERNATION=3Dy.  Since mark_free_pages=
()
already holds zone->lock, __ClearPageReported(page) can be used instead.

[Severity: Medium]
Will clearing PG_reported alone actually trigger page reporting after resum=
e?
Once page_reporting_process() finishes before hibernation, prdev->state is
saved as PAGE_REPORTING_IDLE, and neither hibernation_snapshot() nor the
balloon restore callbacks (virtballoon_restore(), balloon_resume()) wake it.

Post-probe reporting is only scheduled by page_reporting_notify_free() when=
 a
freed block merges to at least page_reporting_order.  If swsusp_free() on
resume does not coalesce a block of that order, prdev->state stays idle and
the cleared free pages remain unreported indefinitely.

[Severity: Medium]
Is mark_free_pages() too early to clear PG_reported?  It is also called via
hibernate_preallocate_memory() -> count_data_pages() before
freeze_kernel_threads(), while page_reporting_process() is still active on
system_freezable_wq.

Clearing the flag there causes subsequent frees in shrink_all_memory() or
free_unnecessary_pages() to wake page_reporting_process(), which then
contends on zone->lock and redundantly re-reports already-reported pages.  =
It
also triggers unnecessary re-reporting after aborted or test hibernations.

Clearing PG_reported only on restore (!in_suspend in create_image(), alongs=
ide
clear_or_poison_free_pages()) would avoid mutating live free pages beforeha=
nd.

[Severity: Low]
Should the clear be guarded so mark_free_pages() does not dirty page->flags
when PG_reported is already clear?  Right now this writes every free buddy
head page of every order under IRQ-disabled zone->lock, even on systems
without CONFIG_PAGE_REPORTING or an active reporting driver.

Checking IS_ENABLED(CONFIG_PAGE_REPORTING) && PageReported(page) before
clearing, similar to __del_page_from_free_list(), avoids unnecessary vmemmap
cacheline dirtying.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D3

