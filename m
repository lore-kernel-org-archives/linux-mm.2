Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53496606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMu8x15H
Received: by kanga.kvack.org (Postfix)
	id 62AD56B05EC; Wed, 30 Dec 2026 14:48:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 601316B05ED; Wed, 30 Dec 2026 14:48:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C8AF6B05EE; Wed, 30 Dec 2026 14:48:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 25FFD6B05EC
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:48:13 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5F1F540A8B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:12 +0000 (UTC)
X-FDA: 85601685624.12.217CEAC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id A7B3C80006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:10 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IMu8x15H;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660090;
	b=39KVZp7jLErHz8vV+Uw2FeJ/WjoUezUft51H0VzTSw4MCa/gEk0N0olvcumV04Q8ZNgl57
	XEZ/j415GLJuQz9lw3Mw9v9k4Ktb32FWt+buCjjsoNcKE97epUtGD5eTMh/vo+s1Lb+F0K
	39x72nYRpS2PB+ifHJVOGKQcXf2g06g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660090;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rGg/fpaGKZ/5RnlEsUXpq9/YJhWl67ptv012nw2/4Pc=;
	b=ywUH6ImvpqvEjUyQRMI0vyGGmxrgsN7eEcNAEdREg2XVxBxlT+O6NzIqB8h54yxjbylKY6
	0UKXjBBeFbfOkVi0MvXOpkb6gluXABNeDkxRN0qE1FrhAcYC1NSM4Nw97dyX6Kx65f7fXZ
	wnyGsKYG+y6OUsnsgLBKY3WO+xirU9c=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IMu8x15H;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 019DB42AE2;
	Wed, 30 Dec 2026 19:48:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259641F000DB;
	Wed, 30 Dec 2026 19:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660089;
	bh=rGg/fpaGKZ/5RnlEsUXpq9/YJhWl67ptv012nw2/4Pc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IMu8x15HxvCfhJmzrP31cE96mD9zQqYcv5BLPLvOOkJ/1O/fsLBrNcHp/l10Ww5Ad
	 k82Vj2FmBSpCCZCjUC9jVm2Om4+ofNfT+s4LURAtL6Rf9qQPNhAF4i6EIAF3yUD5LL
	 pLQdeaZ3Gr6RVE9+O0gx+QuwF/ak8j36zUE0rQMrlV3NVr3FPQz8uyMVYKcYJ46S4X
	 /WUdizXj1oOPKrL77LfbcQBOPajK8VdGLbnqr7Vr0vLGxg2rDrhnHs/R8tScoZqLrJ
	 JpqysdxtJ1iIqyLu8Dm4Pjs1iV/gC+0kz0oBXujOojjKeOWsj7C/pPIH6+nhlcWa33
	 S1s2P2ZzYajow==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:48 +0200
Subject: [PATCH 34/39] mm/shmem: don't export shmem_mapping() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-34-2b0dde337b57@kernel.org>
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A7B3C80006
X-Rspam-User:
X-Stat-Signature: c3oodft18smocrto5ebtwfu4mnydy6hb
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660090-657198
X-HE-Meta: U2FsdGVkX1/xfMEd4h2gFy+jWnYyKQOEmb9xBvbZEQ6TpXpEYy027essKorU52J3xtJ+bVpW9U9dCaTeRxg7HfPZ5BwCDOrBbCJIbmJ9lMieXjMTdQK7gA+5C57l6WkIj4LxRlfEq+0CW/vYB0V21bAdNOiwYSkIEGJKl2Yb0XmRBCm7/GSuI9leMBrGGPrjgBoZQke076v6mzKU2Vj2c8lLoUdnJHqqdroXMa2OaCe1t7Nw/RKM09IUnKaknhh84CQwUgIU7A8ggR+DQDnSdLGdjSkdQNUX8kDeWsnirMb51V584+H9Q3T7xRjxjAqZQjzCVyRHFl1cRbF4L80Uewlf0lrKfvHfWWw1clm06RwzJ0ACw2gc+QdCsi81kPGYM+P5ZxZj8g2A7dWqrdny7pJCWiOo3wl3i4ywkSZsdMFCPb3lC0EAQ48e7y8oK4dp1FGKC/Co9b9HpneeYpkgKh1XTnPAowj6v5nBdu8ClaqDeNbiaXHSTTq1FWN8sdoKHkfxOAZT8vOjIF3dOGN7Oh/drFXCAaOpfhBH14YJI+cEX5wxsZAxEf2DFa9nIahl69e93lib1VcBN2OiSDJqrjVl1Ni52+lkeyMCOL5OtmaZr7qpj+tAz0d7K42yIbaY1lg5iDe64Ksy4CpULloVEuSG83sCHo/6C1HP9DN72yZVXdsAwu+KaZMYyYyDhhUvfHJAS5DtTgujnIv1uCOUzjnmjVk+TaTw0s2OiN0xI9XnqFuKttGwFv9GPbVZYS//74gk+QHulT4fN63+58VPxB6/jQY/buKb7Vg0JaJfRY5cZ3O7oeWoLXN2+dobbznZf35YqIrEqnyolAjnluAqK66eG/Q0xjzBGOZTYMumrkyPn8Je82ltVqwmTcfXTkKyC4S/DJaGYIuYKHMEc+eLKZRJ0yHIf4kpwHkpKPeOmbWgzMQvySSCfRWQ7Dzq5VUVi20sY93YfjVve0urGVu
 0M4OOE/e
 0eu6I3ppmvZbcZHEDlws1JkbG+0ZlLqjW0IBsIn32ifqmWGTgCSlphAnH93ni/xQNL2sd/SAyXJoynVVSVdOZ3+4qV4p/M7snOPesKLIYCp0TnT4AzTKqrMmOQJxXmBU45u2yJjYURPbtq0pGXuR4va7pK2kdC5xqbvWa9BeYQ3HOiA61k2VlQZ/TEbKKBJVFF83b+Zsi5D9rdbFAs1t69GFJ8zoJrMS6WaViD6V08X+ovBg+QpNvz/l2HfwWb8kHskSTL3D4JxMeOLcrAy9H5YAcs/g5Kp0snz+3C0zGZ4ZpnTmjelowlGV/6SH2KiNh/ApLTEKV907AXa0fZzYvZE6E45qfpUdW3y6JdxqeT6mMKRQBcYEQEJ/J33RnlMKj+DlEb6N7Ol0oVXTL+WmpJnRiAtGlNibdv+esFbKEjVVZAF8+5N54fURqxmlO2hCQJfRVx3uNpKwNs1Cy07X7gHaT90KXmq6XnXQn1D3yhoLgzI2Gjfk8y8NwaRX/arHUtwyPxEosA73+LnIokVoqTy0iPwBPkvMSEFXudQuku2wShUq2gMXVIWkgnJkHXBHwVqqCeP3mdGhsbYBuhxkbJTyuFA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_mapping() was exported for udmabuf via shmem_file(), but
CONFIG_UDMABUF was already bool. There have been no in-tree modular users.

Remove EXPORT_SYMBOL_GPL(shmem_mapping).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/shmem.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 7eca9d89e8c3f..2248485515fd6 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -286,7 +286,6 @@ bool shmem_mapping(const struct address_space *mapping)
 {
 	return mapping->a_ops == &shmem_aops;
 }
-EXPORT_SYMBOL_GPL(shmem_mapping);
 
 bool vma_is_anon_shmem(const struct vm_area_struct *vma)
 {

-- 
2.53.0


