Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28AD7606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cTCiArhx
Received: by kanga.kvack.org (Postfix)
	id 357556B06AF; Fri, 11 Dec 2026 04:43:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 32E866B06B1; Fri, 11 Dec 2026 04:43:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21DF56B06B2; Fri, 11 Dec 2026 04:43:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E9E426B06AF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:43:55 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 663FB140385
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:54 +0000 (UTC)
X-FDA: 85531215588.26.9C7B741
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	by imf27.hostedemail.com (Postfix) with ESMTP id ACA1940009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:52 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=cTCiArhx;
	spf=pass (imf27.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982232;
	b=8ReZefMlZ9vdc+dTKqoS1fKSGz9NpTCG2p2hVQ2WqTwNMYgyuiurmYe7tOmdFcK2BGVLd3
	cJ0vTtdWQdQuejIUxPSxf/S3gKYxmEmVzz9tCfnvdFIgfoMku0LiWDpvqtFbtAPV6EWHN1
	2iRw51e5HtzjZsddWCDdAYzKL2HTPlY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982232;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OBhui/b3zb3PBgOdO0F1SbhqmpfXTiQyasOiXnW0T8w=;
	b=Jb53x5vOjitZ/8qlG7Ej2nzgAvzRcRzcSQiBlckmF36uTy8Eot3BG/enug8cO6UXxq9afU
	BZD/gq4aI111CxlOrMb5ZMxIBPdCly0iedD77bz48ElQKPgBw2AIVCFltkS0o0wRZSxZgF
	l6zYpxVfYR2xoAz9jSoclxoTwLtIaB8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=cTCiArhx;
	spf=pass (imf27.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso313052b3a.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796982231; x=1797587031; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBhui/b3zb3PBgOdO0F1SbhqmpfXTiQyasOiXnW0T8w=;
        b=cTCiArhxzZTutk2Jw3YDT/2rpNZCfrxeNj0lWfgU9D5TxwM//I8UwtC2pZtJZ3AdsP
         4jS0y9YliIdEMREjnw1lbaI2jV7cWbB3laLsvlysvcg1TMgi+CifYwIaAa9upHpktkD0
         0LZw4zWqTyW0aiWLTzRE4yaRcO3eMkhDEPyvHosb1fDC+pM+eTD6oHd65YBgBy0DY4lb
         GhlMn8tvzA4RbBDrPYxBWwxLzuxTG7Qs9FkGCokLzjTVerHB8Ih2vik51cfCz3Mem4Qw
         VQ3W7aMkqWTIMRPPhK1Wgo/BKKQCjFvH2CjvADlJih5gdrHRkto6aKhFQGar9qwgthlI
         X/Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982231; x=1797587031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBhui/b3zb3PBgOdO0F1SbhqmpfXTiQyasOiXnW0T8w=;
        b=gu5Y9LnQ4GEk3bWt831N6GiU+WEdGgEfUKIVcnrzhJMZdFG7LzyK4y/MLRbwJLOjru
         hzUPxsgop4fMMmWJ3sDNFporVJqBP2Iq0rZSYCXXZkkyxr7AYC2Wyn2fwK8h8dur9620
         JqAfDxDqmIweUJVSDdV6nIKpV0HUHNiGUT/2GkZFIZQ7xHJhYGMpDYEyVQ41BiLHTyfp
         y75i1iOPkYScyVBXYGrbvjRcU0Du34orn0mKlELlNEaNZ7t0ZpG5o4pdkudWAj4tkGxJ
         5/IKhLq9q4McGBPkvY6A4dC+uxQzWOSqEBkyu/xl1XEuZ5nrouda+OwU9FXwZ/LSd0ET
         bLSg==
X-Forwarded-Encrypted: i=1; AL+hErEjxgW4QKW2reoSYADlzaVkIzG3lf71kGOY9fIIU8gHmGsfqjokulAfLnfJe58m6d4MGHPJOl6Ezw==@kvack.org
X-Gm-Message-State: AB4q+uEfI2IdqUYQhK3FC+BY3eKPuqjslGNOLLi7O9Rzvd71htA7NhFe
	LWcM6hM8mEl4KH8QSv3+k5ljo4eDiOfGAOpG7x/4f6+eaXSM8H4YsRO3/Fs4dQqFszQ=
X-Gm-Gg: AZFdTZcZkqGVYJz+K3KWGRCvpCO39MAm0NNnj5XdfT4DxqI/ab1wrtkqVo77HUNADEi
	uXvdokGzEajCd2zwA/7PVOZrG+vuG6wxT4QeAV0ZKVjoSy1A4M/TSCRVWgb4NDoHE5x5sRS0ne7
	BcekUfHWLwLOk6pfR5jFhoaVGrHRTuzOreLIuW82OwKkiDGsZ33lIlr/iX1NxJMJo4I3UHCCEJG
	UIRAxhqMnyLhtghjA7Q0Sv8vWP51zxTMNp8r7EXXc5sfHt7Q5wvyVPLer2aOeUCCXUGlekA/Vc6
	5XLYFe8lZ0VfEceFFxQrc3aC9ptbcGYedgu5C+Zj+IYschtdl4JtCUiisae7Of1U0I8RcvCmQgL
	2zewCI1oZukhzPMkhS976EwYo2Qqi9DZh37UjrAyolpLsAT4KPfy1odbR3jbCUL5i0hW8rid/J+
	5q9ALq/O9fZte46X0lKY72PPvYeaXp/KXSSgikBF2FOaKo7KWGH8Oe6eLB1g7UVJVv6lnMEptdA
	b+IwwBHN0h1idKkohvac47RnrVFHH7+Y9fvfjh5RIiT8AQ11nAewyepC/iJiZGtcvBdUkx8SXt8
	IZTTI8CbkFzAGwxLxmrwcJxtcqinjOXaFZhPbWWOZVmvibho+g==
X-Received: by 2002:a17:90b:2f10:b0:3b8:4bca:bb2d with SMTP id 98e67ed59e1d1-3b8ba800c59mr1699172a91.54.1796982231293;
        Fri, 11 Dec 2026 01:43:51 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm1335869a91.2.2026.12.11.01.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:50 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 6/7] mm/vmemmap-optimization: make vmemmap_shared_tail_page() static
Date: Fri, 11 Dec 2026 17:43:19 +0800
Message-ID: <20261211094320.1731184-7-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211094320.1731184-1-songmuchun@bytedance.com>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: ACA1940009
X-Stat-Signature: 1b6grzs8mwjdt6psr89ocgbn8z35kbfw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796982232-886825
X-HE-Meta: U2FsdGVkX19mB766IW2qE+Nx3N7oFJYZxyCTjH4uAQmt6yKhOSmX0sWU7hic3TW4BxC+YhXwJXuI2zqrI1bMp1d7Nb/4eFLjr2xQ8bOantBDImtfd5DZfwCoVkqFLanrizsf90F/TVdKdLgyvP75h0yuoEXpy+Od+u7O5R9X5N3+yoW5qrC6hdoo0NJlenYIdoNs4w4XzDIu/t8rg/ZJ1Q6QutxCvA+q0oy93MuM2hgmUIbzxO9FMLCIsTADJo+Mi8YzVmHPwYsoaQb1maU+j2p1KMNRp8OJDfrtQchG/a7xTlDvci2FIXQhG9cZEig45ZwmOe2hLv4pANPGv+XFxZDfMuLGm1xpjS9H/NqOyF97xoH76ERv67p1UyKbas/nt/e/S4C8AsntB5mOODP8UXDUd9mzgiN6apOUpjeICU7FKxNc0trSfFn6QPaHIYltAJbbRX/eg6mHT/isP+nHnOYTk7YD0rYh2E0HJBBFGJXCNnZBBPk3VtO0DHAw5peoRbheqR4qYypqS7RgQRbr9nLsLlx+QxqnaSRv2HeZzWIV2BGEzkG14fhkJFL5FFSvySJCDbqROwHILVs5hHT4YliNpMHrV+RjFh2FWiSl/zr0boTjsaNQGZ0uUkK81LUsPXIfNUX31WjA7VqyEfq1eNl8no8UvZYzuqTGMW9k7vVT202e8hOOZ4a8Nf3M3eA/PNPR451mX2jws67aXJPa0KNoIbQ/VinOVcdyvSRclvKO5u/2Dj0gG/DEZwbQzUgjFUf7+oTgImBLV+MO1dzMXkP/td/hYGKgI/zd6S4u6nkowtqoekCe3U2A5bhd5sRusrDJDfZPNowPtvgR3lLfZrZVqVGOe2ejP2Tu8aeDNhbKQowHsZDjO9fcJHe6A61S16eiy+OGBWtSF77G6sP2Dy9FINgikZPsZRUk/gKpltjRgruAjraAMnpVo7oXVIF/Bqw7Ug2SktTEeNWkAJb
 NSQ0dEPs
 u+dT6C09v4jtylm/82+zVL1CNM0UHEKJzmGxIV0X4ju5YAz4NtiJZMKWtRPoNbcVnIG1Bye7mbu94AkjQ4ke2RsV4+K4X8sjZQn79i0nqa2LD2q6DQ0Cys0JBIYC4MpV4vLsxpjg/j9TO2e1Enpe6pBJMGrp0d0XlC1w1vF1YcPZX5yVKcy3IA4uhcaHuDKICAdO/WCEraKx2fQg2D46Y1xz0PfS6Ayv53SI2VnVAsxpuUrabiS7GcBahog1/7lLSkb8o/n/+hgdhhV5aRXd65K/miAaI2tPbq4irC9raF1Pt2JzkM24v0MsKhtv+PGAw3rsJEMp7vwIGwZR5IzM/bOqNesrxBrJl5MuKk/QOt2RlTDh8+66U2qE+I26iqiAr2iUdMnkKaK37EDoMOSVPz/Va9dYi2oGUo/9AVR4okB2v/YNe/rr0/5tVl6KNUY3NX+VJZnrbEfJ/iRrU/T0pXPCGfRcb0naEwNoDpyLAA0ndXaQF03GdPuHYFwH6Ahl9pCV/AptiFSVm2av5IdNqSXCpL9Ti+y87/DlJsujQ2jJvBhRX8pT6VHqi9GaPsKZWyyS6yqVO7UQPo6Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmemmap_shared_tail_page() is only used within vmemmap-optimization.c.
Make the helper local and remove the unused header declaration.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Collect Reviewed-by from Qi Zheng
---
 include/linux/vmemmap-optimization.h | 6 ------
 mm/vmemmap-optimization.c            | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 08575fa40cf8..4cbf8eba8a0c 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -83,7 +83,6 @@ int vmemmap_optimize_folio(const struct folio *folio,
 			   struct list_head *vmemmap_pages, unsigned long flags);
 int vmemmap_restore_folio(const struct folio *folio, unsigned long flags);
 void vmemmap_free_page_list(struct list_head *list);
-struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone);
 int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr, int node);
 void section_vmemmap_optimization_disable(unsigned long start, unsigned long end);
 #else
@@ -126,11 +125,6 @@ static inline void vmemmap_remap_write_unlock(void)
 {
 }
 
-static inline struct page *vmemmap_shared_tail_page(unsigned int order,
-						    struct zone *zone)
-{
-	return NULL;
-}
 #endif /* CONFIG_VMEMMAP_OPTIMIZATION */
 
 DEFINE_LOCK_GUARD_0(vmemmap_remap,
diff --git a/mm/vmemmap-optimization.c b/mm/vmemmap-optimization.c
index 6bcc9bfe803f..7e9fae7707fc 100644
--- a/mm/vmemmap-optimization.c
+++ b/mm/vmemmap-optimization.c
@@ -74,7 +74,7 @@ static inline void SetPageVmemmapOptimized(struct page *page)
 	set_bit(PG_vmemmap_optimized, &page->flags.f);
 }
 
-struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
+static __ref struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
 {
 	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
 	struct page *page, **pages;
-- 
2.54.0


