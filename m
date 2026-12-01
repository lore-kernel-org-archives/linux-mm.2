Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36E2E606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FP91WoVu
Received: by kanga.kvack.org (Postfix)
	id 4B1BD6B05B4; Tue,  1 Dec 2026 02:48:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4882D6B05B5; Tue,  1 Dec 2026 02:48:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39F756B05B6; Tue,  1 Dec 2026 02:48:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B7F156B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:48:26 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4C6AD160D8B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:48:26 +0000 (UTC)
X-FDA: 85494636612.10.22D3BDA
Received: from mta0.migadu.com (out-111.mta0.migadu.com [91.218.175.111])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2F45C80007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:48:23 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FP91WoVu;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.111 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796111304;
	b=UNyJvYpoPaF9mLhSncEZljTO/xvBquxJGlik4KBiYn3ZIRr7PtM6E8SLclSHlyrKMbc+V9
	enpQwXI4kukxNXAoIgO6ALFbnnGLribauMnZUVoszFkft/ECwPa0PzosrayWNxux6KbCNc
	dO2BfzLpibc681qrRUzyzjCZFSkvlGA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796111304;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Nvif/zy8nXwMzdlXpzWNmPVYu5po1CWs69prlB54yA=;
	b=b3PYfiih0VJXx5mVBGIlVbxMCPaXQPQTs30QHDp9cu5aIJ01ZudMCGXinO05zIoFd3NjzF
	DoAKDAcPrdnSmVoSo8Gn7ziv2weou2rJJ0Hqz6kx43hVw00acLn+JEgrji9PgxkpulUZMo
	NEEMNkrfWcTeB/MXQ/zswKXw2rrYNLA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FP91WoVu;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.111 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mpVQuChkSuXh+ZwlF2xIGNECJvmjaO61XAtxHhPKcik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796111299; v=1; x=1796716099;
 b=FP91WoVu8PYnHhxoYvStfMwL9Pg6BaxxVFOXSPv91wD4Q22JBvYwJsEvaR+RzdySOSUu7F8g
 c7MqaPLmFv05tm1vVduHMUBFINf6JPK1vB4NhaK94cyOpEx1QPaBpCT4+rmY7G1Wb2XYBnIrOyg
 ydZXdryEZ3cPPJf1Y8JP/GlI=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id cdc97c29fbcdc953;
	Tue, 01 Dec 2026 07:48:19 +0000
X-Mizu-Trace-ID: cdc97c29fbcdc953
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	david@kernel.org,
	kmehltretter@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v5 2/3] selftests/mm: fix false-positive and racy KSM fork test
Date: Tue,  1 Dec 2026 15:48:05 +0800
Message-Id: <20261201074805.540729-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201074524.539495-1-xu.xin@linux.dev>
References: <20261201074524.539495-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pqjq1f1611jh86y416fe71t5yb35syq6
X-Rspamd-Queue-Id: 2F45C80007
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796111303-542714
X-HE-Meta: U2FsdGVkX1+JV61ECdTzJYFpTtkA3ZT+B1SQxt4MNnpuMsIycUKk55xgDVDmxUKygka5aTCgfLc1fmAjMNfWYOJsv2nN5erPXAoR6pO0pcxLWUP4sur6lgY+MQKbShrMED3g4vtZOAe75Hv80J8HYbQ6bfYipIbRARIefsmGFGI+rIUCsPSN/WtaVoE8QvUFIXVLoIB0SunThhwuQTcBEHkj96v4eEe+xPem2xO8px6FFKXoU+KuNPjNlCHyyPxmENxERbV5w0Y5vi3Lz5rw93HauVnJFjbLMI2Z1sF8C8r3pfydWh1B0njzKCVO9ck78DYKkf2RoL8XZonn7hLBs5K7ad9iyN9PwHoEX2s/3mDYI6RgJPuceWnUwMG19ulM7dozjrIaODML0twwXHpk1h4KNPsYHm9OHi0KtFIa/KYez/quIuZuOyDz+XNRedV+0g32hY9ja6cxaPRwuuevKmzuzUyS/qOVC+iHFBPpAxj2AP9i5AjFbHso7fX4rwrnKOyBbEawk6vpTcLqwaBBMFg8hw6nPJMvQRNDFRp3nPnZEkqCW8wP0SgcVwHFed+cFhbyq9VyhL18YaR0P+kXHPeSj7fD20Xcp21Ptb6xqPAPUijBvoMyuG5Q7CDWXY1gRnFDavuAAUd/zIBKhvHrLF/fawLO6RznmZlppdAZONBGlZYzfCAu8LGLqCv2OD5eAxJPwA+POe8fQV7HT0p5PJDNvT12wJzWUcqC1N3LK2+Tx2po1KgX1XDYiXTTNkRwt072zPenkIRXpN4DavGf3Vc8Of2iZ++GbzN/KP+a2OXrda5X0zp72F0X18q4zrcfbq2hu7FyOMrqXVf2/7JBtcZ2ONUWgApO3s7emsmB04kkOiqd83VAEdHEUryjsoNXy30bbe5rm0xBGZPIYf7+AnwwHUbFVdBemwKcDT23QwaI8HV6J+/a/4+opon2kl4F0aLW519j6p9+Auc0rZ1
 BSMLL7TV
 t//8++I55+5oEM2akPD4+VqO1j3tsNVUezwu+sLjidep13Gwzgvn6ROknBDOd9fhQJ20W8P80zOGD5LrCC9DgVoaRk9WBBjbUQMFsPfR+G68ASF7v/dJaAgNJa9hTgufLwDnUVNSigSnp98NaFV1I8ZxxTjDG53Kg29maB3O/Ghsa4oDg6aoXdSF1zamq+MSO62PWJn4ydHNint4QkQzyyAdL2kdjWLoj7uuuiTZ7h03sQhRvnlHG5ezIWZyq/LBwxTz5qAONSlNbevClEWdAzux+Fy+YyNbgF4pVvwCbJmRQ6LLs+z8nk4oxDDEPiRWRaN0fw1DVF3tVSK78cOjijUBFz89VuZfBo/7IrqmdOURTaX2sd/1LJqyRQl8hpsCXtRtn2arlzi9YLv28ywkyqjtDlg0EVN/pYEbeuXQrLHQU8FnTsbnvbEOeYWWpPZLhpoz/LAal/bVJ0+w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Currently, test_fork_ksm_merging_page_count() passes wrongly even if
