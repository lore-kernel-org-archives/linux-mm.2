Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFED8606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGQLzBXV
Received: by kanga.kvack.org (Postfix)
	id 2F5C56B05C3; Wed, 30 Dec 2026 14:45:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 278BE6B05C4; Wed, 30 Dec 2026 14:45:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 166C56B05C5; Wed, 30 Dec 2026 14:45:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D731E6B05C3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:45:07 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EB22116093A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:02 +0000 (UTC)
X-FDA: 85601677644.12.CC06759
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 4C826A0003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:01 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LGQLzBXV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659901;
	b=atvnawEc7PyC/f5k+iTD+tFSL2mXtjxOH2z5JQX9iIsX6yasgb/7XHUmiR/FC0qhBpU0Ts
	A3OEMsLKwCKR3uMwjpSHmHbrP7ds3K5CuQJ4IkLyeRYPV5jLsm9iWiq05mQMaIMOIAqVGt
	EGv9Zi1FmXla3XdWBIfi5+Xi8h3ZeEw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659901;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4hRAewsLtlGjySPU9D+C5ABg966ugiPeIflv//tPARQ=;
	b=guDzuhXjjWgepVmSC/nup2VeyP8vblbqDvaeB+Rk4HX0K0jd/0XPl9giKk5mCpapHug221
	asWFB6YkpEPvqO3T/w4eFXaro0W7B6kZyAMZPIOmJuugq3NxRkYKdgEqe+nNcJ279Xaejg
	nBmFQp5jgDJFFpBD/kX+yKF1mPzPlgk=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LGQLzBXV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C495C6111B;
	Wed, 30 Dec 2026 19:45:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0821F000DA;
	Wed, 30 Dec 2026 19:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659900;
	bh=4hRAewsLtlGjySPU9D+C5ABg966ugiPeIflv//tPARQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LGQLzBXVOyzlYZaPGqFFBm3656YwMZQ3YdRIgH/LrRxtaANRpvh1zegTBfuJfKfds
	 D9UD1oQlj9fsWAoSc/yYfOjmqcH5Sjdq1tj828nyGOfYKJ5IRlTdiksoR2qH6cR3kj
	 mVHoyqRe+rx1oYJxOTqM63T1WFvzFZG7fQV5PBTOC42RSjPMwv2PAZXZDmSG9TL7RU
	 W545jiuMMzhHVg8QnQwwGp1cnb2XCOKuEMOd5XEpxoxXA63zLY8qnbSQW5ZN5FFs0Z
	 f/PCrCQMV4YJ3ly3votkCqhJC31C3S38pgNuKvfeo6fte8u5WbX80FvJIfkAjcks8C
	 nmCOrB21Azpkw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:25 +0200
Subject: [PATCH 11/39] slab: don't export kvfree_atomic() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-11-2b0dde337b57@kernel.org>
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4C826A0003
X-Stat-Signature: cecyayogxkj6jco7zoxme59cb6yf69q7
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659901-292692
X-HE-Meta: U2FsdGVkX1//jGB1wty4sCFKCctbpRjttw1nOxwLMZu8Y8N4v+UEzjiUQPhG/F8erxkuXFxp5TxjoCi5t4zf0J8Mx1GwH9DXLiLAQraY+zRB4HCBx7E+bZlnpeQDO7cOSPkrwQlKcsejSEWJji02BuTn/GrbSu64XS3ARnrWQb9rAmzqpSgazL1Ir9Azsx1oKurpxVGXBjnzOQhVM+TXayz+jnqMp8BJcm9L/svp6STPHUmE9pKae25YYeKgYpdpg3Qe83MPabgLIrYtjRHcaeLHZujmWj+BT+dAdiCdQ9DdMq7An97obyBqiRK6zqRtwfgQ2yk73TWuREHI7HzrcxARxaLq8t51FwS3vNfkEdnW5xR8F2SOrLAIY0E9luVbKfU98HvXhgayICUAQP08hLPErQ1/LcusPvTZV5fZNRBgi1wxSy4Gu5VvLF35MV1/sheU1ypWrSRI/in2t1r2ZFnwy2kDn1hFIXSXcHZMgWn61qbeP3vWOxmRRq1UfNFBhnBvwzUT/cQB5PSbJfraKYNigz+qWO8+nrJ7a8HVJVRLydZoQ9K5y0Be+MlsQdky7/t0p0znJ0avPR8r5TkkyD5nyJUYmuEHEfUHL2LXl5vw5pTTC1J4MH9Syv3pQ7IyPmDNrsjQltaLD1udTLHxTtitE7SUMmPE6IvxwSPcZvPfiQskGOgMRQtWLT3CCT0z8/WP3/PfA86Q3Zc4ZyMIcEyF1KJl34r/PkN6cB4Y1Jh+FtrOdaAGZCY+eVuhr84xEvKuT/WwZK+Kx5w7vf4f/WPtfXtYLNUK+zLTMATOyvcU/tlNxzEdrC6Dm3mof2WpUz51Wz4v+rtP7z/GvDVnq02wU0cghDCsMbqz+0xRrpgBo7hoFXuzca74aCOYLZw23f5RQH3/MekAH7lQ3T949Z4aSo7htP0JFIlHyioiOIehNfYsp8/3NxafiEutd3En4LuJJqFSxQiCUGY5+j9
 VItETRtZ
 OYLwh8GnFTHdfftv+tsMxMbBUV0N3bvuvUc2An+FgbZaGfYTC+kxnhxj71GzjLdGACAAXiCZG+0oqMJnlTzogy9Cv++6lHEOmbEPxpyFpBzgXky+wWDTwsriPonjgaQDrogpgE2DKWmilWP+ejKKPBQg2W/1NgunC1+B/Yls2qMQbGQeqKkvsEik90OSFKHU+lwMF3Mmhm8E8OFOLAW9ieG0+fdndreOA98dAelahhPdiJ+PNwFg7Oe1B1tnkqd8Mva3k4C2e0RJRTgJKEXYNe4upDsFpAkdcWpQj33ZCwyG2cCsYpevHGD/UBPZ5FRUM/HF7qQwRxgLp+VJHhviRJT3KxSF7p4vAgksI1Wyn9Vf8Slh0AzHkQU/T5ldLMtwVbxhxBQoYSSqMCy5/k8QG4XoQs2oSLd4Lx/1JcOEWbLwQiEAvTq7mGM6+zHB+zT2lnqIgrdTKzYnQv4J18kJo1KWwlJwT04291xc8QD8YTBNKgZQnreubXOH7rnPv66tggDCZypnSy+4Z0bC6kjnjI0crYMGlr9HJM7SeoNw2sdW0IejpHAgjEv238wjQkgVyF+10u0Oq4Xv9c2rii0KVIya9eQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Neither kvfree_atomic() nor its cleanup wrapper has ever been used by
an in-tree module.

Remove EXPORT_SYMBOL(kvfree_atomic).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/slub.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 65196001f08b0..a48838ca3dad4 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7278,7 +7278,6 @@ void kvfree_atomic(const void *addr)
 	else
 		kfree(addr);
 }
-EXPORT_SYMBOL(kvfree_atomic);
 
 /**
  * kvfree_sensitive - Free a data object containing sensitive information.

-- 
2.53.0


