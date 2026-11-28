Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DE79606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giILd4la
Received: by kanga.kvack.org (Postfix)
	id D331B6B05BA; Sat, 28 Nov 2026 14:00:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE3F76B05BB; Sat, 28 Nov 2026 14:00:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BACB36B05BC; Sat, 28 Nov 2026 14:00:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9568C6B05BA
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:00:50 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 823891406E5
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:45 +0000 (UTC)
X-FDA: 85485444450.09.E7A13DC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id E952B10000B
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:43 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=giILd4la;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892444;
	b=saCjY0y11AT3GLEocv+zWxkNkgksCAes807qzO7IB25w5g+gf5hqD0VoJo/uQyLowhCtMo
	tLadt03K+C9tPunjxDaE5As1KZ1kCmFipH7dM6ZWlT1+UJunf8X+aYChlNBOCpwYazpim9
	v8v+1FgC7VrUpsvA4T9Jz/RpB5WO3Q0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qUZ1Sh0+x+PxUSd04DpLnU3Boe55h78UdXb2EcapTys=;
	b=ytDRPNGCEECIAnut0JnXykOiJs/QNX3vAPTjstEa/RWBQNLZJ4dcHDpHmuRDp4+2kFJ9Q7
	wprCu3U4RMYw9jaAFgD6hkIWo5XabcWNBbzGO3j3B9R2ks+a8H1rVds38U7eBoyoOmqyl0
	Rf5kPjF5I4eBIF0/A4TId3Av/1eNqww=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=giILd4la;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61B4040984
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7AD1F00893;
	Sat, 28 Nov 2026 19:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892442;
	bh=qUZ1Sh0+x+PxUSd04DpLnU3Boe55h78UdXb2EcapTys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=giILd4laJn1arNGe2gjeEkdUzhMop+yNprr6o/vG2XYa01P+WsX/oh/2Tr712+Npz
	 kLiqMppcExF3Bykis+Ao1p6cwe9x/bDqgRh9fPY8YLWS4skkNkluOJDT8lDutveBil
	 PPVFzEAwiEmE5x4Vn2kM8XB5m1x8QW2KVlOGzsddijAS7E9wh9uxgiexttaL0rMEvp
	 wAKfYN9JEmYPGNFAi98PdnpFkpyt6z6GPqnBb4U5aJw2uTkEaVQRbcADAmB2dfU4Tr
	 fo8ulXS99TheW0QgmuR8xWat1FFEFd7AuGHxAyMAjoMLxeratvPDZM9KmwtigF/0e3
	 4vhhI4zHIgbhw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v4 5/7] selftests/damon/damos_apply_interval: remove unused variables
Date: Sat, 28 Nov 2026 11:00:30 -0800
Message-ID: <20261128190033.164440-6-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128190033.164440-1-sj@kernel.org>
References: <20261128190033.164440-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: ttcpcrd1bsbujjg48hxwq9nwtib4gfnc
X-Rspamd-Queue-Id: E952B10000B
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795892443-747440
X-HE-Meta: U2FsdGVkX1/iEXeaGMnNr1CEWI8UtWX45FFfmbp3SBx4xQAigFL5WUt5pBe26dspXyiAmNdYQfrfOhDXtLSaw5BPj9bU7wrhOrO0hSCTb6sN/OPz9o+iZ8MD+sI6cCPDusn+2Jz6GjHAjKQaq3XkGOwpsxcANXna34kHmzHLRGhNddst2xJXdzdw8pYObKhXwIW7pQbLRz0U47aw/zIYX6a70yLTtP3mqIPaRPJuSLKfRkbku+ZgnydKbrEObkSNTg+LUgnuPRgd6EA+T4B4m5CoT6Ve5fRu549sTs3vXhvz9yhkj9sdQDqt44A6TABj7kVxGRqQD0kNt59S0qJ7oliXcItC8LV08+4JPCSg7GcHVOwf0+B+lcetaNvcr2ww++MGHBsrJ6HG7p2UQImbsdEp/Z7dS47B5rVJx+OSMTXXNvHg5sL/ivUpno6ezkza+vdaupr6mynl/FrdZ4ueyBaDX/LffuG81zgjPvLG31expMY+IXO8DUMS8xXgvqGXDrAsqo2GjCSoKc6CV+KO+DfKbIwXPWgcp6yAGl7bX0rfvNng37hMvCzwW4MjqMZDw+ZXVfRP0AXVXuX5sqJh/msc3udNs8z5MAA+IlxjQJhOzOTZsXk4bCP9GzW/wiqGiSKXlz+L6THICzBK3Y9VnIxkzxG000XBEb1mJZE5br3npTSRpZPpJ1JcQYLzHYrffrCQ8Z4VHfAzw0GHSuNIb5fHy4GqjHhwZQo57CJuh7aJjTvu9WTMZZV8eRNd8tMBksw3/rxTgKR2N9x/vNtq7r0kfVcRr2Coc0PngWsshfHQQesJL9Ix8XIYOvJrmNx0fQ32DJ8mfAZ+s6V4UnqBa6maGI8z1oby+N5mBJOCSpjM0vrIr2MZctKsldqrzJBUd1RzgoDnME0Z1qvTHc60VUxN1O38byKL3wne9iB99wbFenQlM7Efy9WS2/ZEOF76pea/r3zopTSnNDCDKRn
 sBQBbmAA
 Xknr16HmpmZsaaolWXDGbqR5AYgys4Z8EeaQA/Bkajx/WmgTRc3iFSd/E3RifVW/d232249B6jgbTJ9xycshAZqeJAT9k1RXlO727QgtnPpQUyGRPbo/sewZ/cxNXbi+MNSLtuNh73EkAKP345W7Oj2ZJOIegyJEy8JjTW6Umo/MB3Cq8ne0xkO4ElzJq+I2E43M44l2ImpwTyIjaQ13EO8vm2SHFqyq6xPwh1lXS0TTpdmvj8E+R/PITPQvqBlcq7WYhKxdGpyuTsThwyOom/hYwgX9/jxLbxK/x8g/nBXtUW47W5hSRy+5eWaZxmLxEOGEGHwCzHZ2t38rt4l2as4PL093LKC2PegmkYBbn/qg6qly7K3DXwky1yh03SJr92DBzuThngxJuGN5FMteA0sbVOya6d+Qm/dVMjhsg9uXE8oB8VbP6q71fV+WHYe7Rp9V0k+lpBaT8OWtNr6fQiYdFMt+vQaimsswSocgAsTtUMwszpxvPoMl2Ba53YemImi9UDxjgBTsuoO/PNmb1e3gkKVM20YoO3uFEXxtUhvxR6+Qwl+fxwXxTkWfRPoeoZtvG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

wss_collected and nr_quota_exceeds in damos_apply_interval.py are
assigned to but never used.  Remove.

The issue is found using flake8.

Signed-off-by: SJ Park <sj@kernel.org>
---
 tools/testing/selftests/damon/damos_apply_interval.py | 2 --
 1 file changed, 2 deletions(-)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0bf7768b2006..0ad110be0fb9 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -42,8 +42,6 @@ def main():
         print('kdamond start failed: %s' % err)
         exit(1)
 
-    wss_collected = []
-    nr_quota_exceeds = 0
     while proc.poll() == None:
         time.sleep(0.1)
         err = kdamonds.kdamonds[0].update_schemes_stats()
-- 
2.47.3

