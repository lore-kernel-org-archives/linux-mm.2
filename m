Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A410606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKSC2u1l
Received: by kanga.kvack.org (Postfix)
	id 709BB6B05B6; Fri,  4 Dec 2026 22:40:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E0B96B05DC; Fri,  4 Dec 2026 22:40:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D0236B05DD; Fri,  4 Dec 2026 22:40:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2CF426B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:40:33 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AB823160221
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:40:32 +0000 (UTC)
X-FDA: 85508527104.11.9DACB92
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	by imf24.hostedemail.com (Postfix) with ESMTP id D247A18000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:40:30 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aKSC2u1l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.43 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796442030;
	b=HhXFH9OzZpLT92afk8YGo9CSOKwGujvOzSxDZEpE8pIcdaffcLaoe+BP4y42G5n6kazlcD
	wSTBCoEaU2bJNzmslp2rJu7qkmHWbARfntgPtOALzbFYyEI84PNgLLvG/pr0dD71m3Bpq3
	cwhlLuzVzk5vLcm8ovE80CGZ7G79bwc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796442030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PYRw6iS+2X5CJ0LVnygvmyqITKQyySdL6W8ilNONRHg=;
	b=OOk5AwvXLh9/EfUE5YcbxbFaKg/Yz14Fa2wTzuccIz0CSK2xND7E57EGBssVTSXo47RYE7
	VVzFvab56rp2rn+UxnMFdR51jNk6Es4eLUzif//pMZJ5nmkcMhAfkDnQOSbHWkjFHVV1cY
	1MVb92n6RCaH/EygXQbjdYBFcsHnOPA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aKSC2u1l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.43 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b413f6dda6so213429a91.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442030; x=1797046830; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYRw6iS+2X5CJ0LVnygvmyqITKQyySdL6W8ilNONRHg=;
        b=aKSC2u1lOs77/hXcKepq/vMWf/VQzqxNwJ7/xBgUinRwax2haXh7tTfqK1vaVb1hs1
         DTgYTe+EifwQBm30PXYmzA+fu3Ft6FGeOfsrF9YOVboc4oRgUN++GGFrb5EquDdCilYf
         aCtBm7yoQH5HINASbUnXPKLYOjjlcyB+XA8u7+EpozwSd1H9nn5Q1EZzKY7gzJsYS6Y0
         8ELi6QZJnPgOsqxzmTsYFlOqEhm9Jw+PLmTULU4jQeHIveekIIekjNFnetAUpenKf/TL
         NR7Goej6lMRtNN0QG7QZK7CWqHQoeowc63SCR1CHS7ZwCNmRUAQA7e56zoI/UuCbKnxe
         eYlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442030; x=1797046830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYRw6iS+2X5CJ0LVnygvmyqITKQyySdL6W8ilNONRHg=;
        b=kFZZrCzSk3cbdKZHTtiFESSV+SRHjIk1es6xeqNGKN8sBfgLmbla9F5ZG5s7HQB8nT
         f3dxc40ctQT4bdtSZjmImrvwGWrieYZEYJPlCn4nPhTF8IRLl8RNEY2XFE54pyrPfHZx
         14NRdQJ7UlXRpYXCC5RYgqB5b4H5rI+BPkQdw1QTVmiHUUPaT9cIXV0VQELvU1FiQvn9
         PfCFH4j+YMiardVSxlimsVJNPBGVTxT44THkc1Yiy94QILYe8WjEBO+Yb8KYShplrPo2
         ZUvxqXtoSoHbTcYJA587msR6BwKEDqs3IR+wX2VWwuj0jKpKl1M0a7lXJTN5kp2R2/S3
         tDhg==
X-Forwarded-Encrypted: i=1; AL+hErEc3t5OD38EPmPU+OxblUlsDn8h8aa3e6AtVWP/7Pi6CbEeCHSQQdFnAadvj8sghdQKeMcnswhInA==@kvack.org
X-Gm-Message-State: AB4q+uH69wzAn1rKN/srTuqkqIOZIg8NRI09Kpv1McXTrU0EqLIJpoNt
	T6SEHelPDS8ntoXwNGBtrYHCLncpW5Zy6mQO1vTmK/UofhZZj02HYGTU
