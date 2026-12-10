Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0C95606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PJMS8QR+
Received: by kanga.kvack.org (Postfix)
	id ADCC86B066E; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A417F6B0671; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B8E26B0672; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3D4DD6B066F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6BEB3C064C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:18 +0000 (UTC)
X-FDA: 85526604996.27.CCCA7EE
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	by imf28.hostedemail.com (Postfix) with ESMTP id 995BCC000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=PJMS8QR+;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.179 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872456;
	b=AItGT0UK5Paz8F1+w91E5EEAH3d/o0MuodplFLjOn0nq8a0B4maaV12P6GRo2gNWAoy2hJ
	sFm9MYRYP1EtEvipg8zxT1ydejhVYyUdRwoj/Lt7ki2q/LlQoEG5gZ7lsP4lFhnn2CJWi6
	9CLUzVXOKxHb1Oun0IpWw8Bxu4abgWI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872456;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YWQPQuDjgZ8JTed9DWTU92QuxDADdWJTfhHnd6BdGyo=;
	b=0FDrdPLGhBnIP17FPOXqB7BwNf1dldpWZyO7aEo7EHvZQuU8aBxs3Wf/95TphzJjWX7xXe
	a4e+ii3FsjeNyoTUjbTE6sYIoP7wLqmMqCwWd12DNDDnJIsKu8WznsDbkf5xDgsaPCYdcq
	DnZTCAT4mAv7r1ENOoOf8GZMRPPh94c=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=PJMS8QR+;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.179 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55d2b4a99d4so15729271cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872456; x=1797477256; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWQPQuDjgZ8JTed9DWTU92QuxDADdWJTfhHnd6BdGyo=;
        b=PJMS8QR+B6I9TOlw1/0va8onjnj3gsg8qvCAhcUk/7s5mK6rpvuCYeu7Y8xQCk9EKS
         IatpK1hm9Zykg8TurFnbEhNiP+SVodD3osGyVe8CVwmnMCpme8V2YIL9naCypa7+EtZb
         zEyJr7F0oYr2iAT5W/kmrtPn+xBJVMTr8b/CRg+GgIWn4NKNs80T5xP3nI0jCNyndPDd
         TqCPfwKsI8iax6nK8VgGGL0Hr7rVNp0fljN7tqhdD67eoaevJj4u7zK2xPP0pSYHTdt3
         uXrUMnGrSEVsZQhdKebKSO9Pjyndzjemj3wezgiqp3/VDGbYaUnTJ3Zawy0VfiIm7PO9
         zV4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872456; x=1797477256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YWQPQuDjgZ8JTed9DWTU92QuxDADdWJTfhHnd6BdGyo=;
        b=2JdJW38J/fCjzsA0oXUzJOpqllALt9ownZruRTbgE0OaK0zzMtIxhUGpjsQvpXHQVl
         nlRZxvZA4NTrfAPIlkXx8U9lcookfXVgyWz9EbNjr9u9EcRdqabuxgy9Y2mZLWF3UNP1
         RaQi/fyr9eq1VRx0PyGcmPwJOxmCfZkkU/l2o3wdEyAJNrjEQnucKu0zLjJBjl1KZ19q
         TWmyvQZwmDK7p33xQd4Ey5T7HLRN13GDyIpwc/RVp3GdkP1Y2xKUv5zsOuPBz8ViRq6v
         IP4s1iDTOKaSEVL9QY6hA9TE/u9RZc7wR9XcGSOd0IPrZaupTjr/UmXpMAGnpxdR58/4
         XjAw==
X-Gm-Message-State: APuU4Z+O2XLNfWuJuBK5+LG+UdAeaKvWaMGILiAnp8JChRZiJ7YxooQH
	rORAGxQ9sY9mzWEvLWZfSpu4WVnLKFSlYpHMKSnU1Nac7Uu5CZLFEf3nhCsqOZ/+w+XWPfmtu6m
	onuT7
