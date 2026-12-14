Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34D1A606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MK+8nG3u
Received: by kanga.kvack.org (Postfix)
	id 4B5706B05B2; Mon, 14 Dec 2026 10:19:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 48CAF6B05B4; Mon, 14 Dec 2026 10:19:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A1BA6B05B5; Mon, 14 Dec 2026 10:19:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B441C6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:19:10 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3DF53140E30
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:19:10 +0000 (UTC)
X-FDA: 85542946860.30.AD49948
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5C95B40013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:19:08 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MK+8nG3u;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=gserdar734@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797261548;
	b=nQR4tKsMso35t5KQ4Nx6ZYXUs3lGaNvimIf3/zkdF7//ekoJr6Tp/7SxlGbu2GX6R6QnlU
	t+mGyt61rdW7pWx50cuvsqNTBZ4WMKLtlGIi1jcoZaEez3iqX4dPmKYU/kr/D12FwF4PwR
	tpDFlPDZNdD/eyMwurtSqxYoKm8nFjI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797261548;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=IxM8ywHjHoMsUsMY52XBFAjW8ckDqUCNX2+3H4m5pMo=;
	b=apG+cpdl7IvM2UTmO9sd+wwBjgKA8pED8joGd00KywQAEPzE/aKC3xu59gRMgtgFU/g/zB
	J2Koj8VhLXmdbg9dZrA5L9kJLGg+ZIRIojIL41sl42NKxNXTLX4Yvho/2gtEy7W6TAxXi1
	1JwrQwtTbaS2RLH6n0JHGiWNNnVuMbQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MK+8nG3u;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=gserdar734@gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so22384155e9.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261547; x=1797866347; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxM8ywHjHoMsUsMY52XBFAjW8ckDqUCNX2+3H4m5pMo=;
        b=MK+8nG3uDKV28JJRBxnnGo4JNWYqkllKgcE32vZc5Afhv32nSdgXgpc/couzXQ9PNr
         MxWxCotzaTPsyoUz22QRqx5DrLrqs2PziSTqNtEkI3lBYKATa/uBmiaj1oVQs81ApTW+
         HoraUxailR5+ilIGnIAdTUMDqROG3bRorjaba2IPHROxfWeV9Nr+TtqhCCM1mTkCQShh
         tKD7MbqCQyplnBEBb6VQnXV/xI6+GDGy92h9/Z/obnEX3jqq3/kHIU209nBjkJQAGzqj
         myTvqzLBAtLf4TuJ9exEG89EqnGYzOrN800HO6aUy+E+cYlasyy0eqiAAWQaG8iZZe32
         5OOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261547; x=1797866347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxM8ywHjHoMsUsMY52XBFAjW8ckDqUCNX2+3H4m5pMo=;
        b=Ho8EkJgDncj9I28jMS/COGEYmTNNYteLaQFI4gDsdwuZBcYe5CSo0H6DgXB8/MD/15
         72tqi8w4raHs1gtInZ2I5hfrD5oMfu7EBjSdZmGKWT0saPzU3gWCwoD5Y6BIKHj2PbXp
         EAMTgB/FKNiyNqA3BzdyUlvTrVZcTK7oFN6bom0WctUZfELuoor9nMU0tC1/ExY8dLiW
         QTROVEYf+n8phK0kXEodY75OCaoYScNsZmB0nq5O28LC+oVT2s4usDQqcRvXr3eoye5b
         dMV5C8MonZouOqPLpnyC0EX1G9fAAX/ekOkRSRYRe9kMPWoA18LOOnVcF2j+3L17AVjz
         pKHw==
X-Forwarded-Encrypted: i=1; AL+hErFb/MKXkKrjPErdKkQd6SC4zYC6hkYzo3ezXr0pC77Y+e3ZdWaT3ydiaIu9vs7yJzKTMRewJ00/Xw==@kvack.org
X-Gm-Message-State: APuU4Z+fgkmsIfEQ2BHWQzGW0fUrCcDJ/kLtdyJ7AxK8cMuk6dNeECv/
	H8sTeZ3yOyQ9uaE+pDPmvraqaEt4TEPbg06rktdtyT/cOSsyHtcSJaJ0