fork() fails to reset mm->ksm_merging_pages, because the child process
calls init_global_file_handles() -> ksm_stop(), which unmerges all KSM
pages across the system before reading its counters.

Fix three issues in test_fork_ksm_merging_page_count():

- Drop init_global_file_handles() in the child process so it does not
  call ksm_stop() and mutate global KSM sysfs state (unmerging all KSM
  pages across the system) before reading its counters.

- Use '!!' in exit(!!ksm_get_self_merging_pages()) to avoid 8-bit exit
  status truncation (e.g., 512 pages on 4 KiB systems truncating to 0).

- Introduce ksm_pause() to pause ksmd (write "0" to /sys/kernel/mm/ksm/run)
  before fork(), preventing ksmd from scanning the child and incrementing
  its counter before it is read.

Fixes: 08ff89b5659d ("selftests/mm: add fork inheritance test for ksm_merging_pages counter")
Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
---
Changes in v5:
- Add Fixes tag (suggested by Sashiko-bot)

 .../testing/selftests/mm/ksm_functional_tests.c  |  8 ++++++--
 tools/testing/selftests/mm/vm_util.c             | 16 ++++++++++++++++
 tools/testing/selftests/mm/vm_util.h             |  1 +
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 135191f99962..b871d5656688 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -668,10 +668,14 @@ static void test_fork_ksm_merging_page_count(void)
 	if (map == MAP_FAILED)
 		return;
 
+	if (ksm_pause() < 0) {
+		ksft_test_result_fail("Stop ksmd from running failed\n");
+		goto unmap;
+	}
+
 	child_pid = fork();
 	if (!child_pid) {
-		init_global_file_handles();
-		exit(ksm_get_self_merging_pages());
+		exit(!!ksm_get_self_merging_pages());
 	} else if (child_pid < 0) {
 		ksft_test_result_fail("fork() failed\n");
 		goto unmap;
diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 4bab0d3b599b..8caf917d9f7c 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -1137,6 +1137,22 @@ int ksm_stop(void)
 	return ret == 1 ? 0 : -EIO;
 }
 
+int ksm_pause(void)
+{
+	int ksm_fd;
+	ssize_t ret;
+
+	ksm_fd = open("/sys/kernel/mm/ksm/run", O_RDWR);
+	if (ksm_fd < 0)
+		return -errno;
+
+	ret = write(ksm_fd, "0", 1);
+	close(ksm_fd);
+	if (ret < 0)
+		return -errno;
+	return ret == 1 ? 0 : -EIO;
+}
+
 int get_hardware_corrupted_size(unsigned long *val)
 {
 	unsigned long size;
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index 8d706f2009fe..21ba6b18c508 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -198,6 +198,7 @@ int ksm_set_smart_scan(bool enable);
 int ksm_use_zero_pages(void);
 int ksm_start(void);
 int ksm_stop(void);
+int ksm_pause(void);
 int get_hardware_corrupted_size(unsigned long *val);
 int unpoison_memory(unsigned long pfn);
 
-- 
2.34.1


