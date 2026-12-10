Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A6BB606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UGZDtaeu
Received: by kanga.kvack.org (Postfix)
	id 5EA8A6B06A1; Wed,  9 Dec 2026 22:25:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C2916B06A3; Wed,  9 Dec 2026 22:25:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B0B06B06A4; Wed,  9 Dec 2026 22:25:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0E2936B06A1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:25:01 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 91B0116060C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:00 +0000 (UTC)
X-FDA: 85526631960.09.B232155
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by imf03.hostedemail.com (Postfix) with ESMTP id CBFC22000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:58 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UGZDtaeu;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3iRsaawoKCIgv5t06st50zs00sxq.o0yxuz69-yyw7mow.03s@flex--jthoughton.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=3iRsaawoKCIgv5t06st50zs00sxq.o0yxuz69-yyw7mow.03s@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873098;
	b=rwUqR6AqNUK2WAjIJOD4tYb0VhxY8GcvqWZDh78VXhBQNBIrVFb2Q87kJHuOdrsn2y5qxp
	ItmEgGh1uF8ih5nYTfzQI+AgxKPEQcS/WzG6npC3mVjOVqiCqv/Hz+eefM9vfCPI1enT7y
	eLz1d+HQgcYUfayeQ2gBF678VwlpIcw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873098;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YrZhErBwoMAw/1Ycr2yOuaxekx/OZw5qfA4yRjkcDdg=;
	b=LRR2LXR3K2FsNxI4mYS0HFBHx52WmRFI/Q5zbUXzc2iuoxy9usp6oyzHCXgFay8nXXB/8D
	2eYOC2litjV7ykJe5pddIAFpS4h3pT7MOf2y8R/l8agbt5LROae9/T4mJcPeWQD/P4BTU3
	CUlm+ZJy7Qo5kBMUVNOTQoUGrquybtg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UGZDtaeu;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3iRsaawoKCIgv5t06st50zs00sxq.o0yxuz69-yyw7mow.03s@flex--jthoughton.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=3iRsaawoKCIgv5t06st50zs00sxq.o0yxuz69-yyw7mow.03s@flex--jthoughton.bounces.google.com
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so166358b3a.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873098; x=1797477898; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YrZhErBwoMAw/1Ycr2yOuaxekx/OZw5qfA4yRjkcDdg=;
        b=UGZDtaeu6wtPG4m6aM/Wneqoe7xbH8wKV8sdF+2tKei8xKH2z3tkT9um9bjXtqgW1A
         xI9iPfNKjpTySWpgBXrkmb1CC0Jgjwv00p2ADVtIFYFAm4XGtaNhkKE3qacIQ1C34SA2
         VmGstBbV4Yc3cXpKVJysib4SoT99jHogWAhE40gNBh4ynF4zqIDHPqqYci2pztwcm2sE
         zFKhOGxnPJ0a4CxtoS/lrUngCpGB1tgOwg2h3Sd+M9Erj1QQrCjjXu3yHB3dQrAvD5oA
         NThqDUIHWG9GOVpLzBLUCOlXETSWFmCfxWx6wW3Q+i6IK5B7/6kOKNzjddvlp2Ugc4uM
         ySEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873098; x=1797477898;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YrZhErBwoMAw/1Ycr2yOuaxekx/OZw5qfA4yRjkcDdg=;
        b=zWOG2wM+0jA+aFNzP+q1iyctMOdVM2nVo64FKvi9CO2FmrU2BZuyLoZj4j21/hVVsH
         rdBvpjztsdwVO6nXrTXIhH/5V1lXlrW0w+Ne12tKG3RqaaE/B3sr2CfSkPK2W2YTKLrr
         93HXMf+Ixf/nEjoBeAJg7SoBNuJHMI3nYLA3ThGjrTsJhVu3J6dtbDe7aRR4kxmhm3Yn
         1i4WWl1BJmKAUkN93fPUhnLtxRlybz5jabsNsuVqFmT24FZjHVISjyRw+uRth/ENkZYr
         wUCvIlDLYLUzqzu9Mjy7gLZPieZIgeFmLdS9hCdHi83jVs2bMQnyDwrkvgD0COwt18np
         m1MQ==
