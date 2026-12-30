Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0CFA606A687
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCTvh50f
Received: by kanga.kvack.org (Postfix)
	id 9A6CF6B05C8; Wed, 30 Dec 2026 14:45:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 956826B05C9; Wed, 30 Dec 2026 14:45:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 81E7F6B05CA; Wed, 30 Dec 2026 14:45:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 52A0E6B05C8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:45:28 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C589DA8B1D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:27 +0000 (UTC)
X-FDA: 85601678694.18.2C024DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 05D0F40008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:25 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eCTvh50f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659926;
	b=WvTwBG/rlMc3XvYsowpHHt15uMoN+5HmX+3rbRPz+b8DCiU2dKEkJlu7PDcI2bHV+Y5tp9
	nDgRQb/vzAO6hL/rNNSUMjDWc2D4BKWISo+BDuu/we5is9MNOkvfdWtcRZpsjbnOdibAob
	yf9NqS0hSBOeO0dfZ/xH2+Ui5H8NlZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659926;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9gKv+5JuGAUQjaMblYxXF5xlFraF24joTJf8BxgSoMU=;
	b=Avq4OWUO5uKuROnUwIhQaqcXxJd/ci3jcEKnVq07x27dJ8bFdHiJ6BFWdxr/XhYCQvPStZ
	0fZM5J2aK3834J/oKNrFgMp/gQeLpcPsT1evWc4bMEChCrI+pj8B/gQEHRXGz967HNtgs2
	d6vHSJRC5SCtQ3PW3sfRfwVFTO5K0KU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eCTvh50f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5168F4407A;
	Wed, 30 Dec 2026 19:45:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732981F000DA;
	Wed, 30 Dec 2026 19:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659925;
	bh=9gKv+5JuGAUQjaMblYxXF5xlFraF24joTJf8BxgSoMU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eCTvh50f/TtkJPpEG9b2dFlyb2fVzIlsDgiP+QtyWlXcqMrk7qFU5AR3n7ygzt/ws
	 dKmHYxpeUCjUz/TEoKgYH8kQH7dD2cDJApxltF0riItwHOxIK8oeHz+k5rlhnMJojA
	 EFmMmpg+4HwNkJBx6hgGAxCwOi7S5NbAY+jN8ifjtGrUvMB9hEaYQJ0pt2+IZRd08q
	 nocWiUeGwJjszKadAXWNV6W+94cMdDOogJNXbf/C2k03bw7/T1rZmzBHo8HsIgTqkS
	 3o6NZTBZkcvlWDgTZW+vbBTF7Ujytz+X7L4tJvZ6f2sMU6GZ4WArZHzTZt7U9RVFuk
	 EtZUhHERe6KSQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:28 +0200
Subject: [PATCH 14/39] mm/filemap: don't export page_cache_prev_miss() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-14-2b0dde337b57@kernel.org>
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
X-Rspamd-Queue-Id: 05D0F40008
X-Stat-Signature: k8ka4czmbhjordn7hpm64y5h5tkax1cn
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798659925-363383
X-HE-Meta: U2FsdGVkX1+Kks0VzzjUbrSTp79MmhAKaeXUOvyosBTUxKkCyAekBGhaKrVTniRzcttJJzN7A8Y00E141bEUn544gJElRvSJ71mXbVUhZe3j+wGkIICbV+xP0pmp6R89qVG82SOM+7CHnNYGieHhX7/9307k1PyJA8zAtYH166tEv5jFRtAGMuvdyGEiTXMQv6l3U0gLcRkKtzMSOXuGAb5q17gH26XZhH3MIT3fL+zHZDU2mdYu3fj4znPXUIyDL4oJGOE4PRLvM0V7hf03BGQjYv0uVFPkEuu+kCbELMx8ly0Nw3AyJr29HKRktad2TcuJ9ADNIfRioyC+Itw2YmraDBDBMSYql12IbL2Pj2y5NVrqDw8bxWVKq2RtXmhWWSq+MFKe9z9eCtXRDTD3KQKHOZQViyREDBf2uJoaFR+oTiyeLmPb8pSokZ58mqe7k26QOcSzg+hqiF96xBOVLEs110wbHMkju/PHp2F2FD71DJE30PVNhJQheHqfh0/kuX5U6fu9L/D2NI9C4gHlY9CSvxEOqGbfseIbwnV0wthUE1ZeZnVPj84cfgR0XZRdhoeKk26rn4Dx0jr4WTeMM3/xf+UlcqEzQrLywqrGBcHDun9vSoMUXr0S0D4Ou7z0h/TQyKy1wPRhzSvWcvaFb0/5cR/Qo9usly3+HVZ1+oSz+rt7w5xv5sQVT8PsiqaCxo0TD5lH9reyCOCGePllbLibC8k2ntivyS+VEhXZff5/cvr3XiCD6OyHAJeRIH6eslVc/JOhbdRznBH0U7+YP7FylI6Bek/iJoVl7C3VbqFGOACh762oCicAZqHQvF3LW1IK37IDeHU7j08m/dU2QREc1iR3LF6XL/OMRNP8nk/YCWQRYWMpCeUkC0FqGbMpTIhZVK77MmjB0zFv5wracegt7aB2S+ga1Ia5QA87je0/TIVDwfWmbltaQLRt9pZiiQSHEHB75kaic6WeK/M
 IFn6WXIm
 xV5L7q41mgDdYYOFQx1sf+4P64MmRdK6LF3U4jqURQQMSTcENU5rZcqrh+NFIdYV2IuiAoh5JahKNkZ98f1RMD3UqQFZDpnORLcgpaJBOirDQAjJkeYS7tX+oyq7K4HDS46VsBl3wt8eAC4+UipNds2TKw/anhaBZCwNhm5eNmF5rCWzKr7yRcr232b0jit8ZysspB8gvBTeycj4gtwm1t4AbYZJG1OeGSLhEauc4XNbLJX0GqP62z4XWbBYPxgvdfCZJ6ybi3TJpU7oOa/nzBinSXTc5FIbUWGB8s2cExJ0NN6Z1Kw0+pofDyNItIHTxADE1T8bSClNJKjZouviJ1U9zqWjkM+4TAcEzW9IErZ08mLvx8uYdeqGJ43cgddkBxsw2fAdkyfGANfNHVt+wVLShowInkkPHrpuQsT9U+6PWc0t1XcmGHsfloa3WAX75pZm7chW68CKlc9qnLh9y662YhKfPh44UqAVzCPmOEhObI0CbhKy/Ht1eQQYKUpww0vYNDmsKN5Bl2ZTjP7NIQKM589eMWk3JO/ig5dO5vMevaxBKZYPqdqqUEAd9OBkcOgMyNOBg65AgLOSRsfUoJS7WZw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used page_cache_prev_miss().

Remove EXPORT_SYMBOL(page_cache_prev_miss).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/filemap.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index f1b083d825ce6..2606f61b6c330 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1912,7 +1912,6 @@ pgoff_t page_cache_prev_miss(struct address_space *mapping,
 	/* Return start of the range - 1 when no hole is found */
 	return xas.xa_index - 1;
 }
-EXPORT_SYMBOL(page_cache_prev_miss);
 
 /*
  * Lockless page cache protocol:

-- 
2.53.0


