Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55EAD606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ecKtBfEi
Received: by kanga.kvack.org (Postfix)
	id D4E186B05BB; Tue,  1 Dec 2026 04:59:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D25656B05BC; Tue,  1 Dec 2026 04:59:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C13E96B05BD; Tue,  1 Dec 2026 04:59:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F0486B05BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:59:04 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D3E50802C3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:59:03 +0000 (UTC)
X-FDA: 85494965766.16.E720092
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	by imf24.hostedemail.com (Postfix) with ESMTP id 161C6180007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ecKtBfEi;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf24.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119142;
	b=WO6v7CDwrZHCX///8DcKAOEyCBx8udUY88yDu1u85o75x65jcBbdbIzB+3/bXVpPhsikkY
	2CZ4VpG0I+JdAw3clN2joO02IrNH0FdMkoqKD4UVsiAWll0woZluLVuKejVjwr8lAjMxQO
	LT4R1BCR8wgQS2PSjs2twEn92D6GDps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6KTLNiNRaxqaXCR3diWbl8Sxrb4B/4f+6t9wiB9EmyE=;
	b=15C3bwUEJ3EJwfeQl11NqPYgC17+bhWFdD6NBmBYVV85c38o4XBTD3PwQj6Tr0pAUVyrlW
	N7zNYJr2pZ1oUovTZ5jm+rE+0C9dvNFS2d9EPrwJxHKnRU3ZcSeYbbI6rrPSiEPCFeuIAZ
	/CY4//EB1weNGssCnn57XW3Z3iklG1s=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ecKtBfEi;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf24.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0458cc9easo89683165ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796119139; x=1796723939; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6KTLNiNRaxqaXCR3diWbl8Sxrb4B/4f+6t9wiB9EmyE=;
        b=ecKtBfEiA0oghm17ZP685t4BIHMFsZMGf839Odin+JnskfslM0gtwDKmD6mI6EmvQa
         cTbh3h9j8L/NdsDvXU8yN5PkOXqjapZPy6HRV7lQ4LxkMLgfAN0bUVJQ/ZS7/A2D1uCQ
         WFINHCv1P7VIZX5rXLCFHMjMkjHqt7xakL3AA/5NRMFLQVUGyiVJXMYZukhJpl//CqC6
         PXshIIRt3oVx6F0tjeN2xVY9DwBFrc+nWlVC43q01qc20rJec3J/hTHh+UZ7u/mUnGYm
         szB04nP4Z+OCdrQaeBJlPDzWB4FvIGQuD/CNJvwT+iNQoVqGcIy7cPZikVuGRwq18bxV
         JYGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119139; x=1796723939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KTLNiNRaxqaXCR3diWbl8Sxrb4B/4f+6t9wiB9EmyE=;
        b=y+pcsfZMR00sn5SuAWz0/YelBFcdRPRuN0lK7plBM1zWCZzVGUAcSmQzcaBOdBvEv7
         D34VCC1nWeezFEZZyuXfJsEbI72lp4VCyXoaEJYea0Yi7dXtbsVqFoDq0oEstxKw8QAL
         iReh3Em4fNiBtTeArwFXE6eFjhGWOcGugaLh2egTlRiR/fIU5rYrcPan+v2Bv9hKpZdJ
         tq/s0iruXSn1pOmX882qXuvAepT/RdAOvLTzOPuNxC4poPfE4yjpn7PbYMBMkSrQY8XF
         dOMvV2wW5HCj27u6xGdDr8HteaxCHZiE0u/dG2a3gn+hak7gn8GuZy0UVvpweRSPGmkI
         fGNQ==
X-Forwarded-Encrypted: i=1; AL+hErHlztyIGFuIzhbES/4vvexFYCmHNDL0KhPZnojv+Gx3s1QdLJp7gUxTEc0LEPZ9S2gRsomgNodkmA==@kvack.org
X-Gm-Message-State: APuU4Z/3X6miEjIm9dNIg9CV7zuUuxcdpMwJzSWwJfG7beSchspTjcav
	erOpF76Qd8IvGfpgbwTVyUn8RV1cVgzjsKygg6wisoxslNJHsaJzLDjbXTaaxfBF1fg=
