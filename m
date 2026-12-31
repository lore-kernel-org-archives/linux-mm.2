Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80733606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 05:43:07 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 3D0E46B05B0; Thu, 31 Dec 2026 00:43:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A9336B05B1; Thu, 31 Dec 2026 00:43:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BE116B05B2; Thu, 31 Dec 2026 00:43:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 098EB6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 00:43:05 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 680EA120138
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:43:04 +0000 (UTC)
X-FDA: 85603184688.29.81DDD2A
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3F15B180009
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:43:00 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=none;
	spf=pass (imf24.hostedemail.com: domain of xiongweimin@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=xiongweimin@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798695782;
	b=CfFIllRiVtWvYjA00Q5KXXeQ1+bdcHRTJ99n2ihnNgmMnilgaszqJp7p3pVZo537vDmt4F
	/61Hadgkpk8EaF0op1o/XV6cDrgkn0UNCZabzA6ASqRFmxaT+sy4vTLZvMImvSWj61FUlU
	aHJh4XXhK/fuUzMwC6u9kqu+HHcgXmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798695782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9QmLIIm2Y/QU5wq38XfC48n2rvxm0I8MiyFbpi7OzG8=;
	b=NHoSr7bOqQIHdZJHScXgD2ST0GiKJEiwSvYzZyYuTtj91TPqrz0ZC6F2gt5bxwNreeQbNg
	3550JEmtW9vzvwLodaakVyKyFIE8w6/COpoQrO8K1Svf3d4ttr71gfezdxqgRc4QPxNpkl
	UxBQff28v/IBDrFeHKwyyrBjuLK+j7Y=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=none;
	spf=pass (imf24.hostedemail.com: domain of xiongweimin@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=xiongweimin@kylinos.cn;
	dmarc=none
X-UUID: 0556520e04dd11f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:838cc0a2-220a-41ba-a551-8a4ae1262f2b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:002f948b2ca61a51db78d1b1bc604b96,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|136|865|898,TC:nil,Content:0|15|50|99
	,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0556520e04dd11f29a56ed5b684f684d-20261231
X-User: xiongweimin@kylinos.cn
Received: from xwm-tianyi510pro-14imb.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <xiongweimin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 127998380; Thu, 31 Dec 2026 13:42:52 +0800
From: Xiong Weimin <xiongweimin@kylinos.cn>
To: akpm@linux-foundation.org,
	david@kernel.org
Cc: ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	surenb@google.com,
	mhocko@suse.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/cma: use debugfs_create_u32() for order_per_bit
Date: Thu, 31 Dec 2026 13:42:52 +0800
Message-ID: <20261231054252.1519816-1-xiongweimin@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
References: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3F15B180009
X-Rspam-User:
X-Stat-Signature: hz3qgynaxdaz5a3wn5ofiquromc7iw5f
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798695780-591956
X-HE-Meta: U2FsdGVkX18bAiTQslfEWosUk2hMmQY9MiaeEr5YeL1N8jlpEpzGLzNhux7eTF9N4riY/qnKcdPWRH0XB6puGvbvnL4xA0coAg+LPzTYGeXB63luQJR4zQXrmYLTfi+oGhHeafyiCjv3K8tdAGkx3YgfYdDZcw79VjHw5AsvT0yjycw9HKo2QaA7Vynz4LqNuDURcHN5tLYuqaK9eypjwvYEQyKJVNE2O6GwAXehpPrqpPpjyb7cI1cZZgeqeo9vsxPItzsA7n3OLM/GKgO88Q55pRjsRi3RoVWZySLUtIigjY/1WHdq/YSep3VOHtgv+HJi0qW1auzasd0Xes8sZExx3oqGw+ZTTe+auyoFRvP9AZPIxXRn0K5/V9B8Hj+ydpLnA4jE1FpKjLA/bt09XNrVAHNzwnjr9BjzK7c/9YoxZsFzhpNGblPJG9qV8VmUnLlDOrMYQT3uqUEh90Txg5Wy2B4j3kuz5AhPAqWYtEPVzi2Es7ToikirjqAF4WCF1kKzoYiLf7UAB5483663Esj9MiCDF75H4bwpjn/TIz14mtdxY09l57KD694Hws1GiSJH0lxaZaqN5iBC2dZjvBbmVMxNBFnqSqobIllyiOY1X1T1Ny8g/CKx4i9/7LzaYcNKGUNG6BtZC2AJqpfAaX/BYDO4GEQK8rClajP4d4i3RwSmITbx8k8GVkUQezSSZ127YNY1yb9tI4on4qkGdnUYQnXTR4KjXohtpf49guH8vBHC0GcHZ1JyC2GaQlUrb9yXdFPQIHATbROA0BPtEGjOe5BEH0SRCa86LMvR9H9BwbIivFd+FLfDD4cUjA4Hdv0nVyI53dJs1L+YdMKjvdlErt3X4npb2g18GIWGU/x5B5aM75HD38ThOFdJxN8dvDecYSTyTRhfiZzWLhy9jXkr/Wbri3jWSTxRg25XHBh/JL4L1Hl5HTx9JEtyULLr2zp/FN/k4mvo1xonesS
 R1IAPe7s
 utWpYv7cOSodsPJ/UARY8IBIhogzXauVW6I/mlX9BQnScyPsyuynBVA+Fy0KYFnpMT6OAAc1+q0fnKvpgwNW88XmTMVmaQUJVCpTwdWaOLSzmulF5XoEoIAJVJfE1bsTN59Ok
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for letting me know. I was unaware that the same patch had
already been submitted and queued in mm-new.

Please disregard my duplicate submission. I will not resend this patch.

Sorry for the duplicate and for sending it during the holiday period.

