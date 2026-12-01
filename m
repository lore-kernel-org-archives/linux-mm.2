Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68E58606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3ClM0Cu
Received: by kanga.kvack.org (Postfix)
	id EC79C6B05B4; Tue,  1 Dec 2026 06:53:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E76146B05B6; Tue,  1 Dec 2026 06:53:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D40356B05B5; Tue,  1 Dec 2026 06:53:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 992966B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:53:48 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A0ECD120E2F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:46 +0000 (UTC)
X-FDA: 85495254852.16.BE3B4B8
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf22.hostedemail.com (Postfix) with ESMTP id A6D1AC0009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:44 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=J3ClM0Cu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126024;
	b=lut059r2u5EnT41zllac3kbz5EPW/H7ERqhcXGwThjv1aCCjUZJtbNJF8B78TFWXji+UuB
	YmpPNuwU4oH78Bn99+S6fSD26Nzb7B8c2p9u7QCPkEdgrXbtJ/DKJvDg19wL5CGyY6aERq
	oC3dNbEKmaCoWidJusms42x4nuWX5sE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126024;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6/mQszcsScWe1VAB1dOzq06IF2cleGbNvSwDxHXK3E4=;
	b=u4TJbl1anzlUSmz0m59drOM7huOH+yU5/QgNLH8LSwyGiT+9pOq3ryVakvqqCWWmfEE77s
	N7bFfUsbjmjkN5G70gmo+GwdXm/ILnTfLBTkZZwK8Wy2RX3Iya0NQ5ON4eDOBJNFVpOv5U
	ANUEKg8gk/uZH79RTWyUWtXIQCm2GPg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=J3ClM0Cu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso83527675e9.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126023; x=1796730823; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/mQszcsScWe1VAB1dOzq06IF2cleGbNvSwDxHXK3E4=;
        b=J3ClM0CuglVR2gR73DmFZ8/zmccE36TIRcA7nmEhz0VUZphapi2m+W291pYJH64Nep
         MWrpoT4DS8GdWx50ECHLnT275qZ8b0jlkCfeRTiUvDo+/0RuPcLlK8Vx82vQ5ig7MMqL
         KeCFTeXeVVwJLHOSrYzH/lPPsbtUw00wGx4p4hvbQQv8IC3qUV0DczK9aRP0+DZgtH6N
         Z0grhG1B6G73kk6jowb7qtF2puagB6jexpq9bCYAsab6yAaLujHVH79pR8g3DT8PZJzO
         3cgFlacPVFCTsQ5A0rGxd77+c6EWom3CrSjHUNlrzpJMORZjexNxC0Lvq989l/3B4/5J
         Ej8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126023; x=1796730823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6/mQszcsScWe1VAB1dOzq06IF2cleGbNvSwDxHXK3E4=;
        b=D7HFZW9XwXvZddoGn1xRR2DctJ2Ya4qAoCr7NsuWsH7etu0enYe07zjw9WlrzS33Kz
         yxcKTcl5QKI4jVycAt1vculE2s85bjZNumsi5Qemo5g+gNHUbo4t8g/nn+VTF2ilmNWX
         Z9AqFcYUNMQQubwjydSBHGRRDXkqQ6IZpCwu2RLyRHZlK86tNFSeUka7REM3pwpxG82i
         eMtfETKaSSB7AjvuudDCoyrWINyhED36fnSoE3QJo2MwL1NjZCsq0NQFvtJ7zwFO+X8h
         b7f2a+znxISCMm5EfZEdc5z2lULQnk6tcmuVZttdbt/M9ocIh470/zo+i58Y/r4Ez8KA
         VtGg==
X-Forwarded-Encrypted: i=1; AL+hErEJ2JLTJ9E6MSQdySeppz6x9pMvmzLxdc/AjEbN1WIncwau5l5rk2tft3ADsHpUqQuZr9GRrjhzcA==@kvack.org
X-Gm-Message-State: APuU4Z8BcgLmut3A4I7rgYqKIdgTkLbyy/nskAJb0YEQROHKIpjSGxCa
	8ndGIfRAebVgHTvWuGf6wX09KaVYmMB2s855FjAjh0SvJJNRyGHHZRDv