X-Gm-Gg: AZFdTZeJtyKPUVrQdIZVIBIdqTJ3faVEPm6bfRx10vr/Of40q/3bl/7vwlygYY21zs4
	rGdbt7FYRH1I+b3sB2Ss4vXDJIUd+ANyuP8612nJbD74H5kEQdRynrZhp42ThjzpPfRbnvKx7tJ
	XKRCf3c7n68UnS9/wQbqV+fo/zaa+EB7U55DVp6V388sURZWv0lxIuGTZBqrvliDyMjVHEXCGGj
	1RNxlqg3RIq53uRlTD9k2DdGZBF8++gHUwCbEqZfJllFRqa/Puscp8aizamIyaAdfWlF5Zxfrsh
	92vGNqhXzR9/wOB7VbbGAcY1matUfgkb1adU2kL0QSUHp62cmp8Qb+8lhZwppHJkR7UZQqI0HTc
	zLaC//Wl7O0t6072vh3lxQuuUr2BNtIrYf0d957j/MDHEyLLA5nt98+unwkotovkd4/1z6lqvtN
	vqziS5T7tHnAWWWEpBvUnFDWUrMNnrdMGwLU8Xf8okRc4ZRRe3CT6pwWdWoAXFhfdrzQSssqYin
	1pTwL3ShrIcSABadSePRU4194dbyMVNYFb+ss1auNBFzUl6eAhqQFsDC9a+VkrF5ZE3N21fu06E
	csJJNILzd0BH5rs4df+24seH4CxHIytQMg==
X-Received: by 2002:a05:600c:c0c8:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bc36a1e6c9mr89700295e9.31.1797261546646;
        Mon, 14 Dec 2026 07:19:06 -0800 (PST)
