Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A111B606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E0WS0aRR
Received: by kanga.kvack.org (Postfix)
	id E56736B05E2; Mon, 21 Dec 2026 22:18:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0A0D6B05E1; Mon, 21 Dec 2026 22:18:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD20A6B05E4; Mon, 21 Dec 2026 22:18:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B95BF6B05E1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:28 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 830524178E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:26 +0000 (UTC)
X-FDA: 85570161012.21.2B30EE4
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf21.hostedemail.com (Postfix) with ESMTP id 036D91C0016
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:24 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=E0WS0aRR;
	spf=pass (imf21.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909505;
	b=uGn2lCFvNY6PWWwG+stjkKqtIqMZnGf0RzrTyUOlcI7xNWB2Jkvsdh4TnhpLeV934b62gw
	GRSvuJdGk2mSnTEccVBJA15v09iy8eA5GD7vtnEtlu80KNU6WLinNwJelYb+2M+nHM2bcO
	0XRHnn+TZV5jgHrkY241OkXQDYLo4Lk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909505;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mTYrFAes1Hod47V2otHPavKHygxSjVZtSNUdpKdhCaY=;
	b=mKE1QyzHmG7eEV8OTKNIarblQoVtwyRq5laYlYkFUAOVpckGCPenORn5FNgefYef2y9pa1
	UaLx3JJDpx8LRKf9HE13cfi7u51NeTChXX9Y7+pgWpHA5Zqlq5OKzLMB+Y1KIgbO7PMwvE
	2Y6bFW6Y/M1Q0VUagreM3iY45dQkpmA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=E0WS0aRR;
	spf=pass (imf21.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=mTYrFAes1Hod47V2otHPavKHygxSjVZtSNUdpKdhCaY=; b=E0WS0aRRStBTUG2Xv4WCDOk9Y7
	FduasxFJYhYV6W+qH8SLKeUEkd3sOQq3314svWBYcFJI1J1nOkYJOlVGIto73tNvjN/WngC9HBp6E
	myv3b6Tu6bIQlmJNK2kIfVTw88bhOzMexHF3POGW8cw/0HHoqCHtg3aPNSnz4wgrkKXowWE2MEYFh
	slYT31twuNwdoyYMLGPHb+QC79Ol1TbsM6KWdEfBysiddEs4ToeE49ruFVz7JcF9JOj0UT0ockDGj
	cW7BFyy8CZFHexGVaMzAymprVaXJskUwZ33hX4Dm002nmvJrcn+tcDKSU9n3ZZJDizXZw1gRnMrNi
	o1pwAMSw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqON-00000009Yot-3ppT;
	Tue, 22 Dec 2026 03:18:24 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH 42/45] mm: use mas_replace_entry() in vma_iter_bulk_store()
Date: Mon, 21 Dec 2026 22:16:34 -0500
Message-ID: <20261222031645.121343-43-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 036D91C0016
X-Rspam-User:
X-Stat-Signature: zj4p55xb17pjp5w4kn86u4jq3x9yxg5n
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909504-66654
X-HE-Meta: U2FsdGVkX18CEIiZMgh9BseqlR3Nvr4O5BrI1zqJmGh+pdACQZ4oV2HvNX/RKMIL1w0eRdHgf03d06fp1sSrCVxcYmOnuJZTIzc/kHAikcR0wfrY7J3VkxLBGleI0UxmWZ1UvPdNWVrUCXaBIa5cEMwx116sJZqeBQTkLBnTJ7fkba2tAOpon0ATlt8QfpZ8VFYKP94Pv/zfz3c6pqECSvfk4ymw6G/g1odlY58oKAIqEAAqcNlvQioYsAsqLUnRoxaUGwpE1NMUa70EinlwVnWRJhdxk6zHR5fg9K5v8inFZXs90k/iKN8vzRguVSUarYlQNe2F0VTw18A9sDWMuku4KT15KkjOfLZ9SxQmIxX0nz0XksAxZrTz79EgomX/FA0yhf5ceCNlEZexPYRDMdAMqd1yHky0xEsMA8QV5EMoyu1B+PDIHA4FXkCMfuGZDcmKedUqKc+uJ44iLpMZdUnRxQau5ET+Myl0AwNu7N3VbJv6Sw0BsuwglmqEHcQPGSDHEv+chJ4VWEOKH+fNuDx4E6eDWNwqs+CuzgFJ9z/Cn/GoQalLX04YMqoeeTFc1ZettMzWXsTRImd9PLXKH7x5sAxSbI0LGXx9vD3vHx01VSd9ovdYHOBKgwq2bG1qE2+zH9hJ2eKvd5slCJrdgUHJELPoiv08DXHEWFaGo2V9Q5fo8Ue3rxckyE0jETTKsm5kZeCCDQ36pgBE2ronJghgAG9g1Zcd7cCHCsQOY8JKEX9wmnOFZNxz2uf8ZSf5b3H2BbRGuEhFuTNDmTi9Uvsm+PLWnQ6Mrt3QBgSR0UpFqEsovbdI/bjE+Fc4ScWTbX/KvlIBoN2xZOy/6tAxLwp9/HuGW79Odfwm9lS7LUxlUc/cZvNCyjjdEcGFq+Go64ktazVn/XmljBvKJ5FPZtNf6SNuYH7GsycgPdqtiI8LjS80U4GXPuFxEbKbXBn6pLVLbW3vlJCGNEvhHAY
 F5fb9IEJ
 eZr0kkB/61QtXWl9R96IcBMQi6J4NvxFFvgWNcEsXzUcXbcdT7PcWuIujnJ5gVRqqwWPYXpNa5BEQwq1ABSsuoZOOcma92JBCXjjrlPQKktoNdqy3n1nofFHMGVPdxdpkzWT5+hg1Hhdr9Hbeq+gwJ2g00CABxxnynrwKGqDnyMF+ZCgVAKx/8Fi4pFx+Ps4GCo4iSrE/G6VlDHVPJEIaC6nPVK3Qi3d8ZzX3OVg64b4uqtDDjdnP2GFgkmFdu4sH6JxPy1JUe+UBatkahZidM28dLVyHROJDfmESNJSFxlZl3MKDiymepGDntp5389Schxd+FsuvwNVSaDjDRfrXBzWpX1gK3TR+n96H7c02l8sx8L4hpPJOSHbYNCyLBClrnT9JCn4+sy3UTtaiXpFe8hXd3l+i3OjRH5eV53OGlfBhMXOVP8UIoMl3cQPXzwey+vnBMqdXC1S6kgoYUkJp9xgFxCyT9urOynQgEhBSo2nn2s1+MbSqanz7ijwUFkzRzNB42ZEfeP7IFF5TWoAE15ewwtU9DK9NsZUaEvi0WEXCT0G/vn2oIZnnOlG1iFr/HFgk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dup_mmap() is the only caller of vma_iter_bulk_store(), and it always
replaces an already-positioned VMA slot in place.  Call mas_replace_entry()
instead of mas_store(), and invalidate the iterator after erasing a
VM_DONTCOPY VMA.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/mm.h | 12 +++---------
 mm/mmap.c          |  1 +
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 94fe03e968d6a..be20ffbb9cbdf 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1894,17 +1894,11 @@ static inline void vma_iter_free(struct vma_iterator *vmi)
 	mas_destroy(&vmi->mas);
 }
 
-static inline int vma_iter_bulk_store(struct vma_iterator *vmi,
-				      struct vm_area_struct *vma)
+static inline void vma_iter_bulk_store(struct vma_iterator *vmi,
+				       struct vm_area_struct *vma)
 {
-	vmi->mas.index = vma->vm_start;
-	vmi->mas.last = vma->vm_end - 1;
-	mas_store(&vmi->mas, vma);
-	if (unlikely(mas_is_err(&vmi->mas)))
-		return -ENOMEM;
-
+	mas_replace_entry(&vmi->mas, vma);
 	vma_mark_attached(vma);
-	return 0;
 }
 
 static inline void vma_iter_invalidate(struct vma_iterator *vmi)
diff --git a/mm/mmap.c b/mm/mmap.c
index 43e2a1ede9b84..c0c2ebc99cd81 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1749,6 +1749,7 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 			if (retval)
 				goto loop_out;
 
+			vma_iter_invalidate(&vmi);
 			vm_stat_account(mm, mpnt->vm_flags, -vma_pages(mpnt));
 			continue;
 		}
-- 
2.47.3


