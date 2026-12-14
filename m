Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29225606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdvN5UiL
Received: by kanga.kvack.org (Postfix)
	id 4C4AA6B05B6; Mon, 14 Dec 2026 05:14:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49C166B05B9; Mon, 14 Dec 2026 05:14:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B2BF6B05BA; Mon, 14 Dec 2026 05:14:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 159F56B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:14:11 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 92B76A831E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:11 +0000 (UTC)
X-FDA: 85542178302.04.2A918EF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id D9B9DC0007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:09 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gdvN5UiL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243250;
	b=39LJa9dohT0HXGseutL6vXjiO1vKF+aFl3bZFWQJ4724rMYxIJx59avupMqCRbVy2yvg6Y
	DBwfBO+4Qud0p3nCQbSq094EhEC2QpOTuqQtqM90W7b7irpfC6jV71toOz2z493A0+BSX5
	+sUOYHhtZAIpoRYQdF87K4qZ1YTxmiA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243250;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i0njMC8vpDWj0fugkZY7YEGzAKNkmbjpe7rPSjwJxnw=;
	b=e4HdXlsidV/TkGmZOqXSCVfmCljVunAgnrl3U/zEyU/GU4q+9dDY5pzbC/9iQre+ndexAQ
	ocohTQQiwk1dilqi8VJFlvCgC41v+pnoD0BrU7d8FZgPhrVK3aiTmysyWcevV5AQAXdfSk
	kYhBJkh+IN38KHIm8OwW9JEBLbtJAtI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gdvN5UiL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 74A196200C;
	Mon, 14 Dec 2026 10:14:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CBA61F01564;
	Mon, 14 Dec 2026 10:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243249;
	bh=i0njMC8vpDWj0fugkZY7YEGzAKNkmbjpe7rPSjwJxnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gdvN5UiLmWkmqjb2xaBTZsMj9L9xTcG2PZ65s4tPcs1Ld1xhENfwvX9ybWabII3Cj
	 MsS1DO1+6l1F62L97eNmEXstC71wIySswgLGKM2F1EQTmOQ+ISXAbVbyKFCvMvHCen
	 rHPEAAmqmvIyfDfZxaBBSK/MDF1zYCIlE4oqT83XrhmNUwn+XcXpIvl/Npd2/eIt8y
	 Q+FGsQWegauPnhUeuo/+fQ5+1jUR2WH8EaciqP8NcBeMMFMusXJ9ZpG5G8pUOBzs3C
	 meIRefWpKkLgiTJMcue/6LK+kV0zAk8Ec5HRj9tEZmAyVxvXwViZojFaGsrqEcXS5h
	 Fpe/fxFm9Gkgw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:11 +0000
