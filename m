Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 742A3606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jkai4Ox3
Received: by kanga.kvack.org (Postfix)
	id 98E4B6B05F9; Tue,  1 Dec 2026 14:00:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9652F6B063D; Tue,  1 Dec 2026 14:00:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A1FF6B060D; Tue,  1 Dec 2026 14:00:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5FE606B05DF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:00:07 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 692A6160FBF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:00:06 +0000 (UTC)
X-FDA: 85496329212.04.E3B644E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 82DA840010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:00:04 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jkai4Ox3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151604;
	b=q4RZIr3IOmXVwf82ab7w4JNAYH5Psl2dT2WH2WYoqjsA+RK3NcxRAu6pVnhBRf4d2iRe1i
	1DhxdD0ExiH20IoZ9aYnoK/vQadFHBTAW69BMedxiWDG6hfRYzjh9GyYK2E7mmk7EsV7bU
	i6LQHJDx/q1N7FYS7LMRX4EDHq9dsHU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151604;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EQB4x1R0wydO6hvAWX9iYbpvDjP86F3njujqb0a3psQ=;
	b=qr7T1eyo8D4+K7ryybcvEz9/dgMfcZBLtmZpSAoSbYznLx5RQH1EcLkS9D/d8igoDWZ4Sf
	20PyVSiuC/tYxC5IfMF+3OUzlmy8goXj0LnTULn0/sVl4Jeno0uhhthHtAmVfwVv57cMIb
	U3DnPqS5C/r0dzhEc0bwi9FprbayFOY=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jkai4Ox3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B33F5407EB;
	Tue,  1 Dec 2026 19:00:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16CD61F000C1;
	Tue,  1 Dec 2026 18:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151603;
	bh=EQB4x1R0wydO6hvAWX9iYbpvDjP86F3njujqb0a3psQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Jkai4Ox3ingPJZtNOyU7OY4bW0gQUB/6epXtCkEX8HaDNYTyKPb+gmj5SXhEEiz0C
	 TAsDzNaUJylmFfNKM+U08bW+NIp4gw0LP3Uf6a/uW44lacQSsNdGDkcyMwpStmUOLE
	 smEiIzrAtIvCvjRThT6uSC2vyE6ZaX/OfqEaHs4YwGhh5imeyLWwo/O4zkSSOvFzQ8
	 em3B0xLt7qoso8eR7B9glOqNl8L2THhTL+VwnqLFDRekp0S+V2/x4tmm0rSia8E2mY
	 UWUAJBkWvsGsdUi8hDXcvWyQOUQBumPQeOkWoNiEYDeYUdm1p2wcQyYOSdcB6k9naR
	 epXor1nl2FtJg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:55 +0000