Received: from cachyos-x8664 ([2a02:e0:e207:4b00:f195:ca02:644d:a7a1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16449515e9.1.2026.12.14.07.19.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:19:06 -0800 (PST)
From: Offihito <gserdar734@gmail.com>
To: david@kernel.org,
	akpm@linux-foundation.org
Cc: Offihito <gserdar734@gmail.com>,
	linux-mm@kvack.org,
	Zi Yan <ziy@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>
Subject: [RFC PATCH] mm/huge_memory: skip huge leaf check at unchanged VMA start
Date: Mon, 14 Dec 2026 18:18:43 +0300
Message-ID: <20261214151843.292318-1-gserdar734@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5C95B40013
X-Stat-Signature: eu8tj8r6x7sqjj5wcj3zz6bdtyjntjb6
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797261548-590416
X-HE-Meta: U2FsdGVkX1/MkqvS8VwLVDd1U5MxmCUaqBAYPNl5ge6k8oGERopnveCgHa5Ec1tneRMnbJ5WIvq2dYo1CVXgdXriSEhGpk0LHAR6U1zm2FQO+nl1hxJgHw3K8TI52nghgtmZVZ1zyW2hJ82S84jkc9TE8zNHpLrbKReQdtlHe958OPg/RZtpOCOWRuL3+JPJRf56HGSeHUZ+LcbgXrGCFEqSafw+sbDuMwmMfTSpCTVF8rRNXqKsZFCd75ir63aBjpQYGBnTRDpxyYpWbGx0hOAXvQt141Fo00fNyzsuFpLrb3R9ywrvCNcy1CnzZuK2SZ2q/AM3TyJyKHEyqtvHsuwhlShDOw6s0TZXFAdASWDWpZDHtbEqyipk5wbUNJngSc5vmGSY70HFNLctRsrYC5FhXB7VxZX9rXKaJ9XDRIZvT2joO+ny5VfHrzEFygetFNSIzSsg0SS4Cs46T8BmpUEo2W+6QhdeZdfGqzXXYWx1KkUJkCEktNiF6M3VuvcMOCZsq35kRO/wyI3NEaEnahfDSEbIQdKj3kJRhA4lZ1cB95CUGlTv9KExLeUEjhgeHqJK/pr79SVXuPRwZ+uoZKIqf9m8o/5Sw+XJe4ev8Hur1p/18HWu/RlNbFMa5MhHXSTnI1jGvbnt8YVRAWo3pkmsuz8y+ymBzbeyZX1bCCOLPvvvDC8F9lhOfx1fK/ckFASCgkrdEAFw2FbntYmUmzckJyucIfwiDGnJxc75Nd93xQl5dzeuAj0qPxFG1vgNMo6ESYQsymtNoX5fB3YYkY9IOvSCAqqTx81JYQlCGoBlimVkGfu2D0aP/0T59nkgzmw80EcGExpvQbQzpWFIpECSVPM4xfGU9W1x3TqYXXVqejm3tUZqOZ0t/tZH787tOpC6SZ4CmFfrkmeY3K5XTKWmdSkcuYoOd2t9dS2QvtMG3Kr8VA3q7WQTBZjgsVvE78UoEmrWllfPWR2Jl+9
 AEvQJNQ4
 QxUzulzrhTw1Fcz+9FNex5XMLzGrLArbnu4WZjwBsOsCJET1907tshhH6nMNbaTnDC1x/qqpIm04gKSQRWVNVpjBMiKxPmqfflrLbMAtMbWWt/4tdR45fiog7KK7mNExrjvAANq2uCEbxQE/lRXmoMYXI3G2Kidoxo0iPOgX0i4ss7iAJp8gxcM6SIwRaMXqmNruOHIMOoMe5LLMT2sYhLUBwXXuaSr+laWnnKxYIHVAWixul5WM/bYjazcdsakD+7k1dY/XX5EjA5j/EJlyhPps0YDhvDIfo5siMhowN5uzYxgAdHk+EbuJ0eCDsbOO/2RbuuLR7QsZS89kDEQ7iWMphjFz3zE1V65pJLYI9HZ/seRa7CUQujEvcK4L/Jtig8Ro2yj2Ue6QQuBJ8kTO43fdGLXdy+SY8Yqh6PmNXLFQhqUvSKQ91tz/e26h4cw2EPH7NTKujUa4mPR4RNs8OCeKR2bQe2suacLuN6lzjpbHGCoSgrlG2eeNoCln4Kc4uGsxTOV9B9QH22RnlSIPeVa9CF4OYVj+eYDW7Gr3mgolZT09+EbnZBWVzugAJ5jN3A4yyM8oRMpdCQz9K6+2P8tDRpoohRtWWeOC4yRRqEmoCuUtkDKmns7fi1uKGc8yd82eIPbnXMZhmkTD9W+saFYU1hZzeCzXV6A/ye3frggsDN/mqu9RcSCKa5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vma_adjust_trans_huge() checks the start boundary even when the caller
passes the original vm_start, as __split_vma() and vma_shrink() do.

For a PMD or PUD leaf to need splitting, the boundary must be unaligned
and the full aligned range containing it must fit in the old VMA. If
the boundary is at or before vm_start, its aligned range would start
below vm_start. Skip the call in this case. Keep the checks for the end
boundary and for the next VMA.

I tested an anonymous mmap/munmap loop on a Ryzen 5 7600 in QEMU/KVM
with 1 GiB RAM and two vCPUs pinned to separate physical cores. Each
iteration maps and unmaps two 64 KiB read-only ranges. The ranges are
either separated by a guard gap or adjacent so that the first munmap
splits a merged VMA. I used the same config and thp_anon=64K:never
for both images, with boot order baseline/patched/patched/baseline.

Median throughput over four runs per case, in iterations/s:

  Case                  Baseline      Patched     Change
  Whole VMA, 1 worker    340,976      337,343      -1.1%
  Whole VMA, 2 workers   441,588      389,202     -11.9%
  VMA split, 1 worker    240,459      248,703      +3.4%
  VMA split, 2 workers   277,678      218,476     -21.3%

The one-worker split case improved in both adjacent boot pairs
(+2.7%, +4.7%). The two-worker split pairs moved in opposite
directions (-47.6%, +20.8%). I cannot distinguish the effect of the
patch from run-to-run variation under contention.

Both kernels passed partial unmaps of the first, middle, and last
base page of an anonymous mapping backed by a 2 MiB THP. The test
checked that the hole was unmapped and the remaining data survived.

Would this shortcut be useful as a cleanup, or would you prefer
stronger performance evidence before considering the change?

Signed-off-by: Offihito <gserdar734@gmail.com>
---
 mm/huge_memory.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a9..cb3ba35fd 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3607,8 +3607,9 @@ void vma_adjust_trans_huge(struct vm_area_struct *vma,
 			   unsigned long end,
 			   struct vm_area_struct *next)
 {
-	/* Check if we need to split start first. */
-	split_huge_leaf(vma, start);
+	/* A huge leaf crossing start must begin within the old VMA. */
+	if (start > vma->vm_start)
+		split_huge_leaf(vma, start);
 
 	/* Check if we need to split end next. */
 	split_huge_leaf(vma, end);

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25