X-Gm-Gg: AZFdTZcjRDyfBygILFLpci8LCZIIr7I5AHB9fZ15RVQBD+RGwCWHb+Gke45sUthUCqy
	XMNhPqJNFjZ1jUPuticNRjcUx1BJXcihN5vN4Fat7CpLOv+jaq+zcvthR/XejYwVvjCz62L2mTC
	vXNNRMpbbHdlzLQw8SZv3WVpqTxLMMxTftixbPG+zde9oJkKcBmK1lKO/TVVXQXjhsRStnTaMsf
	OaotyuHzvhQoV6aPrZSUGSZ/GAmQoIhyXvO7hC7s/bl01j6KD9RKIlcMcNK/8flRyM1eOddHfOF
	ZE9k3J3lOgBguAgES6WW08pMS8r5R93KCmVLHehAqk7T1wChb4pWPbO4ZNPMpZjfGVCcyDl0ord
	nae5IYnHYopDLU08M6hgytdtufNjBXJI5w1f+LshyNnqGK/xBte1xrluecpUAFRITOqIcvzHz6z
	odQ8iXsKJ1HVtTr6EBDtOelIrWjiAp3cY4zMGFO69+L430jR/FyvMwpcEhG2ZzvJrtI8No4Rg/w
	IvQ3ZyE5JHW/Tw4fd4c7+0T+z5mif0uBLj0ouF+FLIJ1SBjRuXxP/GWAmefsBKM23c2G1u6r3f3
	AmUY4oX5IP1JsFSpRC0bOmx2C53V8gHp534zSIGZGNp27VK8HxvqzEfe7iTb3iQ=
X-Received: by 2002:a17:903:2acd:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f1e7fa89famr22712755ad.0.1796442029648;
        Fri, 04 Dec 2026 19:40:29 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm21423225ad.52.2026.12.04.19.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:40:29 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Jann Horn <jannh@google.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] bpf: use try_lock_next_vma() in the task_vma iterator
Date: Sat,  5 Dec 2026 11:39:51 +0800
Message-Id: <20261205033951.1811578-3-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 33pqruxmp35w6xo7xsxbaj7sofj1owpe
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D247A18000E
X-HE-Tag: 1796442030-775615
X-HE-Meta: U2FsdGVkX1+0yf/BLw+zAzGdI0iyDbJIfIJlvIwqsr+zREqP3FnMp+aKf/og5z8tdOoZ0/MhPCn/wvWIY4maqxkhTeJDeCmts6TT9P2wY/pe0lzl14wPDz14pn1rl1347oX1i9HwQROjKeWMcsuZj1SXPPZ8+QwMPA+Vy1SXpc6ljUUKXk4VICQi75bX49AgVCoAJJWyf/CKkG9fwKTMciwHyt1vuSBDRS3KmvSFzMOmSh2Cmbfucw+k54ddSYsn54bXeUuyWxQmH7sApsRpSMqcPmU8asBYHydEdAMix499sVjMRocDK50bcxjuLN4zp9vp4lQy7aAtwoNDDSYWg94vA8svX5HZ+R4uM89u1VY+Jjta6l3a7+knz6870Gge6aVe/ElvpFRKGPXlIbdRNKAO937AaowocnD0utMl1YQ+czHensqzDfnAlMaY14He4SOYUNQNDPQ7fZ1SthMtlxQ5/v2N5l5BoRNP/mLNa2qz9HczjLNVGh6ziC6o9wDB2Z/OKkD9TmUgOy1YW32V0sLLuVhQ+fE4qybZ5MgcJDx3LyWzTvKhEqEAQNGc2s4Fg/DmEBfEV9np0LGfXpWw+Nh+09/8ES8QqCyBeqAd3upK5L8dRqx24ohZxkARWWodJhsf4uv28dKxnCGF2UPoRlI4zROOvl+GZDodq8W6oDL8YeMagPoT4Ih8lnsJzfzkOEDI99UQjIl0ElyOkx1pwMmQhfq9tpTwF3M5ZL/zwD0H4cTeIw1SdXuqFPph83vYqZzCb9metJlLWwcUOVu+YuKcy7KlAeuHynccwEyH84576p/Tf9JI9NSGrCqCn2/SqIk3Q39pojwUFjpSnZSxSMjziieBF5QIacdwIjFA0Vcn/mAL9m1nEhk4jjJ1rYGcVyNxnwmxz//nma2ixE+YcBUk4+ftLOa1PqWz5DqOFvinOZoRx6w3Y3WjY2DjZXqGDea/KGiZajM1RXjUnfu
 WWAZ29Pk
 nWESk6Kk7nnQ47AkyGBW8zuvIJ7biOkkECa60ZWtNeTSQHSL6UZXwX8FkssWcvqH6NAaoV8NfzkiTsXR/Y/Xwjp7QFSUT8EwADESbM/1XaJsuo5MQl2PK7j8grv8DsXkqzsNkC1RiVMhxhM/zcupKk17VpKjuCqkom+djaRC1frswOSTB5FzpfPe0V5J8+JxA7FMkVCMS39poGuQi27o2VWm5eB/xUyPwLbj6pMvrpYz2hrIbuQC7TsbWBNQuyNWcADjlsXBO0JaMGbrA3ae6E//vPuxTZqkBaUeCLpRhKLN3hID8Jjm7r5RCOHrIUSszmKj+7sRXvIgdLrJDoWG9Mrf75JeCZKzdAEMuJiS9RW6s2jJP1TjFfW13amLuAX5smqIOVzTpuc37CeiDH0lExk5GJDsmCJDadoK/kCBYyPT3fYyD/k2Z+3B+aEca9TkxbRks9F7Q/PXogEqtRkJKB3YqIxEUQH+Sisq//N4dLuN4BWFauNAp31u09JaKPlj5RXA8b8xTyQGOLikOksBtjp07+vhjkI98eW+zRxEkho9qcnRWQNPwgUXBhy6v6VcQUP7QDEQkTiqmsKsRHuD5Ok74HfcZIaTWsv7Z6XuXe3T/Bw+yrYLeny7Ad+KPmlO6DGA+HMACZbmQx+CN1hhNSprEde11UOeptYwBVwtVgrNm/x/xl0BtkC7sCqD8xPQUstYGq411jOJ+mVmUf9X+5OdslykdXXgVjtky
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