X-Gm-Gg: AZFdTZcU0CpMAIrnOSA//f9sIBMu+lZaEwSmrPnxz7edRH1Wcp092x69NgapRDwir6U
	NZITJf58q+kR5yIMJVBjzXcApHbiSnDUkpKqCZfUr+Lxdij5jkKM+dKw9hBfxkd2ezEDbdyzSKC
	Tyb5BlxMW0tzchF1Sk7K+htAHLs0apPk+Nhpmdb3Asq2nmGXe+FsTa6E4kwfoyWpdcL3hevLBT+
	iudA7Yh5whThpP8qf0JgqDOo49JpqF0i4WAZmlvb84Ei9bzPTLfpcdedpNxVNxHfsVAAYUhgH+W
	fcpCBeZXgdKhX0amwXAvZPwLSlBQpCOOXwboX+qK4hZ5d7zE1Nh+PH7ITzDUQT2W9ChhEsMwkZu
	iqWu4xDumjs/G+DS7YEhzg0TApnVNT7RREbWT2a8esePQh+wVKNK7OV+BcXiEOXgCz8uaRXinnb
	YpC1o5A2fK4cLpwINJx/a70PI9PoIfKZ0lDwg2V1EXpooUErtrr02YR5QRdjwjpYAsWlVTGKKZW
	dMckGSKkUIufi+iGIr+oVcH2sWt/0nNf0isVXcrR64TJokUQEm79dK3ucmv+7djChtkgefp+Ekw
	9INe+ItbJaScYG+Vq6GC/nrC29YKuxzvSKZKshc1hOhWm9S8cg==
X-Received: by 2002:a17:902:ef45:b0:2e8:7686:4d46 with SMTP id d9443c01a7336-2f03f1b8118mr383475515ad.34.1796119138665;
        Tue, 01 Dec 2026 01:58:58 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm181481135ad.58.2026.12.01.01.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:58:58 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 3/6] mm/hugetlb_vmemmap: drop the redundant hstate argument
