Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93951606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRIzcuuV
Received: by kanga.kvack.org (Postfix)
	id BA38E6B05C8; Mon, 14 Dec 2026 05:15:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7C186B05C9; Mon, 14 Dec 2026 05:15:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A6AF06B05CA; Mon, 14 Dec 2026 05:15:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 399F36B05C8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:15:24 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C96821A036F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:23 +0000 (UTC)
X-FDA: 85542181326.03.0782828
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 20C67180011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:21 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LRIzcuuV;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243322;
	b=NnK5tOrnv+z0sCrMrJOv5/5Kcx31m45jw2nnKHKMpghfdhuOGsoFT+TB6Jq3RHq3n/H9zZ
	rIPYsCAAksKwhZ0EGv9B6HvxyNddGPwJ3if7BX2RCCRqGIIru2CrBHeFeds2diU3VMOLNq
	1EwF88HzOxQyyXiTQCceaNp61FsCAqU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243322;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FzWBJH1W2qIwX6V+rliHkUYKPccICO7r6Mu2qg7XU28=;
	b=aDULIYIeHzDGhScytL0nKCcYxIMuEZfxa6B4PBzs8kaiJTerEUcaPP/j+DAiCaRGIUTxaO
	xGEp1v8BQ6hgRflZOovwgBOADawJ8EkLjKP7SAj0OMgLTGNvO/QDX0erytwrt1oDLpNJcP
	rJltEoeYXHMW/dQsIcFAQhCsle6NrDM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LRIzcuuV;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B30566204D;
	Mon, 14 Dec 2026 10:15:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2301F01563;
	Mon, 14 Dec 2026 10:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243321;
	bh=FzWBJH1W2qIwX6V+rliHkUYKPccICO7r6Mu2qg7XU28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LRIzcuuVMquuuxHJIeZ+KuGxaQJnV/NljDxcE07vijiAFKUqXGz2fuWZkU6Bs0+2i
	 IhdecUielv6dASrG24Gqc9T5NTJCvexEaarXTWlEiFpCzZrdblPwTnBv26j4EmDx6v
	 2GZFdNJhmMlsJr7Mlf5kXQ4QTAnY46W6na12SKetHdEZd+njIJ/zF/+QnvFYiBlYRZ
	 1hnLeuz1X4rJWlZ4zvwlnTRqqPkxIGBIz5S1P01D4t8tf+ZH86ZhEjokSDjOPpFIs+
	 Y38AeiIHMmJJA2/VxSjFyz+33o807UJi59Li0kjShFqWj225LThsgKMiKoL9Fw+Czv
	 CcMsQFat/RPrA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:17 +0000
Subject: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=693; i=ljs@kernel.org;
 h=from:subject:message-id; bh=6Z5gljvY9PychLSfZY98ct4hTE0SpmI5oNjM+cIA7VE=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzqcsUxRUq5LZPacy3HrZWzzU0MtIVfdmWZ/bOPlD
 cPMrOI6SlkYxLgYZMUUWZ5/Ed8fJBI2r/OCvxvMHFYmkCEMXJwCMJFLDYwM3TEN38tf9NXN9hNz
 CpFcO2GSf+iaTYI9j612P1eXmXpahZFh+5/w2RevFLpd+/FKR3JCpOW2yS0eJQrifbFrHZZd8PT
 jAgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: wpguuqre57nrr4ubga7s7h1c13h3aem8
