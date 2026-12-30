Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0C39606A689
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbjSoRwA
Received: by kanga.kvack.org (Postfix)
	id 0FDBD6B05F6; Wed, 30 Dec 2026 14:48:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D3606B05F7; Wed, 30 Dec 2026 14:48:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2A6E6B05F8; Wed, 30 Dec 2026 14:48:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CD5396B05F6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:48:53 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6A19DA8A55
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:53 +0000 (UTC)
X-FDA: 85601687346.17.AC9354F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id CB64680003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:51 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CbjSoRwA;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660131;
	b=smhS9OtCklscs0f04TewmQHgOt2ayl9DNp+q27tnU8zz0cqkVZae2DG/pTXr2Fy8e6BRB4
	yLo6Qz3/HLXp4GO+Msi6gmKrthkpPBtKRJRNurN5Mdz0qqz8z4HdZOFXf98e3pJM50KnzN
	jS+iJ5Mcn/p0oH0YEZbQ4+gtn3ASmBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xRWs/0fhu6i24op0r3NYfKqCOP1lc1sc3V/k+MtWOSE=;
	b=rU799aO1IMDrZ3IfZ5suZXp6Br6F143uy9QRbF7UjXrITO1St8stiq1BrB6hJFh0jKcehf
	hS2KKxx1iawBU8k0I5tdZuPr1FzHYWNv/cmjHaBhenRTrpNO69lz/JhhDgeUaSHfS5nArF
	3gdBUQRO/kVvuWXfsTnlBjqxHHc7v0M=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CbjSoRwA;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2AC6243A1C;
	Wed, 30 Dec 2026 19:48:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C7C41F000E7;
	Wed, 30 Dec 2026 19:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660131;
	bh=xRWs/0fhu6i24op0r3NYfKqCOP1lc1sc3V/k+MtWOSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CbjSoRwAab1HVIT72Cfk6FlFBT2k8dti1cUM8r2N4qAVcVo87/NA/gH/azeXrq1lt
	 iM36pybXocj/fLHfQuG+jfI+LILODbjTJKKEtNspNKdipkT8aGucY9Vw3ATRsK1AS/
	 Xk5LgMy81D9E2OC5GRhkV7Vc/L+j4gmiaVXXO7MoZ6FDXnrdodqe+HOG32jVbJCUp/
	 +NrqTftbh2/YVl+agDaS8dLlo02RGqLzb5ntFlD+WMz00R+A9AT1kYJeNxVALIxU9d
	 F3oopV70ofIlljmJpk4hb+UL523YjNAfVUpBi/Yp6cQN3PxFS1C6R4smKYlzoiXUP4
	 0bISVS2En6gjg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:53 +0200
Subject: [PATCH 39/39] mm/vma: don't export mmap_action_prepare() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-39-2b0dde337b57@kernel.org>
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CB64680003
X-Rspam-User:
X-Stat-Signature: cgututu89nh9u9ofmxmf9onkmkjju6gs
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660131-361012
X-HE-Meta: U2FsdGVkX19y62mODsCd+wCDW68KcJEceHZ3ul4RVIcjEE91I1yahXg/cE9DBdXmfTMM7hLFi2f82eSnaT/H94lGF6VlwuwS+S/RyLluKPqRLn0nnbQ36muKrn0V4shDuaR2LWF35IOXAzm+3QuR/tUb5L65PoqnGWhXBB5lop/WcvWXVsFUqf5DrViQ5nl2QqZ333Y+OVr1Fe3v2pF9y9hZBG4ko3QXow+O8PbMynR+V5IsMc2dVkJU39PdYK1QZc+PVMLdCadmZzaZGE6YJLv1K7S/ajEYm9toRlfgT1XhI2LnN3METYqZ0By6HP3RtxJUR00GliSD6zoS5mJFF5QqS5zCiD37lAFvsXRYHB5mA+V0fLCgQxm4skWPPYxH+x0qeqI3WU/X+MjEqjteQKghRZOnPvdBPZkBRBynvv5pUNHB+cghrJnQsPa18KfLeDJ2PFCoLoVNA3BzkUzKiUMJt7fHtW/6u9IHcJXz95hxqb4/wQb1lu3b0QUxSKEcoDIxJhZHs1cOPQUxDB4RCZpaSvMmCLpW4tNVPANEv1PQT/CQ3u37IIIQrRfeqRpp6MrUxVs57c8AyQ5EGDJmbCfjf9TKvA5Flo5CWb1fYiF6z2W1PWjJhSl68KfpAVARTnt+XtNRG0KosEoAGQO2CytuBqDMj368zeEG4zeWgiU0h5GVOPiYnfkztdYheVdTySF1M5OUlAHU3KGczkNkY49K1zBHcKau9i8YvjjMeWZq+ZaxgoANCTx8+LYvTNWMZ3omo8UxR6Y0Qy5dJ+SJzvXS5qe4oXHOhIVI7PSFEjhLmZm58o1JGwGUS468fl6slBKBYg7y39c5P596FHcOowDwikTdSkJfjMo5t5ChPAu/xh/Vb2T9MpXDCOR3cFzSz9TK8XKCy+HSh9OhiQKf37COOfozPmFBMrrNtEsEI6u8G3qJdVi8cTeIYdnupQE96nA1spnPuovg/eVScMS
 TjXOXDQs
 j0OeyU3k/fVlkTIpp5AW+lpIBAA/WtMIrjJj/GRXMhdnPihMhQLk4CDMnRrUQTam0xaAUiJmt8Yy96VpPPpahPo/rZwfDj/TShn8cYqy0V1A+9DaTvQ8T9ckOxf8y9UNEVwVCY9qczIEqAt8mEtzg7zGqq7MBp5XKuu/xWGK5u8uXkdNipNd2szHHIMKVtIGpUQK6Q1Z2i2R70QK2I5e8P/9zXJNyov54KMq39vqiktjKSsB+kaiXxu4hk3VtFbmf3pmcsPVUyFFV54Q6wnLFikaNzI2T2v0Nk7hgRZjR+uRAGj1jOuqAY/9P6/Y9Yor1x8XtGdrJ4zPAMmoVIJh6Usa2/UhW50goetBlurCivfk04eAt62OBfXcuZIy9IHonIOI+qks4NNl+3gfPzWFDWZs17lHIf6DyVewXeBI5Iiz5wlBDAGsKIrttUKahcvYk51aUVJRip5rI/ZYsxgMBVt0/rzWE6PGVGfuSmRz7i/1zzZT54yUFpcyhuWMCk6RryBdd0IBgZQpplDMLcLXHbffpwTRBTOHMIW3RJR4yy3yQjkvEmdkd8mLCHCDYEwal/jzWBCzaLCLjTaophe2rGaUfnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used mmap_action_prepare().

Remove EXPORT_SYMBOL(mmap_action_prepare).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/util.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 563d88d1e202a..9f56a29b5032f 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1557,7 +1557,6 @@ int mmap_action_prepare(struct vm_area_desc *desc)
 	WARN_ON_ONCE(1);
 	return -EINVAL;
 }
-EXPORT_SYMBOL(mmap_action_prepare);
 
 /**
  * mmap_action_complete - Execute VMA descriptor action.
@@ -1614,7 +1613,6 @@ int mmap_action_prepare(struct vm_area_desc *desc)
 
 	return 0;
 }
-EXPORT_SYMBOL(mmap_action_prepare);
 
 int mmap_action_complete(struct vm_area_struct *vma,
 			 struct mmap_action *action,

-- 
2.53.0


