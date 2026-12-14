Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36484606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pq1CpMhQ
Received: by kanga.kvack.org (Postfix)
	id D30586B05BC; Mon, 14 Dec 2026 09:03:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D07BD6B05BD; Mon, 14 Dec 2026 09:03:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C1D776B05BE; Mon, 14 Dec 2026 09:03:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5388C6B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:26 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C4A6DC03AF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:25 +0000 (UTC)
X-FDA: 85542755970.21.61EDE2A
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4F94C40009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:23 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Pq1CpMhQ;
	spf=pass (imf12.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797257003;
	b=cwb4ppTfn0Z2SoOX3xKVfwF18jAoCYHOYfTW3l+XYpFt49vZEout6QLA/cfFpRlJ/iQfee
	ItWdaXISirPWNhYfFzMMMR2J1ljyJRHwetfKatHvCptNZB74Xdb/a3oSzSJXyrTIdpO2eh
	JcVjm5ozMagJ7VmT2rS96gv/5wGfTJs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797257003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
	b=OlNIHYJCkNNhJuNlMDUHbeguIXLa6flaxG3HFTtkLcm8B2n7VSAccoEd9kZ1PhtNn6V3/6
	vilbqfbEHQBof5T082jfxLYHHhCLaLMw5vi+Qxk3OFIRjjFf720GJE4ZusV3TjOBAZ3ZzN
	HYz9RlwruaW6Ua46oo9tQOI9AgtPuhc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Pq1CpMhQ;
	spf=pass (imf12.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257002;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
	b=Pq1CpMhQak1SVjEANI4kHFwacC7SceG/jv+OsC1HI+Z3u2brMgGVBJu76IwJxQFbNHycfs
	GlZ/C773CZi9uHdbOOF58yAvYfdhmamtoRPBYTLAyi7RmmDoFWyN8v5Z3P8ftRGw9FP8kn
	OIdlBzasL5RPbrp+AEVDwIqcO9Z9kxk=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-gYuDd3tbPim4OASb7NQF1A-1; Mon, 14 Dec 2026 14:03:19 +0000
X-MC-Unique: gYuDd3tbPim4OASb7NQF1A-1
X-Mimecast-MFC-AGG-ID: gYuDd3tbPim4OASb7NQF1A_1797256998
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c514c051a65so9138366b.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:03:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256998; x=1797861798;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
        b=dO11pJIWz1a6C5jba2Mhi+zhqxWSyJ5AS+KCpfaPHhAufqZgU2Ink9ZeUHC05ToFmC
         XdGdk+FO+gTsLWQicTaPJt+mNlElp4N0mny4Tndb/1nzrVIzot10916WPOl07uVrqGpb
         XhrCt9BrY4/o24fMOSo2YEyc3d9OIi9ItSM/Sb4uvrVJDrbnZ9FwdKppnOPVfcdmlDBR
         DSbG+VQRu1Tzt7hRYjrRDQwadPfHncum9EavksHuwrGjuJjYxiez9rlBuSdvKjpRQ3AU
         0W9E9suZSiVEF/zdKHyVkIIdKomY77V28C804mGPRTdBFa4THZ7CUhzZqaIyt8A6QiD7
         1WxA==
X-Forwarded-Encrypted: i=1; AL+hErECGpPJxY+b+SqELi87O7hJlJGjUWV/R9ChLZUjoQVgSSEkX0pPQMLkMGS6btw0vJ9G6RuggXeqcw==@kvack.org
X-Gm-Message-State: APuU4Z/2h/+qeQ19lC13TgwmQCaQUdRU/FVzUmv0sl41SzYnvFvPqf+C
	G72qBw+AfjJZjqIjWEYeHTLYFmdXNowDlZ/HbXVU7u/rL3/HexHPwUBe4WZDDd5neumZwruqyjV
	2t/pUYSO4/QicS9GgD8IYINu0IyWaUvwGHRIiUuP86wtR5sm27O2L
X-Gm-Gg: AZFdTZe/+2nNSsZ6pIzJIPSwIw8Co+82MInbfBEP/lJqpNBqn28PCrqzjYmlSXCv/0n
	p/fV/eS/OwTvEi8IqsVjmYdH3IfaTk9mGqs+LrMrPdKubiGc0vQYNCb0lrtHzyoAKWLk92z/2YF
	Av5lIKh/wypg4w+TbgesfSQULnewgpT+7a1t3jUtuqh+Sx3SCWm4bBUangzm83Rzp8+d7DCUDg4
	Yg4OiOg3XhvoUR2OVL/SqBp/NNxK4f7kUHc2bc2fJ6CmuStsutmhYoTU1XqtZOcGqm5cD1tNDgA
	iBkzps2bBBEjHnAJqz8OTFl0aNpOZbfNu3fj3bMO9Rn4VNeu1pzia8JCtByXeaBlXtz1eS1lhDu
	L0ujMXNjYkyhpGl0YyymnW+n0Z9INiE9nZOTZws0skw==
X-Received: by 2002:a17:906:794c:b0:c55:4521:a8b0 with SMTP id a640c23a62f3a-c55eddd2ee0mr438440666b.28.1797256997743;
        Mon, 14 Dec 2026 06:03:17 -0800 (PST)
X-Received: by 2002:a17:906:794c:b0:c55:4521:a8b0 with SMTP id a640c23a62f3a-c55eddd2ee0mr438429166b.28.1797256996758;
        Mon, 14 Dec 2026 06:03:16 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10740098f8f.51.2026.12.14.06.03.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:15 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:12 -0500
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
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 08/11] mm: skip zeroing of pre-zeroed order-0 user pages
Message-ID: <8a4ad7440213786e2423c84f655b969233d9954f.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gD53neLE6o2ZLL2nrsbukL-uBDFOpCaVRYRNk-yZ0Tk_1797256998
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: 1x8pkbgwu61k6ozskk5m1156r73kphhw
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4F94C40009
X-Rspamd-Server: rspam01
X-HE-Tag: 1797257003-578256
X-HE-Meta: U2FsdGVkX19Z/GnuJ8NTOR2vpE4eUrN2fAFXc2NsXAWhEdmnADIMDSVvVw6RM9Y1YbowUhbRW5U3mA66IG/MjTvkUicxV38yhxbzGHZJ4YkdtD/VZAiBWQNnwzvtlQHXqbSFoOY8HVKCgsnhBlBfNUStbXZbcGk8nIiuO0JbVPqMn1H5oY39GEcd1OPGmMKZn8jeNTbT3u44+cCCD+pU7Ey9vIatv5srgR3NN2pjciZrrZR5xPmSG1/+CXoRnjkUPZp+quoYOqcseBuok8Hnck/YjgsLH7VZvnTYg3LG1WiOFX6FN1om8CayE3jiseIYUljqojwSTbkV4EWpnNVZ6VkrYkNh4newRMGhwfXpxyc+IX5lOJeAMYqrSvadyDV6/XNbVYS8v7AovffMuULB9v/iWnneTlp88EMFLBjcpFyokSr0MqxqQaIj/4iJdFTM7M9xInd27pTzL0lpYHtEXgfVFGGF0oLgI9Og3jF1lkmp3MphHqIgf7yAQyehRWZDOb2U0tMrpn3NaB0W66/o2pJotGNRytFCZ9FxXKp39OGPL/Mm5LTUCixaRyOo5LbjsySAo5VsXo/cjxSzBdI0yMmh+6yr12vCJSfKxXfIKc4wWRu+ajROB0xg5p902EEvpzSPJ8TYH8DyReg3D1ssyjoQ/iYD8nzy7LbwPce0+kFDAB0efkaXyi0vEodGA/PgkU2qAvqk/0fOTYNqXu/gAeBpQD9XzceBHe9+xG9WadR86d4zUeEjFajnyqj9pTtAxTK42rQivr2zbCG9d8oir0jdbYcN7G1qxkfaA2urgnvDrfpoWPUYD72sqshjiBea66QT/TlYVyRQxptWV0HvlpwtdklarYgHevqMjm0iU5vpBwqPcHI63ggutR9W32nvgi9eqrDY8ydqtiZWnWv3g5POy9LSQTV/1lEKkCjNjcpRJxpXD8SdXGcD22/ZrHP5cvMEErt3xRrpS+nh+jl
 J8I3jDmJ
 959FnuZXEARfTmfwpudYvDpSMYRJN11TzLfEOav0T1+mupsP6zufs8b0AQtvLAQSGc+y6ss4BYXl5aizAR5ca14HZZ89a2zU0n0m7oVZreCq558WuhJctVx1WoI+bs8r+xhrIR7xXIuhhX3L4s9ZrK2TN8TYzrnntqEtJfnxLgxstr8uvSTvgJuFpa48Alj/NlKi693gA5+mQpr2y3C8EJVVc06SW8diF7PNfEESTvqqEy6Xp3R9LYXDQwnXRLPfHrZMRmejiPzXQzK7lR+SxBvFZCU7QUioN/e+JHzkbQ1rXqCSNU6z1Ucser85brV0fDhn0ZdiAm8m9aMqxSs6gIW2N9K+DuX6XmKNUiX6+nNePDjl+Qss82VDXb4LKtyZh5VssgujtuZdA/iGDz+M05G0Z6Gva+5iukILhhF5wPulNRm6rLl6+mN39xn2ais7ijPQle7pkN/QwWw37vZ1RcdykBBfSKVqskDmPSMsXsGwfZ4YutQEohVq00qKlluc1FjiDoR2RcdSMO0yinbG1CfyDbtjNbZGz+m/Cgel+XYC8emEK1FgAgtM1HQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Skip initialization for order-0 PG_zeroed folios.

For the generic vma_alloc_zeroed_movable_folio(), skip clearing known-zero
contents and unpoison KMSAN metadata.

On x86, vma_alloc_zeroed_movable_folio() requests __GFP_ZERO, so check
PageZeroed() in post_alloc_hook() to cover that.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 include/linux/highmem.h | 8 ++++++--
 mm/page_alloc.c         | 5 ++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index 030917cad9b4b..348e38a50e60e 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -346,8 +346,12 @@ struct folio *vma_alloc_zeroed_movable_folio(struct vm_area_struct *vma,
 	struct folio *folio;
 
 	folio = vma_alloc_folio(GFP_HIGHUSER_MOVABLE, 0, vma, vaddr);
-	if (folio && user_alloc_needs_zeroing())
-		clear_user_highpage(&folio->page, vaddr);
+	if (folio) {
+		if (folio_is_zeroed(folio))
+			kmsan_unpoison_memory(folio_address(folio), PAGE_SIZE);
+		else if (user_alloc_needs_zeroing())
+			clear_user_highpage(&folio->page, vaddr);
+	}
 
 	return folio;
 }
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 681aa8d2939e9..00161d137e39e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1825,8 +1825,11 @@ inline void post_alloc_hook(struct page *page, unsigned int order,
 				gfp_t gfp_flags, unsigned int alloc_flags)
 {
 	const bool zero_tags = gfp_flags & __GFP_ZEROTAGS;
+	/*
+	 * Skip zeroing if already done. Sanitizer handling still needs to happen.
+	 */
 	bool init = !want_init_on_free() && want_init_on_alloc(gfp_flags) &&
-			!should_skip_init(gfp_flags);
+			!should_skip_init(gfp_flags) && !PageZeroed(page);
 	int i;
 
 	set_page_private(page, 0);
-- 
MST


