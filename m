Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4AE3606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kD+o8Ch1
Received: by kanga.kvack.org (Postfix)
	id 0F6B46B05CE; Mon, 14 Dec 2026 05:16:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CFDB6B05CF; Mon, 14 Dec 2026 05:16:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F26DA6B05D0; Mon, 14 Dec 2026 05:16:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D620C6B05CE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:16:12 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 19B1BA8141
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:16:12 +0000 (UTC)
X-FDA: 85542183384.13.3558D4B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 433324000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:16:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kD+o8Ch1;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243370;
	b=jME/gBc4xXYJRXE/5PPDPj1CnAXeHtHrXim/YFFTM4cNk4a8x/5L/fqF8k3OsXJJ7HuGTJ
	FuUQLqjDd++1cWOtAgaz1ai9w4DL7fICDMCONVUbOQFSKIQV7lA3Oe31TQqLfaiMkJHpIi
	hr4iZ2bteptP1tKlvL6/Kf75G3WkV/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243370;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=328Zrnfv8+OxG8mL1xBOYfaM7C9TcgyTQzIrxQXS3kQ=;
	b=YIwvAOi5J3QzvqIj/eR5PyCxoOU6+l+SraKj/O81Z1iJbAF03rvGFyKQ+LgwgrJIuzn6HV
	mKxHHtbrplALSaUTpVTH++Gf9zlFdtMuiIwb5K1fafjqKa1lUjER8HB5F+0R3PliPh4S9L
	2TnreOzK0QzkPUbwHfLmktv564tQqcE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kD+o8Ch1;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C8BA43D88;
	Mon, 14 Dec 2026 10:16:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D23B81F00936;
	Mon, 14 Dec 2026 10:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243369;
	bh=328Zrnfv8+OxG8mL1xBOYfaM7C9TcgyTQzIrxQXS3kQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kD+o8Ch1en/c3tjJiNPppQoKiHCc3OZ+aXUaG9E0XsLk2H5Rxngx2SkGjLn/OydeH
	 xd8xQTfZpJTJhyU8r0faH5w9FRwJcnrqajQ6MgJNJV1OCUiDoTqU/YNRFu9yCYvBHj
	 duVkuT8rz6Cl+TnPsUi0SCNwWnNEvDic+C1UUvBVO5SRUTOKrUqooZQNWY0zG3Q4jA
	 Pb1zJbXsMt3QNV6Xrq7JF8d2Gr3X0LdzUxRAHlnVm6crdehe09Pvy1/ZyLkVDwJQqS
	 8IK0Bti2nDi8RvVvJ+hXuNCtRblItayo/bG4LyTDDmCx8xDRjC0AEsE0Yv3tfxAkVP
	 ZnmATFaxGoyYw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:21 +0000
Subject: [PATCH v2 13/13] MAINTAINERS: remove inactive rmap reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-13-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=680; i=ljs@kernel.org;
 h=from:subject:message-id; bh=pIirZeBXgrRTLkZFFUlzFYOVQ6Am1JWlFgTBqkl0lAA=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzpk3D2n+ntG5zXJLw4t88RUMpd9/Nc1U+3v5jIx2
 5p5C7dWdZSyMIhxMciKKbI8/yK+P0gkbF7nBX83mDmsTCBDGLg4BWAimnsY/nC+POchvOyRWpqT
 9mH9Lf7lxyyuC934pF+3yKJHTSuu9AvD/1LBVRYzw+5aTfZZxcQr9rv3yLxC1h1Wlxi/bvwe0LB
 fnAUA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 433324000C