X-Gm-Gg: AZFdTZff8CmZL0Vteb0wsH0i6FC9enDdArf+sqcQ4wWF5eCM02mc+I2m28k0p8poxxs
	+vfJAj5HEMml0ZVTmzvFJzJ+F97u/wSpZub+XW5JkW+ERfhOFCX2pVa/bIzcrLo+qjl/a9djHXX
	WE57YQe3rSDwjEfdq4p4eDpvg2Cdx5byckFqcoUkChojBhBD5jzRdvrI2ov6fD1pcWbXmqrihrh
	10jocTTMLyhjhngc2tvyaPxjKhxT5xRC5uRucpkQd1fMYfl/UQdg8vfdqCt33bc2GAmb1HFteIK
	I4qnEckYdecGM6wB0INwiFQreYDliNoPsGIsOmJPwVLQJ/6Te7REA8UOlqGux3KGhu8R5zFclbf
	DjTBmWF4hCzW4C3n24VXaHizdSuuBq0wn0yczbS/A6kjE+qeZChr4Gbd6Gf+GzGhmeJXLySVEAV
	K79KPKuz+Qkr2dNYR2PT75tWXJJ+IWwWucWQuFVlJumn9wDEaHyky7Z+29oWnQce6eaB2IWzrbI
	R7ss8nNy30DpTmtvnschWIYUoH5CStdukh2BF6VuKCnQNcMYX7ClaGRVh945WJBTnj7v3gz0mD0
	KyKPmRils3JHq3sR7V0wymzq72aut4K2xAnjZxq5GlCpaZLkAmenyByiVX6K/l8pud9N5vA6m/4
	y0GjrbOF+gYY2OaYnDFQBb2DCHj1V
X-Received: by 2002:a05:622a:5a14:b0:535:1f5c:e489 with SMTP id d75a77b69052e-55e7d8ca725mr75401981cf.5.1796872455687;
        Wed, 09 Dec 2026 19:14:15 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:15 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 05/10] mm/madvise: factor huge-PMD folio processing
Date: Wed,  9 Dec 2026 22:13:58 -0500
Message-ID: <20261210031403.3567263-6-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 995BCC000B
X-Stat-Signature: 8dn5bqmzpn8ktb3jxde4z56t1gogcdfz
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796872456-884744
X-HE-Meta: U2FsdGVkX1/qo3AYDI4w9LvDBi1D//tSiDP8vJ/GnmFcvI5k+rAhBpzeald14l7+W8X8pZV8Qp9KcewzMHQD7PIDmFHT9jhN+k2SkdrGPmYOutCWyq2UCtBxkMk8ZRnWlds7jtW28k00FRZofOS/2OiVQedzrgtlgFdLorbBdJxlc5myYOUQU3ZjrDXMAr++2qf3IVSkP1GGCDzbWl7vuBVw2fnpGCMr0n3X6fT8HklctPbz0lbZAzEH/4V9yv1ScbjUdplvQM6DmtamvzqTm3QoAKzXyTf7KlygmABkwdQYs7VqADQn8CiNz95Dog6sude+iLKzrKTt6Inmw98VMRTMTwvcGRVz8TTm7fGKCdx1ekmQDU1XrE+scyWRX5dQbND+ynKTC84lMFx+/B/ZsJZZQnAvfpBPtpLpZhnak4+T5vTrnuOF/DWpBA3H9iRYTA7K/rd77QFdRXBLj47Q0jigRUqn/SnMhZ6lKdIrK96R3YKGGN1JDogOP6OXyxL7tlbqwagO/YEKXZ+3r18WnXRnEZebT14hs2xzcz9bmVVxnPE1Ot9o1lHLQEurFUu0PcRvOW6combGYJqZmGyxP5cnRQEHbDgBdqNwPAvcV5Oql2wi+TGQTW9YrEe9zAjirCUy8jiEE0YtWamzzTd0iVIGkB6E+3Cu5F1Wa2qPqb8m4ZwmEDQBLwWDibyWr8usxHUIVdfikaWoSt+GSbS5mBF/b86FGNju39IGwNxuN4rf6hZdJu10WFKvsWTXGkHfXs3te6w0Fi5/DJS9nKgVuBhi5lzr1EnPwM/e42SGSnDaXrxrGOzPM52tZsKJdxnKdIuDbDti5ICDTrophz8uv1HXY7hxEcHZOX7j7AEMNJzemgAzoTqKDx3Bwo8inHlUq548K+lKBqYWNg4p4BZ5FZ8lKIEZaJN5VYnb+0oO5tHG/PlcHmtl/l18MtY+iKPf9ls3rRIuYovl2ZtX/oC
 E5FrFjJL
 /AVDhvgQg9GV2xSa4WNNB2NVhKaIdeufkcVywCm7BZzuSpzVYWijCH3IE9d0Z9z1kReltRPYQ9ThKN9E3EJATRgOC8sEgszP9fOoutPNSmbLhceyafF4DmixXESSp0jXTheY00G9BjrR0yy4QllcfTGDpK0XOK+t7DxshlEM50jSDFOdBTHYTBes52bCBtBRTlFhO7MgtWlDpVGEZgDRwHQaCSWlJNUwrY7gYwa8Iwb5Y+MoP+sUU3HTPVvEtaLE7XpDnVHt6GTboznp+Qprk7qij9J/gKxGxLGe+XkGDdpBQpuLYzbzLXAz80H1ofMmlY32MxC8EXoC96gjHwDl8UaqKorRdGWX7WVDSHz59CBemPlg1IT5hTVUKCRqUPXpRShMq3+pXq2tDbTgQ5D7GbIkpnPhetkgHsCTsM+v50TyF9sVKF/znrIQtIXPn/eIjxDiFQLOVIJlRWlJkwU3kkJXwZ5u1gCzG/VFSfGTc3ZFMvW5Qo45cKngzKWZcQ09R7E4L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The huge-PMD branch of madvise_lru_pmd_entry() decides inline whether
