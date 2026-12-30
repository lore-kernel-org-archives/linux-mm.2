Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35F8F606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeSHjiIs
Received: by kanga.kvack.org (Postfix)
	id 1BE4D6B05B2; Wed, 30 Dec 2026 14:48:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 197656B05F5; Wed, 30 Dec 2026 14:48:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AB3E6B05F6; Wed, 30 Dec 2026 14:48:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D7B856B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:48:45 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3C1A040A8B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:45 +0000 (UTC)
X-FDA: 85601687010.30.A30B746
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 99D2D160013
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:43 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WeSHjiIs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660123;
	b=fOHworamoj4/hLEz2vIbVXev062lOEMLjJ3mtft2nqf+cHU1oa8/CRgSCWHhmKKMx5apHC
	JxBgzs8TZE4Qo1Cf7mb+FqMFAFlkpP8i5De5V/0ultN0PA+G/lo0T+J8qDt759E9EUFkbo
	NlldykFWuYKLOFhpam/w2itlDoKEWr0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660123;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qjaNerF6Km3HyzDkkV5lgLpmp6HyscFwj9g8I+5I2cE=;
	b=5J5bDqM0TwYF+19YbJ9HQ8ofDufTTj0Wc3tXnHa9mNvgiKmb20RS273wn4x33wsZSIE521
	MTcRkgXxJbw1y/i0ozLsGXZdE7CAuQrPnP8250LWchcdmYydsQqptzgLqtX/eE8dJ6+cG1
	yV/cDTOR4Ib4UBjhUa4hHPyImrkA8Og=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WeSHjiIs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1CE3C60CB6;
	Wed, 30 Dec 2026 19:48:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142C51F000DA;
	Wed, 30 Dec 2026 19:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660122;
	bh=qjaNerF6Km3HyzDkkV5lgLpmp6HyscFwj9g8I+5I2cE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WeSHjiIsMq867/JROGowhCtAK0jOCzZtl12m66ZBFpXhoJwQKQIHPDtJ4ce+4ZrQ1
	 FvZMhT0Rt/yY0KBT6jyq3nJXE307vHx86t0xSK3f3xaKfSL18WDIepOVWqlt7N19f4
	 d/w2ep35Mzp4z/DkYdQi5PXhdgiPLgE2DFLGovXWbCJELDTnxTOGlqULkv77ykUGPz
	 HZ8IdtAsajjZqBRbR6K4lDCxp+6fPqZVsEJWMON27JRmDYPnPqi6SfnDTaeOF1d6CK
	 G3Z+Ga1rTbMbhs3B/AlShpMjIRZ+m8jtouMmS3BWWY8RNEMrD5HNjDax7ynerSwuDk
	 nMmzg9lVSNXyA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:52 +0200
