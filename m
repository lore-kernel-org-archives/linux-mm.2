Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83BA8606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCS8L0n7
Received: by kanga.kvack.org (Postfix)
	id 0916A6B05EC; Tue,  1 Dec 2026 14:01:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 042896B0608; Tue,  1 Dec 2026 14:01:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E734D6B0624; Tue,  1 Dec 2026 14:01:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 733A96B05EC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:01:54 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E5BBC160FB8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:53 +0000 (UTC)
X-FDA: 85496333706.13.04D8CB8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 361EF20008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:52 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mCS8L0n7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151712;
	b=YthRdWUQ259M+K/EcEmKwPWs+2uRsPiEdHKVvYEpN2un/aVoj0bRwgrjdJ3Dfs52FgYBpn
	4tm4EviP/B7FIF78ho76q+ofN+KkBpZiV8QjHYAWpn9PWrpDeb9ra1dLwggG3E5oJg9TNs
	lRy9SDF1jDprHlXMWC/QZg6q09oDblw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151712;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zz/MrQm39vwwuVmhXPthKFUy48zgx6CTf5Rqe73MB9Q=;
	b=dS3HjnBN9QZ47YusUFqEpf0jXXIfIGBWLBIdc38RfdXvMdbaZ2ygG0Dw71tAUDREuTw5Dw
	jWCpYgnMNY1B65TQ8LqjAgABoHq0AU1VagXk2hKSXnPiE1VC8QbyI+KlBvIKB7NljW0j1Q
	SOsjydHvpWfb9/5duiSACRYmXV28ORw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mCS8L0n7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BFFDE622B2;
	Tue,  1 Dec 2026 19:01:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C4D1F00924;
	Tue,  1 Dec 2026 19:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151711;
	bh=zz/MrQm39vwwuVmhXPthKFUy48zgx6CTf5Rqe73MB9Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mCS8L0n7XQEpcCPW4zTLpISkvIeAuOLoJ+YQhuaajTYtji90NsTTKw4CHZSV76LgT
	 KKOOblUklp0WIK+054e7x0fJPFCwLbSRF83yEnjzNlWzVzOSXmLwCZi77Oh1kjmtRD
	 jH1XTLUz5fXj8tW2PJ0MEOLbREfpuRhTeoy5110uh7dFuXpOHrabKfQ0usvf4BODc7
	 o9GDnGgN9UZFSuFTxYXQNgHM4799vXe25Hp6EIWxethvtMguepbgr89TMKqITGslxv
	 kLTzWGagH3rNQ1AeK9xINGOtyCXZvuYygdW2/EEW+ySFDCi74hmI2jySfE6eQsjdyN
	 Rqlp9kIwEcMmQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:03 +0000
Subject: [PATCH 11/17] MAINTAINERS: remove inactive KHO reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-11-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=674; i=ljs@kernel.org;
 h=from:subject:message-id; bh=N7l7UrhhUuwGLweicvM/RYm8ETgOGzgucQ7b6lxq9j8=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf6G+dfzZwav+MOqvM583uxXT7NEiiYb5hywOr+jf
 OkkvknvOkpZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCRekFGhm0fdMLW2lk9CDXb
 ++i+9cw//AxlOzhl/71w+v3j75NgxW2MDIvnWt9MPlk1LexDxxftY/w6cXvrtc6cOLyzVttFaTs
 zLycA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Queue-Id: 361EF20008