Date: Tue,  1 Dec 2026 17:58:37 +0800
Message-ID: <20261201095840.3034368-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201095840.3034368-1-songmuchun@bytedance.com>
References: <20261201095840.3034368-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pynz1fixk19eph91cotn3f8fenyetmsp
X-Rspam-User:
X-Rspamd-Queue-Id: 161C6180007
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796119139-955532
X-HE-Meta: U2FsdGVkX188ihJOAtXvprCbiCPcXo7/YNMvcFAYB4dayWmT9JY4LLVgn/rYm2tfMv5rjk9Ajeph6+hp+XqlYVeeYyV8cmHUNZb4d5rhuQp/3fNlZHtDEntDU/YsKYxIbSlH/s/YCFrqTDA7fUdtM1L0tGPrzKIuuRzNADJi0V0IaDJQbCXWVzapzAwTzIuE/5ihrubwDHOvmdiY3FabDajo3d7wMpKxTwDLX8c2/d21BtdAsySCLTBC+Dj2glEsJBmHnlHhyeCDfunxhX0QmDICC9P8iWIiBf4HEYbOVsPU0xwWgSwzjYsYErebO8qdRfOZRrcspFigTPv9VcQmSQwbvIeBcskLOj1IWCG3u7LCd1p8e65KdMd9G37NkdsY4SyNZWl3+I7gaJ3FO1Ujib/T35Cw2RbuWQkRJZ5wZSIKL+wPrI3PEAZEsoYgJk8Cit0vgiD6jAn1Rf2YKPYRmnsg2QU9MLVG6qHBHxkLzMHGnp/xP8petpFungwM06yQKglK/e0jWc60mv2W6wN9tQRAIwXJg03DVNwrXspMQO+oYad2uCryMZSw7dIA+5A0H0Qx34VwbfHTh5Oi83sphoE/Rkp9yV7k81LQIStqZa6H+ZdWtGwsx1JugxsLzCI8zSQbvfhEYOMJFRKZ04IBvMj2U+EZiy1Fo7dOc8dCh3WIYV3XBF/M9UNAfVqOMrD8ZEzycv4Qk7aJ7h5F40MZvzzb7m+v0JLtEhCp/36rX1C0MOFFfMCWDJ5hIXD3F2VlflJLXFD+nRa1L3kfhdv/D+3Gyen7NYo/kaVBIdKM8ELP7FFlTYebKbM5bk/AZNHsU3OIvFtLRG55qjJjJ/qEJPpe6h5z9shHr16AY+VyCXEnjqUdrH1ITkrzZdxErbZGIaoZnK5S9+FddDieAOz1q3R+gVeRGZKvKwiskM05FkZFv/mhYMSKaaIslw1aXBr72nPzlUf7ppruH2YbPzS
 aZtapXfx
 tBB8TDsfQ4HurL/RUMNi2emMHmqEschA+VHRd2TeCK1y9G1S40ZTRiJ6GfgbnpO+95H0OgYZltGUBLM8ijoem2ZoW20qAJ3UmPbo1QfLhzMXhL8CwIcxb1+bJBYzREZuH6z5lCJAOI6kf4BIF2GiXK1f2TBagVbpkX5zN+OJlD1+IFYyuaBXE6j+cvUECOVxp9Taachfpj4sgGcKLUWVONVPkmizNJY8nls7ShSHgqmwtJ6+FeuJBMM+CowMe3r3PDMxQKGG3U4TgHRP6zCys/dfD/em+6za1fgifZ58MjaFpQDjsQQ/4I41xn6f95CHepR7h+ZNM+7P5illjNSlqn6mcI5zNJuUldMPTQA8M6Kv9yNzzeVfBO4DlqJ6jel6QcGJjIBaFxrOvwDEkyxF3kBcbOXzHVASuhNnUkumInnou4dNnS1xs0j4atNUCj7Da+UGwMSho2miduebdP1ccjIqOZyCG6qr3lvSEB3OGHsjTmgwkve97XzJG1a1smlT+tHppyQjg+Gd5QCd7qy6bMzuooYI+zouBQbZzqPUOrk7UjmMOtKeEN32mzoh3Jmnl4hTEmxa8S6H+wQI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The single-folio optimize path and the single- and multi-folio restore
paths derive the vmemmap range, order, and NUMA node directly from each
folio. Their hstate argument is therefore no longer used.

Remove it from those paths and their internal helpers. Update the
callers accordingly.

Keep the hstate argument in the bulk optimize path so an ineligible
hstate can be rejected before iterating and pteifying the folio list.

