Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64C44606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jwuSwSpi
Received: by kanga.kvack.org (Postfix)
	id 7F0516B05EC; Wed,  9 Dec 2026 20:26:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A07D6B05ED; Wed,  9 Dec 2026 20:26:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68F6A6B05EE; Wed,  9 Dec 2026 20:26:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 014706B05EC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:26:12 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 96E431405BB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:26:12 +0000 (UTC)
X-FDA: 85526332584.15.EFBF249
Received: from mta1.migadu.com (out-21.mta1.migadu.com [95.215.58.21])
	by imf03.hostedemail.com (Postfix) with ESMTP id 061E920003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:26:08 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jwuSwSpi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.21 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796865969;
	b=b+ankQXbMAxSHN6KCkKV7ha2glr9MS52dwDMFyaGBtaK1HbHn4TQStgv1kEqTnSRsxbNm7
	1oY81N5DQEKGPogEmm74v11CZraPqcKffDnNegGTlgQSHkQyx2a+kwGv2IGc4F2yENuxtE
	j6zxEjFnwk4aIKTCJ2rbVmvi+zzEnMs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796865969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dyXL49KQ6y8Cww374mEIiYhN6Ev4iMH5Oj6NVdgrWdg=;
	b=UZ34A3u3LvHOWisC80YN1jy8/qRSg/FnQjQCdXaiS7MhdXflilkdbPBb5cLUp2b55E+ykw
	wFEm9R23bFzR2g+F6yS1OYrUwFXGI45rhrbGmdIhh153Xjf4dRkHPxG/i0fXovLF0crf8a
	eOEWRrJDBmO8QgBfFDV04410bgoY7cA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jwuSwSpi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.21 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=CzKDPoJcCzjDtIazVrMPm8RQU5voE1MyADhrnvBOB7s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865967; v=1; x=1797470767;
 b=jwuSwSpiZ1hSCNvkzRtxN2JAMdZnBKGVTDRInL5niGunsaUjE0g+z503tC5ZoLzHNSOoQyZF
 0pDRai/e878OKoJMOTZZI0xMpHTw9aao3Dr7/DX/iU6UewEFDYS4UvHaj/H/g4HZ/AWYwrVOHXA
 lSWWFghCn8Ts4BlshXre7Abg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c3b5b5dbf7c1ace4;
	Thu, 10 Dec 2026 01:26:07 +0000
X-Mizu-Trace-ID: c3b5b5dbf7c1ace4
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:34 +0800
Subject: [PATCH 3/4] selftests: cgroup: check the initial memory.current
 read in tcp_client()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-for-selftests-cgroup-v1-3-b433dc24dcbe@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1235;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=2NMzHB5/eRrKyyAZRSxEAIY3trbnGKfBJrEBEsDgpss=;
 b=1pUyAIq+CoJWCE5uvSgVZvU+zp9Cn8HEJfPbGeRMyo0a9a8bVXtE68KptyvU1Ubdm2WfQE/wF
 CSMb00vKbGjCb44uaBr7S4FP172eW+dQ0rh5qwQ3+1GOiJ1shiAIb8r
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspamd-Queue-Id: 061E920003
X-Stat-Signature: frznyh99m5czceswh4q1eytg9gfsxhgw
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796865968-135973
X-HE-Meta: U2FsdGVkX18u0/AZYykV0KckzRt5vYitUxRmdC0I5vxSRjRatQIRssh4teqHDkjMHuSzNcrwvq+ZNJKJgDhNGsaefSWqCevu2x8WDur0xKICoB5TFMjjD8Ip0alvISv0O4P1U3kNtl+bgpTuRzxvWurIKdoazqmXmjZmxQjcrXKWADcJ8mPUDrZiDye5ddO7Zv1WnV2s8vr6yaTUeuUv1MuiV2lK6s1xjANAXOrgYGofJbtbwVw5AAWYfILV/xI+uBl4tpCcXX5P/gP/JbAAF5kHCV350f3AMHHW4o8sE+6WZdoAFkXG6Fwy1EQUzU0vDQj4RiLIbnhWGr00oArNmh9UJBQzHOdwprs3rdGlVtLvOz9X+TP6N/3J4Q6aIo5Rjv94bMAi9DX1wCU7f1le2ZdPgmxseA2xam9ZgkP1IPkDB1wWZxKD/x20EmlRO1g1FE9AN6sNfTFtHJKw5YnC/dXDT/xxVHRroZxK0mYfXRLzrs06f06m7b5z1HIuy1mbmyucVsMPh+dWLej4S0yo0JbcmiKemhgYRU5Mrtr9vykUosB26jBO64nzXf7DRhRcvwMJWFXsGWBSWWcRDpJmEYCyTJnS1n8kQu7bE4JWRYXjMw74f/P0gt0h4Wutuy2xGCC8pRo56djOBdiz31O2FECySfiVzaDpzp/gVEUTIy/oMy01teb600TXo1gbEDEKp5fhzyZvIYHPzFftLsZMsU53a7F3MrdWsKezQAy5JNJNw6dsam+IrQnTNk0Ot/54UmaNDch2vVneIiEW3gonBjFBVLfrbCJZxqVS+GU9iiFIDz6xeAIXx22c6UegzGjiquw0qzSeUTS+UM6l5lLazAtW6RvPDxaVlDeqTDVBJ85KHSctIG617majLDkgBcFGZz918/Ul/WPStJnFIb4L9uM/+K6Ycs5F2z5G3mMvshvY6OlNRHT/cYql96WmcWjUrhCH5tVhHxvZdaNgtl9
 uQqoLcqc
 Zc1iIU3xBkTMTZqdd/kHmTuTOd86x6zLTCI7D5DK2RpeOMkZX9Sx0uZuTc84ZAY1hqtui/faK3jS4y/JGY4xaaW0NWwrFT9nPCgiTdC8ebwrpPvp3D039XbgfgsPs0jk3ps6OAV3ZuqgAxu7RnUQDfcM3aOY8lfabqhhwVClLZ6b0rkOSLWcaw6m5O9+bMb6hztHKHd/h/K9RWzeeiNB2I5K0uJRgGxoZoVau7XtDrOc5wDMBo9omXBPVyQAItECjYYKuX4IevjbLrrToD5Qd06QTopQRbDOWh8P4DRc4PghxkLuyWiyofkoh624rHJG9bRXdb2ZlajWye1h+fjhwkJvH3Aaie+ZXlNvPDfalYB9l2fHLL+Qc/GU7ydFqHtbMlhYp8/R2AtF9O+Nk++JaPjeMvjs3EIc7/H1mSmbclzyerVxVyu7YBLRfqkYsYtodO53Gdd8jjk9p2WM=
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
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index d1619b25c116..a0339d4d8d99 100644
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