X-Gm-Gg: AZFdTZfUTbJfNDx5HNeTrrqxfE5zzIGG847J51vJRAZi+x3DBIB0Ps1n2LNy2yXIsgI
	jyhVJPXTolsscWWfT96UB4nM4Hnk0hbJvM/sWWKlyZrQOWUcfGoB3dL+mLPvpU8QxMtZzEJkpBD
	VS3Ww9HmX1B43LTPVJSHag74hhSH6c/RhScSlw6PEfS5Kpf7K37Ac3KFMstrNq+O7jG7J2STMbA
	si0FdzWaZK5rWorhdPswglNGHBQ1XueeXM3pXpW0MdjmJ747vIkoU/22lXsO1zvoXVsvQS02vWU
	rWSuHcbwlXSYdNF1Xdq/Z7bhYR+3uEnHdYIBImncABwsHZ6DaVaei++43YnxKPuaz9xwzM9m0Wo
	Gojn49ANVy+3w6enzAsPMJ+2rmRv75qQvU2bNaQR1XaYOZ81VMe1Y/jMfkJTlmsCmTjQ2LALlyZ
	pDjNXaOXKwYciDY33w0SV5DOVZ67nNUKl5BPkxMHN2sJyeN5LD39njhWbRAOAA02rEeaCRK6P69
	TIC1SogBdD3MlTi7V640dOkLXd1BMYbv6Mjql6+IyvVGUyl1ieKbz5OvZOyWSgXduaWuU84ar4J
	lgqUIVtdJZWz1XtXO1drMoJ3Wj2KuSV3PW/OtopTvyTk+m+dCWJ9nN8o77NzMSiDaKE=
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bb8881fbd2mr736303325e9.28.1796126023044;
        Tue, 01 Dec 2026 03:53:43 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:42 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Zach O'Keefe" <zokeefe@google.com>,
	Hugh Dickins <hughd@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Kiryl Shutsemau <kas@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Rik van Riel <riel@surriel.com>,
	Song Liu <songliubraving@fb.com>,
	linux-fsdevel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] mm/khugepaged: allocate page tables with NOFS in set_huge_pmd()
Date: Tue,  1 Dec 2026 12:53:20 +0100
Message-ID: <20261201115332.88194-3-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ttj6afq557ppsx76wty7dzoggcutr5ff
X-Rspamd-Queue-Id: A6D1AC0009
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796126024-385595
X-HE-Meta: U2FsdGVkX18ZlqzMYrb43YTKLPnKIfypWVVrc24IazRn8zKfMkszfOlQC4J0kdfiGL4rqOO5PKisncsU3kRgijujT7Jpvvzhl5djS3VboAx9tx3IJcnzLA/Df5Sl2Efp0VT/KX5Ghkkc9DVa5e7gbAUptWNFRtVpMmdoK3TTghVOXcUsnU1L+InXikQDeke3kZ0AVkd9hIb0Mw7n5ddB+lS0GbKP8p8mKT2wl6NSR19VZkM8zBrpUuJq6oGhrdisSwr5ltIJnbZXM95+PaKE1AkIHt8ty6oh1lWpZjYcvGuwS0f8XnL+ASC4VCnjL6A4NWRUiEHj3FArpzkjhEeoXTi223gSUpAB2txTR8EZieNjBfY6yIave3sDFZFptvxrxUcKHi0uDxZpj+pLwzaAqUn+/PiawRNvaPQ1XCKsKgBfycaTAsuu8BI/s9ItvV5msD8jXl21N2+8IneYi9YBaryXdUae1aVRVaDiEJP+MoBQl2oULWkrIHmz2nHww8s2tR60zwomfjn9xcVpFq5Ni/Ww5Nwar91aqOJHCsjoweedKL7TKHIw2z9LHdrZ2uzQQrXWRx0Tu+/sLOBoyw8Kfc76Q3Nqg8PpZNcuGZZdGC253weD6yovY12lEOwOfQm+QksPIdEmr1s90mME3Afb6LrE6S7XhWfd5i5rF4TbW7J76NoBLHwbXjKTnTAE3BYLv5CbdpKajqqgBDJhIgHlOIhLewtClua6MSsKCz8Hw/9MtLHuCBlHGXChhspLDZVLe89KR/pQoKXuIN1h5dZimpQ2gr3jqLTM7plxkrfox0AJGNdXHkuRYFqhb4eGSnoZrR/j9xWtRGKvDQ+PuuLyo41KAGLy0nSVXb3Nuqo4BzoFw8vgGLq9SYc7/Chp3gbxESDhC4V4tRCFj37I6S1HeIixRVBla7abQXfIFvON/ksPUyKV2G+lovDhrhJfalqLo8DzxMXDonEKXCUP+33
 YbIft26x
 uQ93r+Gp5IZ89tHWKfKRnCEiNu1Gjkn2KUrxYqdGt0eZRZq4QJ2isnhnkd56E9Ee7jDkkxL09PBkqrA/rFB76RMZC0c7TqZ3NuxD2gJt/Q8evfqNlyXwbVFRqmPgiYiu6MXLRZtjoGMios7oyDtxRAoeryJSjpV9b/P9zPLRppDhTRkYpjsh0zwQuAI/3g7YlpvW3eIB0/ogRKj6cOauIO/yBTJcZARDLabkTEs1C5QkVV+1X0JRYBTEdqTkRGAn6vnapUGVKgVcKr5liuaBlyFdKd0Q+v8SoqsuzU+8y/NlwSn3/ctKJiNyZK/wxKdGIXIUuy5fAa752Wb+/lh6ataLg2FF2cSL76fHxaBy5tkkEVQOCizVCmK1htXhgOt5sS7mHMO+B6sBScvuTKsxTfJA6stz6Z8dw1INNO8gTNwo37X3jyaZ67+cPney0E2/wyqzfKY8SW+yjtEgXkE5mMml5EnO5c9IKzXvq5geiLx4cJ+GjsD05Y+GANarcGin2viZHse05pOjR8iOw6Nhzsge8BI84qJV3tm/GlUtHVKXYs11Nor2hMyw5rCs2gPyOXXJqiEVkho1cq+9KXBQDTugdX70wwCmB6kfJkMA5zuVpREpwey3g/tEMvlBvE22fIsONEbpuoPlOeloRY2G3i1SGcm+jeYsY36YjHKTbFoF6N1cgmkzAlfNiUdILcEZ6zEJICGRwxReyxsZRlnozZSLObS/ezSqW9SHBvkeAEX271KiR5CD65g0uCA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