Commit bee9ef4a40a2 ("bpf: switch task_vma iterator from mmap_lock to
per-VMA locks") made bpf_iter_task_vma_find_next() open-code a
lock_next_vma() without the mmap_lock fallback, since the iterator can
be called from contexts that cannot sleep. It finds the next VMA under
RCU, leaves RCU, and locks it with lock_vma_under_rcu(), which looks it
up again from the root of the VMA tree. Since the VMA may have changed
in between, it retries on failure, advancing by PAGE_SIZE when the
range it saw is stale, to guarantee progress.

try_lock_next_vma() does the same without the second lookup. It locks
the VMA the iterator found, and when that VMA has changed, it looks up
the same address again with the same iterator, which only moves
forward, so there is no stale range to advance past. Use it, and update
the comment that says lock_vma_under_rcu() checks vma->vm_mm.

As before, the iterator returns the next VMA it can lock that ends
after the previous one, and skips a VMA it cannot lock.

A microbenchmark measures the lookup and locking cost of the
iterator. A debugfs file, not part of this series, runs a copy of the
old and the new bpf_iter_task_vma_find_next() alternately on the mm of
the calling process, locking and unlocking every VMA in turn as the
iterator does, and reports the median time of a full pass. The process
maps single-page anonymous VMAs, alternately RW and RO so that they do
not merge, which is the worst case for the lookup. On an i7-14700,
bound to one P-core with the performance governor, the median of five
runs in one boot, with the range of the five in brackets:

  VMAs   before               after                change
  50023  3740 us [3729-3749]  2272 us [2246-2284]  -39%
   5023   343 us [342-344]     197 us [197-198]    -43%
    523    31 us [31-31]        17 us [17-17]      -45%

Per VMA, that is 74 -> 45 ns, 68 -> 39 ns and 60 -> 33 ns. With turbo
disabled, the change is the same, -38% to -45%. Making every second
VMA PROT_NONE gives the same results, since the iterator locks every
VMA either way.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 kernel/bpf/task_iter.c | 44 ++++--------------------------------------
 1 file changed, 4 insertions(+), 40 deletions(-)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10b..a12c125eef9d 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -941,53 +941,17 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
 	return err;
 }
 
-/*
- * Find and lock the next VMA at or after data->next_addr.
- *
- * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
- * containing a given address but cannot iterate. An RCU-protected
- * maple tree walk with vma_next() (mas_find) is needed first to locate
- * the next VMA's vm_start across any gap.
- *
- * Between the RCU walk and the lock, the VMA may be removed, shrunk,
- * or write-locked. On failure, advance past it using vm_end from the
- * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall back
- * to PAGE_SIZE advancement to guarantee forward progress.
- */
+/* Find and lock the next VMA at or after data->next_addr. */
 static struct vm_area_struct *
 bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
 {
+	VMA_ITERATOR(vmi, data->mm, data->next_addr);
 	struct vm_area_struct *vma;
-	struct vma_iterator vmi;
-	unsigned long start, end;
 
-retry:
 	rcu_read_lock();
-	vma_iter_init(&vmi, data->mm, data->next_addr);
-	vma = vma_next(&vmi);
-	if (!vma) {
-		rcu_read_unlock();
-		return NULL;
-	}
-	start = vma->vm_start;
-	end = vma->vm_end;
+	vma = try_lock_next_vma(data->mm, &vmi, data->next_addr, ULONG_MAX);
 	rcu_read_unlock();
 
-	vma = lock_vma_under_rcu(data->mm, start);
-	if (!vma) {
-		if (end <= data->next_addr)
-			data->next_addr += PAGE_SIZE;
-		else
-			data->next_addr = end;
-		goto retry;
-	}
-
-	if (unlikely(vma->vm_end <= data->next_addr)) {
-		data->next_addr += PAGE_SIZE;
-		vma_end_read(vma);
-		goto retry;
-	}
-
 	return vma;
 }
 
@@ -1020,7 +984,7 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
 	/*
 	 * The verifier only trusts vm_mm and vm_file (see
 	 * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a reference
-	 * on vm_file; vm_mm is already correct because lock_vma_under_rcu()
+	 * on vm_file; vm_mm is already correct because try_lock_next_vma()
 	 * verifies vma->vm_mm == mm. All other pointers are untrusted by
 	 * the verifier and left as-is.
 	 */
-- 
2.34.1


