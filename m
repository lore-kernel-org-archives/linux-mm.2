Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE5B6606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7loY7bl
Received: by kanga.kvack.org (Postfix)
	id 7D42A6B05D2; Wed, 30 Dec 2026 14:46:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 70DFB6B05D3; Wed, 30 Dec 2026 14:46:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FD3A6B05D4; Wed, 30 Dec 2026 14:46:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 38BF76B05D2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:46:09 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B67901A01AA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:08 +0000 (UTC)
X-FDA: 85601680416.11.2D38F76
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1AE73140010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:06 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P7loY7bl;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659967;
	b=wj0rTQvuUxPlRqwusIZwsLMQxkMOkH7dWiq6t01ytzs9A2Zks1ZiRn/6wzCJb6YNb2AIVE
	dI02bxGdLliOcTVN2bnivQRbvyDXNerqFGUUHr5zqqDMm0fG7seazmRykpaUlpqmB3XJ35
	nZ+Iox7z6Ccq6YGq6y7Dyw2GzrrMMSw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659967;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wouxF8R3zEXpGFcOopq302xwk9PD0I3+rohwPpPVtfY=;
	b=iEVCssO7YIeE22lNGS6ag+mSFAhDkVMwA75JyFdddurN4Td6ndbqHLkocGVO+a7Ht1v4bh
	qCAzdJhr4FbzYNDeYJemWvKYFfiYPoA1BfFWPOcQGmlPC1u6RI4gH+XLfD2TAywlZyRKZR
	pPqaMq9fKnN3q0wKivKsnOjdUbiPZfQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P7loY7bl;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A594F619F5;
	Wed, 30 Dec 2026 19:46:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BA1A1F000DA;
	Wed, 30 Dec 2026 19:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659966;
	bh=wouxF8R3zEXpGFcOopq302xwk9PD0I3+rohwPpPVtfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P7loY7bllQvflFhUWJs/Gc7L2rhmzRWsG7QxUO2tVzxMinbcauEu96grl5Jvkho8P
	 Qi/UOitHdfvQKD4X/dzMrP7g2Buyqclthby6bw8uZRHFQDVSZspOJhdX4Vn6oGfzjQ
	 doaqMkntsMAjoOI9JA+jmLVc2P5h+i8S9cxNDzZKav1506ryRaEIu/8mPFh8bp8Zog
	 XOQzBtJNcCcQv9UC1EJz7ccd3xsPx+nkn/pNecLsttsAPhYfnqRNFb7rIIBbnN3k48
	 C/DCPdF+h69FvaZHa4fILHHg+zj2OagN2AtVrFOvSLY+uHa1lVN/gIYA8tcWrmu8mb
	 x4w5eaMPyzo6Q==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:33 +0200
Subject: [PATCH 19/39] mm/debug: don't export dump_vmg() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-19-2b0dde337b57@kernel.org>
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1AE73140010
X-Stat-Signature: o3h9gwihzhhoku64n44x7aqnu1deh8gi
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659966-18289
X-HE-Meta: U2FsdGVkX1+3ByDxuXoA8qQ98cgAKzfv803OGmaQyUeXrYBBbaQXozzz9e5qPFZEvHeDb2pyjakGv4rzMDThcQeG0oWvn5Du9lW6oL0CJCTEhcWyl+qR0R/zbx9Bm/Vd4uU2FolSizExFaDSS/8sU0+S/1LqDH2kLZyoi/p2jhsgP6OviCfj/rFVbf5/b5F76AkHCVdSR7lLwShEEfUyUYA+ww7GNcpVPCu7TM3HSFz5R6ljgTNt99QCfbziU8eanwRaLR5yXlhdi209g7WX32cXh4aPI87RnrACu+4w4du1WW/n88j7KZ48Zr0uVKPUUlFHHqPsZPLSbS7+mDMBHzy/FKZPW/nq0X5aZB4KgZ4gtzSXDQdVH33dCiCOviuw+Yub/RvKdEMrZT/Y5nhlg/LnfH/1E7yf5yxbi7kDfg1qHNau5Qh03MY8Z8vMfd8m2fP6QK6qGUZEl7qzG6xrTYt69HjgELFptNMK9FRSOBzZ/42S+nNQuvBPVxt4CDrpN2ySZ459NGcLGOnl8BrJeG9vet9E22tHqQdFeDHLLBCAm5aBYu72og6KISNOrDpInjel8A7z8gj6nt2s1K2Bd/G+WEARu6W0ZuCNnPwcotAj+9EM1rsQ0XgcsYINd0CZPXChEpaElh4IkvHKXGjLFzb5ubK1kDSyDISqYrfmiZNEoqe1lvRKcEn8F9iGVynhjeQJbZrgM/dEBcDfjjR+NyZy0upr6I+m2RGu6PKTVbdQRfWPnrR6IlrW19qzhGyWBeEfW9gHQWi1/xmex81lJswZm0JBvzatxQZjs0d5ftp71ioZEwwZyD0CcIickWh29oYdc4JKLrYfbcUjg7V2l7smEhdc4IfuJWOAPCglkc5oYgykqtJh2N7C4Z3upl80r070bnUHbZPjhCcEyavV5uLswFQVpNm0N2xYPI8Dk2WIfcCR0m4C2FsFDiUrl31BRlu1nN3oWNyguH7Hsed
 fQ6cdMVD
 WA3eYIJkhcMBmwjjfhXRalfVWc1mCed5raxTFRsVKh2qFH3WJDFBsSwzR4M0JCHe6DL/LzUKxFYOiR8o4JakTQ1wOHczzKYmzngfHRl43VL9ZhofUyyKPK9NwnctRQdYmApjNNb34IKloAnSmM3vCcMIDnMDbp4xKhlIjFXgzpmNuTkBFC3TpCuvJjBxc3Z0Rm3xgWKlWZV8Or2htfE456fMUP8+LoyaZM8HWIppbavt6v0TaaPAQY0G2APPwk6GI+fpEb+33twjtfpqKTGChsJmyDhtYyRsCtO5dlfQ7CdS5A9dlGW9NEN8+nd2GzRlsfZpC80W/OD/1QQRy+OPYxrDTMi+NVpJKeFeEl1uK9JJee/8uAPedCyccfXqaUP4ntQ8bPrzztL0+CBjo+aE3L2b1F6lTfuesOD7/xwoPK1pwacVl2Ep4mHnhW10McK0ftdN92tTES3Cy+1dpZrQpg8zWiecZQ4f1+qwAnsSvX6sb/yeQ6HPNUjYJiTYS/j35nIqwGhpU0kCbLfXATIbuDDXPlFBRGnbttyK5HlxfAkgqnOkgnF56U9s+ztkhiK/XFCYf/K/9zSkDQH/qh0LB41mUgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used dump_vmg().

Remove EXPORT_SYMBOL(dump_vmg).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/debug.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/debug.c b/mm/debug.c
index e021af9c2487c..75d6bb2edeac6 100644
--- a/mm/debug.c
+++ b/mm/debug.c
@@ -302,7 +302,6 @@ void dump_vmg(const struct vma_merge_struct *vmg, const char *reason)
 	}
 #endif
 }
-EXPORT_SYMBOL(dump_vmg);
 
 static bool page_init_poisoning __read_mostly = true;
 

-- 
2.53.0