X-Stat-Signature: k8rj1wg5d65r43sbxachxezg7brr1cx4
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796151712-99403
X-HE-Meta: U2FsdGVkX1+/2M8a7jXR0CwxoOrGuBA4dYTLmige9ftJ1PXmmwRjZCXBd1FhFW6I94Sw7hWhMCPL2oilM9umwYgNDgYFotr5AsaICmqWxAfFAehbl+99JpXTCcfBtA5uyyI4asR8s1zCJ4vnrUW39TQoICuG7p44/xNfbqg71H47BJudf8p5jHhgBhSJWzC/xLH4/WDEIr7oQUBClteXpc2JcPOCQJmljL79aVw8VaR+peZeIoOJDCsXf6TIbfqQVLI0q2eiB71FTEAuG+6sVfHfDEc52Opg5k6l5Iw7rLPt1qsyRYK4sxXlbYBVE2MRdKtfbS59fHxADQjuUZ809K4PVVRUvb4eMkVdqx0BrOq+HjqCPvjs/SFU0Dthv1WlwZjM7iXo0dsR5gEEltE/kFx2p7DSZuNs+/e6wNgXIDC+Unwt02Nb6DdXJo5c+tWLyOfm/I5GvnQzgN0Uvly9Z2+X4VTclJPcEv++pe9Ils+uHmu5Ca7Z3wTS9mBCdTnXY2JZZJmZcvUl6xhqH+rl25j6JUnbLcKENTnWPZo56mWD2O24jMXfI7W+8+AwQIou+qu+FDxZkdeKAN7SHcd7BHmwglBvrsdVn8XTgrV4oYuOr2UH835JJvqw6AYN9l6nylXZrXz/s1c3UUbut/ObojrSnEmyQdVKyNtlKVvx+YKBsQ7paZwMnXOrZpkcMg5cdlL+oGTaZH3isOm0FahT161KuuDYaOcqq+0C1dD+2kAuex2ZzPkdqw3+PRtlitMpd3YipSwQwT7uE8Ambl5cUY8Ar556XPIyjEcZEIPrQ4fzsmcMs1yUaMWMYDZfGV6hPqwT2n888BLPcWYdz3gYkGHG+v0BS3aInBjPC1r8I7ej7SVXs1Y70TqKFObVtxnruDoHiINfVIDNZ6PTpLn9NFC3rWff7OyR7IKj7p/JmoznS9VNWb8w/jaCoMDEXjW2pA475yTc0T/rp7OWJkP
 510iJ+JM
 +VjKVbzKKPq6j0bl+6plH5EqgkoKjJwomf50ghTpxZ48nGVgB6Zw1z4nQE3wWttQtaWpsBJOELTN/PguEr5NxrgIwQKRmJ4lx4b9kpiSuFbZZQGUiasGzdQEGcRty044W82FiMwrLixL4mu1NP6lYm2zgno7UamYd1FIiNs4cELEDRoXORuM10v1keZ9+Gg0bW0gtOL/bKdeNaELIk9g35ZbqUp61zmOKnpzCut57HsqWFzo2TogPOspihUQXZy2q9AkkUYuhXkeR8p7xL+Qan+tH0YhNjPb49eIftjtwOD3E+/rOlsVFGKe6j0egBTYldzB9ezQV2256GzmmaMeKoW1HrRAlIAEK9Ig9IUu98TDz8xIuyxtMTvODTcxFsRinGGtjGbfzBClAjI9sPPXD6pF/FCHJafilCzXTf3DksC2udjmQ4CVkGjvnn6bHgYx3U+eZNh29Ebl8sC1XztqTRxq8QvCINFF6oa4FEP5zE8PuXSMpB5kjEUtH2EyzeX3vrfiWNdSVKD0/vLfonDcNwO0UkA4l4c4TDQbdwZYsttvnl5F1tG1ojxmrGbyzwuVYm59JAsRtt123CDtYTKJAQWeZEucNMlJ2n8CjKhxO5OXiheKrP78rc05uj6pdILJlk1KMk+ATEjPCJ9ANEcUZ7LwanSBdLv8U/h0jCHOqLuWInsR8JwAEV+g2+OwLMxJD1FGUZU8/gISv9RD7MXFsmbNzS1sxLzlv/k65HBjClLTzsCA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 193 series touched the KHO entry, drawing 906
replies.

Alexander Graf - 2 replies.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index bd5abf76418d..6f41e4cfb8b5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14783,7 +14783,6 @@ KEXEC HANDOVER (KHO)
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 M:	Pratyush Yadav <pratyush@kernel.org>
-R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained

-- 
2.56.1


