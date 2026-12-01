Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E56D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPCysLjP
Received: by kanga.kvack.org (Postfix)
	id 636436B05D0; Tue,  1 Dec 2026 14:01:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E6E86B0603; Tue,  1 Dec 2026 14:01:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D4F96B0608; Tue,  1 Dec 2026 14:01:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2FA8E6B05D0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:01:41 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C55FFA8927
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:40 +0000 (UTC)
X-FDA: 85496333160.20.F029DA8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id EB97D140022
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:38 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fPCysLjP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151699;
	b=oaH9NdDPEWfYyZp6O3GKGg/nxfaOonnWf1qi4Bn9VzAbsoN7poEjTojHgPZ3YxHpGToWZ4
	nGE6D/UJ1X0lcpgKyU97cJ0O9d31qzImGXj+GLHQbrWeiu4lfde4P4RaFdoj0F8trXfTVo
	25+sjpegILLipoRJALS6LViADf9Z8SU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DrHXB4TcHG2SWxZQBVrzmeOS4Kc1ve6W0KgUHn/O48E=;
	b=2l3kK1Uob8adyab1cAogETmhf8mpAXEB4HQrP1tOnUIr6plo2qOC7NTGn34zGNLqxxr7CE
	KrgEkLyEKtG/xiDsNalojuYkqQml1mok/YeB0sLBbka72pw7VEc6LsOB/IEsWoV9N5bon9
	bJ69LKuNrEuouukt7biJrJls9DNkin8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fPCysLjP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C75F61F2B;
	Tue,  1 Dec 2026 19:01:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B6F1F00898;
	Tue,  1 Dec 2026 19:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151697;
	bh=DrHXB4TcHG2SWxZQBVrzmeOS4Kc1ve6W0KgUHn/O48E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fPCysLjPi2dAgWR8mVr+5FkTvl+YoW6U6Nve7dxRhB/+mx+dy/ys9SucO2d9Tootc
	 zMB5Ma1fCmnAHyLhHG+6EpoVA7ZcxOr+fPTulkISCk/OyqG0iW4QpDYhdLmURcz6wV
	 m6Watopsxs3wohv+pOgVX5aQ+f/m2RL4UkWAkzmmk9s32NG7mF3gRFGv0d3AIxXEiV
	 OX3ls68cPviMrdTe8CoI7kKEWHLN1MwgbcyQZHgh3dTTysf5ntwibIUri5u7H1tMDk
	 8u/gwVitsuU01cVwyVhjjYvih5Pl/Anr6SNhyYtZVqEgM9NsRD5FezZ85BolpbXE4H
	 7aFvVS0QOTh2A==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:02 +0000
