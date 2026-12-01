Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEEF4606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHI7+N0m
Received: by kanga.kvack.org (Postfix)
	id 067B76B0620; Tue,  1 Dec 2026 14:01:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 018EB6B0628; Tue,  1 Dec 2026 14:01:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E494B6B062C; Tue,  1 Dec 2026 14:01:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C1D776B0620
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:01:00 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 58489A0FDB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:00 +0000 (UTC)
X-FDA: 85496331480.19.B6C828F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4BE0BC0023
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:00:58 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cHI7+N0m;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151658;
	b=TlDTMZ6umNWj4CQz+P6SGlR6Z4Xu7REoA0rppMRJsHIRgsNFoLWz/2N3wP9F34LnURZPz1
	FMYNT2mJwQSabbwlERL2+g8/FSINJyI2VUwczFI8gF8a/xvoR5v6BpgHghBmWRRPL1I6si
	NfZV2XR9HT9iXtjmeQLI/OtTsUOpOnk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151658;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a+7WiMAR/kUmaY8YZ8s6GR+Xf7ZIZIT0y9G+ItAUjSE=;
	b=46UNl0A+m81EOTT2h06e1mT9LJso2mzOwaQHUA1NuDfm/k9QzjiwnIr7TzMTsdGXuANoUh
	F+TAHv0Quj6ZRWko6W5L6Xj8rpYZn5G71SrdalLyo+za1PK+bZR5WS+FfsE6dbCsKxvVHr
	oZmN5DdQwhSNWQymjUAlXpetSDHQHLo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cHI7+N0m;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5F8961FA2;
	Tue,  1 Dec 2026 19:00:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6BA61F00893;
	Tue,  1 Dec 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151657;
	bh=a+7WiMAR/kUmaY8YZ8s6GR+Xf7ZIZIT0y9G+ItAUjSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cHI7+N0mMzD8INEY0kZPkmIUlRbKxWbqrbBW9/ht2qLa0IanFK0GpomECDhe04iz/
	 t0CKysZ3VaQZ8eeoirqGfzq5q3grGDuiYICfEpOizWd8vcfyD2sbnR75UMUMt4P3f/
	 yhJIrXqqjSBdmQwmx3/8PIZwDECX3gP12NjY978+5tHUJQhFXc0Sb75HrM56RDEDal
	 lJ2u9d02aYPT08sgyzN5AYhSza2xUmQypN6Mu75LtUCs2E+EKonpOChrkDPuznyypU
	 Y5Tco2cCBOH6BS+ecVT5H8USAJjKsqH9kXZt2I6/tHk1ANBlxzcDSImy0gaNkspsa5
	 26XviZj4FR3Lg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:59 +0000
Subject: [PATCH 07/17] MAINTAINERS: remove inactive swap reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-7-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=715; i=ljs@kernel.org;
 h=from:subject:message-id; bh=a05KaPUdhVMQVCz3WRZ+Gw+vpdQs5Dn2dllt2qq1C4Y=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5Umc9f+FaJr9buZVG/ZW2xwYbks0V5x5TzncwjJ
 KetLTHuKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwES+fGJk2GnxpEZKcGVcboCK
 y5yrXP5PNnjx3XwgqXOp6nr95/tpDowMGysXnn/GfST0gGpf2r+E7V4f89bkLZwRcC3HKagsit+
 FGQA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: c1zdbbac6se5kcx9eqpy98sagkpwrutb