the PMD maps a folio worth advising: it checks that the PMD is present,
looks up the folio and applies the shared filters, all between taking
the PMD lock and splitting or advising the folio.

Move those checks into madvise_lru_huge_pmd_folio(), which returns NULL
when there is nothing to do, and move the MADV_COLD young-bit clearing
into madvise_cold_pmd().

The split stays in the caller, which owns the PMD lock that must be
dropped before splitting.

No functional change intended.

Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 55 +++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 37 insertions(+), 18 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index bc3ff71c9f5e..37612ce7fba6 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -440,6 +440,37 @@ static int madvise_lru_split_folio(struct folio *folio)
 	return err;
 }
 
+#ifdef CONFIG_TRANSPARENT_HUGEPAGE
+static void madvise_cold_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
+		pmd_t *pmd, unsigned long addr, pmd_t orig_pmd)
+{
+	if (!pmd_young(orig_pmd))
+		return;
+
+	pmdp_test_and_clear_young(vma, addr, pmd);
+	tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
+}
+
+/* Return the folio mapped by a huge PMD if it should be advised. */
+static struct folio *madvise_lru_huge_pmd_folio(struct vm_area_struct *vma,
+		unsigned long addr, pmd_t orig_pmd, bool pageout_anon_only)
+{
+	struct folio *folio;
+
+	if (unlikely(!pmd_present(orig_pmd))) {
+		VM_WARN_ON_ONCE(!pmd_is_valid_softleaf(orig_pmd));
+		return NULL;
+	}
+
+	folio = vm_normal_folio_pmd(vma, addr, orig_pmd);
+	if (!folio || folio_is_zone_device(folio))
+		return NULL;
+	if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
+		return NULL;
+	return folio;
+}
+#endif
+
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long end, struct mm_walk *walk)
 {
@@ -465,6 +496,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	if (pmd_trans_huge(*pmd)) {
 		pmd_t orig_pmd;
 		unsigned long next = pmd_addr_end(addr, end);
+		const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
 
 		tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
 		ptl = pmd_trans_huge_lock(pmd, vma);
@@ -472,22 +504,12 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			return 0;
 
 		orig_pmd = *pmd;
-		if (unlikely(!pmd_present(orig_pmd))) {
-			VM_WARN_ON_ONCE(!pmd_is_valid_softleaf(orig_pmd));
-			goto huge_unlock;
-		}
-
-		folio = vm_normal_folio_pmd(vma, addr, orig_pmd);
+		folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
+				pageout_anon_only);
 		if (!folio)
 			goto huge_unlock;
 
-		if (folio_is_zone_device(folio))
-			goto huge_unlock;
-
-		if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
-			goto huge_unlock;
-
-		if (next - addr != HPAGE_PMD_SIZE) {
+		if (!spans_pmd) {
 			if (!folio_trylock(folio))
 				goto huge_unlock;
 			folio_get(folio);
@@ -497,11 +519,8 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			return 0;
 		}
 
-		if (!pageout && pmd_young(orig_pmd)) {
-			pmdp_test_and_clear_young(vma, addr, pmd);
-			tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
-		}
-
+		if (!pageout)
+			madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
 		madvise_lru_folio(folio, pageout, &folio_list);
 huge_unlock:
 		spin_unlock(ptl);
-- 
2.56.1


