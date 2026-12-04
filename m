Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A505C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=lBsB0Aln
Received: by kanga.kvack.org (Postfix)
	id A0B986B00EF; Fri,  4 Dec 2026 03:12:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BCA46B05B1; Fri,  4 Dec 2026 03:12:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D2306B05B2; Fri,  4 Dec 2026 03:12:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2A2296B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:12:00 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B7F5C1A02B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:11:59 +0000 (UTC)
X-FDA: 85505582358.28.D8EF4F5
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	by imf12.hostedemail.com (Postfix) with ESMTP id 505574000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:11:53 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=lBsB0Aln;
	spf=pass (imf12.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.206.16.166 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com;
	dmarc=pass (policy=none) header.from=uniontech.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796371915;
	b=ehCPf2POPphd4sL6nSTy+BzMqJkM0ox4QLWRrXBAlqvZxg8f0e9jlmTq4mCNy5kGdAlmUW
	4NnSmKBu6e9iI3s/WutD3PERfvP9Wpuwpp0S1XLy6l0iOVOP/W1/HXt9CeX9cBIHNS+87u
	AhmKi10+TzgrXhZ34xOMwy9RXzaxofI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796371915;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=SVcSdoGOYpUPRj3ITopW1MAJQewdYgk+1/ScViFUh2A=;
	b=Xs7RqWTkaKKmS3NNwNqvjRUYyaNysdS1qt8o9D3rpqTgLvmaBZ1trjkDNFga5JmZuywpvo
	vbWerSoZDJLshfojNfhKAupkrgcl6pGn4kmx4eF1AevDkQKwMRMyXsoLDZzSwyMeMYvSVr
	pRFI30t9PUoqEhqF6dBtsxiK69cL7BE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=lBsB0Aln;
	spf=pass (imf12.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.206.16.166 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com;
	dmarc=pass (policy=none) header.from=uniontech.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796371897;
	bh=SVcSdoGOYpUPRj3ITopW1MAJQewdYgk+1/ScViFUh2A=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=lBsB0Aln34G8jGvJPj2somfq+eUfhcUHlR7XDOEFDUlhTnVoh0CV9WVosS9r7gZRV
	 lUWISMY6shA9aMDLef24qHcc1wn24jwxwEjGrqrayKZ1KMHPp+6N2W+mhfWenSDXT8
	 gTi3rG8JD0hQ5FNrynq8fJz9WyuZNVLa/+bG1QoM=
X-QQ-mid: esmtpgz13t1796371895t89f1bdb9
X-QQ-Originating-IP: T7t1L+B7k0wr8QGiri0Ve1HnAV5Pgv01NkODmf3Ws1k=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 16:11:29 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5914617813455589294
EX-QQ-RecipientCnt: 5
From: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH v2] selftests/damon/sysfs.sh: fix typos in test messages
Date: Fri,  4 Dec 2026 16:11:28 +0800
Message-ID: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: N2D36U4xSb83v3OTMqPF5FHq+fOz+XQP1CQQOkcuPVGkzwlU5fvLQ0hE
	v0zq+LwowUpE/7D7veKtw5qAjlPyGtqrQCAzYL65ESCwQKUW80x9GzGkTMyg4L+E6TXlhme
	K9UuYpkEU9ZnxvzaaO4x4elqj1dBi9C48BSvln0YPs4gvTTTERB1klwfSYUgprfevmah4O9
	/Q17fDF1bhRsaXqUgEyyxNBPm2ZSBp0FJ2wv+yffE4Q5dalNdcPyzfU9J7y/rtgttet4Alu
	7zuxGbLcOpNm3/04EBfpieRMb0qIWveislqaDjSg0Flsd4LC6H2mhhEmOG3/8vLjj+p598z
	YagRod1YER/N0KlEhIUII4DvC7fTfw/r/pRVWWD7cOqtoR52DqAj7pxp8u0N2uczwLf6sOl
	pQwiPtw1pyrF/BGRBajVigo39nytOCLvWltLH/sqzj3aIJRDRFGFkzxBRk1TjUKV4Mr4dfC
	hMFWK59+J3RPdpRPsZVrgoX0MXUDwV2JhxmTZHLGszuEw+2twmfwg0+uSVEWpv2W595BDce
	ODU7sHfpdYVfeT/B/b6zcvxtdfhVFndMd2A7EedotfLut3RUFB8nK0mDrOGoWKk9kjEnhRM
	c8sksKKzopRrKHA/w/dqywkFmQIJvAyHdEe9ZEyje972knHwcsGBZctSBlqqX/ZuiBrAzxM
	65DeNE3tLCl+0hFI4Ag9sK7RseO17mj5RsfHMCpDgxc04oHRSwqF5LNb9OVFrS+PtM2AHfO
	OIXQM1p5eChR1DxKtlWPUq5cfEp0wsClhM/76x6LIqlGPOd5cLMvCXJueFJeGRtXLreKJ93
	U0IxgOldBJf0Z85VzutmjwpodF8R0PgcCNcsqdZ4VRK8WgMM1xohCEr3ADpaNLUlN9S9Rnn
	iEmJCHjR+iTiy8iBF1yR2TqYMygv9+gfiKK1wLXfo9cK4cORSVhEeLmu8FW/ioj/psUjI1E
	GcVDJ76Z+hp9fxsSgb56+jRj/IdZz7o3y4uUx5yvbTtr7rCCS1t9BH66ClVKrD04mh/OUIB
	tmYPsdvfrV6xTnzKLzZntDWGMpvmJNzpQiEcojnqRZzSTsAH9YOknF/lNbPE8OSgJAY0W4E
	WioByoeZ58vnZCqsh2CTTuhnsphIcMAZ2TKeG27dp5S
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-Stat-Signature: esj8p7snim76ukfwbmefc1kac3yemqjh
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 505574000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796371913-688333
X-HE-Meta: U2FsdGVkX18cll826W0i7Vv4Vo0h9ySENrlK8O9dPmdqtQshxXzL67ihkhNzqmtIk9qfsXw+aqwylgqe9ucIN5Ui4uAukSK/1P2j61cp2HB+QgtcEmbZwqh1ZmdyEVhND0SDJ6uSFVZdcy5KKPbBpxmqyIa3Z2ekeY1b6pzQv3foc14bqr8myuJDWdY+OcZwwPoLVI1toA84Zw6CSJT4JUmTTzkKDXR8LnNAA2130lxrAgOuqjV6qkqE3PxvF2N+66YAYJW65cSylwwNfbmrYVXBnF0+knqbzdSxIVnVqcrsPXqyO+PhjuiPOHjK8+gOYd73btGtXsztqOtx31BT+WS8rXptVmBHQ/J73EanTwl5FAls/8Mj4dEmZY4DYydJ9Fv8Rkd9fLGnTsniVX25dLAnYbcqawA7hTKu4T9q+A3XvKVLb2exNhgIiYL3vR+ZqlI7PXbjn/gpq8KpDuXyVKg4ZYHmNkq7x14s324x61exNj5n0K9/IQTwtcFjLgMrpcOG2WZSr/yEY8MUZqZp7zw4MuUPFHNtcf3XXWBvjxaWA5ZewkvaJtSFD1vNug00yHCHBh4/mafRO4+ZKObxIj/WX7PyVhmE+3LuZkpdwg19JD7A6vwsEC4hIDIIOuFe9BtE/eucMGQOC0/m3dMTbVSu05ZbfTE0h2p+qRWThI3d0nEWnkd5ShhFHu4+SsMGFrWejzIL1c0O5Wit0yaKPlVvpE3Gy2rj9/Zm2jWWlgdmcuvQDj9Odp8Ek40VmkSjEreFO81SFRMxBE3r077Fv98fkLuqTVR0PO1m/iYQHww4aS+VMJXES6Q5kRnFPyRrpDahsQeqcWUcVZA+Y3eezyZtm8xLG6UdVI1G/1e90XUeLE3upB+HQiTZk28pfoq99j2V+aBm7ZVDa7h/i6xbxWUOoIE0+/AGRnsfxjwMLkJTmxdScDSTB/9qQjYrLhsK7AD/XUYW0WliqdZdltE
 LRlgq7G/
 L3iJFwcpW6OrkQKM19YjubKWBWZUGMhJBT4G4Kp3Xciqr8rvU+PllJgIwAu5GT99YTHq3gee8PPHwEj4hY9tqbVcWJWCkAEvl1zyA46xfbHuMuWFyihPYxz2awSwWFogTu9wYKeFXvlbtaRB5oBoUc/ZrreDXQ9Mdi8orEJZqejrwgDCRTMO455HperrGNcDeDGyRQTomy5ofzr9X9kmGVHR3QEw13fyMPgEfwaj4c/hl7ZuLBv+poUPCMJASt1tkCcKKnDfpCum5xNP3F4WYi8s86HRDn4rFaKluGKH4jdb9MG+NLmW+YNJfcgxqnKSG6RKp1qAuvYFpXCc8sVnS9kVwzcPtp+GVqq0f1wpH3aUgol5PT4xmvbmyCoidYdpnZa1WjKdzJEeN84Ksw309g3j0G6XSwYDkGnhqnhGSzeNC5iHBAZ5lgm7jyg5dLblZlLpsAUvRHnDFXegxgvhQoi+gTko83Sh8sAtTYRG9e4NoAGkPgCOIuwV0blLa8+CDMsoP5Ok2XoBgwOCXSiKc+76pJiBFWZZWNVAXbRJb2tPN6pTkqWp3Xbanlr1Fr3TJlrZf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix typos in the DAMON sysfs selftest failure messages:

  "invlid"   -> "invalid"
  "uinvalid" -> "invalid"

These strings are only printed when a test fails, but they are
user-visible, and the same function already uses "invalid input"
for the producer_state test.

No functional change.

Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")
Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
---
v2:
- Quote the full subject of the fixed commit in the Fixes tag, including
  the trailing slash of "admin/reports/".

 tools/testing/selftests/damon/sysfs.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 577953ee4e63..c8e88b6bef54 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -516,7 +516,7 @@ test_producer()
 	ensure_file "$producer_dir/report_type" "exist" "600"
 	ensure_write_succ "$producer_dir/report_type" "user_report" \
 		"valid input"
-	ensure_write_fail "$producer_dir/report_type" "foo" "invlid input"
+	ensure_write_fail "$producer_dir/report_type" "foo" "invalid input"
 
 	ensure_file "$producer_dir/producer_state" "exist" "600"
 	ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
@@ -526,13 +526,13 @@ test_producer()
 
 	ensure_file "$producer_dir/addr_start" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_start" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_start" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_start" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_start" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_start" "1.23" "invalid input"
 
 	ensure_file "$producer_dir/addr_end" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_end" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_end" "1.23" "invalid input"
 }
 
 test_producers()
-- 
2.50.1


