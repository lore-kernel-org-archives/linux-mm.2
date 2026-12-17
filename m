Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B474606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiIlYMa3
Received: by kanga.kvack.org (Postfix)
	id 7AC896B05B6; Thu, 17 Dec 2026 08:23:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 736736B05B7; Thu, 17 Dec 2026 08:23:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 625046B05B8; Thu, 17 Dec 2026 08:23:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 277286B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:23:33 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6C2771A02EC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:23:32 +0000 (UTC)
X-FDA: 85553541864.11.760090D
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf18.hostedemail.com (Postfix) with ESMTP id AF5781C0009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:23:30 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wiIlYMa3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of dragonliu2018@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=dragonliu2018@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797513810;
	b=2UP42Avf1/HD2ye7hnI2y8+yFcjKxjOeHds7aMKAm0KQVNBeUeIumTaKnnoymt5HrpGsp9
	kXhELDfK6FEbKpxVGw8limyXHP/lgY0oJsZHrGdu3pdcCN/j6lkwEf/TE559YneIq6XlU2
	azKnzKNHtcuMtQR7E+9DVIqgeiKRrZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797513810;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Drfl9ZONSrNTY26DspSFd7+V8Na+F4x/8ysItHDfNik=;
	b=vopU2CWJAQuIUw0Xw62qn3ivubBADUiDLLZmIM7wfs27KppfYSyRqjrm+MRfZ9NhUvXF6S
	wEZXzbI2VUcDA/yI5SwLk9u5KCDvRXEbS9eeSfQxzA3TLDZwSk7dWqCVLXe9N4iL0mEeFJ
	AyFMG/N+VoY4bvGzU3gcNDCqZshno8s=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wiIlYMa3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of dragonliu2018@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=dragonliu2018@gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04e3bf46dso5169765ad.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513809; x=1798118609; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Drfl9ZONSrNTY26DspSFd7+V8Na+F4x/8ysItHDfNik=;
        b=wiIlYMa3qK+iJFajHJwcbg8FAT5uG9VURQZ0clwhy9ioArWdMDn2CQmjJctrDpGUsB
         IQalKg2bj3BW5jFPPEBNJzwsH2H9wI83b8eXseEq4f+bV3PQ+5JY/1oeKHNhEylPF7LN
         2pj5usjlXn3lb8r0/U+sfTQZNQgTfLCOwRvYdZH0nyFzTYoxcrZpxEALhFdRt5PHLzXM
         eD6zbTJBgJqXlB8vWZEemN50EE9+s9Rv/CFkg2qaZoFkgbb7Dz1VHPNvUA6qgA7w1Ds0
         u10NyXOllbxeOSJjHX+ilnZ3J42YTsQXtvkpu1S2cuPztsLtO58J7avXFAxGr1JqsWwM
         6bwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513809; x=1798118609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Drfl9ZONSrNTY26DspSFd7+V8Na+F4x/8ysItHDfNik=;
        b=PJNLruL3vJgaNDGwGNe0cYGF4mbdVxuSWJSlARD1zEU3o7RF5D3utuY7YOUplJ0HiJ
         NqBshkO7+OXrToq0saYsTiEJmoTHFpiCjHurYszJmV3RQ68xyFd7wkTvwYh5Hy5f8Io1
         W0Id6zqCfn5h4wuwJ5+xqvrHinZDltgFUtwPo2hyJYtBcNec8C3opX0jCDzCRoYY24CG
         YUcz03wFScJfzrJJeLEmK48cdPW7Ppy3j6DGwu24LpLRGCqQJaJXyYvLdH3eV/LT76Wr
         AzJgpfVW8mJh3jblkJTDSE4wqlyw1wz6k0ZjbUWiWSQkSoOe/V4yRa+vNuZHDiA7km1Z
         KBaQ==
X-Forwarded-Encrypted: i=1; AL+hErEkUvAAWx3vCNMV9xn0D7SqbThF8srQnMs1sqlpd6085lqXfFG/pZLpAvZ+t0Y6KYigdNG239+0fg==@kvack.org
X-Gm-Message-State: AB4q+uEyN/7wXrG2YhIYVv+l0mZ44ppZTZb/VPMDEcuuDeoriLBzwE3F
	ds2x6hUuOFpJvSE9DBGCKLiRzZl+XfxHc8gjTyygxMI/sYwJ0aqePjIU
