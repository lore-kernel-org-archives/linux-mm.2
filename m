Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E707F606A326
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 08:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pViLbwOn
Received: by kanga.kvack.org (Postfix)
	id 6E74C6B00EF; Thu, 24 Dec 2026 03:03:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 670E96B05B0; Thu, 24 Dec 2026 03:03:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 538D36B05B2; Thu, 24 Dec 2026 03:03:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D8FC6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:03:01 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8A12B140A9F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:03:00 +0000 (UTC)
X-FDA: 85578135720.20.6F90C22
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9E34FA0022
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:02:57 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=pViLbwOn;
	spf=pass (imf15.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798099378;
	b=8BCG+PpGwMluj1IxbmobbBBsVRiWXPZksZ1nH99edw1esKeLR8ZDEjYYOmywmIysVudoR9
	82ZZ5G6ZRgdNatF6IbmO51Ir1KEjAb1B23VJjzXxFmLBeDgXt/9+PxK6PRZiaYyBQE9+C3
	oTAUosdfDaUCidddkQVvd7oGNH/RT/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798099378;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vDYwOaYI0N/Sa2tUHNh9wbMLkMgDA8xLrniAkKeY7Qg=;
	b=EGOmCpAn57lumypaWFFWEh0XdDAA9kWANzd3qrT4ZLyAiMqr6B62V0I6Ri2Z7g0301tHmO
	rcRIWnuZ9Zx1A8s6Ofb2J611ZfRRh262CULukmvNDfyQxUOt9Z4Dk3vLwWQoQFdieX3G00
	YhZVTp4Bn4CL5xk/K7Uc/kLlHfjKQw8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=pViLbwOn;
	spf=pass (imf15.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=vDYwOaYI0N/Sa2tUHNh9wbMLkMgDA8xLrniAkKeY7Qg=;
	b=pViLbwOndV6CY4riFjZE+ouCr9LoicrHOw+Iyh4nJPji10H70rs+YMrdV4B7hf0seZ8lWIAED
	kY6wP1ZOO8RyU3rE1pkeXCoZNVkWJi398HDqrCE1YB9O79Pil5WMQKLApFsuu7YgK+YyVTI/KCP
	n7sfa3NdGx5c1krq/bVnJ5A=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jw1XK3cNVz1T4KV;
	Thu, 24 Dec 2026 16:01:21 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B4DA84056D;
	Thu, 24 Dec 2026 16:02:52 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 16:02:51 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <kasong@tencent.com>, <baohua@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <axelrasmussen@google.com>,
	<baoquan.he@linux.dev>, <baolin.wang@linux.alibaba.com>,
	<hannes@cmpxchg.org>, <mhocko@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next v2 3/3] MAINTAINERS: add mm/lru_gen.c to MEMORY MANAGEMENT - MGLRU
Date: Thu, 24 Dec 2026 16:03:08 +0800
Message-ID: <20261224080308.2694585-4-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224080308.2694585-1-ruanjinjie@huawei.com>
References: <20261224080308.2694585-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspam-User:
X-Rspamd-Queue-Id: 9E34FA0022
X-Rspamd-Server: rspam03
X-Stat-Signature: iqjb8irn3k6wzrx4qmnxfk3fgw641i33
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798099377-43952
X-HE-Meta: U2FsdGVkX1/S4Qp/ePj1UFrDv/GAf3dvqw1GQqCix2iTySqxtO+X5RnmJXI68j9UFEAkuOxD61NhqgVXcrbWLSNVahznYHiUnTNj4mtFbuMs/naURgv9IzwaXpsRFYn41wE9ODIgX0GE6/+HPlD9IcFZhaofrkpBytehzZYjXhtcfEhEdPl1KyNjAHYSQPoVd1ZDYO6GkzDBKaBiG+UtmOT3A4N16hSea9iORINCZqbKgKKQj9KQ8GrlnUzYoXvP81bvatk1FguvbXX8UIF37+7rCzJw+TdoAr3WbRjbyD/Jv3GzAXjSkgyZouai8K0Oxb1RWnpZe1k+BwEQ1f4iAzwm7558+/26zXil3hjpsJSuE0M7bYr33qRAdqqQCNMuKnml7D05xCBmVn3+PQ4vlHq+vHnJ2MgRYqCAcHbfH2t+YsHZ6xBOtaLg8IlTyGAjYSImeIyEO/TLUwptxKFtL/aSSIqyRDa3w6BizCllaWL5D+2XtNSJ8oj6xQWxqfOKeWPG+eLR4ndpk+WqeEmmDPclnBSpYyBwNHVrR+OC9kyS71HJfIAxEzWgtWX2hTDtQeA75U2u5ZpVa11NGcdLot9gJpGPIVlMgTAah7VvnhCCde4Zh7NKfnESotBkZWPsqOQXUMcN55h2BNs2PdoplWooFghorwgO4iwK8afBqwUOU2jzTwloJ5VKJC8CXGT8Pn42JeAxcw1ngYy3XbHBfuqsDxozjqhVP8kLo0EOt5/K3UMpiACJTpRwGVhlNBFzefmrCl3XQs9hJ7V5k28praU31auGytV/bVIIEpiFseO/BmdzChBB7uNRNWEzOB5k72AInMy/54UCtCxR5YYtxGsSIWmqmLH5KBTLLkzmC+4KZEdqFpgQzOJssRifHXCOs9cHxBiFaxCKLn2HFo5d0R0aGEv41J5zB/45p8Re8zkiPU5K4l1vdjT2DWmey2AUSD1xNhPzBrxOGfpVQGx
 /pomW36h
 sNNIeVpqsJ0ZktIpRQnnWQYIXQni3+l/i/YSx5Oj1OxfM7O5O/sbVtFyioBZyWltT9xrBvrI6vdIOAPCVzZf4RrloezWymRaH6WMzgHyHhcRIhxI+YZsCgT+W1JBV4+6hn/pOTgQUjrPPiKXeyxNdCjgevtKDNuSV3gSsmRmbUu7nA0CPDOZdJHkhkNjG2pRe06kCb+lMcuO+wXCfZBnu7GKy6eEzYWSVSlvOYHNMOBiMImR+opPM9U48PmuXNzCCnw9zqdgwt2iQYNpeUfI/EvRjSYQUyHFd4H6t3xJsGnGsjdc3lN0nTo14FW5gJJfojd6ozEkL3wTkM/ZqzVEY32lM8xTRFjN78BDcDYsz+CL9PCY+Br/AOMeav3uuvzEQ4n7IboPFnMGa3O6nWhr05QQeXsMocfBZHls4+KbwSVF3HjR/VHOPCSD9mvo/vFXF651k5aYrKjvE9gW3mIDhVxZ6EGQ90AVk+UNR1rIXXBNNA/g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the multi-gen LRU implementation lives in its own file, add
mm/lru_gen.c to the MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU) entry so
that patches touching it reach the MGLRU maintainers and reviewers.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..ebb0db095ada 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18009,6 +18009,7 @@ F:	Documentation/admin-guide/mm/multigen_lru.rst
 F:	Documentation/mm/multigen_lru.rst
 F:	include/linux/mm_inline.h
 F:	include/linux/mmzone.h
+F:	mm/lru_gen.c
 F:	mm/trace_vmscan.h
 F:	mm/vmscan.c
 F:	mm/vmscan.h
-- 
2.34.1


