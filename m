Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D0D8606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LwGG0T9p
Received: by kanga.kvack.org (Postfix)
	id 36B9D6B05BB; Mon, 14 Dec 2026 09:03:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F5D06B05BC; Mon, 14 Dec 2026 09:03:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BDC16B05BD; Mon, 14 Dec 2026 09:03:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D35626B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:20 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4A75412057B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:20 +0000 (UTC)
X-FDA: 85542755760.24.E6DB73C
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf17.hostedemail.com (Postfix) with ESMTP id DDDF840015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:17 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LwGG0T9p;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf17.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797256998;
	b=lsxVo3j/SvdxjsZUfmYI9luMMgv6JK6X190dcawkeN5LQBIRd9CnQdjnI0FmbF1wFGygL6
	eGH0nYrfS2Ja/2A0TXOEyJNVi977KinoyCFYcdWpqVXiLBoqgf4YZz/fFidhHbEOibrKrB
	44cN0/01nKFecwn6ARsdk696FPxgHpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797256998;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
	b=wRqFTLS5nsZvdHY5fIY7GBT8aRZrrlihSlB2/fzAyQLM7M7at0l7eWQ19WGtCJ9hZAud0V
	zZ4d7IDeoh/TzvwusCeXZs21+kaZq1TiPg2jaU82X49Q08RstCTDGy9Fb7Kuvx62oYhqOv
	JtMCJF58ZqEuOExcHWtQedbhpEwBJ58=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LwGG0T9p;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf17.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
	b=LwGG0T9pbuYAO2NJqlioHyWPYy2cksnsd7wF59o+rgijxCorU4tGqXW5JETHuk8X/weviF
	70l00LTgco3UAXOZJRWIfAlnI1Hha1GGS3I3SeZ5G+WgqwGaS6rKdvL13kqRYXe5Ep/JGo
	2ABAeByj3eqw9SS9nIwCQtzpiMz6elA=
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-651-AOrIZ5ZVOTSu_1mMnuZJ9w-1; Mon, 14 Dec 2026 14:03:15 +0000
X-MC-Unique: AOrIZ5ZVOTSu_1mMnuZJ9w-1
X-Mimecast-MFC-AGG-ID: AOrIZ5ZVOTSu_1mMnuZJ9w_1797256994
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3afee43bd48so7126291fa.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:03:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256994; x=1797861794;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
        b=sZz9FLev0PbWMKwAxU3vxJIxDFFZp0G+YlvvoATWBD+rbMK8q9ZN88LF7vOIfNU3FL
         /99ksD4xs/ZWGbavo3YGKX0ofdI+B6acyvBUJ5jwkdn6v+ymqE4oPQ3BfF0bpDkV1dY5
         ej2sIlT+iiD2AdFDlnkT6oni9nBBwfB/HHFUnXm7CPxtscX+RSJiC7IUDSzfWxzJX5Dp
         9NE11+V7WoppeJDA8Bykatt5tWUbFT1oxlmAoqFsOolHhu0VAtRYOu2+bfRhPvZufZ+d
         K1ngt8b5PF02HnDpI09ac3B//E11sY+AesqLapxqmtYyQsGJUgOw7s5ai4bs2RLgbNkB
         lmAg==
X-Forwarded-Encrypted: i=1; AL+hErEbStFPyQFK92/GgAEsjQ7koT4lHxLwauG1RY5Y2nCdyWW3iV9sVdHDOAyquO44lgkR7IdGI3dqTQ==@kvack.org
X-Gm-Message-State: AB4q+uG6Ro4i4J/3DraOAT47pY0OsZCD3eZCUaNIqLVEoZOGrh4qFf5V
	veAggvtmqjKdKaddSVd1+GEzqTngIx5qHgmLvq9wl09eQnlYZtvgM8V8er6ei3QWbYpcDSL2i0x
	OOW45/fKZuG64NRA82m1e9+a5Twot28bChx7h9C9FHWSdSptFilHj
X-Gm-Gg: AZFdTZe87nmshGaMWfeS0rP9WxEd+fS+a/qB9evX4nazRv2F0OuhGlSzH6uAP4JMfCN
	1VkVwYHfDZQv+vj2Uz8O/ybbdINgYGcAOIZdVFTaHVgnTq609Zk/VTPXiQxBuYdkjqx7O/ZAhAV
	Q9yW2g7Ta7h2D7VpeYu9lURSZcvOTu+umbsKDykAafZNzayjohupUeJV9YVp0fG13696Z1/smd1
	jHw4S+ETUWaAF3CAGpXeMtGry8GDVSAfd6UOefeop6uEO1npyVtTPM9NJCbWRkqxtdwaheahdZf
	OLKeUxSzODOZUMDeV87yDOMK9q9dYsKpddAcW6t5w5P0qztCd1hx9una6wuWc/PWoVw7NTuMaZq
	/hzZZy/QXkhonr2zeSuC3KRQmCET7VqEDDvTgfK5efA==
X-Received: by 2002:a05:6512:2381:b0:5bf:a12b:9ba8 with SMTP id 2adb3069b0e04-5c515f7a6femr1536192e87.65.1797256993332;
        Mon, 14 Dec 2026 06:03:13 -0800 (PST)
X-Received: by 2002:a05:6512:2381:b0:5bf:a12b:9ba8 with SMTP id 2adb3069b0e04-5c515f7a6femr1536111e87.65.1797256992654;
        Mon, 14 Dec 2026 06:03:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10739672f8f.51.2026.12.14.06.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:10 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:07 -0500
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
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>
Subject: [PATCH v12 07/11] mm: skip zeroing in vma_alloc_anon_folio_pmd for
 pre-zeroed pages