X-Gm-Gg: AZFdTZcI3esPvFDqCad6uCG2OOM01uVDXv4DrapmE98f7DnhqAKqozNGymUapZPAqln
	7rn64SkuZzIyY9hD3usWiZv07D9DLE6UeMUwVA8oaY+yKImvlgp8RVoIAy6q0zJMk0SBorIcAFT
	5uOTLqif7T5uUtOhg/uGYKwwT5v6GBq3i7d8O0GyPE/Bg998CJoqPwrf9VOiNWYBwNzitAxEyjn
	jVr08LLe2DIhrMCc7fEDZNxRyhjvVj3v0dW8fi5/P3fosITb+GCn2phBFxL5Hox5vciIONKtWWv
	y/8GNZCkUxKgyfhw5aOx9oa44/5cLbFIsoSaIkVUvn+0HsrjbFqe2dXnsW+z4JA1yxiwtHj+NSW
	1EMlhpCvPx2vnL1OQ5BNTkYajqPq3HsOaozK9hfQZ35aepfNX9k2SO11kHq5mGKFm4R8Z88SuxY
	SsAJeSAqDp8pMZF/sYUqVMMk8/N8OE5revdSb2QU2pPcw2CmupP4Pifr0mfRCTQ0H04Wd4CO+ex
	ZC5kQ0jtyuszm6LpJ6lhG8cPmABz1NDj3QFNyLKbE/llRWlInpLeU7u4xO6fMoRQopuca6407wl
	m1TuouRQ7O667kPSjepp6WePs3dmQ1UckHSTKCn9KQbNNym2P8jzdjW+IsVVdUAekV7ac46ze4/
	tarw=
X-Received: by 2002:a17:902:cf05:b0:2e5:98d7:8202 with SMTP id d9443c01a7336-2f548b6eacemr17534745ad.13.1797513809342;
        Thu, 17 Dec 2026 05:23:29 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm77834065ad.6.2026.12.17.05.23.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 05:23:28 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH] mm/hmm: avoid per-PFN fault checks for uniform requests
Date: Thu, 17 Dec 2026 21:23:14 +0800
Message-ID: <20261217132314.76063-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: za631cbixz57iknq3ktjjh1fde5eeh18
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AF5781C0009
X-HE-Tag: 1797513810-884243
X-HE-Meta: U2FsdGVkX1/xc8nziyfVskYSMCC1YbJnAPImbV9jVZzNLru4dp9S3K+VnS1aVjrdHH66aba1CWl5Zs41NPctSZkxlz8vKJ9zv2EjDXQvHDWweP0TMOixi8P1KWYk46K8pzlhgkgG467tk4WrwRNGJ/0SsS7cUFY8wkSOBK/LcFwitvSBEtVyXkbUXcm0uZ/NFDl8a9xS9++Yuol6v11A13aQW0YzWtODfXEYx9SPpDGAThXWVaXCt9GbJL9mLJ/TnwkAJX7plTmFzzvIiBjwH8xemm3Zn6ph7RAXV8hXmES/9RFjTzWMqA9vGtBwDTQHeRDyTAfUyWlUy5PBPRfcDZSRKCQQvUbN+ATa1tmRQZ86qIYurA4YLGHgJX2R9WUzda5m91LUJBi+jr4cCdXqyAooWAHxMqlm10NAc7fm8DBf1KEdxdXc6tk+agRMurOsuVQ7q8sSg4ncTzkKED1pzclBuvhM4aNw8fuB9U7eopjwdJ9P1mYAbSYR8fnwDetJs4T4qPmAoWS+JsjXmpfszN/kcKUg4hxdyQGNO2BvcUppCym8I0yVIR7OL5LwdemGqqfF6wKDnvhj+7XXt47mFCzrycniu19oUU/1rmwApuqCnVCSAxOs98dpIAm0IiNGlS5O4pjqI/PqvCiT8mdi1RZhGNxpzjmcZ8fXIjVOfJB7VGVeS+1ivIzVFXytfUnEsCalMCFIJqHJc0B0Fy9MTU2Yd3G5WGGI2mALxo3HmbrJtqubG9QkYuhmqnq0U1hLFRvPFzo692vYujsdi3MwgPOmc41xKzcOw/K6ITiSWkaa7V+0rIS/aA1RMJWk3s3EncNzyMdGFdktyBQCo5lV8OV5gKjJ3ErRZJ3dRzqb1dx64U/A8wZopjmiF8zF1KOahsU4I9ckf4mzKXzI2RHYDeI0KePxY7NCxZvGPF6miQG7zOSen0sHwKBxCYNcuWsOTHfwX84oxJ34IUnYLWE
 fdpnq/sv
 avaaJpAEH66kZSfH6RRWThyfElxoJ3CEWzmfO7f0UPV2yL0vylc27u5ZSJ1yIg3DSh2ruOnrQ+9LB57qkfjjsnuXv5CZBYeTr+b7CKc1bE7kfcDwZtE8ywg6W3t1l72iQyC1NrhVREUX06NRATdD4DY1980SXaPVuNa5ccgw2MfwzmJVDigpFulTFjJqkFgVQ7p5mHzZum8LPP625rvFrAwOQgxKMixH6/iNf23OjktV8EWvOxAyNdzwCXgCWMO1zWsZSXjez7pN7nQcirnu++RBbtVQMMpInllOz5wFJX10fpiqop0soxCCnqTLXoEx1GXyG4wTbbHXzBx4rwAfTkDFJUT6RHww55jYAf/ibDSYC3yMCUEFZC8D9eMAIxHB/mQl+iGyHnEjwWgLDCsZ3gmGVJW3lm/Zs29JF9GYOKPhfyO+r6FRkw7iE5wD6NayPR3FFV04a43RQPe5FFnS587uPe/h4rIQkYW2PVUmBdJZOnL16Ifk1HukLhewbwxtRKHAiEGuNqFWPgJ2tAG+ZQ/SPXR2460ijZ8flqaWLEzOfif9asERLhkJugDbIAp1Atq4azovb2BvwbNjtWwt034cJOsBfN5abWPkEMdCQTicXNnCS9CzqigqQxRSHBZey+s7n87L0Hkv6fARhYA5G355PlAeVKjUzCslsN6KZ8byPKFWBGDRMmyy/UC2Q9HLOPda8aFhTJKwUS9/D6sRUh8E5+7dbfHDShYyrU4BlvWsev34=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Most HMM users request the same fault permissions for an entire range