Subject: [PATCH 03/17] MAINTAINERS: remove inactive memory failure reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-3-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=710; i=ljs@kernel.org;
 h=from:subject:message-id; bh=zhnlFxyVZGQaZ2O2aGBIMoAtdtMzbtCeVd+O/SxI2KQ=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5EPpimFPzpo4b7/l8bFBPjf60+ZXJs4WKmq2yLg
 t8o/ymT6ChlYRDjYpAVU2R5/kV8f5BI2LzOC/5uMHNYmUCGMHBxCsBEYiYw/FNg3vqsMGBfSqr8
 b/05zj6e/x4fvfLtkVyy/LdC70e6bssY/nBbnrh2MGA7+6fI2HMnJbVmpuTsefi3Y+lSudiiSRd
 8HrAAAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 82DA840010
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: itigzojst3qt9u8ekz7rm64ew7fyyprh
X-HE-Tag: 1796151604-347280
X-HE-Meta: U2FsdGVkX18sJC4kKqKyhJsGxzia5BzgpfpbKFZUINPLKWNYW7eXWLD1/bN/0fki2e0PXd/lnBzSaMXV300d7qRj5N0Xqz3p6yia9MgluCRKMbcsgQ5wlYBjkFzzrV43zReCeeJ3Oe9iN33cX1EyV8byeoc2CmdYbZ+Bk7UnecLXJdrysd35XqpUt25JieLNRIx4IpAIyzM0cmbzQAHnuyk5MFYBveqBikFJT8fjR+e8KpHkpYFSYKcCiMwOA+fXMhxmjaEK2KO9PvYS8d7qRQleZ7fuZSLGCQ5DrwIEXkgKyiYB2Vgtx8atwGeqra89t5hRX0jB81EYqiVZcGX8HDZYUY1Ei7Djp6xF2aGAClvqGgFP32zRrMU8caKCjn40XBnYhIe8PlPlsQptsaAp50Og7FuZcNEBHoQRs5pK5IDZ1D0siQ1W9fNShG6VzSkh2k/HkOVopZI5xkpWVH75fvfW7mj5oB93o6fJi2AZJh/gQwB3z2kM5adGPZNEiZnykJnIE8wWrPY2aQz1w9reZWnsdCVtZC1iptEcnkk/m9AmbZT9JzIPV0yCV9Eu7hqKs+R/Mz76D2g4+NGbXFH3IVfgvooAuSFuKOG/Qq8T/vdMV7xsVqV77W3b1ZYVN9/+TAp47Gxj5R6uTBBscVAI+eSPxFQeZBsE3AVY27jdeozpaUGVTXzcH58q8N2uFNUyo1tqHzIrCGmT6QIXHQdMFUpUgrl4lDkDhdeqa9ZCa7WUqU/DTvR6aLBQwrPz+zP0Nrv5LbnBocnQKQWPybbJKAMBW0kN7VSNYvum1fCnPU+mNH4uJ/5uJtEQfaq1x3UG0B8kGBLxJHitADVrQvAUlTJqfhRRnAAKeqsgDoLoRZekK82VZnKjSNweJaOh4APj2b8q1kUCCU6B8gmu/Fc0ndBiuBQaX4Zd5sRP9+7d6wJ6ptmRaDaLNxz2UJVWwB7eUpOUlqAY2qrzHXD7ExN
 PBcC+Bno
 U8c7i4OzkiSFWZ+5u8yFtJdYLCQtzOJKh5a0Lg9lBqzeZH0lqD6im/4JBoLzwtp5NdC5wUZpiWS2CG4o1updLY6Km129Q6tVh0fd2utplyiIsjdhIh1wKlcXc9R7Agm8j7ZQhu7bAqRjqwRI1HthcVHafW8uI1SmLpFtVp6Ekt7yR3E6brxoor9J5sQTimR0k/PdJMAiQvJcbbsec2+tZ2qFJq49G+q5WMAdmfDJo5lPOGDYG8AR8It2GvtgQVnuD+Y7WC6gmZP0AqBzd4jfKZRy9M6YO6ax4dIGvpA4534JrEy4VPn8TFFyoe0JYjk62ifqbUEexQBpLNjzHEJNeRtFyYgg8wpAzLX1i/iFDFM1jbCWN2Xyv2qvY1XIc7E+odCzuNsXytcJ7DxZI0omIhVP/q+BcnwTKCaRuXCMM/cpUWBR6YfE6xn62PztOyWiZiHmZ3YCz2KIGf/3BIF9D3rBILfze7vWz2pnvMSPrs8pg1UDWt1mVdNdxTtXZDX34LX7E91dPqYDFSa6YJLzJFyh9M2flf1wTpxNALeieLh4vm+U39jou8bGwN1bvDhtWeH75uSwuHHzdA+Jh+2UAFoiNfHYMZdWEI8A3blmjI2awtRaJzahfvBmz62VpLUxXNuNu5inQQzGvTa6HrGUV/iKltw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 146 series touched the memory failure entry,
drawing 643 replies.

Naoya Horiguchi - no replies, last tag August 2023.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 77db5c2913fe..11c114ce425a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12405,7 +12405,6 @@ F:	drivers/media/platform/st/sti/hva
 
 HWPOISON MEMORY FAILURE HANDLING
 M:	Miaohe Lin <linmiaohe@huawei.com>
-R:	Naoya Horiguchi <nao.horiguchi@gmail.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-memory-page-offline

-- 
2.56.1


