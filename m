Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E973606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IXZJNPVk
Received: by kanga.kvack.org (Postfix)
	id 8DAB06B05EE; Wed,  9 Dec 2026 20:26:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88B4A6B05EF; Wed,  9 Dec 2026 20:26:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 779B36B05F0; Wed,  9 Dec 2026 20:26:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5063C6B05EE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:26:22 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DEDD4405E7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:26:21 +0000 (UTC)
X-FDA: 85526332962.23.6A93426
Received: from mta1.migadu.com (out-27.mta1.migadu.com [95.215.58.27])
	by imf24.hostedemail.com (Postfix) with ESMTP id D3B5E18000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:26:19 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IXZJNPVk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.27 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796865980;
	b=SN394DmxQhMoMMS8le9aZcwMVHVNzOAi+XCLQRTxAHkkSuplIjFJKqu6wc/eDBCF9ZYdlV
	IY/SoBKsnsKcAs/hpVRi+2wu/dUbO0JHhmBWQt3HOKWY30x/OiU9DhHEcJ3dnoBx+vPZ7Y
	hlLaZ8YWZH/WPmGWjLt2F5OtHulTNIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796865980;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KA8f3P/yWV4NAIE9k7FX8+llbuqaklyGPT2XIpIG5pI=;
	b=1ATYWH17qGD49InQ2/xzoHr9Pym1rsq7XZrM2EB9+XBdoUie4TG+PT4QAAZ0jmMNFDJou6
	06W1aIE2jeNKECUrXcvJlg1vJH9hq8GN97F4EfiEDmc64FME2JfBpEKJKNjLrSFi2WRajG
	GfAizODJtk3Qh3CcFYiKtESFIhuBN2k=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IXZJNPVk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.27 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=f2jCVo7UfLi4f/Jf2PnOtHQk07FYQLsLRaBxdvRs/hY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865976; v=1; x=1797470776;
 b=IXZJNPVkBthxom8658E9m5Rka+IxV02cUv1FplWSYZcTsmuJW6oRX8Ezm+e0mPOJfb8Qx74L
 rAFp+t6QFA1ktZ5W2FnVUgjcR8j5FPg4cowf/uW4+lbuD7BayCTZKwrJyWfHszjltt4wJCiem2N
 t4Oct8LxwIDrg4BXHrGb7NFU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1edf98223a7361ab;
	Thu, 10 Dec 2026 01:26:16 +0000
X-Mizu-Trace-ID: 1edf98223a7361ab
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:35 +0800
Subject: [PATCH 4/4] selftests: cgroup: don't report success when socket()
 fails in tcp_client()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-for-selftests-cgroup-v1-4-b433dc24dcbe@kylinos.cn>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
In-Reply-To: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1280;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=WnmQGM5oxIwNFI8jiIk80ZSrNXTlEi23nnjThj6j9qI=;
 b=Z0dfXPIpPsDe4iYWLbcHkA+RG2pVOnSR/iONXITO0SPpBfAQ3Kf7RjDEp1cEJOHLQ2qzccLa3
 +fHu4H3zu7BA0E1yiTtDirC014Ga69olz76iHmhJQg9IWkFgyRecKEi
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: z5s38skcsaws4j6nhhf7udcggzbbf6dq
X-Rspamd-Queue-Id: D3B5E18000D
X-HE-Tag: 1796865979-751114
X-HE-Meta: U2FsdGVkX1/mQjrjtyHOThO+rkoYAlc+WzDLwY0AWR2TrDgzrvUDFhjdpurb4HwjyFxwCSg+3MLAzeUaBa1muCZSO1WEIlfbn0x8WJCgK/KHhMCZ2UdXYqnK4IQzDteBkx6c9CnlI0saNY7j0LzN87Xc6MlR09lBWB5H8/3aBHnBuSvtH3dliRtUUrLTt5b+4uQ3QXCR3rnWtpWG25PwVo53sCCH3vzXCOR83rIRFuTgBZs841citE4+psexb4HweH0mnBvSGS/SIKcTgiLdjtlWE+ShI6p/4wfSuliKijM0Z3TDLIY04b02E37ArIciHrvVJza/wlfCGCmnmunXS+AX2wDD8Uj2VbVWCd1Kil0841k5oKrQMKRbH7onP12nxKgw1jcvpfw1etsoaapZMq340C0c13f4vkXwxHnZv8H/rp54lKVQQ/szhJ4e6+sOEtthqix5LSmVIOk2lS9o//bOSaLFSPG/rb/nKdN07+osogw7RhMyJEseD1uUHrTIXWyFEq4v2tUJSI3l/Y9+yucHNmIoZdjl8wBZulwT8OzAXSi04H13OJyaBirm2GprVVx7awT96nze3srTEF+U1JjRLogwMct4f+VRwmIPpPw2nUjtfJbdyUnBDgYmOFACDDkUMyHrGyPuX20ADZAE+z6bdBvViFKyBHJXmADNof6w7vcHuORsxCGequONXfgHpU5q1bZHyCMiHtWyx/hp/Ddmuzj0meY2SuJ6br2zOoxYRj8fxuS19PQ2daIww4PpwBE5pNpAGXp4f6o8OMePWGBlgnRk7sQCpOHNgC7jlKsDCDL4eYFiDAwmoal2UQkrPfXnnWb4+JSjVGhxVrxZ2YjmguQMKhVNIp3PjbCySe7P0DVa/A8jfgsPln8F/FF6iRmYdaO7/RBWRklOspxpmLR/2rtvUxG4sH8bjVQOUEe0pKpA4n2O5awMZ5R7cKgE/ukdMaxR9Jb58HXwJOG
 G8WC+tYK
 IIkJ1vcVXCSorvKKbOhCZiNNiTRboGDhlKtXKDg8aKjpFNEjNEqne7so7bD7tJ7s1AKoFlb6UE7byUcyU/TIYUpM7nl0YrHJuu4HF4RrLI0Db+8UumtVUwoMFodandBo/xC/EgHjNSV8NQfgSQ2gdppjrPB4hJlH1EAnzc3XDY3DW5zjaF4N+fyi2yTsXe8xul0LNQKaexVS0BF3qTpNTa8S0tIMH4mkyOokbYTr7+gmb0m0gBQOJ1XjkWaJaupVhrtOSda4dSc3sLKUuY+YRDxUqenficXB8aedwcv8q+WIiQpDYGKjik6652eq+FG5qpcFAb5M5E3WBUX9yxtD78IGhx5nGH6slE/eXZrbk/ayQtfc+anAbzeOZEOPnK9PsiiBXZhet/RL/CrNMcA3xKnc4OFTBG8Q9+XYCQbLt5ellm2GNKDhbuYVLeb1MpTCGgZeMEtG1b1uxVuQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

getaddrinfo() returns 0 on success, so ret is still 0 (KSFT_PASS) when
tcp_client() continues with socket(). If socket() then fails, the
function jumps to free_ainfo and returns that value, so a failed
connection attempt is reported as KSFT_PASS. test_memcg_sock() then
trusts the result and calls waitpid() on a server that is still blocked
in accept(), which hangs the test indefinitely.

Reset ret to KSFT_FAIL right after getaddrinfo() returns 0, so a
socket() failure is no longer reported as success.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index a0339d4d8d99..80ab4dbf375b 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1350,6 +1350,8 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	if (ret)
 		return ret;
 
+	ret = KSFT_FAIL;
+
 	sk = socket(ai->ai_family, ai->ai_socktype, ai->ai_protocol);
 	if (sk < 0)
 		goto free_ainfo;

-- 
2.54.0