Subject: [PATCH 38/39] mm/vma: move mmap_action_prepare() to the VMA header
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-38-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: u1nhawr8ih93ihcwxe9du7wko5d6cst9
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 99D2D160013
X-Rspamd-Server: rspam07
X-HE-Tag: 1798660123-652484
X-HE-Meta: U2FsdGVkX18zCs/nB7qPszqYxIPHReWfV7cViQ+gAkKkEGxzJ8WWDlKBKR5kMoSPhqVxWTdt//AlbWALYh0doizRzNS7Bx4hVxir3usucxStPPcbTaBle1+On15Hrf6pTL66ytyNBsjWgEBUsWp07W7Jt6m4o3pOEUHZDl4i6s5MemzPO7T3pUD4WxdNTn1gd+qWgLAqpTniNS+kSAkdruAGQ3xxaGCAzgCBavFGPtiPYQupWr0C+MJyazbJuU2mq7bgqlgtZ2x4RldL1mOBjGNalO5AUnO6gCxqrFe2vJKEaHcZa+SVZQA52kOxxs3FexX1SS9y8ohqkjNHgP0wYioP13rEmvNx9+DNZ46eib+O47bPUzI6/gRXIa4GKD9kVTYBSbrmjWesgsK8XFLV1Ib0VNBmlEpUPcCRy+q/sRasZqTodBU+ZKqzx7+7uR3Gc9cyTZpr2Bjg+/jwZuFb3NVyMMYOUVdZF8/xaYIFrHRYGKwmREq0Sj9WATFXcrTPviSb6GEzmeRWhguXJwaY3jRv4RNc2G4vgRreI6sNXc6o2zpd0RiWqVXwvRun0rEUt0dXJJNDZwFTvvGx+4+E2N6cGt0iD04fvY7ziXqM/hgOJNWmIM62AgUjeP8zMTAKWQcjq6EePUv8MYDvnWWDBWl53PAo/hdM3w+1GGWyqfkpC9hmX36Jny3E1lpVeX3CYRFr3on4JbaR9pj68VqGFGUrH05naePgPWqG0ZVYXD4X5EjPqFKgsmkWjTt9HbbO/+FPKrCfbw3aeecmz8sig0GCnLQNI6y95aIFFv67jumJneMxcbU0aQG+iu4DeanKjV5LmXUc8xi4doXKIal+cWdxurpkj8Zy9D3Mk7x+d32B0gduezXrIcsCYP8zF0j67ukBAG+wh+yC0/h2OACmlBYvuOGfaShdQzSV7eRf2uYdg0ZYo5lpIaDEBelmIqkY3++ALrhysCj8GSnolqE
 8edgxNzn
 xmbK/RC2AWYCZEvc07vnc7/YICz+gFSp/4ZmL9NByV3+ZnjsGeSAx5x0K7wxGG2btvq3NfEjOOMBAxK8Gasi6sM2/A+AoZauahuMzNQO+bdXou4bt4jaUgBmZOVG6xDt+uZdIov2o3jnLUw6MFaRtY46eemVH3gZp/GqJ81qwXa7aAIIWD8U8IsJtL3qFOxPHWj5jIZUi2DX6ivnlVKuMuc5czhsXUrTWyr4ryI5HrmnD+FjH6zJyHtPywV9klsUjcll8opsqn1TEmManOSLBYJ3iVTxR8k/CG4cIr40LfrpbaQUaeynTGfKIkzlVzXyBI114JL85ou6YvyjUzZ69NVgZE8Aq5HutynOoSV/r0c7RA87NvS6RMZrETWeLiy+FiaB1oEZGt3uHaYev1BYHqIaf0HXjRUZWBcapYQ0SBrm8cYlpoi45VQssjE4vTcvNfP5eO+t7vMgpNnCcNEepdrR8imjqNCzQqYDypCpOLCMLhNt8pJK24b0ZPd0dNR4t+j96+BhqPSrTMpzYFzr6BppTcytCPoGIORXsEicNVy2BbBjBUu0CvpkYu7C1bunXBKm4xJNn8sxhUNFRUDvopYoGIA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only mm/util.c and mm/vma.c use mmap_action_prepare(). Move its
prototype to mm/vma.h, which both already see. Keep it available for
both MMU and NOMMU builds.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/mm.h | 2 --
 mm/vma.h           | 1 +
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 2ee8f4b6ed2fb..aca2d7c2658c9 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -4922,8 +4922,6 @@ void mmap_action_map_discontig_kernel_pages(struct vm_area_desc *desc,
 	action->map_kernel_discontig.ops = ops;
 }
 
-int mmap_action_prepare(struct vm_area_desc *desc);
-
 static inline void
 discontig_kernel_map_abort(struct discontig_kernel_page_state *state)
 {
diff --git a/mm/vma.h b/mm/vma.h
index 2ae1478db3110..8930b15be5139 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -817,6 +817,7 @@ struct vm_area_struct *vm_area_alloc(struct mm_struct *mm);
 struct vm_area_struct *vm_area_dup(struct vm_area_struct *orig);
 void vm_area_free(struct vm_area_struct *vma);
 
+int mmap_action_prepare(struct vm_area_desc *desc);
 int mmap_action_complete(struct vm_area_struct *vma,
 			 struct mmap_action *action, bool is_compat);
 

-- 
2.53.0