by leaving pfn_flags_mask clear and setting default_flags.  The huge
mapping and hole paths nevertheless call hmm_pte_need_fault() for
every base page in the range.

The existing early exit on HMM_NEED_ALL_BITS does not bound that scan:
it only fires when a write request finds a read-only mapping.  A
read-only request over a hole or an unsupported VMA gets
HMM_NEED_FAULT for every page, and a huge mapping that already
satisfies the request gets 0 for every page, so both read the entire
input array before the caller records the fault or fills in the output
pfns.  The PUD path does so while holding pud_trans_huge_lock().

When pfn_flags_mask enables neither request bit, the per-PFN input
values cannot influence the result: every page resolves to
default_flags, and cpu_flags is shared by the whole callback range.
Evaluate the fault requirement once and leave the pfns array unread.

Uniform requests then avoid the array entirely: drivers do not
pre-fill it (the reason default_flags and pfn_flags_mask exist), and
HMM does not read it back.  Mixed requests keep the per-PFN loop.

Link: https://lore.kernel.org/all/20190403193318.16478-8-jglisse@redhat.com/
Assisted-by: Claude:Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
 mm/hmm.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/mm/hmm.c b/mm/hmm.c
index 2b307992f86c..5c989710269a 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -152,6 +152,20 @@ hmm_range_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
 	      HMM_PFN_REQ_FAULT))
 		return 0;
 
+	/*
+	 * Unless the mask enables per-page requests, the pfns input values
+	 * cannot influence the result: hmm_pte_need_fault() only tests
+	 * HMM_PFN_REQ_FAULT and HMM_PFN_REQ_WRITE, so every page resolves
+	 * to default_flags and the shared cpu_flags.  Evaluate the request
+	 * once instead of scanning the array, which spans 512 entries for
+	 * a PMD-sized mapping and 262144 for a PUD-sized one, and is read
+	 * even for holes and unsupported VMAs where the caller faults or
+	 * errors out without writing the pfns at all.
+	 */
+	if (!(range->pfn_flags_mask &
+	      (HMM_PFN_REQ_FAULT | HMM_PFN_REQ_WRITE)))
+		return hmm_pte_need_fault(hmm_vma_walk, 0, cpu_flags);
+
 	for (i = 0; i < npages; ++i) {
 		required_fault |= hmm_pte_need_fault(hmm_vma_walk, hmm_pfns[i],
 						     cpu_flags);
-- 
2.55.0