Message-ID: <585f6e40fa3b9478f8c768da9bc11ce2242bdf84.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gSucN8j-6o3q5pqgouqugwbcgNAzkdGIWW8cMryco3s_1797256994
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DDDF840015
X-Stat-Signature: ktwieog4uzp9yo7k5db7p8py8w4r9uza
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797256997-501170
X-HE-Meta: U2FsdGVkX18eejslHPzgzLn5eShpGYJW42tgxKi47kbyOHlw+V4WG75ho5KK2fQ0kyjN4uqwhdcj7otaUESBhtVuBdTQn96I0zC0hvJ8gzMaxmpDFFBgONyo4S4ib+7i6Y3HHvkm/9b/H+IK4AvW4Vf2A/L9z50QwdpgZg65GReFt+E25gCJMRdIt74//cSZnWANZ80c6qPDaZLG7k1NIxa7es2s4W3vjVqVcXIEAiP5CA+3nDf/0I41owMWf+g0W4rxU6FmtNzr01grxyOaTuDILZqjohuHe6cD0pViFG5VVaIa+1oxYifXcpt+e5ZWBoszEznfutUF2vuroa+r2hmDvU+3n962pyCt8ssRtM38K7yXcAefoNjpPzhHqjcjDTppu5WA5x7iC2k8Cj/JMlNUdnymtbAPi573O644XjHbNkUvskrvwYcrm9d7flLhDSFMscZNyCJJ89WbjIGhwnogdMJFz+UkdX81a7AuKDRyIRLvMhJYdDkYaC+G2JlFzvXbdNLbTD/ZLT0ag8CyVPBTI6acpT/zAGOL5wVi41GT+doelL8+jQjlBbRg5bS50DRBPfRqOTzZRKMyp+VXdZy0m+/e606zkwi0FhRFkKrJ7UDaM2SXWa7zqlfRqAW/HvFRFwlLU8EFdOYHlHPIjOhH0B0T/tI0Z8eCd2hflFM6KYnuZl517my7Y8y871R6E8HgTOtU48x7hRI/EinCX/Go6Rwli7l3a89xWeaKPDikfNItaYzIELtj2ZUXGs598Q9MgT+wVzYMMlthLrtAjywJ/X4siZPKH4/XGULqpmpAeTtR5Ew28irw7V4BimSdSRMaTX31ndWA0cviPEyJRX1ZQkIw9aN8XGbt0K3aHCyhHkTEU0jdnpaFoHsZRD57IBjpkVNzoco/in07fVSwh1fxmm1kUOQGYSiXNvH3p3SIEQCzpvnFyJau1Aj6rzUikoaEAz43LojxHSdm9uI
 whUO70Ry
 mvaGEpNhZz/hr8QdRH13DgT1PgkvrFZ18kmKxeGPMXFWqxyIY+PCqvZvaq5IIxuvXcjgpHGZTakIPRLvsNRYd3Ad26ShL7x5LYsMOhBx9YHAugtPevrtdUIE1c90d3nwrOsZxl/Sx1UbK4gtjhGWTlM213CSB0n1mreDGBLPXhoeyZIcrqAbgYmOtOcEoRAURdFPWOmqyCDlyvpoUIMXZvDIEV9PzyS+ZFfnng6atlJ37Jrrk0QpjbDeeP8S2XEHoVhij3SiT3QpgZCr0Td89bZ6fhhqg+CAfJNVV1JGI8HRdw8P/7juW5UTuPmBtizDyGOty/fsyN4tfp9YczmQ+yx+Xd19RVzNTuZM02OQzEBBSJ0GXji8526GIMOOTCLa8wDhUSqc7qZCyttkUHf42lU69KrXRi4kl/dX7J7ttxexPqJCVdpMptCxGSMWkYpuSu+Oo1vwlDVPsAzppCscoJzg/ztL2ZjB+ejEZx0JHNDQs3ecA8Lxmi2MLfQpi4JQMrLa0265Pykibcn1jD7uRaB0OQ3wXB7NyRwQZWVUC5r1cCzc0iQ74F6IyF/UY5ZWvQdDDorYKEneuOLnfa8kG+d2hBRdLxRnP9Biy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Initialize newly allocated anonymous PMD folios through folio_init_user(),
to skip initialization of PG_zeroed pages.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 mm/huge_memory.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index bd44d58e86845..076494e174c28 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1375,17 +1375,10 @@ static struct folio *vma_alloc_anon_folio_pmd(struct vm_area_struct *vma,
 
 	folio_throttle_swaprate(folio, gfp);
 
-       /*
-	* When a folio is not zeroed during allocation (__GFP_ZERO not used)
-	* or user folios require special handling, folio_zero_user() is used to
-	* make sure that the page corresponding to the faulting address will be
-	* hot in the cache after zeroing.
-	*/
-	if (user_alloc_needs_zeroing())
-		folio_zero_user(folio, addr);
+	folio_init_user(folio, addr);
 	/*
 	 * The memory barrier inside __folio_mark_uptodate makes sure that
-	 * folio_zero_user writes become visible before the set_pmd_at()
+	 * folio initialization becomes visible before the set_pmd_at()
 	 * write.
 	 */
 	__folio_mark_uptodate(folio);
-- 
MST