X-Forwarded-Encrypted: i=1; AL+hErFyj87mlXrmIoAuem9We3z9/VHXu75BNTtKuf4xLrk7MWmjbQ0qmG2Ob4zqettXnMavTKNjaFKi+w==@kvack.org
X-Gm-Message-State: AB4q+uGj4aCvSwAmPP5t+t3xb/6GvAlCXqM816CnCBtfPubOBEhMujLG
	pBvR9bp3EG6FOLuPve5Y5UCouCKT54Eu7fQdBm7SCKVWYsY2KnovjxMjjjc2jkX8xbgZazjDOre
	HgVgxpeV5PdTn57EkME5+Eg==
X-Received: from pfoo27.prod.google.com ([2002:a05:6a00:1a1b:b0:8b6:3f11:2ac5])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3e1a:b0:8e2:80ca:5329 with SMTP id d2e1a72fcca58-8e5000a2979mr5091258b3a.52.1796873097412;
 Wed, 09 Dec 2026 19:24:57 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:21 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-14-jthoughton@google.com>
Subject: [PATCH v5 13/18] selftests/mm: Add HugeTLB vmemmap optimization
 stress test
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kye1cijt31mub65r54c9f6jmjost17ky
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CBFC22000E
X-HE-Tag: 1796873098-95574
X-HE-Meta: U2FsdGVkX19ThxUEwM/sws/lY6+jO2mTviFAhDaVjtsEx7rJiJIEwWWxl6sNNZR8ZX2x4izpahnoqa4aiwySDpF9wPER4eQFWipxmf9iAreX1IqmlQpCwhBRl/Q+fAyvADYaKT0VZHVTnXJ3Q0IQSEbTRSM2Vd6ALm5cMA20u3HP+7N2CvgNhhz8ipzBIEaCabHVXnTqS8WZCUKdRs2pX9VOaN13ZBYIz9aRadhi8owNO5RIaQg9+32TD1H/s0iuCrB1oP7m11z9WJ6Qe/q83fwpaC2npwfRObj7Go6D0WjYUrxMMoIb3zGd42D2DJjN/HkAY+f36tx9xsSX8rzqtruD413LIzD6lA6cUddlTO7iy4uv5diF5EEkbVNcbntqAvRlfdrFoLI/e/dm1/DxBSevHGdvgho2jLmNjGVMZz9rZPFa9zSaLm0q89HWsZeyEj6Pwq+Tl6Odxl4RL0Pl7+E+jN5TirqJKGZXDC8wNk2QKXsIfsS/2KQvUpAY4zV6yX4lHZ3/dKe0mpTWwcVbnNpew+VAen0A8Uqu7zIVXTqa4U9yblrcZXVSNuXAT3mYrHW+bwyt2Hpwxc4qCyG3xR26zgyrh0YKmrBLI8IzamrnnY9m/ZxZoaynIhBocClDYnPRsKKGiyfwfuQnlxvz9gZ778uLI+c+ERXElqt6ofeQWDRrZmtmV5s7RUD6XV09+59ety9FZaTz7LTV4gA4EA3qTlGEwA5fN7j+JYVNmmXvpSQs/LHP2bc3bB2g0IwBSxu0b18wNryWybXuE0JlnahHTwIbuL4Dts6kfDwYi9WWQ5UdF5+eV2tN+q+6lQMRxzF0t0f81I03a1o0hhxVGlH6hPBEFg1SAl84mDmgjYf0vHzIO/hrDGhm/dBOhJb/yANgjwKa3quay2UJBrqsHUF/xPt91DcgLTI1XJzGk4sVO84wfV+LJS5mRPgx5roAHTciHfrALlTNE0Jgacc
 CkRpj1Ha
 mxlkOKc5TwupMtiRpjKJINTCSULXSQvLaqU7jVKAI594DkSUwPDSi3ooksGTWers2BV2akvZDo50hspf8MO8nn4J4gvm/pXbuf99nPsWAsLbxmSCclR4pMxCjvpOyaGyid0GxGtNlAqQU8GgmRWZ+RfSKKBWQlMuYNsjYSHd7Bo4ACtzBGpjnW1+dU2zAaDmMIR/ncXyDNJzUnI1FE4dCyiGKG9fY2xh+/QjPy7SlHjL0UJGYvv2p6PLaCNf+5e8yw5aw2aBxZK0boUDTlzv0yDosyVQvqPrC3BdT4QogBXKX+gsX0fu/Al8bksQ0RFDHISWqRtg2roGNyO1mNUInZ9j38e+qUdf0KyE3ECf+01jExmCwqEFsk2V+c0EFQlVuExgIKZeEpOgbliKwt5owsxRTwQPZIfr9xn+g7lnO7tqHw8Lcu3KrWJtMoDhpHVOM3WRsgaX+pa2DoUrz65cW5pxxYEP5WIJ2BScxfspGuxATrsG++5PWsPYwR1oakOz9aY1Iv3rOuEtlqGXisL1itC2LKj7V7YdBRZKbeW8YKphlOdlG1d1vhoiFOL+LzSIMAd8w6xmb8wevWem+angxT113GtJncm1IHrHvUGCvHPqrsWPSolRS04tWzlu0ejxWB7pch1y47yQxpPIS74UJRB4SGExH2YB+8yORbxrbiBoX9ToBCN1f4IjSPfDdiO2Dhc6WtN8dHQUjswt3AD7DG/GJLXzQDCYHGUbJhyx4KPm1RYhoe5qSv5uQIZgg+m9WNvY52G7q1RYoCxwuMOX60sGyMRBRqkHIoj7tZeOQbE2evdEsL9ImOyOdDSBbrFabaOUd1jsF6HF1lNmeKFypOkrIAl4xbYh3mDcP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a script that stresses HugeTLB vmemmap optimization (HVO), in
