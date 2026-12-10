Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97862606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hoCX4Tu+
Received: by kanga.kvack.org (Postfix)
	id 9EB546B05EA; Wed,  9 Dec 2026 20:26:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99BE96B05EB; Wed,  9 Dec 2026 20:26:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 815896B05EC; Wed,  9 Dec 2026 20:26:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 564E06B05EA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:26:06 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D47CF1405BF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:26:05 +0000 (UTC)
X-FDA: 85526332290.27.F4CAD81
Received: from mta1.migadu.com (out-17.mta1.migadu.com [95.215.58.17])
	by imf07.hostedemail.com (Postfix) with ESMTP id BC03B40010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:26:03 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hoCX4Tu+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.17 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796865964;
	b=5a2MBn643zPzEuwMJLbkLPRL6os17tFTq8DVpCaENXb7Pg/xhVjgYDHUPB5oWn/Erdz2GH
	QRf74BfsfMsLfHipKrXHT90I18Jt1B1WyAuSlT+gAew9Y8WM/So7I9ENsIcIEcri2dQY70
	RDgdGfT67ffsS8ty4r0/2LJmhthVBeA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796865964;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zf05W2w5097Ad9/nonoe1XWmaQUJCcXykxZhBUZuuIo=;
	b=b44ja0499NZ7UiOHZiTwMJ9kh3UJJitAGkButGc6PHE6laTn5qo4rQCOSLZJzgKDmnWYfD
	Z8grkXnH8goR4pE2gM9rbhKJPfD/MSWygis139NBDQdyaVKov8Rkk87kdPD108z6erFpCp
	pBI8WjuZ62SJqR1eUA57PTwyacj4JmQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hoCX4Tu+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.17 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=98Hd2Spt/UDZhTBeSplpzfWDSc81NfjNFOzt9o6kA4c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865962; v=1; x=1797470762;
 b=hoCX4Tu+SQXtWDBXxa+VJ7+VaNqdywp1nSx2Y5fSPvXXkri+i40PO1tZuPd9BnHmigvmAUo+
 2lSYmFY/UTySZRIagnS2IQEnPRclhljeD0guxy0PxN4lhx0O/HHbeFba2fNUD403Usu+mbFzHmX
 AMGHHfWnXH9WmQNCOJzeqP64=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4b78ecd814ec03ad;
	Thu, 10 Dec 2026 01:26:02 +0000
X-Mizu-Trace-ID: 4b78ecd814ec03ad
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:33 +0800
Subject: [PATCH 2/4] selftests: cgroup: stop sending uninitialized stack
 memory in tcp_server()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-for-selftests-cgroup-v1-2-b433dc24dcbe@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1275;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=M4qmlBGyOsl35L0pLCwIk0B9lBz90Qd5SeI4LulParA=;
 b=inIuUqBVPhkqA0KcG2tKL8P2GmzN3c12Cu9uwKUthzfyMsA00+RIJ+J0j4ImmGnsAvHE0e6an
 u7Yb1hPlYmPA3lWfFl+cbVDXN1zduCL+MvQn7Q2cNNJggCkeEUm1cke
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Stat-Signature: dn6tfsa1jd4mwa8p9tuqoc1atp5wnfm6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BC03B40010
X-HE-Tag: 1796865963-824679
X-HE-Meta: U2FsdGVkX19m0mNcD2GHFTnCt+Grfwnbt5+ELJ5PxqGbqRARqBLP/cQmV3lnyWXg3zmAz+ccjPOg1uEEpuZtC4xZPerw1CFapb4xTPDHQl6LIWfqFvot8W/7HmFUXRBzLVd8ti9aamghSmTVbRHNz12izBprZc0hI6VmSw5ywIrnl67rYv9RfR6MrILEX6TYEo3XaejsSRjgEFBcL8HkDyjc/NGDSGM0nYTuik5FYGZF+tjcxBwHiJ2tND4AxMBh4moEeLnvQ3+XrzNQVioyBUxdQur8pB359OKaeS1mTf6kXch46mTSKjMoK7nRHPoUbiH3eLDxT5xxETq6m51jg7dC+psWt4U516kwfekHBpG1fqR/0Ru7KSEicu6EBBcopPhv94cLHMr1u+zLy2rTN8L59zygpPDAnJB+FaC75+5NQxfmxtmd1s8JdB5FwtSB3P+FvX1/cao1VdWmjjs3CxQzQe5VxuWF61/MgipS17C02MGFhjBwOAVuW9Ks+OOQLi8Kh3YSilmDTAOJ//OcUcaDQINWTDyiPcf9kXbTEvNgWQJduupC8Ky6SldGfvBpDTcovYyvQFXsCj0JnAtm6sryo6RWlxU3bO4lXahiwFphqicWl50yWEstv73b0mNLxpAijMlwikD/NcBbuSkI6DkiKR0mvBgaC+5EWy3WuyiH5XcgDPhaXRoMERNQxvz/onG9ruxOQpwqB1Aqx2xZK2PTJ0c3lZT3iKfr0L+/pSikkketQxNJTO3SDR9SI57wf4WzJJZE28yoUwVnqkOpKs0X2xBqc8LrJDRzGs+i/sjvQ91jSuDlXWou7wwC8lOqekP+Z2hxQM1s333vD+PhoLKs+zHzA9rd6VCjq65EsK1O/2CVXceQGJXVwW5OPBMLhHLgqgDoLqtLiUxN1O2Ygz5wtE6VbcGXSLAreM7QiDdUtNM+c4P4ZAE1dxxPhNop8GpraiVFasJAi7WmeGS
 Jz3H9q2a
 Y/ZVWh4EiNKJQAkcqhKRlA+juVs+Hv2DTnc9IPkZvJisjT9nQnXGeI/uIBvQVjnyYdGPKDlF7t9SnVqdwnN/k7b5PKSqcqSg927544q+hhNQNLVTZxky3ve9o6UTTFK30KO/PSca732vnrznNS7MnzgF2S4Ip+3zxTS2rfPzoaKZ+N+tfMjZDupDodFySGjWY3X+T98vouhzJ9eZkIZ4s9yiqfQeX89J9VnD9pu0nKfV5cckpynebBT2xYXpPWkA+OaSXmiVLtkmlv2MxPO3X+32oiRFmQ/1sASwOcpjoMOt+HwREZVkJprplefB3Kysyo9aabhJdWiB6DNcgdN+peabK5xVJH7poWrEiJAzxD9TpWyXNf2idkjl8OpgitZBZel1vlL0zxu5xZA3is3gIoJWlNBrO2nR8xQeJsobnogHsKRTONykFPk1w5wYfmcnJOsfJNSp5x43eXfw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

tcp_server() declares a 1 MiB stack buffer inside its write loop and
hands it to write() without initializing it. tcp_client() throws the
received data away, but write() still copies the whole buffer to the
socket, so whatever the process left on its stack is sent to the peer,
and Valgrind reports the write() as using uninitialized memory.

The payload is irrelevant; use a zero filled buffer instead, which also
moves the 1 MiB buffer out of the function's stack frame.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index e91bd6f452a1..d1619b25c116 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1315,7 +1315,7 @@ static int tcp_server(const char *cgroup, void *arg)
 
 	ret = -1;
 	for (;;) {
-		uint8_t buf[0x100000];
+		static const uint8_t buf[0x100000];
 
 		if (write(client_sk, buf, sizeof(buf)) <= 0) {
 			if (errno == ECONNRESET)

-- 
2.54.0