X-Rspam-User:
X-Rspamd-Queue-Id: 20C67180011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797243321-620410
X-HE-Meta: U2FsdGVkX1/1yU4rc2vNpnyeUeq2naBMvD0CILstYxecbtI0VfNkrkPOWGQt+36lB+wJxj0g8/DEPpSY1UBJKBaCJ1WiPlzk8+KOzeAZLidpTe7jJsg91QNR1GzqRYRjUu/QwYfs9CvAvszzIJIP2zgJKXlqgYzmm/O7U9ONLBUMtDBJjzFSAuMWgRCGpKXUGR+3xIMIJwWxfcVivqF8fp8mX9qpAiM3k1HHfBnmiL3aSoqiZLHLtCoZFMnVhvQ9YfPEctgAXSpMUR9nNTelvJj/ArKm0j76o4NOa7XXPItwmXrT9NvrUAaEHo8efbNWqumP7Ao0hDNsgqsA3O33Dj1Y9KDyzr9ZUU8jfZRt+PPM/LfUiYKpS3afo68zNip1hFwgRPs8iqp+oap0B3jLrLymuTHqwj8xg8f+6NP83r6JrPUQ951A7obyXta7SHlRZbVM6YQxjGjeuy1S8WnQXz0uLr+ffUGb36SVMDgAkN5+rGXCYSXfrJIHzN5xodf1pr3KZ0P3a2zfGKpb9ycs3Tld5OuNm13ximo2PnmIyTu00WBuc9Q/3cJiKQHYRt4oaH8yWK+Yxr3esxd39MZdPQfJPrO+1UKy8YQ3vEax2TBteeAUuJkzCGgqz+yFDyNJ5YoCI6x9PHMGGkCG69th1+An4lXw1NphgXePZQWlm8NbuDsQBRwDG1rMf6/Xe4gsc6YnEKZW0ICqGIwDBCOKzEY8CRq50C7FfgSu3wLfqwHB4G3jCQFsPl14CeFMsRshV0T7WMZ53WPD1Vnm/0IUj3OC8PJx888TUHZkoZ/9DHIVB6A9s3Lt1gIAWuVeIgkg6f1oHkFNkdz87ONmottbgZHzYZKKEvcd7mU3HK6qP5MSyA5d9HbhcrhviQAyiYxts4JDPRn/oMsY33GlaQjo+BCvCJu/RR12SmUIFIPy6Jwcb19Inn/qPL2z//r+fjAV6HX9Z06SPN4hYkihnLh
 Rg5WvbpH
 U8mSiM/v8Fh+DiOn7vuT71Fm+5nrfOf0+ADKmbPnKVG5uMiTlKp4zufpfkN7eCROGA/SywiHmLyyq36KAP/uytnaJz14610S/7muoqfy4pZrmxCkrSK5ApYIqyJuVjHIRMmijgmOq9PUSnajnff6KrUr1C9oy8JG1q3Wtbc7U6DqC1AWlEFdsTuM3Mcwyxf4SerImQXnidzyMEMibeFIzUtEDwbzbgA2p7NBMQz+TiYSK5pF4lF9rl9UBqoa/j/zZfsOEK5LeY+pl2I6R8ZMB1EkqkCv4eIyI2Is9pm22mZrt4LssZKubVpmSuq4x0Uv8cUCQHRLGnTWhbooljkTJ3ijV4fjsEEucTwD6qXJGE7SAUGFLbi1GRBQOoQ4KzuqpFcoeNTjBjynWw32zYlER7sT3PnPW3QGPlR9Y/8vThs/yZ9wlh0BhunmcVkFgSappe8g07oHSHoZLk4tH/+dP72EAQQvAdlpTWaQ1mlZAtxKC95nZZe3l6OBxhsZa8iKBiZEfEfhFri4pVb+2+0w6sq0pT+p/gSIPAsNLUzgiwXubxMNUC801wCEICPz5a9shAIvlZcxY7wVXi4aJiTZeteahVu+wC2T7XiLxtKooAWh3s7ZmWyNlVTqMrY/FtK1Z0MbrjCkCGkUPZ4fnt12wbtTIXAccaJS6y6PBX7gfHAir8wVw9W43p2aCug==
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
index e980e1ad2a9e..5886e17e8c49 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30953,7 +30953,6 @@ ZSWAP COMPRESSED SWAP CACHING
 M:	Johannes Weiner <hannes@cmpxchg.org>
 M:	Yosry Ahmed <yosry@kernel.org>
 M:	Nhat Pham <nphamcs@gmail.com>
-R:	Chengming Zhou <chengming.zhou@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/admin-guide/mm/zswap.rst

-- 
2.56.1