X-Rspamd-Queue-Id: 4BE0BC0023
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796151658-944129
X-HE-Meta: U2FsdGVkX1/6LJOV6VTVOBj+aVnwMyodRhW82GsuqXqVdYE/BS16LJcKyVFh0hnxMGQe/jcc6RR9fzoAnuedUlk5ZWC1bpkRiK5AR+kxc8wK/TSjxc5sHfeuhxluPE/+BiYNZX9GfU8FdpxgCFqut3by7A6Zq6wp8OwEG3G9A+WxSmLiw7MClbr+JYbHv6rsHIUISmeEkt0qZ5Ivzq8WwdmwnAqOxOlhRa4zE8v3pgQHt5mlqDKZuFqwquWhDU+OVeY990mRNEEYMK4bfUznWwcTI0EZMxuCpjUwVEohG6Yir9jbrvs3FSMm3TI81bgoUaSfLZu5JfSFFxb95WBKpYNTAmGjb+o10/5O0ZjXXp/pJtElmC4LeAzOEPCd1RYK1YxL60Y9jvaTnhHVjP/zCmYYEzfX7Io7xgdtDm050EFCu8SV/wiQP/ygSS2QQAfNO+0KXqoQkzg2y1CKeFpRxPSRtdkk3tM4YrRRQvK5jcXuHiIfpEMfyp9Y3F0HSiLRf61QCPDFyAU1t7FpoXltjUUy+AXH5Tl8Mn5Q+dyyFdtOLQ321VVHPPFa6517AXBjLj/w0EmtNW4/u2I8D+eA6qfVw4xVijEdzROq5UP7cPtnrZkbz2jSvJtflaLS+RdjCNQ+czLJFdLXga5Q/7NW3eXdgL27dvk1YmCmvTcykbEZJztvDQE16AY1K5w4pBBbGaydHUT/Pgmpqo0zZD/8C2qi/lJNH08lc1TQ+N6je1PvtfAD/l5+ILawTI7hfvjJfQWNvVvxUQP6hDr5e8J9YnVJoyLxb6S5YW4sIn21Btrm4jMfi9K6Lc1z8Ny6NVSKqebw4TttfDUJ6kkFRsmORA6zKLS2RHhSsqDCSEgce+XDfpS1YSyaXSfVzUD/nIo+euSaUGDYgSo226Hc1KdZo4Qo/JEbo1BUU1QoOlCj6ynL7Nj6RAFPWY8udBgcIFu/RUwaDDhv1uyTD69QM1J
 OhMNFGTH
 4rgDTZoupojolWouVc6kHeIMEaysVXZsnMiKzhJpAMFTeEo6D3LBDuoucmaxDbPXVNtVlZkrT86V5yRzvLuQEjk9JHfJuspE0F37vAwTh0UZobnzEATCB0/w9dPY5WE6XTpYsPn4fvXH1ypNHI809eqwt/9/LDvE+5qMqAcFTmhQq48kjq+u8olDh70YAyXq0XIyC/2VBw2OjYKhq/HfeW9Y5QqeG3OGtGpn+JkCRA9N0N5iPRywMe8wWvmN4NVz2wcBUTaBGHplhDFneQVAV4S/Y11a5dGhuD5hshT113zD9aidJhdKRBoVA1bbEDgYjcekpoPyPaf5sVTKCUIfNcXMmQCiIraKY3gsyaOP4yHEf3kvpeq+WPQUiqBU19MkHn7isGwmIT40CKiImV/qP5HUdeL3LQY1/QsfAS9fIMdTSfAcoG0VxcmA8SBki5x/KgH3ez4TQ6ypdzm2PO4Rx5N/NiiFHHxErewTNdn1U01kAdxG8+0ca+cRYmwz8mG+sgZlM4D+bvt0yYuTCdKpWb0o0uz1oQnrAwsmoWmccrBXYNkmmyNA5YFDF8jdM8zy7N8vnxo2uB10HHH/hdOnrJ0CG1yRUGbtef3NwO+wHfAqfhEiDlL4NhqgPiqgL41hoULM5Oabu7tgOcA58ZhSI8qCivIvp+rWZqAH4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 354 series touched the swap entry, drawing 1,568
replies.

Kemeng Shi - no replies.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f18bc3cf07e7..09c169c86b72 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17874,7 +17874,6 @@ MEMORY MANAGEMENT - SWAP
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Chris Li <chrisl@kernel.org>
 M:	Kairui Song <kasong@tencent.com>
-R:	Kemeng Shi <shikemeng@huaweicloud.com>
 R:	Nhat Pham <nphamcs@gmail.com>
 R:	Baoquan He <baoquan.he@linux.dev>
 R:	Barry Song <baohua@kernel.org>

-- 
2.56.1


