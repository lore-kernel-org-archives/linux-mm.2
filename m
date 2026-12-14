Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8A0F606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIv5GNQ6
Received: by kanga.kvack.org (Postfix)
	id 23CC06B05B3; Mon, 14 Dec 2026 09:03:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E3726B05B4; Mon, 14 Dec 2026 09:03:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0846F6B05B5; Mon, 14 Dec 2026 09:03:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CFE7C6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:01 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6DF24A03C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:01 +0000 (UTC)
X-FDA: 85542754962.27.F4CD5FA
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf10.hostedemail.com (Postfix) with ESMTP id E9A8DC000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:02:58 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=OIv5GNQ6;
	spf=pass (imf10.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797256979;
	b=EJ/KqFhLZ5tRl/XoOD1t0OiaRB/veJDnk2UvYY6Xv/psjfyUmZ7MuBB4tTb58C375qqV+x
	FYgDC4wcfXsigT39j9HH3wZ1mTqLiwndX6aTq1nPoqEyr9I6B7aN+QHkVTHvakJwirPTX+
	fQOdh2DawwNkGwHFFFZNs6KBJFTi8dI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797256979;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
	b=jrVtMPgLlAyOSbTFpwUISKAgztW+RfgtrMJc5LjD5fDEeDahbb6NgCIU0B0xNtom+Ozs9J
	VW7AEjux5KnATQ+qspJh0Ef+/6aMdGN3ehUy5TyOLnnZ/ODUcnbDEXpi6j3D/AMJ6CUejd
	oBCsKOW51txAVLjTYwKMgrbHlBrXl4w=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=OIv5GNQ6;
	spf=pass (imf10.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
	b=OIv5GNQ6gmEa30zx3W1DTS0nc/T3Q72/6T45XZfRB85C0ZHs7IiUhY5+dI4mFBZwpH89qr
	u2W2Gx6yMu6ksuIeN7i1rh+3RyfQuTH4BO39Q9WCUJeNKj33Bq3tWPirytjuYGY53Zyiij
	lFf/wZf7ecB9M/odnOm5jz1fUnwy0Jo=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-422-lLd1J_xkObCM_4X3QMkTSg-1; Mon, 14 Dec 2026 14:02:56 +0000
X-MC-Unique: lLd1J_xkObCM_4X3QMkTSg-1
X-Mimecast-MFC-AGG-ID: lLd1J_xkObCM_4X3QMkTSg_1797256975
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc3915415dso13420425e9.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:02:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256975; x=1797861775;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
        b=SNP5m1sRq6Ei5g3lNF9y4LJLhdAnBlfEKzuEw0PMypa0be2Nq6UYMMoS5lUwTST1no
         OEurWP3P85oKNXmkzdDZ87BtYCYzvxX0Q52D1K+5QBUZnwLePLs9JF8HSKL2tOTQ5yki
         HGGFYgKzPCx9XVOCf6gnw/ZK75utSr3HzV8Ck/9fUFxKxhRM4u06JcbDGpNIql6QBXzO
         2zNbUqzDhhEEGFYbjwizneja3uAuViIY1B3iuBj92SBJZeXltypoAURT2X3sCx/u7J8l
         po4pYbLY3Sn8j76Z2yNCZTBDoVBDvo+2eiEIw5Ex6ENZQAKtxXClQz9PBAKnW1SGe96s
         zBnA==
X-Forwarded-Encrypted: i=1; AL+hErFJmezk2C60UTWgW3iDGEn+y4nLvlgdwm/gPxWIvi/tkPZKu+bCo9NaeAagwZl1htFQKWlkXxbdnQ==@kvack.org
X-Gm-Message-State: APuU4Z9HiLR1wO9z8Ztp9PQ2VIuJrMoKAy15/pOf5FN2nl2IVzoT5gMn
	XlBGM/a6gWOXCgoLxV2GEITsHz4KBENfqDXSgWnlsvrHrET0Cm5AXP0MZE2+vgYu1mftDEu1waT
	uix4HBANecW8SqqL+pI4ced78FHVou1vEEs5USnsOmYCowpxA4TF6
X-Gm-Gg: AZFdTZf+IEvxaQMMcxkXeNfquWzs0dfY4fC2e8ot/pkY7JUmHxsDxgjGXeqBROTaRQE
	orC+HsGxZ7zCPKBqQnXuAoaq8Xy4+214W5LQiZwifBdhVqrAVNOBIE8E18XJ/Vrd5LsyIvXEDlT
	IHWMSswIOJPLSdgGJ4YZdWv/B7YZ99dAIfAUKy6CP+8eR6mWp/b80ImZX/76U294hxgOn3+gYmg
	7Pm8ooDbL8FcUG/P6bZOvnmKThHqy+iK8AwbUYK7hSFouhLq/zV9WHNcjSaq/uKSC31s6kKcmwW
	gjw5xoKuPVie0GHFthmadb6KRVPI14hQ1+OeXk/WEPmsvwQ9MV8yrKffnhhr2dsGRtXYh6Ph4si
	1zNQImvZqZXpNeAIwNGRgy9wI5ha2hQRXv9WrpaFWjg==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr111597235e9.18.1797256975037;
        Mon, 14 Dec 2026 06:02:55 -0800 (PST)
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr111595805e9.18.1797256974134;
        Mon, 14 Dec 2026 06:02:54 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm843845e9.15.2026.12.14.06.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:53 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:48 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Mel Gorman <mgorman@techsingularity.net>, linux-pm@vger.kernel.org
Subject: [PATCH v12 03/11] hibernation: clear PG_reported before saving image
Message-ID: <6bc7abf52926173ef5a085c2cac09fc99fe0cd4c.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RvJOskj8DTsCnL2F3wLKYx8k06sbuLMJI3lc0oKE8mI_1797256975
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspam-User:
X-Rspamd-Queue-Id: E9A8DC000C
X-Rspamd-Server: rspam03
X-Stat-Signature: soq5ubjk9uctccdkdc3h6jkrzdm8be6o
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797256978-64273
X-HE-Meta: U2FsdGVkX18HYDExL9x/o0SZrfHMGj9TQQac9uPsgo0fwR5cX7Mqs3M4JJmv0UTunxJCg5kiBF4IZH1g9dFTIHtcJot6l20Y55Njou5moRUOQdIij3uZsS2LT6Y+yeSlorlnhvZ/j5NDmAac8EU17d85SzxSHFGqMFRfaQccBgPUXJfSAnyhAeKyr6A8prRa4jSkH+ccJSzzktKmsKUNxXRioLedMdSxCo2Qy4alyG6KJlvuerO/MaFz23dE7Jk01PK1gECaaN5IJ3dAfoedWbyCyaw9v3PJKA71nk2cTln7EVQLeS/fC3uMsrIHyLeUrQ/pcAsycvEofpZpfTZbO+AJf8ZdIHKTG6BorIGuPaYS5bXA2aiOhfHy3YNZoUwV6sgL0ZLLozkGjNPPV3I9qtm8K4PKdzYb0tBP8NgbfagBzkbUG9klN9SC7sfUHjkCidxVtQh0ydJ7qG3dLzNowf6nId6EOeAv48tWoHPWlwXmJyyShpxTLaqU4DKWesMCjUJrt+THZoTlr2DmqKjR2KV8L6ZKyRNwWo7jqw5SgTxT3T3Pfuq+PMhhhbTFJl42oPqE8qhU85Sqgf7MHsrakk/JptCVSlB4mUMUsNjFdIKddEU1Dm3xKMJ+Y+oAy3StW6cfCtGWZTuuIldcEJZa2UlVkgP53E9kn61YEoM1H1pVtFMgsUUN/lkYzlUJ7L3hvofwUSp3vf391P5KpDZsQDy4dMgWgS8S+3LaUL0dlZ/iQdhty1R2Nj8DluwRp5nib0SX0z+pNFrUVtuOmrxryWHPfXljOeisTEfDlkKZJ/Dp0pw7XNHWHR+8kmsVN61QWfLppnpQPgcQTbBoLPAiZb1vefFgWOPpr6NDPwRiKE9fA/Hw3nIk4IQTSlPYH9hARx9lZz5AhGa+Q6J9owJ6reUSqaPfYwD5SsqjWOQ7p/Xo9+jK8eYh1sm3wfhBGD77F13JlNvMFX4KBoEBDKU
 fHMFHc1Q
 uKA6Gr55m5uIEtxSPxUT/FAigVCI+NoVFv/7463FMBmnmj8Qb1dKKYj3FEkx47jV+TiuEl29B+K7YpT9EDP4DpX7YPmLnOsfT36zEAEjTX1e+wvB63KL1Sjfgm+aXrHDc53iq9XS7NgMjdrwzEWnjdlpb43XzUPnDsNsFzxR3zq8omUo8I2Xm+xWqnsKC8TfhnuuMXBeYDFC9m6XZx9KjficlNdIpdwG/dUAcIGfFWuz5lPS+IwXyvxuMYjKI7b/LVMvSo9DsfRKOwVOYeHjruNYAi/6sAyoXpVbPSzqetWhbvRzKVOtRkqSQe3L6D0GTNPB6HcLnzX0hSaaLoRVnEvo/PARmNnkZxHOaaWX3nvF7jCJ1yI3OvgiN8i/G9wcD3cgwf0fPSD+4Dp0xmY05UgzhNYrCBDu4Sptj3wHTu/Iv31ULQk4FYYTim92X2FSRuAdUWW6PTh3tRDsRq0kFjZzPLjc7UBH9YtxF2sbwTmUEDEUUKqxAy0FIJw6prW6o8YC9GoLBvoT/cEgAwydQnqCag2mvfhEqcF5rNbOBpGAdXlnnwICdyAuJyQMiwVWNm/+nlf9kZHVKwa49bzUikP7XGbN5bJmE89SrrvWeeBocCt0IyQB76P1R7IKYbS1yHpJ+F5tgTatPVS60uBC5AZFq9NfFSebI92adhswoxZn5X+R1AaFYbskl5wwOSn8sx4SYFoGzAISlRSG90a4GR47yanbuRZI/wvFmj/AhftT2Vy3aujPHjTQrUEqFDgNDGj/5LaTjWUcfujCqN5iKOgtpwsNDg4F+V3lzsrU/RDKbboHpX2w6MVGu2rtmu8C7QlbALf4kSZfEjjUqO+7YeTIhZ6MsVI+BIQjsYUN1jt7jGrluH3/AA9NgKTGr27CoJNDm6YEN4+SPF8hy3woY3UgEs2yVGKolKCrw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Free buddy pages are excluded from the hibernation image, but the struct
page entries containing their PG_reported flags are saved.  If
PG_reported is set, then after resume, page reporting will never report
these pages. But this is wrong: the restore kernel may have written to
these free pages while loading the image. So if we don't re-report,
the host will not know these are free.

Clear the flag on save.

Fixes: 36e66c554b5c ("mm: introduce Reported pages")
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Dan Williams <dan.j.williams@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>
Cc: David Hildenbrand <david@redhat.com>
Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: Luiz Capitulino <lcapitulino@redhat.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Nitesh Narayan Lal <nitesh@redhat.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Pankaj Gupta <pagupta@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Wei Wang <wei.w.wang@intel.com>
Cc: Yang Zhang <yang.zhang.wz@gmail.com>
Cc: wei qi <weiqi4@huawei.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
---
 kernel/power/snapshot.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2eb..2b32d882da5c4 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
 		list_for_each_entry(page, free_list, buddy_list) {
 			unsigned long i;
 
+			/*
+			 * Free page contents are not preserved across hibernation.
+			 */
+			ClearPageReported(page);
+
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
 				if (!--page_count) {
-- 
MST