Subject: [PATCH 10/17] MAINTAINERS: remove inactive zswap reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-10-a20c7610600e@kernel.org>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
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
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=693; i=ljs@kernel.org;
 h=from:subject:message-id; bh=aYLx6XekPjLjdjQubu5XPp02L6vpB3gxmv1f7uwu9r4=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf7yH3RKutQQNPs5w3s7vzXyfULbVqk/Dz3ks0z2d
 GzrRs5DHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhIASsjwz/588uvPv956Zp5
 xSuJJuO1wTzpW+sD5Qprds38MkVXLJLhf/Tj/Vv5Tx3zlygLf9qVX9Yu+tK7cEVNuoPqA7UTGs+
 mMAEA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: EB97D140022
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: jz5ntdghcthrtjfco3pkpr6wcqqtr9wy
X-HE-Tag: 1796151698-204257
X-HE-Meta: U2FsdGVkX1/6L5uF1G2fbhyUrjMC15+Rit6nVy09JAT+XLOTGsfv6jqp/2L/KS2TYjKCaRo5FdQPCiDrLh5oeEZQD7m9B6Uzbi7z4uHVjg2I54HsfZlnBLQf8z6kmaqjKvaNP44bcbUjCdup7B0oi5cKy9phAIPUCsgiFbHv28mpkyg6/ISL+swCz1nTrlDbcQNrNFo8OUtQDVG+rp0e/gyW8QvhBdJhXLX2JkUl9g67xmf82fm5++WKYegwoWUdHpt0+VW9IVBvoOA25ou7rBY/LWGaRIgZS1zN2iBhsM7d5k9LQzRhZOIYgJKXfL/yyEx1FsoG/GZNvUECag9n2ggcgCCmeprHQfrzM8RJXzjyWlsPSPq72ED37D9x2zEL0xCRls2m1iwMo3qqtCJD44zaam9fzx5GabRb4uw8VqADNyS7VHRAvFxZCYM60VsXVcOhsVNsrapqV+pIjYDZQ2rEs1M1UqqxsY+ZY9XTSTbnLCyQvaN3irDaEqmwXeWKjIqH4bkrj1sUVMFpHjH840azvtVVXM8n/AzballFQou8oioC0JqvGXApDwoT9uatPqnG3nIgSPlNqxWC+4nxKvkYcuX4229ZVatZmQFuNKiXRtLX8otf+B3AFuSvH1Evol4uT7z878TOx+mLCohh73cLGg9brL8zW2WQTZ4SmptSdG6tLYvqaM8Mm1vFY2SRzQoZfQqR4T/1E0Ow3+zJ/cO/P7ohKVL/cjBiQfFdg111EPBcdB6h4EF0nkdfOyqx8fe/1H55qMwfwUpYQjdbyMagIlHOqvGrZsMiXMqBq+c1Ws/PUcIouOkl5I3IMFvfLXupBq/4pCXRkI/F+geewhD8npIK7NeeMhwua/eoK+r5EtDXqPSdRiExc+gyWWnv60e9F17QKSvbLYyrFVEFgL5+O6A+BtDpL5RK4nrdi4kfFvf1utvgVytPITKn5gq5Z8LHmhfmV4WDXmsgepz
 nolHhP1/
 BkYWFY0ZP+4blHy9S/U8TeLDjV9Pyn1o+KvpIddszX4YBpThY6yHPJtBrVfOenRKVGrxp9AObn1sD+3BiakhxB0DUVd6Ms0wPxoi2sGHbWmGFtGYbTB9Wu9Hog6TubHBKARbqkaDu6Wb+5cCLEgLHW3OWJs/em5U1y/LxsqoSdva95F+TWgiyU59AUS7w0mJazpPFNbSuLgHkonPbgcLlYLsWPpVGbtNmfnmSZGEZ2ZPD/hOetsa+m7Mw2mP/Hfn4zPFoRoejekT8C2+5eHqXyj+gBjuJLSI5noTHBNwNZOMqbjtmVYp89+H2HoQybJS1d+8S9CWWbPTrT2ZbAu63Gd1jUE5SJHhN+cyms34X7IXuafpRNn8xGm6mn+a13lEa1BQ8kYAnNvr8jzgmg8EVV0wSJGWXaL9zkXa46QaR2CWa0KJ8sxj8H9uF/ugJq7TKgsogOfwt7w2hjuP8tuGf6pgCFZc/il0BZedCAmBKhgxzTo1em0OGZd56iYJUqIr0oEXSpsEsx1mH0T2a1cgjotmKH0cFg8hgDmJLLk9nFrPPoQEqKJkf6mpFTrVKKOo0jAYXxjkZlCH9swMUIjP4Fy7+9egmThLem+Kv45hflseKAf7u3Z3g1V4BcCzwiJCXyeBmBkgEyqJjSvlp0658d5fERnn7e2y8SOaXUbpOD7llhzfcTqSUEld/FQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 189 series touched the zswap entry, drawing 893
replies.

Chengming Zhou - 2 replies.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 739c3c142c63..bd5abf76418d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30950,7 +30950,6 @@ ZSWAP COMPRESSED SWAP CACHING
 M:	Johannes Weiner <hannes@cmpxchg.org>
 M:	Yosry Ahmed <yosry@kernel.org>
 M:	Nhat Pham <nphamcs@gmail.com>
-R:	Chengming Zhou <chengming.zhou@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/admin-guide/mm/zswap.rst

-- 
2.56.1


