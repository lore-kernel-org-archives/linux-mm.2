Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A40D3606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN449NFB
Received: by kanga.kvack.org (Postfix)
	id 787B56B05DF; Wed, 30 Dec 2026 14:47:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75F3F6B05E0; Wed, 30 Dec 2026 14:47:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64E106B05E1; Wed, 30 Dec 2026 14:47:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 424256B05DF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:47:23 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CFFF5160BCB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:22 +0000 (UTC)
X-FDA: 85601683524.08.BE6B4DE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2D3B2C0006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:21 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aN449NFB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660041;
	b=e9lQv361nT2BFtv7GRFigbTLzflKwaF5ltD7/ET/+QgHi2uAgCjrU8J304SppkbVZAaCDZ
	n9ktw1EETi7uXhaQHj8LM0KnI+CTro21D6l57roFNyxXKrwLk3cJtr3YY5oVycpSS8z3re
	h/eXGYvTQRZ/CxOOoIbBus5qCvGPjfE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660041;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mI11IN+89Uf88Zi5MVDBDuWxXfoRiEum44A4/yCbpqY=;
	b=XDCjD6CKNojcQctEO1NKwNOaOUdThbQ3olD+oC/pX9axVJjzeGUHKexW9FYYih6p+UQiou
	aQGaYrHqKKSJc1x79afU8KJUgJpOWvttrq1EsVsmI4mk/sxVMZ0yTiLJp89SkkLKsNBRpr
	s7NHpelrCtAKOnt6S5BpYvHv7ZB6cHs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aN449NFB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BD26F618FF;
	Wed, 30 Dec 2026 19:47:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3C9C1F000DA;
	Wed, 30 Dec 2026 19:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660040;
	bh=mI11IN+89Uf88Zi5MVDBDuWxXfoRiEum44A4/yCbpqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aN449NFBJdU/AkA0lQ82oDyq8Gnr/mzU8cVG0dhw5iFqDAZQg7qV2ZylZ9jE7Lw0Z
	 pXx8ONgXp3gjkfNSWjLvUEjSEFlw/EcDSk/d715wizkIqyiUc4FnoYhWHvB1COvVPq
	 2Atyo4RHkiNbFxisQXS5wzuqcc0vZGfd8UuT17f7XYiJzKrOgABZCNkTwND4bcm0yT
	 gLB4EUxBVKkoBeAquOsfMlOUaMC7slPmNV5gh4z4fdJGyY8wVLhy40PDf0mcpaSkJB
	 vmMRwHcHeOjGxE1FucnJHx/JVZBJwPmTB+ydyqTBZBaBc0WgliP519XjmaMxpNCZg2
	 sEhgGk01Mnuog==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:42 +0200
Subject: [PATCH 28/39] mm/mempolicy: don't export nearest_node_nodemask()
 to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-28-2b0dde337b57@kernel.org>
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
X-Rspamd-Queue-Id: 2D3B2C0006
X-Stat-Signature: bczosshekq8qec7xkwmp1udqg8abyp6h
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798660041-520110
X-HE-Meta: U2FsdGVkX1+a7I0r+Y5WAgosdBpAwja7EwmoKw3GVlii90WrxAhd18sTJvAv2cuU6ZFPgNDXO90225ko2mhrijn53h+jY552lNe56gEgf5H4sTN1mqYn3atOif1atxTwZnpFjdXln3+Ru2zkidAjGJPwVDX1aLQZJYy3qGQHuVHTJ1mlCzGKv30FtVtcxk93mN6w9SJjlVnqdVH5jM4WwXyFbIUS9dd9Uqbyp+U38bZp+buD/YMiuKu/5TPNoDNtK7MgCJjvJpjcs4xuP44QAkBDJlFU+M6bU+zxFuIP95TogtzI5XrhXXoSZf26Kg4iJ4zxP4MKVWQ+EuEaR6yjiPiIVmYDRtM101Mpg+UWZcSoKB/S+tbXrY7T1TA9y+ng2sIndA5P37w8Txh7E/WbiefrPMUe9aV4jytF9uXZKJSVlU6o7k5ELUoFerFsDJ8ncbKRieOjbVD9b6A0N7h97k4S2DjWn5DwX8k3ex6+3l2oR4RrO+rzbIL8S6xaPTPUR7fCSurZViik16PC8OmujavUtD6Z4KvZ3as7j3w2hmmN/kJsh6yq1fH/eJhTZ0BjNwWI+6qZ1h5aeVlpeb5r2FbWVJIWC2P9ZW0XLwx95MGw1e4DceJjRPJxlNhKaKhNV8i7GpEKzetYl3Aykc2bN9War921oTyrt38yG+TL/FBrj83PvLo3p7xxHEsQeM2qCcX3m2jj4+mDEaxZt4LoO1gwKvUXDG0ZtTdYLlXLt9NYuWA+Ahf+ffm0pBby4OoinTNaMfCYKlT6OPNr/W5deFYauc/XluUXsACYIZAGUBgMnEX0e3HKvTl4GF0RTyiF3PylIGg9+F43d52pefe64SHYxZqVgGizh8eyHidMwYwaGu9W9ryleKNcPBMpFcLWDwQqEYhA8kbqd1bACb3JI5yM8756Wz+cdbywnCS1eVA5m+dPudyayKYc9YT++wCYhApD6IGBd83tZn9Hg2h
 VvJlKPME
 ZWkqBdW6yplJ3zEA/zetBSumEwIxSJp73LUovboTxooqRPJOBVzm8WUH80Eb4R8/RrrRXUaketuFyW+X14SKgabh02EjUA4FEJKNeiGO2oV3EGRqfXhW3YzagE/6bj4W1Yp6dyECP9Lsi4sPwZ3i/hqpFZfsIJVaJXCv2KrvWQuX1OAsQ1rPkwtlONcsDjPo6UNyXMnsMuUGJz88nfItvAA9DGxvYMXkyNwNddD1iSLdSyg/kWygdcWA6UuNrbZq0r6n6EztYtJhD/aRKvIOEDxDfsUAhk8LjH1Md/mSQZ6Q10b1HxBqaJXvloBDFYGlP++HAlwWBpD7zRXYKQS25hZMmF5RDfhFQi6VHNHCXn7OgudOJsvXS/9+jOrp19RrzWP5fV27zooPzzAHOWBxIuHYGrkjPix4rID9fmXGdHPHA7HYR0gpx03ImLopwBO/70kkZqLYuRamx5GcVdhstOmU8oT4RXptmEK0UFl4K/lSQzT5b813gWRXMYIsEpoSIvgoZAmjnbH6qlocY49SEmoeKlTnqGiBhtzjSilqEiCJLcHxpH/+vcrgQaV5KwpVINi2K5RnC7xW2tW+lYQEl9gMJDA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used nearest_node_nodemask().

Remove EXPORT_SYMBOL_GPL(nearest_node_nodemask).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/mempolicy.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 367ea9bd82a86..d3264a83fcf10 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -389,7 +389,6 @@ int nearest_node_nodemask(int node, nodemask_t *mask)
 
 	return min_node;
 }
-EXPORT_SYMBOL_GPL(nearest_node_nodemask);
 
 struct mempolicy *get_task_policy(struct task_struct *p)
 {

-- 
2.53.0


