Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5114E606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v4UUen7P
Received: by kanga.kvack.org (Postfix)
	id 5F1836B05B7; Thu, 10 Dec 2026 20:24:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A17F6B05B8; Thu, 10 Dec 2026 20:24:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4932C6B05B9; Thu, 10 Dec 2026 20:24:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 243686B05B7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:24:53 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 90FC8408D9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:24:52 +0000 (UTC)
X-FDA: 85529958024.06.714D502
Received: from mta1.migadu.com (out-149.mta1.migadu.com [95.215.58.149])
	by imf01.hostedemail.com (Postfix) with ESMTP id 85FC740003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:24:50 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=v4UUen7P;
	spf=pass (imf01.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.149 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796952290;
	b=8Eek6wixSd5F5G5aNKWfusuWl/+QczW2AVykm7NR0NDDNSLD8n9IIlRsxAq7BvRakE+QJO
	ipBa3N306Zd6AE0u7Ht/TChy4X0QnQMOjMFwJdI3grRGAkYC0PVzxJm1Rwrnw4I91YUw+q
	dFKeMklixLvRNX+xUauaUKfkc+9BQwM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796952290;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hOz1MIPva5ZJ8KjpERj4Js64oZiAGcMx/RcScJ0deVE=;
	b=fCICIsWAB+O0iHfHnfxtSo4VTIxvphKB9tWtC0Slu66eDoYIlyeLahhPeQFabzmpgKkIMD
	3XB54cAUa1FEFTfMb7/rNHNq69BeWMKFplD3p0hb12hvfKqGWk+JWun82OwJHXV/d1EmHl
	qI9Q69qRu46m/bZZRvX+qrmkL4vbe9E=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=v4UUen7P;
	spf=pass (imf01.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.149 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=yzgJRn7ql8hrVXoGETBfeOuVklw7a2ULxfZmAQnhZWI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952289; v=1; x=1797557089;
 b=v4UUen7PTOQRLLUxwAy1dz8gcbN8zodZedUP5YLfcrj2P0olBT3KAika6YV6RNFhn4qnoYu/
 ppDSjPz+XoCzQYZsxbAOYZ3/1JqPGcCj4nFXie50FjlaYelVuPdZ1GrraIwNWnmjVzy4187i3ay
 EJtJXqs3QLrs9fcGbfy402OQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b49c681cd6f64c47;
	Fri, 11 Dec 2026 01:24:49 +0000
X-Mizu-Trace-ID: b49c681cd6f64c47
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:24:01 +0800
Subject: [PATCH v2 3/4] selftests: cgroup: check the initial memory.current
 read in tcp_client()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-for-selftests-cgroup-v2-3-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
In-Reply-To: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1294;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=hfw/UnjLPGl7HbxpJCKdOsdcPX0xJq+bP6jn1RcP7xM=;
 b=uuv8HJ020peumla4IhSuFT0gT2Vi1m1dGfbQcHeFPC+PckePcwjsu8u05gY3SO+vtGKhCj10D
 iImLTxCERkDAxvr4iaOkbx14rI7dWV0HPeldRpbG4bC6BEoVXS5JlnU
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 85FC740003
X-Rspam-User:
X-Stat-Signature: p1hcdtw1n4rrxsib4brjakw85ud3mgx9
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796952290-615244
X-HE-Meta: U2FsdGVkX18soMPGZsH1PCAFDeH46yzE3Ny2tGKzBkaprLCLTCl+p3+8Bis/LqRzfXqh6nL4WrA/3zsYArKQ3qtYOZOwRPOD7+eC841gMWmMynhjk00IGFOzKVGuqw1HvRUhcvvQk0+xHMUtUvvDNONmvxbp5sdoF07kvoWGmmAXtco8EZbZ32X67iibr1wpxG4tVGXOVUeBaF1XbK2P3YxQHR4nxyqaMvQ0H8nGgHCYnPHkE4aDWvG4uN0aM1LOomd30lHZb3tL0S1L2KZVRZFOOOiwFziBiPcrM6wC93gtwPMx1asveORx1d5FeiZCFMR26JfRkK4zBW9zhXr+tARS+MkiQB+k74fgTyzb1ck1w9cQxLnOtnP29JNJF7+crNZYHARd/46t7lX0J1rRW/yylukSpRS9Gznw9zqmHAxvLcqyyPoaU0oon1R5y/uoRWSTQR7z6l1m0+sC/Ntmpq2ioSiQgaAUOFlAC/egsU3QOEUgPDt1ek+y7nufYUE8qs+p8E9A7kxKFo1iWJSgdxoi11u2PAhuVscBviRxs5Mx7OTMzTJJhyiV2E6IdljuyPEOmOyePVy/hHAJTTJ8lzmAuRhT2AVbDbMWSJYcnOYOb/rKIp0zBCHL0UaePLU/nJa7hI6sYGK5pEz0zR5W1hC7dTBnLP8RygSqQGvGi6OmBBG7UqJ0IZgT7bV2tuEYY3wFLAKsDCj14X96+gv7eFH2E90SGkR7kC5D7EtQr7u6wY1rSFlXJnwfoRTdFqN/gBXm7BdEVe0PuakAHP4IWi0fQtauLxgwmKPV/VL6a/5NLaRYaqLKMDNVNUIpPFa9YUFVFByW4jEQnx0+CIdhNNDLNlwK4LhBGJ5t08Qb3u+nltoGPCAjaw4Ru2L8TjHWjU4zJl7wsZqIbm6GUVppd87waAAIX9CUurZzdtaxyC5zk16zPzkz9L/AJ0+P33v0tdcY8vyIoD6UrDZ0MJr
 P/LbTcey
 8RcpuoxOq3pwdqYwdNYT/XSLCk94Q7g+Bp0F/EOuaNYF8f2t+BbCHBmvI6ZbxNNyH6SPl+0KJUIf/lzZrxq/D3RN6gk0PekLjFHgl6nY+GppV6Kx307NT/y6hOZpbUM0oTdhU8tgT+K8D3KAHuzflTQnj+91H8TbeOSvoGNw9bxdY1zhehgzVhgx82kRZ/6aJLmtdihgxsTOOHgGnvzL4u9IF59egDBHmtXSd+o/GFKxRBB2L9t2nyQN2pkpsW98Ru6py1DQGdQ6bmlCylCu+meLNpEO7JLumPEneMgNFFMo1Xl95mE8g/mMNbQt+EPgjszX6W6YFO43fCNgKNLzIAFPCsAzZepT8qz4qqkzuYg8NYAlcR5czh8hWkXz/EW81db2bdovx2m0v0S0vLtsUpzQsQzmVIorSopRrdb65Fv4Cx4RTYq7i1HcZHW0jMIVDAPoVp03M6ciXLH8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

tcp_client() stores the result of cg_read_long(cgroup,
"memory.current") in the local variable allocated without checking
it. cg_read_long() returns -1 on a failed read, and that value is
then used as the baseline in "current - allocated", which becomes
current + 1 and shifts the socket accounting comparison by one byte.

Bail out with KSFT_FAIL if the baseline could not be read.

Fixes: 3360cd30a4c5 ("selftests: cgroup: fix unexpected failure on test_memcg_sock")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index 639aaac03948..4407610a002b 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1342,6 +1342,9 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	long allocated;
 
 	allocated = cg_read_long(cgroup, "memory.current");
+	if (allocated < 0)
+		return KSFT_FAIL;
+
 	snprintf(servport, sizeof(servport), "%hd", port);
 	ret = getaddrinfo(server, servport, NULL, &ai);
 	if (ret)

-- 
2.54.0