particular on architectures that update the vmemmap in place while it
may be concurrently accessed:

  - Check that optimizing N folios frees exactly N * (vmemmap pages per
    folio - 1) vmemmap pages (per nr_memmap_pages and
    nr_memmap_boot_pages), and that restoring them gives them back.
  - Repeatedly optimize and restore folios by resizing the hugepage pool,
    while concurrently reading struct pages through /proc/kpageflags and
    /proc/kpagecount, compacting memory, and optionally reading
    page_owner and offlining/onlining memory blocks.
  - Do the same with fail_hugetlb_vmemmap_pte fault injection enabled,
    if available, to exercise the rollback and partially-optimized folio
    paths.

After each phase, the pool must shrink back to its original size and the
memmap accounting must return to its baseline. Finally, the kernel log
must not contain warnings or oopses.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 tools/testing/selftests/mm/Makefile           |   2 +
 tools/testing/selftests/mm/config             |   4 +
 .../selftests/mm/hugetlb_vmemmap_stress.sh    | 408 ++++++++++++++++++
 .../selftests/mm/ksft_hugetlb_vmemmap.sh      |   4 +
 tools/testing/selftests/mm/run_vmtests.sh     |   4 +
 5 files changed, 422 insertions(+)
 create mode 100755 tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
 create mode 100755 tools/testing/selftests/mm/ksft_hugetlb_vmemmap.sh

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..9ec348902743 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -150,6 +150,7 @@ TEST_PROGS += ksft_cow.sh
 TEST_PROGS += ksft_gup_test.sh
 TEST_PROGS += ksft_hmm.sh
 TEST_PROGS += ksft_hugetlb.sh
+TEST_PROGS += ksft_hugetlb_vmemmap.sh
 TEST_PROGS += ksft_hugevm.sh
 TEST_PROGS += ksft_kmemleak_confirm.sh
 TEST_PROGS += ksft_kmemleak_dedup.sh
@@ -182,6 +183,7 @@ TEST_FILES += test_hmm.sh
 TEST_FILES += va_high_addr_switch.sh
 TEST_FILES += charge_reserved_hugetlb.sh
 TEST_FILES += hugetlb_reparenting_test.sh
+TEST_FILES += hugetlb_vmemmap_stress.sh
 TEST_FILES += test_page_frag.sh
 TEST_FILES += run_vmtests.sh
 
diff --git a/tools/testing/selftests/mm/config b/tools/testing/selftests/mm/config
index 06f78bd232e2..dc45cbe57092 100644
--- a/tools/testing/selftests/mm/config
+++ b/tools/testing/selftests/mm/config
@@ -14,3 +14,7 @@ CONFIG_UPROBES=y
 CONFIG_MEMORY_FAILURE=y
 CONFIG_HWPOISON_INJECT=m
 CONFIG_PROC_MEM_ALWAYS_FORCE=y
