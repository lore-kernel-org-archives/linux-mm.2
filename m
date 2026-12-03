Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9938606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqVJV9uK
Received: by kanga.kvack.org (Postfix)
	id BAD406B05C4; Thu,  3 Dec 2026 10:32:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B85616B05C5; Thu,  3 Dec 2026 10:32:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9B106B05C8; Thu,  3 Dec 2026 10:32:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8E6A46B05C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:32:26 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 10420C06AC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:32:26 +0000 (UTC)
X-FDA: 85503063492.24.590882F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 6AB1920010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:32:24 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YqVJV9uK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311944;
	b=iZPAn53MBsiLNitpeeD80XKp5sD4+LyXrN9Vt8ztFzb9gjpmWbtbvBCuZNTdfPRl+VQ7oX
	yU6hgx4C5BT8VdLFSDY/BE7IMDsjM4AWifZ+bYIFBhJOreab2y3DW4ltQ0xuauoGcmUgRv
	PVs0eYcubXYMzBsscfMy34FyB3UqVsM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JLdVPgiBvyWNQmJ6HfisKHoduN6noGi2U6qiDC97R/s=;
	b=4imNtT8gCLyJ1L1DU6BlV6f0YX0K8e0jITaTLjRGWWkSSD3vHDBGD+mUuMqHLc+wuQeYqO
	ZKbe2Sgx9Xb6CU5bkLaOvfrlb98CNYVFzNU9jULH6EEQsByj+Pjl5dHA7A9jmNuUvxkLLx
	iRv4unmG/Ts/6g73JtTFt2BKEE1zIt8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YqVJV9uK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66C894172B;
	Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15D7F1F00898;
	Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311943;
	bh=JLdVPgiBvyWNQmJ6HfisKHoduN6noGi2U6qiDC97R/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YqVJV9uKNihLS8X9FDnA5XfFSNOGXSP0GzKmWH4+d9nfQIIdi9SLTEFHZimxO+MgP
	 xkMSlxf0dsy+sWv3gTQNZHnlUCnhYkA98SFpEoLOVdzbHLDJ6fPtW49QZ9vhlkvfeO
	 imOEHoSIHO1jvgjGhJtcX85f3nEA6XJ2r2vKlrO5ENk+Rmpr3jnoQQM9TDubIHzUd0
	 lqBgyRPF0Al6TYcf1l+6iEMfkXQ/MdSWJrytp6ta4EPiTb9Kfq3/o+LbwNKMbslDI9
	 4x1p9W+L8x8EP3MHwYERGUafZrJI6F/3uxxx0A2ZwtQNx0XU8Rby5Yi9V6hETziOJP
	 p+wYVhJ7zFn0Q==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Enze Li <lienze@kylinos.cn>,
	SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 1/2] selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()
