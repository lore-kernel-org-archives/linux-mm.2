Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF777606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 04:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=dY8YgATX
Received: by kanga.kvack.org (Postfix)
	id 90B1B6B00EF; Mon, 28 Dec 2026 23:23:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B5766B05B0; Mon, 28 Dec 2026 23:23:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A4D46B05B2; Mon, 28 Dec 2026 23:23:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 579216B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:23:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2FBB0A84AA
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:23:23 +0000 (UTC)
X-FDA: 85595726286.14.3C97020
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	by imf08.hostedemail.com (Postfix) with ESMTP id 891DD160007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:23:21 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=dY8YgATX;
	spf=pass (imf08.hostedemail.com: domain of eva.kurchatova@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=eva.kurchatova@virtuozzo.com;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798518201;
	b=08FHszgPCXjNxJHtT8GIMKZXtrh6y7ogMpHEEu66NfgDSNh51FCPRIUo1lJuS1kG1V7HKT
	k0gDTHMmvB5S6IBuFZpNwuBRLNl+X6iiFCtgzkkwFF6Y0eou66YK7EkmIyf06L5JYB5zYk
	VUphhS079RR6JFMMDFz0RRbQ7mi79l0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798518201;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=GXewkHFXOY4eREKquvaT3ZfmvF+WZuedA3ueuD8SZfo=;
	b=aj6Cdvxq1FNIfJX4LldfYmXFvw1DHf+hwy+Qp1SpCqoAxiZGX393ZxsGQOhOZ+RAiJMP4t
	KmqnzaLNvaJ6QYO+gWd6ALMkFvydZvSne6F5eymr5DjPvM3mIVKvh9Bnm9EUhgjlFZ5k1m
	0OR6ckuX8tp/o9d7y45KwNAngDFHFVk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=dY8YgATX;
	spf=pass (imf08.hostedemail.com: domain of eva.kurchatova@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=eva.kurchatova@virtuozzo.com;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=GXewkHFXOY4eREKquvaT3ZfmvF+WZuedA3ueuD8SZfo=; b=dY8YgATX03mr
	tHeQubDYLM+/aoOMUH7MU7Z4wnMMrRXhMt8i16NsG7lc0c9hdNS9DS76mMM7Jz+H9Bpy+vNMy1HWL
	0gFsnkWqCRUTOcAIlTEIrZ5gJrAp1KkAp7dBOCIUrCvmOdHESwhk7bMFIfgxFt3zjbEPb5CstMaar
	KSjawpnBOKCiEyhn+/nGieWn+hKUtBy9odxhfgBTnks2VXFG6G1Fa70DJSXhoqKJd7iugSVYqvwxF
	GUsM1dt9wXAH285su1thQSI3DGswtEleUDUBFMTuD0/IvEBErQw4sSU96IOYP7xktWFTIXeZOrFP0
	7qx/Z02pSEojkNfCAnz0Ug==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xiOjc-00FNHm-0D;
	Tue, 29 Dec 2026 05:23:02 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Shuah Khan <shuah@kernel.org>,
	Mike Kravetz <mike.kravetz@oracle.com>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/memfd: fail run_hugetlbfs_test.sh when a test fails
Date: Tue, 29 Dec 2026 06:22:27 +0200
Message-ID: <20261229042234.4184020-2-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 891DD160007
X-Rspam-User:
X-Stat-Signature: oyisd7tt1bhmt83jf7oegm4ymiqaikyr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798518201-746196
X-HE-Meta: U2FsdGVkX18act6qNs+8qSmnamW19QyKb8ZXxxbTH7vpXFo83WJU/+l7B0AEVMGOEqr0NMVH9dsmGrQ4tAJFXDhFPwwmumIYzdzmzN9pBJ3AlatX47w0MxsV2aEaPkxQTt7AuZEErjVBNySgE7x1kL0I8YNlLLgTQgsaLuAmxdlOQTpN0qv/8x5+f1oQqrOkqc2nJY+WVCKRb5ReVJQ/1e483BPZyULmCWCEIrzwcWPkVP4OebkB66qJxXhuvLA/Uh6GKePgYqr9oGvMXmUZkaG1s0eEe6ZuaEUf9TX8RQteNYkCvq2kkP3VNbR2I2IkUXWu+/vIHrigr+8W86WeN7BiLQmeBAX7g+brvJZdR1hLWOXc0AbuP4qKcm92anMW6QTTPpT4CBAraw6T05rZr/jwrMFaiNNaDnhIfdNmXt7WjAl0YE8NtdyNzmIOgMiHKXDKZMoZEDMa3Zpw4SCFB3BeUNzEbFHsHTYmgv2NgLjYrOkeMke8d57WmuKzOe6tPvzOiHlPg/bgMhs2vu+J9UuEdMfo1UfbEtg4ynH8wdLHC6xrsxZYS4uEwIAgSVuMSFs3+nL+QMZQ0W3g5AQbhYxczSVC0qK//pgQw97P3oYoGk5zz9yJAwbFCqq5goB1hpeYegOZnx8pOogROf1zOoFaQ2sg55eOHIjVC3oCITQS5wK6V3xCv8kUdbYHxMkKdWcIlppPXMKKvEAq/3fwf0q+8XSmEl9RTpmdk8PjyFH/oJjskVjbjnl5Nec1JgXrBGb4meDSfgOLh8A4Oj/9FEnTG7enIUqQfGE5XubyrakT5ngkl8jqI/5w8o+B4UsCbcv0NnGNZdJPMndG9Lf+5fYZpWIk8ABtEvee7Su6nCxbY9gnGE+2Ua9jPNfdVzda02bRDN5AkWb3Pbfy+oURmnQ9OeX6vBZuf14U6oONZrVn0iIngCmq/D+BW41K8sDGmVl5dO9AsYJI/qqL9E+
 r/98Nuo7
 8OmhteT/uo5Mtw3YMUVWSIdEE+sLt6/X3GR3ke4sdkQRtwfUmwXkvXvfM586VQ4LBQ8Zap2unaBGwm8Q4Xhzb+AhrJIrjKHrAmz5Y2ed1TvWqH1BNOwunb9qUZVseHZzRmdHLRHYmykUnmL25cqTAYZV0VwzGRoVCtd9q8miUoUaHSkl2ywv55Ad6ed3nGl9NPPslI6W7ipS7uvPUbwb7Id001QzlKSXsRHxODKelt7kDC4sEsbqvmznbfNI5Sp+wFIq8RqjNbbIk+401eZ2gfNngkVJQs6p02G4is5BOP58bi4ASumNTWXMg2DNaNdq5gGvDDrDGL7mQM/aNlw+lmkej4tB6SmPRy4tGsgOAYeZeGJ8Dr9w9ECR5x9Rkl7mebKQUci/IYc8B0oZd9V6wUVVTFgC2anexnl+0FlCB22XzA+abPWx3eNpcPJLYjAXWxd2VUY33xINZSzWJoa6SDAh77g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The script runs memfd_test and the fuse test on hugetlbfs, puts the
huge page count back and exits with the status of whatever ran last,
so a test that failed or aborted was reported as passed. Exit with a
failure when either test did.

Fixes: 8eecdd4d0402 ("selftests: memfd: split regular and hugetlbfs tests")
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/memfd/run_hugetlbfs_test.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/memfd/run_hugetlbfs_test.sh b/tools/testing/selftests/memfd/run_hugetlbfs_test.sh
index fb633eeb0290..083bd72d9d41 100755
--- a/tools/testing/selftests/memfd/run_hugetlbfs_test.sh
+++ b/tools/testing/selftests/memfd/run_hugetlbfs_test.sh
@@ -57,8 +57,9 @@ fi
 #
 # Run the hugetlbfs test
 #
-./memfd_test hugetlbfs
-./run_fuse_test.sh hugetlbfs
+ret=0
+./memfd_test hugetlbfs || ret=1
+./run_fuse_test.sh hugetlbfs || ret=1
 
 #
 # Give back any huge pages allocated for the test
@@ -66,3 +67,5 @@ fi
 if [ -n "$nr_hugepgs" ]; then
 	echo $nr_hugepgs > /proc/sys/vm/nr_hugepages
 fi
+
+exit $ret
-- 
2.56.1


