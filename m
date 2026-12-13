Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0AC4606A32C
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fIpD8jLy
Received: by kanga.kvack.org (Postfix)
	id CD0A16B00EF; Sun, 13 Dec 2026 05:45:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C80BD6B05B1; Sun, 13 Dec 2026 05:45:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6EF36B05B2; Sun, 13 Dec 2026 05:45:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 973806B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:45:19 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1CC92C0C43
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:45:19 +0000 (UTC)
X-FDA: 85538627958.18.3F5DFCC
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	by imf26.hostedemail.com (Postfix) with ESMTP id C8C7A14000C
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:45:16 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=fIpD8jLy;
	spf=pass (imf26.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797158717;
	b=KerlRPm0BDI3g1Rn2rIphPZ5mC5emCJgLjLyr/PE9fxwYPllKEGllHZbP1GK6hSRnEMUMk
	r0AUTcLazauzzLf++r+IJS02aR7pe66OKKESmBstbm+VvPVc2qcbkfgmJtsV6bc3/BKz0Z
	2IWNhoAeSOUYf95CL6H9y4j+mIYBP8E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797158717;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=nJXQP5yoNnOBmXAVzsBFO6CjHS/cg+elJxPzCq3hy9s=;
	b=jcwnBWjsrhems4zghGxTcFxEWr5ZtnQ7ZzNcsdvKhOR1mzeHZM9aBxadkLm1RX3vg9zfyD
	lDW1Zap5pWS34IFlHVBwCJrXpCsZm5PBN2czs2I1L4HKiwdljNM6fFsv5g3S6na84md90c
	/i2p1H8zvS/tBdPLGqFKb1bx8NRVlFQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=fIpD8jLy;
	spf=pass (imf26.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so800441a91.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797158715; x=1797763515; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJXQP5yoNnOBmXAVzsBFO6CjHS/cg+elJxPzCq3hy9s=;
        b=fIpD8jLys0rtpGIpGowsAiar90VhyE7RXURBvbi41mpZlhwS27iEoAWn7AvJDjlyz4
         cvmN2KrNsgjQ1jsnmHkmMrw1JL03Zcwdy9qMXQyQ+gweSJ/aFngjvTzPo1tRoevbHn4u
         xSf+N8/5rlH9bGy1dNjzKRvW0UVPv31fEBGLAq2zw/YAyjuBkeh7o59C3s57RVrB5EyH
         JQj8zytyWJWcNAh4XRWHjGhBLrBqz8Y6DFPNZsOSn9Ltmzfz9/YoevZoPpDE6DxuXVRY
         Ax8Iz0fzPpUYV0ujktXUyCTzaKClPRYSygSQ1d+gHIEYSOENr8XWr/0beiFyLnMWd41R
         ErFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158715; x=1797763515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nJXQP5yoNnOBmXAVzsBFO6CjHS/cg+elJxPzCq3hy9s=;
        b=YMeQPOgyNULMMr/fgg74Yskg8fA1afNAaS+6CvhAOcoRH0qUy+qv0fbG9fWkLxatdi
         X8yXJRwiggTTrAXig2wg23HpMOXSd8CWVFmMSXZsWxcGDHlSC8VAkLbx+2f4U1npk/do
         7l0ygle2t4MLm+KvIKfG6ansiQpmnTo8wLp1vFaNDzUxiMRJnynLYUlMXsuRgipx1AlZ
         CQCioNvfoi/RYZ7XbU2AyDc34xSO5GjizyZYYkPM/CMEgQTbrpB85bnQTFoiJh5TwcHe
         l+d8fzKEMOfCPJYW33CVvXQ/RsTqM2R7mMXRXw5Nm3TaqDx/MQlbgcT238+SxUkaQJUa
         38jA==
X-Forwarded-Encrypted: i=1; AL+hErE58qqlDsBaLDFAz6H8hQTMtrzydF5whE2R6NDim85ePNCaCeFdi5h5QTOe/X2zREONqQPz5wR0VQ==@kvack.org
X-Gm-Message-State: AB4q+uFAFvG5WxJoZ244GUJ8ik8+WEY6NVBZ+pcQKEiJL5GLyDlQpjgz
	CtZNVS4W7zu8M980w/pZxQknPY9OdqFCr6+GaBVyHBzX2Y9A+ta/pYl5NK/A9NVpjNg=
X-Gm-Gg: AZFdTZceu0CYPFik8eGx0jHUV1DK5Pnn/lxioX+kvqe8YYYlD1/CSaU7o3BLvm1OtO7
	VXkpD4YbI46ElU5mE6URqkySQv57Ih5XtPNgqTSXjHvtKlgyZMRn17kWdHywI7Kv5CMFnrFHCAn
	e4KS+jYq+gPOH05/IB1rPtrpJzLS4EQKkwkzvz2LYpSHjJxGbUEwqlGHA71JNUEsb9quOj7SLHh
	+6S/AwihpfetRk7szVtYZsW2+NC9mq+gHxFmTsm20rGRimV2kc02d+FAquKezavtXSiZRpewUV0
	lYmixcY4Ec9ot39U9M2/+YIkjoiC19WjrNVNAFPf5sfXYJDVs3Afx7MCRlVm2Mh61N7giRfsf9Y
	2C4+L3ctj2PazrVnGugj15s5KrSzlHd+iWhkGzkWbbR5iiaeT5RLW6zr9HBe0/hDCdkRlBIydKR
	ISpxaxYCwI+sRMKTDh9MS9wnqiJEM86u0+nYUtsSPVvNwbLyB3CxihUq4n4Yszwv3HMU5KRUnSX
	nfgYCbTuPJgUxcv7+wkgjRT4vsP9CkzoOIIFBRFyoi5jT3b7K4i93F+YSSBKg+SQimHsJAPk30o
	Ez/vga1LV9z5yJo3jPZlBCGP7fIefJ3nZ+FW7u4IsSsio/q5O2f256hRug+2oqEmaeWI/bdC
X-Received: by 2002:a17:90b:51cf:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b8ea027c4dmr2268548a91.52.1797158715493;
        Sun, 13 Dec 2026 02:45:15 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm11511615a91.9.2026.12.13.02.45.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:45:15 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Chris Down <chris@chrisdown.name>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	Muchun Song <songmuchun@bytedance.com>,
	muchun.song@linux.dev
Subject: [PATCH] mm/hugetlb_vmemmap: disable HVO with KMSAN
Date: Sun, 13 Dec 2026 18:45:07 +0800
Message-ID: <20261213104508.883929-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: C8C7A14000C
X-Rspamd-Server: rspam03
X-Stat-Signature: otbtwhx6ee5wj9h3375r4rge1jgufqit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797158716-472748
X-HE-Meta: U2FsdGVkX19RubTCKAT7ZXtL03VFwgx84IoeJ31pkF37bh22pwg6dpJ5xkgejwkdYP2gqd1MvKzWNado/xtsrqVm7kj7ArIXyEWIC/nCc412749EkatoJ62WvvJR2C4TBsvDXGerQc84+6hWmPj3F+xi7WLRDzvVG2Fzqv1wlMuYwmpVWK2IMp48t7OfOWnYoSVazVcoF1nA77VXp+odYh0nMeF7QJVjehv3gX695JRnTXKt9w0BjPz6bX0fLec9EJ5T0xvd3JVVcVA7qAN5+5kZzp+jlTNCUCokFqYsvL+5zAXbDCBYL1mxhrmDa9GEYOKtPtRMoQw8i2kt6biM2SkYcahkeC2Ob5N5yJV7tBlh/GDtGEddlb+d/H+Kp7crSP6TEF6W+n2xXuKQ4u4gXHWcPyBTtMBnM+0LkCrG+VGNC4WSY9EoUtGcP2ZxzjTB8Nema8Fxib7IzlvA4ODZTVmBNsNR9t/Ga7qaY145ix7pO68NU71BQ8AYGbjPl6ZFMoS6s3wab21gan1beUOdzE/grkFpVw7j90vnl9i7VqY281nCf5KMFtQQB5OCCHZ/8cCJ0fVLSiH9HMEFi0TxrzGA9dwzzgxHsqVbQBOlehnL/dyyc+MmBUhcmJhFfe1YgpFzaK32a+eA7L7VfcqMQkVBob7gHqryj6ht4U9zu0xVBQmujU7Mc0/ETSriBMBHuXw4hkxFicWXMGT+p8uFWnvdW1DOLQVD1JxSjJ6PIB3fU9WqfOKbZW2kY0vqknxBjEnuQ7kVssED1Fr4PtRb/9w3yrVop+BxMXuT/qYs7bHI3yHObDiJtxDE8uNQ5YDmyVbQ6tr5LOxeA2yth88H2zntxjpiAOu0ESPykoWNkLhpyom769dnzWa6tmcB+6qiAhPpFq2xaWsMIgcTiDEjc1KQG19LYFhG/VBfA/ig98NGAB8ZNIX+HrOrM5pJ1HC8rA8VGbZ4ZHQEKiWSa4c
 GqOZdzHx
 E4uVMIhCxKtKnMQjfOopBlUe4q+HwP43/kMAY//GJ/qEIE6pvp0E+b/0I+pmOU8mPLb+ndB3Wxfd0tNHoJShJRRQTMVkEWOny6+cadmTE6iLTnXDO+BxohDfI8RS54u0MP7ogVuyybPbpC/LYlzuWen/y/BMd9CaDbIN9x/sYnqcgvrFYEbq4blTZzQcvkjaOqxkrYpeFuKuGXwwrNpQ6irgGfArU+Funb4GK2X1idJ9Wk0SXxj8oKchXbnzzLcOHqFwOkwOGufWF2zAtpCZh0czYaGGnmISUs1dcgVaHlqWiqdjRXwMsxfK/IjN6bhRxJjAgtFQTS70vp8Ta53NAQ4XRH1cZqfnoM5G/mBZAAcCRyhxT+EB4/xx+PbTC/STZky081lB7OHbSw73rQ4w9kXFdznK2keGTIN+rFnwa5ubnoEYLE5VgycBIEYpAswqNZ0aj7HzSJF1O5+Ts+xjZajdS3kvVBqqbAtS1LArT9Hmy2tmQ2/5le6htj5bKg2hHKuPTvNUJyGsMWW8tFQVsUA0bM+tU/uw3HLpaPxPBX9OlRkqO5CbBeVsvfYcb+Eyu8Ekmz4dgkLS7bug=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KMSAN assumes that every allocation returned by alloc_pages() has
contiguous shadow and origin metadata: kmsan_alloc_page() looks up the
metadata of the first page only and then initializes PAGE_SIZE << order
bytes from it.

HVO frees vmemmap pages backing the tail struct pages of optimized
HugeTLB folios back to the buddy allocator.  The metadata of vmemmap
pages allocated from memblock comes from
kmsan_init_alloc_meta_for_range() and is not contiguous with the
metadata of neighboring free pages.  If such pages merge with adjacent
free pages into a higher-order block, a later high-order allocation can
overwrite memory beyond the shadow and origin of the allocated block.

Keep HVO disabled when KMSAN is enabled.

Fixes: 4fae1d21a54a ("kmsan: fix metadata loss during HugeTLB struct page reinitialization")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 fs/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..67aa455d01a1 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -278,6 +278,7 @@ config HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 	def_bool HUGETLB_PAGE
 	depends on ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
 	depends on SPARSEMEM_VMEMMAP
+	depends on !KMSAN
 	select VMEMMAP_OPTIMIZATION
 
 config HUGETLB_PMD_PAGE_TABLE_SHARING

base-commit: 1bfff9916632e78274678a161cd701e73af2957a
-- 
2.54.0