No functional change intended.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Collect Reviewed-by from Lance Yang
---
 mm/hugetlb.c         | 12 ++++++------
 mm/hugetlb_vmemmap.c | 28 +++++++++++-----------------
 mm/hugetlb_vmemmap.h | 18 ++++++++----------
 3 files changed, 25 insertions(+), 33 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 688854ac732e..41e8cad12bff 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1521,7 +1521,7 @@ static void __update_and_free_hugetlb_folio(struct hstate *h,
 	 * is no longer identified as a hugetlb page.  hugetlb_vmemmap_restore_folio
 	 * can only be passed hugetlb pages and will BUG otherwise.
 	 */
-	if (clear_flag && hugetlb_vmemmap_restore_folio(h, folio)) {
+	if (clear_flag && hugetlb_vmemmap_restore_folio(folio)) {
 		spin_lock_irq(&hugetlb_lock);
 		/*
 		 * If we cannot allocate vmemmap pages, just refuse to free the
@@ -1673,7 +1673,7 @@ static void bulk_vmemmap_restore_error(struct hstate *h,
 			 * be freed without restoring vmemmap.
 			 */
 			if (folio_test_hugetlb(folio)) {
-				if (hugetlb_vmemmap_restore_folio(h, folio)) {
+				if (hugetlb_vmemmap_restore_folio(folio)) {
 					spin_lock_irq(&hugetlb_lock);
 					add_hugetlb_folio(h, folio, true);
 					spin_unlock_irq(&hugetlb_lock);
@@ -1703,7 +1703,7 @@ static void update_and_free_pages_bulk(struct hstate *h,
 	 * in an effort to make forward progress.
 	 */
 retry:
-	ret = hugetlb_vmemmap_restore_folios(h, folio_list, &non_hvo_folios);
+	ret = hugetlb_vmemmap_restore_folios(folio_list, &non_hvo_folios);
 	if (ret < 0) {
 		bulk_vmemmap_restore_error(h, folio_list, &non_hvo_folios);
 		goto retry;
@@ -1966,7 +1966,7 @@ static struct folio *alloc_fresh_hugetlb_folio(struct hstate *h,
 
 	folio = only_alloc_fresh_hugetlb_folio(h, gfp_mask, nid, nmask, NULL);
 	if (folio)
-		hugetlb_vmemmap_optimize_folio(h, folio);
+		hugetlb_vmemmap_optimize_folio(folio);
 	return folio;
 }
 
@@ -2135,7 +2135,7 @@ int dissolve_free_hugetlb_folio(struct folio *folio)
 		 * non-vmemmap optimized hugetlb folios.
 		 */
 		if (folio_test_hugetlb(folio)) {
-			rc = hugetlb_vmemmap_restore_folio(h, folio);
+			rc = hugetlb_vmemmap_restore_folio(folio);
 			if (rc) {
 				spin_lock_irq(&hugetlb_lock);
 				add_hugetlb_folio(h, folio, adjust_surplus);
@@ -4020,7 +4020,7 @@ static long demote_free_hugetlb_folios(struct hstate *src, struct hstate *dst,
 	LIST_HEAD(dst_list);
 	LIST_HEAD(ret_list);
 
-	rc = hugetlb_vmemmap_restore_folios(src, src_list, &ret_list);
+	rc = hugetlb_vmemmap_restore_folios(src_list, &ret_list);
 	list_splice_init(&ret_list, src_list);
 
 	/*
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 71aa340cce55..4ed2db189f59 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -414,8 +414,7 @@ static int __init hugetlb_vmemmap_optimize_param(char *buf)
 }
 early_param("hugetlb_free_vmemmap", hugetlb_vmemmap_optimize_param);
 
-static int __hugetlb_vmemmap_restore_folio(const struct hstate *h,
-					   struct folio *folio, unsigned long flags)
+static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long flags)
 {
 	int ret;
 
@@ -436,20 +435,18 @@ static int __hugetlb_vmemmap_restore_folio(const struct hstate *h,
  * hugetlb_vmemmap_restore_folio - restore previously optimized (by
  *				hugetlb_vmemmap_optimize_folio()) vmemmap pages which
  *				will be reallocated and remapped.
- * @h:		struct hstate.
  * @folio:     the folio whose vmemmap pages will be restored.
  *
  * Return: %0 if @folio's vmemmap pages have been reallocated and remapped,
  * negative error code otherwise.
  */
-int hugetlb_vmemmap_restore_folio(const struct hstate *h, struct folio *folio)
+int hugetlb_vmemmap_restore_folio(struct folio *folio)
 {
-	return __hugetlb_vmemmap_restore_folio(h, folio, 0);
+	return __hugetlb_vmemmap_restore_folio(folio, 0);
 }
 
 /**
  * hugetlb_vmemmap_restore_folios - restore vmemmap for every folio on the list.
- * @h:			hstate.
  * @folio_list:		list of folios.
  * @non_hvo_folios:	Output list of folios for which vmemmap exists.
  *
@@ -460,9 +457,8 @@ int hugetlb_vmemmap_restore_folio(const struct hstate *h, struct folio *folio)
  *		encountered. The folio that experienced the error and all
  *		non-processed folios will remain on folio_list.
  */
-long hugetlb_vmemmap_restore_folios(const struct hstate *h,
-					struct list_head *folio_list,
-					struct list_head *non_hvo_folios)
+long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
+				    struct list_head *non_hvo_folios)
 {
 	struct folio *folio, *t_folio;
 	long restored = 0;
@@ -471,7 +467,7 @@ long hugetlb_vmemmap_restore_folios(const struct hstate *h,
 
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
 		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
-			ret = __hugetlb_vmemmap_restore_folio(h, folio, flags);
+			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
 			if (ret)
 				break;
 			restored++;
@@ -488,8 +484,7 @@ long hugetlb_vmemmap_restore_folios(const struct hstate *h,
 	return ret;
 }
 
-static int __hugetlb_vmemmap_optimize_folio(const struct hstate *h,
-					    struct folio *folio,
+static int __hugetlb_vmemmap_optimize_folio(struct folio *folio,
 					    struct list_head *vmemmap_pages,
 					    unsigned long flags)
 {
@@ -518,7 +513,6 @@ static int __hugetlb_vmemmap_optimize_folio(const struct hstate *h,
 
 /**
  * hugetlb_vmemmap_optimize_folio - optimize @folio's vmemmap pages.
- * @h:		struct hstate.
  * @folio:     the folio whose vmemmap pages will be optimized.
  *
  * This function only tries to optimize @folio's vmemmap pages and does not
@@ -526,7 +520,7 @@ static int __hugetlb_vmemmap_optimize_folio(const struct hstate *h,
  * can use folio_test_hugetlb_vmemmap_optimized(@folio) to detect if @folio's
  * vmemmap pages have been optimized.
  */
-void hugetlb_vmemmap_optimize_folio(const struct hstate *h, struct folio *folio)
+void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 {
 	LIST_HEAD(vmemmap_pages);
 
@@ -534,7 +528,7 @@ void hugetlb_vmemmap_optimize_folio(const struct hstate *h, struct folio *folio)
 		return;
 
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
-	__hugetlb_vmemmap_optimize_folio(h, folio, &vmemmap_pages, 0);
+	__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, 0);
 	free_vmemmap_page_list(&vmemmap_pages);
 }
 
@@ -573,7 +567,7 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 	list_for_each_entry(folio, folio_list, lru) {
 		int ret;
 
-		ret = __hugetlb_vmemmap_optimize_folio(h, folio, &vmemmap_pages, flags);
+		ret = __hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, flags);
 
 		/*
 		 * Pages to be freed may have been accumulated.  If we
@@ -587,7 +581,7 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 			flush_tlb_all();
 			free_vmemmap_page_list(&vmemmap_pages);
 			INIT_LIST_HEAD(&vmemmap_pages);
-			__hugetlb_vmemmap_optimize_folio(h, folio, &vmemmap_pages, flags);
+			__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, flags);
 		}
 	}
 
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index b7781baa2ce0..c75faf3e5510 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -15,11 +15,10 @@
 #ifdef CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 extern struct rw_semaphore vmemmap_remap_rwsem;
 
-int hugetlb_vmemmap_restore_folio(const struct hstate *h, struct folio *folio);
-long hugetlb_vmemmap_restore_folios(const struct hstate *h,
-					struct list_head *folio_list,
-					struct list_head *non_hvo_folios);
-void hugetlb_vmemmap_optimize_folio(const struct hstate *h, struct folio *folio);
+int hugetlb_vmemmap_restore_folio(struct folio *folio);
+long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
+				    struct list_head *non_hvo_folios);
+void hugetlb_vmemmap_optimize_folio(struct folio *folio);
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list);
 void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order);
 
@@ -34,20 +33,19 @@ static inline void hugetlb_vmemmap_write_unlock(void)
 }
 
 #else
-static inline int hugetlb_vmemmap_restore_folio(const struct hstate *h, struct folio *folio)
+static inline int hugetlb_vmemmap_restore_folio(struct folio *folio)
 {
 	return 0;
 }
 
-static inline long hugetlb_vmemmap_restore_folios(const struct hstate *h,
-					struct list_head *folio_list,
-					struct list_head *non_hvo_folios)
+static inline long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
+						  struct list_head *non_hvo_folios)
 {
 	list_splice_init(folio_list, non_hvo_folios);
 	return 0;
 }
 
-static inline void hugetlb_vmemmap_optimize_folio(const struct hstate *h, struct folio *folio)
+static inline void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 {
 }
 
-- 
2.54.0