X-Rspam-User:
X-Stat-Signature: msab3wk1x1k3oubni1qgfzkyquxbs33j
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797243370-828067
X-HE-Meta: U2FsdGVkX1/Cn/r9z76q8BvJ+e8HLLLl1O0MNfIcHX5HdR347vljO8eP73Hvgxu+sj53haN+gJvlfqZVAsHt0sdi5BxGQqf1VQzq0RELCAXy5x4julWA9/98+H/+jIrpuMbj6GyN4k8aoYrThT1lIhW66oh1XzvZb6TRfsDXsuftAXplmWbc6SNkQ99Pu/33DT7WyVcWHMpvzHOIRQLUBcI/FSYKFjEWyGAo+5KPgq3XZiTy4zTMe4Zl1/OSSY5jndHOPjPqrIToPaJLruZa4cRntJPfNghQiP46qGbW8FGdFciBjwxgcUiKOEZi3qyeah/VuNAHNFlZxt8F7rupcqryhSXEr3N/DEwhO7vBA1gAjXeCuBLRCPCDreg0/ebtlOJFleSM5uJAUT+F4MiEd1a2TrbmDy5OpaqUc67cNO2bAcUjtLJuw5dO1IKn4o0Mffk3e1XyMzThcyTURpfzYBYR4g30KrmBfAzM31lOuJWCp5dLwlKI4ameWR5TTGmJC6i3Mu20VrGF3eQNRBkZxEkz0mC/iIEyKraQdyluUdhCuR4zxUS7FyS+ap40pd7MLQQoCfklSTCVVPHMa7U+FTk3Bz1vKqJrrsrr4r0Uqe8Co5c6pPxvAGTaK9JZTn37H2TFneQK6Rws9qvSnzcYj0JI7LUCwCF2TWPztSBkzBVhOlg31d4+vkZ9Sj9YEe7kYGm4PkhGgfvpLnEpAeh7EGs793fDuV1R0sokcQZVZJdIthCIfStfLwf5vsBV36CtXW9zuq4XNizv+vOuorux3mTqalO8vNTZF2waCDgltvYYpA22+N1fAEu2RQS2wj5e4Bjs1XaHtOqeJE7RF9gwvSpj3/f2Ggs9CzcfFuvfTsKdk/DRQdI5EIjkzhg/3UNkqSXXcCDVkd3yC3fweOyeT2D2ol/kU1F2ApLacW9/kcqUN+VxwFGul61p32UNtZiIFZA3K36D3CSUXRQKGt1
 MD5MxENr
 nxuaeloTl97X3mPjPCw604qjBXz2F1Qu0XCG9N6jVYeAEXMTZtJLlb7BFMFfoHNlLsacXknGQPQJEOWnDoMgRScauVl/ekubNMgsaIhjfahXguzNL2ozs/MEOYyNHhOlwbBgqP55mor6yd/VGjhn59llOvFOIJqeSN+2pq3aZQ+fq/es4JjApMjEYZaurmRjtywAbRjlZanzGzDbvSwJ04jNTJ87tgmD6cTeqgnWJ6gHSg0ad5YlYUj5Tf/byvk7K0EcXr+y5JsqkH7B3/uvMy8bAOJDmYRiKsB8klKCiZUSABMglPo/RGeGIZQyur/7ANY56tW/JPpVIe4FyTnnYvA9Stlf6JFc1tzpI92Ysfp3qwNjZ39LRJDDUsIL8JnnTIiMYxeMgtVR2I6zZZKt25BnE1QzSveoqijQ6IegG/RDEwYqI6l9HATpy/t7vbZApPZiaQ7HPdyIjDBLuDX+CTYfCu3Pa80Bud2YcCLraPLLWrmqsgqYb13h8+FWfmK9++r858c1BvC+T1HcYu6LmvQhTVg2iZfQymbuEAaK5c56gHa79LOdQXo1xiAzwXZ/U6KJSkE0wfAplVG6cFlkNVoTYnU9U49RWX26jWOWhpa/Yb8y0qlBE0UfgekBl4G47slZEfE/EI9lOYb+fqSgFKptWBmDVsPrNjB9FIwWbUzUQ6BDmDSCHj+r3J6jmIpmNrlJy9xzHH/yrgk8eY6vT89sOfdrtncCcOcf92WMjK0smghgA9gF1DD6Ysg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 224 series touched the rmap entry, drawing 1,106
replies.

Jann Horn - 3 replies.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index baeb266423b5..691804a91ec9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17804,7 +17804,6 @@ R:	Rik van Riel <riel@surriel.com>
 R:	Liam R. Howlett <liam@infradead.org>
 R:	Vlastimil Babka <vbabka@kernel.org>
 R:	Harry Yoo <harry@kernel.org>
-R:	Jann Horn <jannh@google.com>
 R:	Lance Yang <lance.yang@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained

-- 
2.56.1