try_collapse_pte_mapped_thp() calls set_huge_pmd() with the folio
locked. When there is no PMD table, set_huge_pmd() allocates the
missing p4d/pud/pmd tables there.

Allocating with __GFP_FS while holding a folio lock can deadlock in
reclaim, so allocate these page tables in a NOFS scope.

Fixes: f8a01513f574 ("mm/khugepaged: do not fail collapse_pte_mapped_thp() on SCAN_PMD_NULL")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- rename nofs_flags to flags, one-line comment (Lorenzo)
- drop the memcg v1 example from the changelog (Lorenzo)

Changes in v2:
- allocate in a NOFS scope instead of before locking the folio (David)
- the deposit table is handled in do_set_pmd() now
- new subject, was "mm/khugepaged: allocate page tables before locking
  the folio"

v2: https://lore.kernel.org/20261127091344.113688-3-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-2-azpijr@gmail.com

 mm/khugepaged.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 93d4a6f159e8..d7fd5e471783 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1839,14 +1839,15 @@ static enum scan_result set_huge_pmd(struct vm_area_struct *vma, unsigned long a
 	mmap_assert_locked(vma->vm_mm);
 
 	if (!pmdp) {
+		unsigned int flags;
+
+		/* Folio is locked, so avoid deadlock against concurrent reclaim */
+		flags = memalloc_nofs_save();
 		pgdp = pgd_offset(mm, addr);
 		p4dp = p4d_alloc(mm, pgdp, addr);
-		if (!p4dp)
-			return SCAN_FAIL;
-		pudp = pud_alloc(mm, p4dp, addr);
-		if (!pudp)
-			return SCAN_FAIL;
-		pmdp = pmd_alloc(mm, pudp, addr);
+		pudp = p4dp ? pud_alloc(mm, p4dp, addr) : NULL;
+		pmdp = pudp ? pmd_alloc(mm, pudp, addr) : NULL;
+		memalloc_nofs_restore(flags);
 		if (!pmdp)
 			return SCAN_FAIL;
 	}
-- 
2.56.1


