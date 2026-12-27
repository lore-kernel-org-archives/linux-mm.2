Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C301606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 12:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ITq430N+
Received: by kanga.kvack.org (Postfix)
	id A382F6B05DB; Sun, 27 Dec 2026 07:21:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E8CD6B05DD; Sun, 27 Dec 2026 07:21:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8892A6B05DE; Sun, 27 Dec 2026 07:21:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9E4D16B05DB
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 07:21:26 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7C4B5C040D
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:21:25 +0000 (UTC)
X-FDA: 85589673330.09.1307030
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf01.hostedemail.com (Postfix) with ESMTP id A4E3240009
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:21:22 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ITq430N+;
	spf=pass (imf01.hostedemail.com: domain of matthias.goergens@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798374082;
	b=Z5r6tzbWhoK8M4guVrWS9x1J4tFRoBUFKX683YhcdIS3Uq+toaZxg8B9iwiT1t2MPhWoB0
	V6roYRw8rE5jowyRsS+rj5y405XEB8BtReaLm7ghbsfmIg0H8yMruGgNhYpHU0FS8Fucnu
	KdrQ/H9U3gWthf0zGI4hG+CmjafFda4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798374082;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CTL2mMMEykVb9jSYOIfE6HPrxBRNOCf1GdL3UWiBVuo=;
	b=zwjd8H1z/Z8tyhg0i370v1r1Tyi0F3/7xKT1il/J3HaMQDAdkEbN4zieUm30o36Fj8AQY4
	rJdKPPyCL7ufDOPH9LM9kJa6MqRMSHJF/XZ5KAbwxs0fiPvUFVNQ123R3Y0qLtbrGxIyhV
	ZdbZTd7/+zCGf5CY2MFZAgxeyqKYycI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ITq430N+;
	spf=pass (imf01.hostedemail.com: domain of matthias.goergens@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7741993eec.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 04:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374081; x=1798978881; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTL2mMMEykVb9jSYOIfE6HPrxBRNOCf1GdL3UWiBVuo=;
        b=ITq430N+K7MMQthEP1qdLRyGNoWN6E6b0XLsFsbr6QK+X/aDiGsB9onrpF1DOlyW7c
         y+CYId9FLTwH5TfqLA+MhakeQ2tO2bD3InPLvzQdK3uEGhG2oJV9rTgHms88bFrw9+w7
         FwJfdEVUiHo6FDKTHZQwRYHtVurtJxdH/D7iW87+ufFoa3SF4j6xc4syHaV4xAA1kZik
         bQVkT3TNqki3AUAv3tOGCZJPjCXID00jwQYA47XoYCNxUivbNEULSPSn06ITVU7qjeul
         zPNINOQxxYWZFD9wBqM0qIFvvdD5UEIKWLggFuFiHC61eVzEsbDDHf+0mPILQtrNIVrk
         5mSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374081; x=1798978881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTL2mMMEykVb9jSYOIfE6HPrxBRNOCf1GdL3UWiBVuo=;
        b=GxEPN5iCdu6oCcZvixJjY0NEOSqj/4NnBLjkQSdnmbIhE/huqvg5V7aRyLsR5/6+BF
         dHdbgDEW610sie6CBV7fazqB/QGYpFMBv4zjAA2scxNM19eOFpK9XAObCfwbyV5Fp/VZ
         rpy8k1xDOz/+Lat1W+V2gQIG3bB8sG6uC7EJ4YFURBylhJ86S4KGm5v6OM5815wLvvsM
         ScFu9v+HTBWoBWDaFVU22ty28nQQj+279UE5Vm4o35PiINCqUp/mzL1hbN4L/ecIAAIW
         pD6bsX+GrhaSUPSdAeDXOV3Wzl3kGTWp7NTdezQYYaAGz6MO92CrgVEeeH9R99h4pl7n
         4Jhw==
X-Forwarded-Encrypted: i=1; AL+hErHXmwwcwi0P7s+g0OAdToq/0i/EUbX1SHpXOiayHH4g+A3otiIfp8TiqCqHouy6tSqgEF7JiXXiew==@kvack.org
X-Gm-Message-State: AB4q+uGRkEbixUX8EumPW2Q2B4Z6+qOFYoMRvK2Ki7jzjfJvNUNtdwNQ
	9eI5/rg10zVz/ZQLp/H4+SeLGrWZJvvHahWt7Yd0xio5T1PQ3d3ZUIYw
X-Gm-Gg: AZFdTZf4y3nZ+YowD5YWzeawcwzBtrXhOvAmvSp9aZIrVu+L0F9oNJi4xdbmGuSNrbm
	KF8thRgdoLGX5TjTYW0GIo4Xr6nPYyxtWJK6iQi5UoICqc1nd9Jevelzi7aInUz1ALsBpBAUB7c
	YIztX+2StHYHcvYG7S3Gl4bJ+07iATDlLrt561cBIKNqXFEpTva1lgrsyEkpmEpUrTJHWeKhtby
	02wg8vG5jIEllULjMEeq1enGh1kUapqfupAhTrBWTl6hSKRPRSqErNL6OoS5ks2pMPR22u0zC2G
	AgJvyrouqAUjW3rvcyveG17JgD49onDhYgsnUfdmkvC3shrWLgyNxNoCwq+ZgSnXYy5q3zmIPGT
	QC03+Yk9CGEZcPv0jgGJgM0vM7G415XBVg+LJi8EyH7/BBX5hyqXdbt86VieFOWTKfDNGr22I8i
	Z/758+Q840ln68GifSob/jvRwMsZcD9WMfn4WWfRYnT/7fAlPxALi5JcGAhNab7J8uh8mL0lqk9
	Ezl02sctOVL0W8BnAAhRh+pIDlfcWLZw0+AX5KAXUPQzY36SWsr3VAoQy12cc9GEwtN1VI+t5Wj
	zq2RXa9QhBNunwxf91OnOGWcnNoLoGMDVCbWrlguFk6gQfBwXTiVCCNTWdwipYxeRpIGoLcU4Mb
	9buvXAMlXP7TfkjE5Dh8+AtnAOJU7dmIAOoImZh9UiTOsrIDXrZuQLBTd1OBIybH2tc21gArP0f
	BeW3Tfzv3zQTAnZz9pDILQTujf0QfqQUFOD8k=
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-38b2785a2f5mr25512929eec.8.1798374081255;
        Sun, 27 Dec 2026 04:21:21 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm13367224eec.17.2026.12.27.04.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:21:20 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Matthias Goergens <matthias.goergens@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before giving up on reclaim
Date: Sun, 27 Dec 2026 20:21:05 +0800
Message-ID: <20261227122107.169580-2-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227122107.169580-1-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A4E3240009
X-Rspam-User:
X-Stat-Signature: oan63t9q99ec3aw8twnn49st7jcyy4cf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798374082-978039
X-HE-Meta: U2FsdGVkX19T8VUEl2QlT790OK1BhnIhDAdSmU/MzVjMqyeaehU7wpgjHYMWT99IDq9+unYlgS7g5q2BFY4HH+SkthlYhG/l5HrLJkEOPXCVLbB7xCoVdDql+S8qKEYe8v/OSAKRCJDnnsViah0ISud8x/JgKI/Qdlkv5EBwNuonqppIDsqeumWIts/8LIyh7sTF9HBuQAn01LVA58CbtQSPg69jU4CURvRBKIoVxsz3wWqIopcDpbYx09N+8xnSGrUIyYedIaRoLQGCdCbfdQB2aE7E7fzkGd8+49dpEcWIvWeVMtW2+X8FyyXSX0hupDJsBpkNn9PNgwcWsp1lK9axBtAZSXgTQsKcI+6OLYiOfap1sTbwhaG6ghgUVzIeSUQDxLCeOGWTlZvG2eBWXgrdjUFX+yhRiAyXvM171rb7s2rGDFk254tQTeeXh3KXinw6grk5K9aPLt4PTqi/TovLmURUiJ3brvRc76Uccy2Y3J/EzVXEniC9ZOiBHvIzztrG/P6qF/C5gZ2ncLzwqB2S8pwCWyUD/8lEhi+PQ0q1612jnmm2tMUbBfu+2rPzX3kTLouXwrOkGk9gQto0Fbz39k+YQ9qB0V2e/VmcxXl20yRIeWhIitIpjO+eXqM5/yfiyYjn5CJR+epyFT47o0m/nlcoNnvneq87h+C/361lVLaP5V9iBTy7hWxaAVRd417k91Xfzj9dc/2gXF/IqV/Tx9OwONPHampz2DHnF398/CyYdA+o4Ij1pVPZYSPzFpbxljVmtMekQdFK4gMWTd98UyODLxE7lE7l/MV2mvSBW2s3dNTo+aCDEd9spX1bfcCPXa6ukIU9nHCLf7FeSNo/l2e8pEef9EoMpaFe/+iLlSgblpcQNyqcVlK3LGkQze2+2Te5evY/ges8D/PiGGvYug0AZSNQiZPb3m6i/pOSvrLfRo9VNXU9hnBZcZWcO6NkktNnSLrK2s76lEg
 cauKvnR4
 7OKhYgZoi3+ab3/DfJyUimAuIZz7dHusB1kNjXU1t2BNoinxYkGBRDaihDBsU3v0k055NqJB8nDKswDzzt/nqVtpJpHOPs7nrmTK0vg1Z/+ZLBKoV9L1rDlJnf0rOxioX5vEKa9ncE+NL2Y9EbKq+O7qLpNMDNGy0+y/a0uymYxrVN5RiQuOxZ/GKpwH6Fk5Mh7R5ninmM6IZemiK2hb/vaCiLTUqGySaCV7FO6ummLOv5/JMww43VBNrHFlUvSPK5w+OzmjRQCx7dzubF2x0+isvqLOuYFjlRLPakDUmFZHWejbyf4zRTpaPYrUQzLdheDvZTDdcEa0FXNXYyyYEkfHazL1W4OdYwJ+CMKGfoNX+hqbznG3F5VLURjirIB3Y0sEYk9oYUGqTNtaC+Jvck4Sn1GIaak/2F0z0WgQ/cECOB9N8mn2PmTwBZ9Ryo0Kmz18jiyKpczBY13NE4yUKwfSgG6aVW/xWocb9ez8Wtz8g4Bdwb7KanWxH6E6N89HNDFiO4KLhiEoQ4fIijTh+k7R9ShbCXSU9SRb0DlH4aFDI+dGarwySXt4PRkWWayEHFei9EzGZmA5cqRlGzfL6mL1c4IrlYc4Na79hkaIbIqG9ht7RWN0Uy+QlSY/Br8D96GersH/RhvWnXFF0WhsOOjmvOlWgVi0LbBBkCycfsFkbSA2dwRtxyHf198++rvGo/HgZqzZfopBH1jU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

folio_check_references() keeps a folio if its rmap lock is contended. All
anonymous memory of a process can share one anon_vma, and split_folio()
holds its lock for writing. So while one CPU splits a huge page, the other
CPUs in reclaim may find the lock contended for every folio they look at.
They put them all back and declare OOM after 16 rounds without progress.

This happens with a swap file, which can't take a huge page in one piece
like a swap partition can. It also needs the splitting CPU to be delayed,
for example because it's a vCPU that got preempted by the host, or because
it's waiting for such a vCPU to flush its TLB.

KVM guests with 4 vCPUs on one host CPU, 768 MB of RAM and a 2.5 GB swap
file on ext4 panicked with "System is deadlocked on memory" and most swap
free in 42 of 60 runs with host time slices of 20 or 100 ms, and in 3 of
45 with the default of about 3 ms. In most of these panics, the lock was
contended for the folios that the failing task had put back. With 100 ms
slices, 28 of 30 runs still panicked with only the next patch, which fixes
another cause, and 0 of 30 with this one as well.

Keep using trylock at first, to keep latency down, but wait for the lock at
the last three priorities, where the alternative is to give up. This
doesn't add a new deadlock: try_to_unmap() already waits for the same lock
later in shrink_folio_list(), with the same folios locked.

In the test above, this also cuts CPU time by about a third (0.67 of the
unpatched kernel, 95% confidence interval 0.57-0.79), because reclaim no
longer keeps rescanning folios whose rmap lock is held by a huge page
split. With the 4 vCPUs on 4 host CPUs, there was no measurable difference
(1.01, 0.97-1.10).

Fixes: 6d4675e60135 ("mm: don't be stuck to rmap lock on reclaim path")
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
---
 include/linux/rmap.h |  4 ++--
 mm/rmap.c            |  5 +++--
 mm/vmscan.c          | 11 ++++++++---
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/include/linux/rmap.h b/include/linux/rmap.h
index 9f5bfa317a5c..1cf19e015fea 100644
--- a/include/linux/rmap.h
+++ b/include/linux/rmap.h
@@ -864,7 +864,7 @@ static inline int folio_try_share_anon_rmap_pmd(struct folio *folio,
 /*
  * Called from mm/vmscan.c to handle paging out
  */
-int folio_referenced(struct folio *, int is_locked,
+int folio_referenced(struct folio *folio, int is_locked, bool try_lock,
 		struct mem_cgroup *memcg, vma_flags_t *vma_flags);
 
 void try_to_migrate(struct folio *folio, enum ttu_flags flags);
@@ -998,7 +998,7 @@ struct anon_vma *folio_lock_anon_vma_read(const struct folio *folio,
 #define anon_vma_init()		do {} while (0)
 #define anon_vma_prepare(vma)	(0)
 
-static inline int folio_referenced(struct folio *folio, int is_locked,
+static inline int folio_referenced(struct folio *folio, int is_locked, bool try_lock,
 		struct mem_cgroup *memcg, vma_flags_t *vma_flags)
 {
 	vma_flags_clear_all(vma_flags);
diff --git a/mm/rmap.c b/mm/rmap.c
index 93355f076854..8c84d8749543 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -1072,6 +1072,7 @@ static bool invalid_folio_referenced_vma(struct vm_area_struct *vma, void *arg)
  * folio_referenced() - Test if the folio was referenced.
  * @folio: The folio to test.
  * @is_locked: Caller holds lock on the folio.
+ * @try_lock: Give up if the rmap lock is contended
  * @memcg: target memory cgroup
  * @vma_flags: A combination of all the vma->flags which referenced the folio.
  *
@@ -1080,7 +1081,7 @@ static bool invalid_folio_referenced_vma(struct vm_area_struct *vma, void *arg)
  * Return: The number of mappings which referenced the folio. Return -1 if
  * the function bailed out due to rmap lock contention.
  */
-int folio_referenced(struct folio *folio, int is_locked,
+int folio_referenced(struct folio *folio, int is_locked, bool try_lock,
 		struct mem_cgroup *memcg, vma_flags_t *vma_flags)
 {
 	bool we_locked = false;
@@ -1092,7 +1093,7 @@ int folio_referenced(struct folio *folio, int is_locked,
 		.rmap_one = folio_referenced_one,
 		.arg = (void *)&pra,
 		.anon_lock = folio_lock_anon_vma_read,
-		.try_lock = true,
+		.try_lock = try_lock,
 		.invalid_vma = invalid_folio_referenced_vma,
 	};
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..d5f9732af11e 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1118,8 +1118,13 @@ static enum folio_references folio_check_references(struct folio *folio,
 	int referenced_ptes, referenced_folio;
 	vma_flags_t vma_flags;
 
-	referenced_ptes = folio_referenced(folio, 1, sc->target_mem_cgroup,
-					   &vma_flags);
+	/*
+	 * Don't wait for a contended rmap lock, to keep the latency down. But
+	 * a CPU that splits a huge page may hold the lock of most of the memory
+	 * there is to reclaim. When about to give up, wait for it.
+	 */
+	referenced_ptes = folio_referenced(folio, 1, sc->priority > 2,
+					   sc->target_mem_cgroup, &vma_flags);
 
 	/*
 	 * The supposedly reclaimable folio was found to be in a VM_LOCKED vma.
@@ -2587,7 +2592,7 @@ static void shrink_active_list(unsigned long nr_to_scan,
 		}
 
 		/* Referenced or rmap lock contention: rotate */
-		if (folio_referenced(folio, 0, sc->target_mem_cgroup,
+		if (folio_referenced(folio, 0, true, sc->target_mem_cgroup,
 				     &vma_flags) != 0) {
 			/*
 			 * Identify referenced, file-backed active folios and

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0


