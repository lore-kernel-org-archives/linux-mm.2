Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F15E606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qXbu1+jW
Received: by kanga.kvack.org (Postfix)
	id D212C6B05E5; Mon, 21 Dec 2026 22:18:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF8BE6B05E6; Mon, 21 Dec 2026 22:18:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C35AF6B05E7; Mon, 21 Dec 2026 22:18:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7A2B86B05E5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:33 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9C525C0471
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:28 +0000 (UTC)
X-FDA: 85570161096.10.6894921
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf08.hostedemail.com (Postfix) with ESMTP id 2C214160009
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=qXbu1+jW;
	spf=pass (imf08.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909507;
	b=r/ip8Ii/17ZYc9MAgKGk6EUOd5vP3h8QsHlYW3FzL+1uvEH1f5Lg71GKPBUQO3f0MkSimr
	NA5uC+sDrXV4DOlvhRUvZJJKm4Yz5kuC2bfIaRWU4oAToYc1WGuz8qNWhpLGNreHkPaz12
	CBEIeJR5ItnCaI/gMgMPdo9jrKnksZA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909507;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vt0N/Zt3IRn7VO4BKWFlZVAR+V+A8FiLPGVIhDDuD9g=;
	b=izWC7N28a+MTN+9Jk+5chrClN0UQO93zBmAZKq+8z8YAdH1U4b02ZmzKTxeW7MTsK5yj2y
	ipUypyb/D7jSTgy8zbeGTLhg1hEB+8bGIDHKM5W6EjSmU/vWUgu5BSTm4QsyqRzKqY1Gyc
	Ci2hOTB5NP1WvZ3L3UGvwxIpalG6eJ4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=qXbu1+jW;
	spf=pass (imf08.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=vt0N/Zt3IRn7VO4BKWFlZVAR+V+A8FiLPGVIhDDuD9g=; b=qXbu1+jWS7jis9MjUe8WE+bhby
	7aOUTWw2x5dltYhf3Ep4Tm92jPf6QpjXT4t2EVxFSK1q2oMZkfJnc3A3upbBhTRuqjydoINRFl6LJ
	oBIbepJozp1nNdJvjIPS7uPjaVTJXKvwhRt1g8xJc6AOkDBL/7RetgE5unggYN0Q1kr2LrqQ+c1Il
	MEmD/ZYxd0GDt3UDY1H8iPn4svXVGjJFW7mPeuB0WbxQLQfOPgeBOjnPE986Yphp684s4+jcDbxJm
	RFantLEQnDWSn/pHKpWHJt0NjTU5KP6T5EApkTD+Pd20PHbjcxD5LjPiao/XT14tlgMoNrSZgjtdh
	6n6oTxbw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOQ-00000009Yq0-0OBq;
	Tue, 22 Dec 2026 03:18:26 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>
Subject: [PATCH 43/45] mm: use vma_lookup() in lock_vma_under_rcu()
Date: Mon, 21 Dec 2026 22:16:35 -0500
Message-ID: <20261222031645.121343-44-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: a5iry8gni4o37hbfif7ez4agd17iokgc
X-Rspam-User:
X-Rspamd-Queue-Id: 2C214160009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909507-989740
X-HE-Meta: U2FsdGVkX18nDOpVXlidodLMjnjwCOeBx+sKVNOCmmhdoN8yUwPfBUeIcan+RUFK7oCB/R5O2IAJPfNlD3ue05hfpOx6uG4Khtr/huxnDw56AohqBAkA8riTzEveq1wKmaWvX8FuQvj68R+MrLTamL1kZ5AGQiqOCaos5KlowO87aEdJ+ajJM6c+DivIlAh0eKnoT1yxZ6QwNCFefpq9NWFh3tvthvEKnjJxgXE2j71vOFK+nWa7rctprIRxFw2PZDYqbo1Qpwywsr2T0EGDAwu6rXIsjQ+mNdO7eNv+UDbkYz0UQTQaZXT2C3ITYj+lAy2hmIT/tOU9+N0KqQUIrdsux3nn/A13oRmuGFAc4qQMBp5IHRviRK8wDhe3KRo/u4ODIdthJY3y5hFZdaIe86Ujdg13/r1xZhm+4/puk0QjYhQKq+StmRaGIjyUwK+UgsUgMgR+/D2wmoblQ7rOMIZM6iAA7vNwSGdG+rHnoLSmRalufmnOVvamhpJxiSsONL0oyLjSYbEXODSmszao1auQ99KP9Dr9Cfy5lK80JrWrz/W/nee/CDEpLK3FzgFL7y5tR0FUpzc2dgW8qTB8oxLQg24lXyOq8CcnzzeQ6Qu9btOs+yxhyAlM1qhxt78k5hMA7T/phC0lMEn7KguquxBAzPkH5Bkho1SsyGHodd6h8XO9+TOQVYjOoJx6j5QUuN+ATmgti6y7V+ZwlMfj3wykWT7r2MZKHZDrkC+h0c59gEcJG5Pfp9FGSToiOiIwD8x3OyqZD1Q9iqxGIrEjWtbVoVrHo1F1UkvjfMmulqPt4LacEAsSegXHfmNya49P5uO0tNVeJvf1xbLSK+dOEdxyxvjHM1Yq4fM8iWldaUv/UtgDb2cbhUBWYgVDQqj+H1ZY8IGKMPEHfKvHDlId/XSi9OVXePihogMtXRzSDQi6yV9fV4aE3c8gEEVFM7oa1ILrq11MYydLwlD2KtU
 cMwe2ICF
 bIkXy5xMv/BECNpYOYxS2UWoorl61ExBkpaFHQkXec3piouML5mSmlUPKlrP+jYgtWMNZcgZc/jopBuruynjEG2FD02bacNkWoXCfcW/2pQWWDNdzRVlLbvbJksOF7eeqmKOe/wqNuSOinYxoGrCeZpSzv9bMkz5Od832A4gZwTBd/rbfsSSOqNWLXJghykTRAHE7Xn/v0HBlsdwLHlnfeyLHJRezbRLejTT/0uY05mPMuQqCwxZgUoxTAZ7V0jtb01R2YS0w1wM+xxsv4l1lPiLKvOM2uwi/2kHKjMzoGqY4/tw1+8Axe7Cn1JjIao0JRhVqZafjrTiJOhGpUacIyZYQDv/wPGEsLdroN0qt8pzQeFYuYvS5N8k4S6n0ba/ITYEPTTM47hhG4mTgvTOgk48TmDToUaJdtz72KRMv6z2dqWlurI+LWPHQZ5RntL6tp3s9JQ5yOtPc2J1sxVZIzAXZ3BMcKyFPvULPIFupSI/vNRu5khm3Ftw1eK88X1W8O5o9y6C/M021Ss5OOt5ZCJNlWyHqRIhwYzwr7zHROWTFthhKFFXO7+fHbn3NJviCyCAH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lock_vma_under_rcu() set up a local MA_STATE and called mas_walk() even
though it only needs the VMA pointer.  Use vma_lookup() so it takes the
lighter mtree_load() path without maintaining a maple state.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 mm/mmap_lock.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index cadd85b304eaa..f989c5aa49dd2 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -322,14 +322,13 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 					  unsigned long address)
 {
-	MA_STATE(mas, &mm->mm_mt, address, address);
 	struct vm_area_struct *vma;
 
 	if (!IS_ENABLED(CONFIG_MMU))
 		return NULL;
 retry:
 	rcu_read_lock();
-	vma = mas_walk(&mas);
+	vma = vma_lookup(mm, address);
 	if (!vma) {
 		rcu_read_unlock();
 		goto inval;
@@ -341,7 +340,6 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 		if (PTR_ERR(vma) == -EAGAIN) {
 			count_vm_vma_lock_event(VMA_LOCK_MISS);
 			/* The area was replaced with another one */
-			mas_set(&mas, address);
 			goto retry;
 		}
 
-- 
2.47.3