Date: Thu,  3 Dec 2026 07:32:13 -0800
Message-ID: <20261203153215.733163-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203153215.733163-1-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ethpkrtgfzh88xhmenjqjih9u7smyfwb
X-Rspamd-Queue-Id: 6AB1920010
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796311944-812113
X-HE-Meta: U2FsdGVkX1+p6lXi6QPNgtlSwXXGJC99OXDQowfJ85fyak5iR6cDLOQX1w8yVlnIcElnxENdVWnBAqi+H1fTX0GqmRuzygj5slwmP8P2fSZUqzgL/Ac5KVDCRK8uf1TectKWKBjxMnnHR/LL9jvZeywgBA7SRjaEtGrOTc6i3KfqYkZZlwyKsEaP3DI9KYojeNgGFKVe49YKduq2I+vCNWB6ns13bzXj+M9NLG8eRf1qcvAlDxo/deHzuqFKSqO9OKH2ZsN0qeoPDjJyjU+m4Z7JrdFrLIb5QmoztlU8w51RCQUCDswDQTBuH7/TCmnfxXk2RDWNAJw806cWDyiTIaQrZEWA8BP0M86OB6+/jr7WzUNgQ+mQTQzRBZC93NW2Owc5rNUbu5Pc5dwMYkKdF3hg6L8uLAkFGe9IzyWYXu67vNWcWhq7sUJkPZ2vu8kvDtnsMRvP1o4tEcKGw3uBYJvz+UkP01ZDo4XdQt9H9vQb5OP37O0JSfu5fpqPEB4k/34CZLunXQsQ+63nYR8Rgo3NI/OgNd1USZDgtKBcMDWTfiW6AWt1aOw7BiJ+rUkH8KU4LM5n4C2G0W36JuSJ30lZnFpGWgms9i9Vtc3j3VoaCwjOp9/k45rvMAMmt8x/qFYuCTCEsInYV+dHUJS8ec5J5OYQ1xZjJ14alFv3BaqLAbcwaCGqf5OMcR7P4zHYKkABmTQmocw/ndYS1gbmh9OcVowYTFh1ah7r5LhN2jxYFvdr4VkLJ+wmlC3olf6x5+UJL2VjGAocEapEr7o9yb40BKQRMQNekMmWOoN47KOERQ9XeZEHBxViC4+B6PLuWvx2ks5gEPVy+glYDarLxL5S24cuSOepkcuyGykn4OYiQthYZCP3mNX5Uw7svNMInPaE7YfRHPWywwYOAxlRKmvVpAr+g3OTgjYackg4z9CvhMFgr4LB2DOL/oiZeG6sUutZtkhNwWgcdQ6a/Pz
 IOBCbbzr
 9Vx0cRSjc1L/yjP4ioKYgmpD2IeQXaYrbvMvIYVHeYnfT4ErANx1XqMgBuGZZhd4pLWAyqtFc90Phuv/Ll9HFP8Rocgqz7sY772c8ZFNisY7Wi0yEmlNkEXP249za3ZTbiqBIrLdHTLkcHvY4iTm0oFpeQSYFqCm7/sX/3SX693T875BFgWvNP1r2FS58S39XjfMOWw37fTGYLuB6ZBLzXSrL8m5pcZmaegwqWqeqHi5KDm35gvY5B+rSrSdlyQuCeyrlIydOBJoZOaiMRWUHjgBgfFs+DQaR6G5UzTV/MvBoyLlzomhcv2vPy7wZ+kAsBq4UxtVkbj/ZbmmVl1dMiS4qRtelguy0ab9zRJ3Dwpr55ZNeIyB/XrnNRzgoa9y0fbYbSthOZKjJN27zilcQpnzd3AZ8qvmzleu5Ba1mzCRONs5GZuP0uIR/OswPr4nN5BtIhdVMEvR8UC/M21IOGJYkJEh1erHa9oXE/eX5LD2lgDnj9TPTOkD6rSCU+aa1jqTO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Enze Li <lienze@kylinos.cn>

The sysfs_memcg_path_leak test is the only DAMON selftest shell script
that does not source _common.sh.  Instead it open-codes the root
permission check that check_dependencies() already provides.

Source _common.sh and call check_dependencies() to drop the duplicate.

Signed-off-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261129020003.45921-1-enze.li@linux.dev
- Collect R-b: from SJ.
- Rebase to the lates mm-new.

 tools/testing/selftests/damon/sysfs_memcg_path_leak.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
index d407dddb879e..23e4940d7843 100755
--- a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
+++ b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
@@ -1,14 +1,12 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+source _common.sh
+
 # Kselftest framework requirement - SKIP code is 4.
 ksft_skip=4
 
-if [ $EUID -ne 0 ]
-then
-	echo "Run as root"
-	exit $ksft_skip
-fi
+check_dependencies
 
 damon_sysfs="/sys/kernel/mm/damon/admin"
 if [ ! -d "$damon_sysfs" ]
-- 
2.47.3