Subject: [PATCH v2 03/13] MAINTAINERS: remove inactive GUP reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-3-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=775; i=ljs@kernel.org;
 h=from:subject:message-id; bh=bqgQqhmjmDITNur39i6+QFi9BOMxVBdImb+UYZvRc3U=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9rnbPm/4wbvg3UpO0/MlUxgU1TW85vqdiy54cF8R
 g2zx0pbOkpZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCRpTMY/so2SAg4aq6q2nyS
 f5lGYkZZQdzyro9ZBz7/LNrLuEZA8gAjw+fMHzxzZjmyL2/gEtTb6b3zqazw189ni8WOKIjzvy4
 T4wIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8woqjri7zd7dro8iy6kepsbj1zkhknk9
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D9B9DC0007
X-HE-Tag: 1797243249-368047
X-HE-Meta: U2FsdGVkX19wmwpBVeAtAt+l7AMCVoUPiigyM4eSv7yMbSyzag3uJpktuo1xUup+epmEtJHSzklRVMHOJPtzc8yeyc65Q3tsnVKAUr8a/V3X91MsJTz1mm4dgNKHrBKZlBU8iCnYvInOsF/0DSNbseP91/MWVd41pLRw96omTkhcafdLFjfaqHWZ/giw/pQQZJA5hhcscDFVsZYmntnys4s1JxYuTDmBE/3XJzBjwTrUvuRhN9ZdvDAzuVCPMyYGDM/CRejNspVqJW3DHRQQ6UXgGqHMmskCDSESvCccayOGe4ruFXTFOqVJkKkaW0sagKbfiwZRAQ/QigVUnmWh5+aEAo7eYsA9NzXWho/VsR3mi7U2mGDU0ofEyengz6/WBm2+vmNGWXGG0QxeHt+htVc+IsF8niSgxr0yUt1ErMRsSy0U8k2DKc5h8jH/kWskPr6zA5Ikl6FzOIJPqGTDhe1AdTOx+zo1PQOtXHyHY6GBNIX7AEYhYnyu8GI0D6VntNAZbOBrcRZlZbiD5nLW21BNkeaMwG0bF405s2MMpS18yNk47QhNHbnKVJEgQKenaDVQNyLcRlFNWlyuIfM1HdIJc9ZwVSwmWmiX/y0UNBqooCWd8yb97lRzSXPxc/76NMLG9zyCYxqQIs2l6k3pcL551VD/79QVjPRJhT0NyK0T9hRCbs3X8RB1phennD/P1UiPts+GhdvYHADntzjiCen9op8vMFwlsIpb3tfrHDQIR407KtB8YvizjYi/mTtvbXkPw47d55FXBXs3mYdSEcuKEbdRUFq+n1KE8GAKaXtdnea4mSz4E7uAgWXGfhOgzs1d3Mopxg9v6MQCsQtuCcSv1vRmYSgDj5kYt84UnVi57cpKC9sk7nrPOkJEBCIhHxhyWJOSMdBvpg7h4UPl6IT+syL+o3mqoTEPyZeRFfy6p8+ftAj4okuMVhwk6zkwhDuqhREi9wr0saJu4ud
 Nw0f7skW
 YvGybQAIEsA36ghylhb20PDhB2Pz+A3QGffb39b8TxmPCvUhkzNulCeoNFH9+F7n/x9R0+iZVEABWZhylViLXCN8rpnm1glddvLzUvVEyWNhGzygBS1IFygGK7TLgXY2vCTRHpMaEsDBdpURxrgkM4IvLkDzySjA2O/w19Iu88bwLpyE6CPITjT+OLSS+YVgAy6qp92hENeNPs62WhQ25BtK12XgUOIVF/OjLqMKnSTxe3T1v32ZdNnTRg4PdZJqZw8qLE1H2SoGorbxGB8J9TTuyyUKBNjJOfSu7N4vcqT6ELIKEtBgMYCZhhGwQRVoKd5SEZkebAo4U9HASM+SWweT8HIt32KUZVHM3WBduLyuyGnA9H4u4XMNL3fJPe9X3LHplKT8gUusiJPBccXCDKizl9hJllzpVxfXFhDWDN4SzsetR59YOf4ebL+wzPxC7Z7whXUzewz1Q8ixrdkIYuehGjmrmpEv4TNoryAZXJy62CwPrby/WoSwnZLlszt7+ls2j4R6ivR9ppLDXtePGw742Eyjye39olQ4npYJ9jhtlhjkjMHge8N50IC+Ke7wDl8W2wzyfTINeLpj2oa+uYoWIMWxzN4tks7Xvj4yZ7q5DRt4K5oUVtP6wY9sX6TcZHBF/UqHVFx4XaDA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 133 series touched the GUP entry, drawing 584
replies.

Peter Xu - no replies.
Jason Gunthorpe - 2 replies.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3caba2d6204b..a379b622db5c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17561,9 +17561,7 @@ F:	mm/execmem.c
 
 MEMORY MANAGEMENT - GUP (GET USER PAGES)
 M:	David Hildenbrand <david@kernel.org>
-R:	Jason Gunthorpe <jgg@nvidia.com>
 R:	John Hubbard <jhubbard@nvidia.com>
-R:	Peter Xu <peterx@redhat.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next

-- 
2.56.1