+CONFIG_FAULT_INJECTION=y
+CONFIG_FAULT_INJECTION_DEBUG_FS=y
+CONFIG_FAIL_HUGETLB_VMEMMAP=y
+CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON=y
diff --git a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
new file mode 100755
index 000000000000..8d373b5bea29
--- /dev/null
+++ b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
@@ -0,0 +1,408 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Stress test for HugeTLB vmemmap optimization (HVO).
+#
+# Phases:
+#   1. accounting: allocate N hugepages, check that nr_memmap_pages +
+#      nr_memmap_boot_pages drops by exactly N * (vmemmap pages per folio - 1),
+#      then free them and check it returns to the baseline.
+#   2. stress: churn the pool (optimize/restore) while concurrently reading
+#      struct pages (/proc/kpageflags, /proc/kpagecount), compacting memory,
+#      and optionally reading page_owner and offlining/onlining memory.
+#   3. pte-inject: like 2, with fail_hugetlb_vmemmap_pte enabled; this hits
+#      both the optimize rollback and the restore (partial HVO) paths.
+#
+# After each phase the pool is drained back to its original size, memmap
+# accounting must be back at the phase's baseline, and the kernel log must
+# not contain warnings/oopses.
+#
+# The fault-injection phases require CONFIG_FAIL_HUGETLB_VMEMMAP and
+# CONFIG_FAULT_INJECTION_DEBUG_FS, and are skipped otherwise.
+
+set -u
+
+KSFT_PASS=0
+KSFT_FAIL=1
+KSFT_SKIP=4
+
+size_kb=
+nr=16
+duration=60
+prob=20
+readers=4
+struct_page_size=64
+do_page_owner=0
+do_hotplug=0
+
+usage() {
+	cat <<EOF
+Usage: $0 [options]
+  -s KB     hugepage size in kB (default: default hugepage size)
+  -n N      number of hugepages to churn (default: $nr)
+  -t SEC    duration of each stress phase (default: $duration)
+  -p PCT    fault-injection probability in percent (default: $prob)
+  -j N      number of struct page reader processes (default: $readers)
+  -S BYTES  sizeof(struct page) (default: $struct_page_size)
+  -o        also read /sys/kernel/debug/page_owner during stress
+  -m        also offline/online memory blocks during stress (dissolves
+            free hugepages, exercising the restore path)
+
+For exact accounting checks, run on a hugepage size whose pool is
+initially empty (e.g. no boot-time reservations of that size).
+EOF
+	exit $KSFT_SKIP
+}
+
+while getopts "s:n:t:p:j:S:omh" opt; do
+	case $opt in
+	s) size_kb=$OPTARG ;;
+	n) nr=$OPTARG ;;
+	t) duration=$OPTARG ;;
+	p) prob=$OPTARG ;;
+	j) readers=$OPTARG ;;
+	S) struct_page_size=$OPTARG ;;
+	o) do_page_owner=1 ;;
+	m) do_hotplug=1 ;;
+	*) usage ;;
+	esac
+done
+
+log() { echo "# $*"; }
+skip() { echo "SKIP: $*"; exit $KSFT_SKIP; }
+
+failures=0
+fail() { echo "FAIL: $*"; failures=$((failures + 1)); }
+pass() { echo "PASS: $*"; }
+
+[ "$(id -u)" -eq 0 ] || skip "must be run as root"
+
+hvo_sysctl=/proc/sys/vm/hugetlb_optimize_vmemmap
+[ -r $hvo_sysctl ] ||
+	skip "HVO not supported (no vm.hugetlb_optimize_vmemmap)"
+# HVO is enabled below if it is disabled and the sysctl is writable.
+[ "$(cat $hvo_sysctl)" = 1 ] || [ -w $hvo_sysctl ] ||
+	skip "HVO disabled (vm.hugetlb_optimize_vmemmap=0)"
+grep -q '^nr_memmap_pages ' /proc/vmstat ||
+	skip "no nr_memmap_pages in /proc/vmstat"
+
+[ -n "$size_kb" ] || size_kb=$(awk '/^Hugepagesize:/ {print $2}' /proc/meminfo)
+hp_dir=/sys/kernel/mm/hugepages/hugepages-${size_kb}kB
+[ -d "$hp_dir" ] || skip "no ${size_kb}kB hugepages"
+
+page_size=$(getconf PAGESIZE)
+vmemmap_pages=$(( size_kb * 1024 / page_size * struct_page_size / page_size ))
+freed_per_folio=$(( vmemmap_pages - 1 ))
+[ "$freed_per_folio" -gt 0 ] ||
+	skip "${size_kb}kB hugepages are not HVO-optimizable"
+
+dbgfs=/sys/kernel/debug
+mountpoint -q $dbgfs || mount -t debugfs none $dbgfs 2>/dev/null
+
+orig_nr=$(cat "$hp_dir/nr_hugepages")
+target_nr=$(( orig_nr + nr ))
+marker="hvo-stress-$$-$(date +%s)"
+tmpdir=$(mktemp -d) ||
+	{ echo "FAIL: mktemp -d failed"; exit $KSFT_FAIL; }
+pids=()
+
+log "hugepage size ${size_kb}kB, page size $page_size"
+log "struct page size $struct_page_size"
+log "vmemmap pages/folio: $vmemmap_pages ($freed_per_folio freed by HVO)"
+log "pool: $orig_nr initially, churning between $orig_nr and $target_nr"
+[ "$orig_nr" -eq 0 ] ||
+	log "WARNING: pool not initially empty, accounting may be inexact"
+
+memmap_total() {
+	awk '/^nr_memmap_(boot_)?pages / {s += $2} END {print s + 0}' \
+		/proc/vmstat
+}
+
+set_nr() {
+	echo "$1" > "$hp_dir/nr_hugepages" 2>/dev/null
+	cat "$hp_dir/nr_hugepages"
+}
+
+# Shrink the pool back to orig_nr. Restore may transiently fail (e.g. with
+# fault injection active), so retry for a while.
+drain() {
+	local i cur surplus
+
+	for i in $(seq 20); do
+		# Pages whose vmemmap could not be restored are kept as free
+		# surplus pages, which shrinking nr_hugepages does not free.
+		# Writing the current size converts them back to persistent
+		# pages first.
+		set_nr "$(cat "$hp_dir/nr_hugepages")" > /dev/null
+		cur=$(set_nr "$orig_nr")
+		[ "$cur" -eq "$orig_nr" ] && return 0
+		sleep 1
+	done
+	surplus=$(cat "$hp_dir/surplus_hugepages")
+	fail "pool stuck at $cur hugepages ($surplus surplus)," \
+		"expected $orig_nr"
+	return 1
+}
+
+fa_dir() { echo "$dbgfs/$1"; }
+
+fa_enable() {
+	local d
+	d=$(fa_dir "$1")
+	echo 0 > "$d/verbose"
+	echo N > "$d/task-filter"
+	echo 1 > "$d/interval"
+	echo 1000000 > "$d/times"
+	echo "$prob" > "$d/probability"
+}
+
+# Disable and print the number of injected failures.
+fa_disable() {
+	local d left
+	d=$(fa_dir "$1")
+	echo 0 > "$d/probability"
+	left=$(cat "$d/times")
+	echo 0 > "$d/times"
+	echo $(( 1000000 - left ))
+}
+
+check_dmesg() {
+	local log_tail bad pat
+
+	pat='WARNING:|BUG[: ]|Oops|Unable to handle kernel'
+	pat+='|Internal error|KASAN:|UBSAN:'
+	pat+='|list_(add|del) corruption|page dumped because'
+	log_tail=$(dmesg | sed -n "/$marker/,\$p")
+	if [ -z "$log_tail" ]; then
+		log "WARNING: dmesg marker not found; checking full dmesg"
+		log_tail=$(dmesg)
+	fi
+	bad=$(echo "$log_tail" | grep -E "$pat")
+	# Offlining a memory block that contains unmovable pages fails and
+	# dumps the offending page; that is expected with -m.
+	[ "$do_hotplug" -eq 1 ] &&
+		bad=$(echo "$bad" | grep -v 'page dumped because: unmovable page')
+	if [ -n "$bad" ]; then
+		fail "kernel log reports problems:"
+		echo "$bad" | head -20 | sed 's/^/#   /'
+	fi
+}
+
+## Workers
+
+churn() {
+	while :; do
+		set_nr "$target_nr" > /dev/null
+		set_nr "$orig_nr" > /dev/null
+	done
+}
+
+kpage_reader() {
+	while :; do
+		dd if=/proc/kpageflags of=/dev/null bs=4M status=none
+		dd if=/proc/kpagecount of=/dev/null bs=4M status=none
+	done
+}
+
+compactor() {
+	while :; do
+		echo 1 > /proc/sys/vm/compact_memory
+		sleep 1
+	done
+}
+
+page_owner_reader() {
+	while :; do
+		cat $dbgfs/page_owner > /dev/null
+	done
+}
+
+hotplugger() {
+	local blk state removable
+
+	while :; do
+		for blk in /sys/devices/system/memory/memory*; do
+			state=$(cat "$blk/state" 2>/dev/null)
+			removable=$(cat "$blk/removable" 2>/dev/null || echo 1)
+			[ "$state" = online ] || continue
+			[ "$removable" = 1 ] || continue
+			echo "$blk" >> "$tmpdir/hotplug"
+			# A signal aborts a pending offline_pages(). Use
+			# --foreground so that the writer stays in the worker's
+			# process group and is killed by stop_workers().
+			timeout --foreground 10 \
+				sh -c "echo offline > $blk/state" 2>/dev/null
+			echo online > "$blk/state" 2>/dev/null
+			sleep 1
+		done
+		# Don't spin if there are no blocks to offline.
+		sleep 1
+	done
+}
+
+start_workers() {
+	local i
+
+	# Start each worker in its own process group (job control), so that
+	# stop_workers() can kill the commands it is running as well.
+	set -m
+	churn & pids+=($!)
+	if [ -r /proc/kpageflags ] && [ -r /proc/kpagecount ]; then
+		for i in $(seq "$readers"); do
+			kpage_reader & pids+=($!)
+		done
+	else
+		log "/proc/kpage{flags,count} not available, not reading them"
+	fi
+	if [ -w /proc/sys/vm/compact_memory ]; then
+		compactor & pids+=($!)
+	else
+		log "compaction not available, not compacting"
+	fi
+	if [ "$do_page_owner" -eq 1 ]; then
+		if [ -r $dbgfs/page_owner ]; then
+			page_owner_reader & pids+=($!)
+		else
+			log "page_owner not available, not reading it"
+		fi
+	fi
+	[ "$do_hotplug" -eq 1 ] && { hotplugger & pids+=($!); }
+	set +m
+}
+
+# Stop the workers, including any command they are running (e.g. a dd of
+# /proc/kpageflags), so that nothing touches struct pages after a phase ends.
+stop_workers() {
+	local pid i alive
+
+	[ "${#pids[@]}" -gt 0 ] || return 0
+	for pid in "${pids[@]}"; do
+		kill -TERM -- "-$pid" 2>/dev/null
+	done
+	for i in $(seq 30); do
+		alive=0
+		for pid in "${pids[@]}"; do
+			kill -0 -- "-$pid" 2>/dev/null && alive=1
+		done
+		[ "$alive" -eq 0 ] && break
+		sleep 1
+	done
+	if [ "$alive" -eq 1 ]; then
+		log "WARNING: workers still running, killing them"
+		for pid in "${pids[@]}"; do
+			kill -KILL -- "-$pid" 2>/dev/null
+		done
+	fi
+	# Reap the workers only once they are gone, so that this cannot block.
+	wait "${pids[@]}" 2>/dev/null
+	pids=()
+}
+
+# Online the memory blocks that hotplugger() may have left offline.
+reonline_blocks() {
+	local blk
+
+	[ -f "$tmpdir/hotplug" ] || return 0
+	sort -u "$tmpdir/hotplug" | while read -r blk; do
+		[ "$(cat "$blk/state")" = online ] ||
+			echo online > "$blk/state" 2>/dev/null
+	done
+}
+
+cleanup() {
+	local t
+
+	stop_workers
+	for t in fail_hugetlb_vmemmap_pte; do
+		[ -d "$(fa_dir $t)" ] && fa_disable $t > /dev/null
+	done
+	reonline_blocks
+	# drain() also frees free surplus pages left by failed restores.
+	drain > /dev/null
+	rm -rf "$tmpdir"
+	[ "$orig_hvo" = 1 ] || echo "$orig_hvo" > $hvo_sysctl
+}
+orig_hvo=$(cat $hvo_sysctl)
+trap cleanup EXIT
+trap 'exit $KSFT_FAIL' INT TERM
+[ "$orig_hvo" = 1 ] || echo 1 > $hvo_sysctl
+
+# Run a stress phase. $1: name, $2: fault attr to enable ("" for none).
+stress_phase() {
+	local name=$1 fa=$2 base after injected
+
+	if [ -n "$fa" ] && [ ! -d "$(fa_dir "$fa")" ]; then
+		echo "SKIP: $name (no $(fa_dir "$fa"))"
+		return
+	fi
+
+	log "phase $name: ${duration}s"
+	base=$(memmap_total)
+	[ -n "$fa" ] && fa_enable "$fa"
+	start_workers
+	sleep "$duration"
+	stop_workers
+	reonline_blocks
+	if [ -n "$fa" ]; then
+		injected=$(fa_disable "$fa")
+		log "$name: injected $injected failures"
+		[ "$injected" -gt 0 ] ||
+			log "WARNING: $name: no failures injected"
+	fi
+
+	drain || return
+	after=$(memmap_total)
+	if [ "$after" -ne "$base" ]; then
+		fail "$name: memmap pages $after after drain, expected $base"
+	else
+		pass "$name"
+	fi
+}
+
+accounting_phase() {
+	local base got added after expect
+
+	log "phase accounting"
+	base=$(memmap_total)
+	got=$(set_nr "$target_nr")
+	added=$(( got - orig_nr ))
+	if [ "$added" -le 0 ]; then
+		fail "accounting: could not allocate any ${size_kb}kB hugepages"
+		return
+	fi
+	[ "$added" -eq "$nr" ] || log "accounting: only allocated $added of $nr"
+
+	after=$(memmap_total)
+	expect=$(( base - added * freed_per_folio ))
+	if [ "$after" -ne "$expect" ]; then
+		fail "accounting: memmap pages $after after optimizing" \
+			"$added folios, expected $expect (baseline $base)"
+	else
+		pass "accounting: optimize freed $(( base - after ))" \
+			"vmemmap pages"
+	fi
+
+	drain || return
+	after=$(memmap_total)
+	if [ "$after" -ne "$base" ]; then
+		fail "accounting: memmap pages $after after restore," \
+			"expected $base"
+	else
+		pass "accounting: restore"
+	fi
+}
+
+echo "$marker" > /dev/kmsg
+
+accounting_phase
+stress_phase stress ""
+stress_phase pte-inject fail_hugetlb_vmemmap_pte
+
+check_dmesg
+
+if [ "$failures" -ne 0 ]; then
+	echo "FAILED: $failures check(s)"
+	exit $KSFT_FAIL
+fi
+echo "OK"
+exit $KSFT_PASS
diff --git a/tools/testing/selftests/mm/ksft_hugetlb_vmemmap.sh b/tools/testing/selftests/mm/ksft_hugetlb_vmemmap.sh
new file mode 100755
index 000000000000..905b75b2cfb4
--- /dev/null
+++ b/tools/testing/selftests/mm/ksft_hugetlb_vmemmap.sh
@@ -0,0 +1,4 @@
+#!/bin/sh -e
+# SPDX-License-Identifier: GPL-2.0
+
+./run_vmtests.sh -t hugetlb_vmemmap
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b326..f439affe5d70 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -79,6 +79,8 @@ separated by spaces:
 	test transparent huge pages
 - hugetlb
 	test hugetlbfs huge pages
+- hugetlb_vmemmap
+	test the hugetlb vmemmap optimization
 - migration
 	invoke move_pages(2) to exercise the migration entry code
 	paths in the kernel
@@ -327,6 +329,8 @@ echo "$enable_soft_offline" > /proc/sys/vm/enable_soft_offline
 CATEGORY="hugetlb" run_test ./hugetlb-read-hwpoison
 fi
 
+CATEGORY="hugetlb_vmemmap" run_test ./hugetlb_vmemmap_stress.sh
+
 if [ $VADDR64 -ne 0 ]; then
 	# va high address boundary switch test
 	CATEGORY="hugevm" run_test bash ./va_high_addr_switch.sh
-- 
2.56.1.987.g2ec0ab4260-goog


