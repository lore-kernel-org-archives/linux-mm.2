Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F8F9606A69A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MXSTgR+F
Received: by kanga.kvack.org (Postfix)
	id D849E6B05C4; Mon, 14 Dec 2026 03:17:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D369F6B05C5; Mon, 14 Dec 2026 03:17:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4B986B05C6; Mon, 14 Dec 2026 03:17:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 962926B05C4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:17:03 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 06934C02C4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:17:03 +0000 (UTC)
X-FDA: 85541883126.23.0951BE2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	by imf16.hostedemail.com (Postfix) with ESMTP id 89D72180004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:17:00 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=MXSTgR+F;
	spf=pass (imf16.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236221;
	b=z22KrfiG1MNbCz4Nh2XWDWHnWm4E1RJj1k5QxBHL7XZN2pnKwLBI/qMBkeW3uja7qkun7h
	64zb3+m7By/4kXl+jJv5PNnUKcEqY4Ojhg9tJZDBTfCFcDXAdGmPTD5GNhdAaSFojcW4WI
	Gj8XWXGFGmFFSHxlI1k6XIdG3j1rT90=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236221;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KmFHCZwDfVMOPHdpG/pEtw6eGuvqNDi+ChPRVIRCIcY=;
	b=ll6LoFx8Qn24sNAmQhDwZqkMb5gXo8a/VSgkb+XS1G5v03AXT6jvsFFMgtchbnzvb40hNy
	H7009QdoqL8hDFRLQCvMQP1I6UiUB5jlWm3TSZT1/1lmidASmg68ng22jObrVqWCvvb92Z
	spm2dZ7sutjP+GggF1r5REIWGw1j1P0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=MXSTgR+F;
	spf=pass (imf16.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Km
	FHCZwDfVMOPHdpG/pEtw6eGuvqNDi+ChPRVIRCIcY=; b=MXSTgR+Fxeuz1OjSam
	kpcqU+RawTNs4+y9yB32mNSNg7SLSn+icukL4ofiv2dTLFwUb260WSzq/71kpoZa
	C0vteiwKwEPsbLIonza821RnFfSAj9vcPGSmrXFBToVT9M9m1GO16HQyaGzXN/u0
	xCLb40Qhma1VFxGf/bGdjKxtQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S6;
	Mon, 14 Dec 2026 16:16:46 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 4/5] mm/damon/core: fix 32-bit overflow in age weighted average
Date: Mon, 14 Dec 2026 16:16:42 +0800
Message-Id: <20261214081643.3788770-5-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214081643.3788770-1-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S6
X-Coremail-Antispam: 1Uf129KBjvJXoWrKr48Cr48Xw13Cry5CFyUJrb_yoW8Jryrpw
	s5tw1j9rsFgFy3Zay0yFZrZFyjy39xKr429a90yr1UAFnYg3WY9FWrJa4jkanFyrWxGay5
	Zr9rAasrWFyqgrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07js6pPUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w5HWmsfpe7SMQAA3o
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 89D72180004
X-Rspam-User:
X-Stat-Signature: 53r43m5y17a3ifgsj47cm8uhd7af6s3w
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797236220-217714
X-HE-Meta: U2FsdGVkX18eO5PDJXw2pB5u+ja5zZNh2vTRkrcnHn5So4ZxuCc5bup7qF39eKPfxRSi4HhYUD+uPQs0O1b2oYzJd+OKKsKuDKVR6qIbI0IOj/4DhijoSInBuDh4zOWfUJ0mnNZGHQ+lPEHiCtK1rTN3F/OvPFh2rYTOVPNaaYYyXYODCO1gdG7xf+4df87xNupu/lEvJwfJUsTfJx2lpxw8TH+WHqiq44RduA0lyzuDCSaN6crEaiP5y3yR0DvtulIiO7GXHu80/zzIneEHfFqb1unxmX/M45uR8Jui4u44YgyF3aV/WBA1Wo+4MU3dXphB1+Td+b/pjJMqRlbkLB+GZhw5rrcNGFZ1U3+E7QYsld43UKKrS6MDwkGzT764F1eqNd751J/Kwih0KCJ/1o9tu5MKA4nN4FZmhT3ziJYO5kKlxXwAVME4D8Mh7vgDcNRcIArR7KQLXy5fOh/wfxmN4joQXo00S196YiNGFR61RFAjAz/TP0kcUi2TWa1YFca+Ujpfm0APsXzgAhkQlNnnDVaolsjB96IiWAkAXlXxGvXAXzOm6heZxwzVdwEv+1/KqwJAYbqQRQhg2Sjo2Vq0JPoIXjTpVXGdZbc9lKHc7pvJmHJbLEUd2yN/4mrq7+rmqxbIiTQ7+ZkApuKJNFIWvdRzxy6sbHxLiw4/MIC1dIU5pObLGmhh+NaTZz98OCMVNzHJkPRyjz7ZWoWdObk8sLfXLHYFwSkrJdza9lp3mWNBmvLz35xvKsF4Ckfn3XyfxYB2t51lSdB2MiELrP20UuhBUbDbIq93b0kDMRCPx+DR10hwgH/JnMOpSOvzE9+MTKW+KAdq/c7We5R4dtx1idg90pM4EM1COlb7KhrXd8TRNHVm92la7feU80WPS6Bk1LTHfXB5W5KTF9BHe3eoxVyO09og1vFvVUA0ij310YR5kAolZGa1UMLENLm5hQ+jlbmPUNg8202Ixy2
 G9VYhNUy
 jEOwW4xPFZjNG0mkn35l2ChpHWktsWmrJ7+ftnXbszwiPl0TAWpm5FNqJbDHRq58iOlQrj0pZyax774wWp9iCMTjJa8rT5UoD9iEe4+7LpMsVJrHEs474/lbBEvNyCWw37lmyxUNugaZC+zdfQmOjnPLfUWsv9/tqVx7DL7vhs+WH8IKM0yzC8jYR13+GjER+uM4nQMwEZFZG+ERFSBOmGCuWf+6SccQ7kFas6yCGe6dH7jAUt29oxTECoOvx+ubfTigDgmqDOVQ7uaWsqdB/yGnkthQQonQL35opfr5sSvqZP66spfUAPZoUZhisRHNjYMQ5eClCs5NplhnPew05o5d/lVMrPrC959kYJ4z7+yiphqicp4AlKa+z/NOvpunsrEfzDqjII7r82T45RUFSk7oJS5aMWGCNpd4eOUaEHseoek0IKTLPuEWGfk5pMIc1dCxrFaKTsYsBH18=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() computes the size-weighted average of the ages
of the two regions being merged.  The multiplication is done in unsigned
long, so on 32-bit systems it overflows once age times the region size
exceeds 2^32.  age grows by one every aggregation interval, so with the
default 100 ms interval and regions of about 200 MB this takes only a
few seconds.

The merged region then gets a wrong age.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: fda504fade7f ("mm/damon/core: account age of target regions")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 70d90ec7664a..51917d8c1e78 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3718,7 +3718,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 
 	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
 			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
-	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
+	l->age = div64_u64((u64)l->age * sz_l +
+			(u64)r->age * sz_r, sz_l + sz_r);
 	l->ar.end = r->ar.end;
 
 	i = 0;
-- 
2.25.1


