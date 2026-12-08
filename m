Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B44E4606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWqt9D4l
Received: by kanga.kvack.org (Postfix)
	id 871BC6B05B4; Tue,  8 Dec 2026 12:40:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 821A66B05B5; Tue,  8 Dec 2026 12:40:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75F6B6B05B7; Tue,  8 Dec 2026 12:40:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 05C2E6B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:40:01 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 849E2A6E16
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:40:01 +0000 (UTC)
X-FDA: 85521529002.23.12A97A6
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf20.hostedemail.com (Postfix) with ESMTP id C72891C000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:39:59 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tWqt9D4l;
	spf=pass (imf20.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796751599;
	b=CtScmw3AfhH3qwyggiyQqqh85n3q/FCPUPnapkiXYaTV4bXNge1XLbe4qkHERTOEjFD31G
	9XVX8wi+48DopzvsvjygMRvFkJ/g3JIDFosLhDTR5JCFD02HsZL80q3L0o7gXWX4wpF/24
	SlkYPB0C6GZmdx0+EH80erRIIeG9Ccs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796751599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=LgeJym42kV79/ZxDCm1kZDuxjJ+LbT6rz1BHGkaHlIc=;
	b=Y1NgRvshAcYioh6vfQKjQSSmo/TrRK26Jrlne+1yJc3mbLU3Shk9fLmny7RTf+oc+JEy6B
	9DPQeinxcNxUyQuO8DArrSg8D4l9iItzVWCCh7es1UqNMe+r9IDFqDAimOGl3uZhwRpcI/
	Uqv8asO5k2SXWw3ASQuYJzjThuSibWM=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tWqt9D4l;
	spf=pass (imf20.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so7896885e9.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 09:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751598; x=1797356398; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgeJym42kV79/ZxDCm1kZDuxjJ+LbT6rz1BHGkaHlIc=;
        b=tWqt9D4lBDT+Z2ddHO2W0QoSEdVFh2DW+qSGr5z5z8kokFOXOcSfjDDh4l96ylGIjZ
         3a3Kz6fXiv/edZRB/r4sy7vsEKoZgtcN54nD8b+bs6abeHcQh/nElAUctnQMBBj0tv9s
         mV9JWuSTwuTzCCdFNwaKoLHwJzeFif3k856q7eMHobqyJl388v0UWrNCNq3A+hZVRJMn
         uUDve/5Ukxy+oEVHNLrOMkFmtCZBjfpzt/NeTYLQord3s8YLQoNJ8XmHDwD3sHzRxEqg
         JF49HpOy6WNjeXOid58G5c+wnQlolvy01YqH1EPSSr+wMl9xmQtieZh43XeFvofNT9Y2
         EISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751598; x=1797356398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgeJym42kV79/ZxDCm1kZDuxjJ+LbT6rz1BHGkaHlIc=;
        b=tN6BsbA9attZFH9OGMqpYBGdz1GQe2G7cedn3E5VMe+HvR7ZeKYAoyTUPa1RJXpExg
         XOlVxScoPEZcXGM6b2d25Nq1r7K0HF8k1B6UMXSgKy1wQsxUWZORrseWkQT2c5i8ly32
         yA9jI2MUO03fm5f/OJF3+ndmBwmiWdb83dT2maIQFYEavSOAsLpF622Uw6lf4j/reK1p
         Og+N7nr9xq5FJcAOwlbCqRmD7pPJ8BRGtWBjZdWh3rk63WNY4zGb3gmn7MoQ6vl00kyc
         LmkTqJAiGEsO7HRZGiE1t6hNq5UN7YBezxT7Rq0dMFkHcHHiNClHFYDnkY4bDoA0h8kp
         fEmw==
X-Forwarded-Encrypted: i=1; AL+hErFzKmkTQ2oCKOps06ugPZzIyFNvoNcqGv6ApJh9tuUeFkDX1dJgBMbgXo2CF758/5WneSMBvG7hPA==@kvack.org
X-Gm-Message-State: APuU4Z+HjKe72ss24YhPBLMTDfwyEeSB8BEaSYz5NMieJ/m47P41MxEw
	ZlQ/Db2y8tacBlf8Cb2xFUR/f2UEudgbSQHMrkxoIBN89HmlGhEgJVwT
X-Gm-Gg: AZFdTZenIwo+hBw1HlGnVdXQ1T288isXf7/SrjMj+Gyy5+W92C6Ev9yWVkAS21BE1+6
	ENmbFXt9LRLEVgTVv2Nf0wYdz4V9NalDRXkG0c72JDAgudasu1AEibmV1u9Jrb5Z9bUU215wIls
	e0dORIpkLDHclLF53WJEqu/2EDsPVwrn0A+b3PIeS6UA3BR/V+KE7nfzRlBa68yiBCrJtZhkWyM
	JVl3pikUzDI9nEybRoCo7da2iorp119s2rigt66XjHYSBVnq0z1xvlFKkTlcNQnaLrQZ51epp2F
	SrC/xRc+KXjbj/Lnhy10zoZJv+/V87aO/s1WZ6BgKDB3f1Ks3ELDe7pJOEP1bXnqKgnVKozqe6m
	UiSPwaMU59dEqtZROwWDiN/CZgLj2SDv96aiPbrzKOQWA37X4dw+hdb1cAER06XWWMBXM2jH6Zf
	GZpL0S53TyoU5108mxe/cGmwCUW/7Hn5dkMFaQh1CH/RjWwywQ+HYrZawsdBmHBrcNwomeaB4P2
	AQtw3BFZ6OYfIruKlSUyCp5MqYXr47I6zivmM+WEHcPIBHaYImsnYjP32EccklfHtYVYhlKJSV6
	lRbNCpSlmV1Q60S+aQeCen2xz5Ja/k7TrHPvLDW9mEm2lCsjURb2reSxjzgratMXl4Dw9eP342H
	yRA==
X-Received: by 2002:a05:600c:354c:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc0ed1c1d4mr1187855e9.8.1796751598180;
        Tue, 08 Dec 2026 09:39:58 -0800 (PST)
Received: from barros-lenovo-ideapadloq ([2001:818:ea89:7900:b672:72b5:959d:7309])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm407993f8f.43.2026.12.08.09.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:39:57 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	liam@infradead.org,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Subject: [PATCH] selftests/mm: don't hardcode /mnt/huge in hugetlb cgroup tests
Date: Tue,  8 Dec 2026 17:39:52 +0000
Message-ID: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: C72891C000A
X-Rspamd-Server: rspam03
X-Stat-Signature: e3z3hzz96dpc1y5sat4usgktcczs6dzc
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796751599-662709
X-HE-Meta: U2FsdGVkX19b8GrPQzlnftZftrQ7k/J5xnbHZv1kWn9+6Z5g5IgHKmmIQ3ZMJABdlUYe+aCVuchh15/5s9+URvNfwqQk/7fdvAYUHx4fC+qKTwfUHZZnpp8gu6I5o5bM5jE1TGM3GXL9dzLdPPyYrPBDmj4Lh9rF58tcSnS+D504VVDDylxiRHN0gDmtJyuy0VMDbnvdDnDqDlpWJd9FMcKyZhodhPPuhxPip1venL21nLIvjCQXLioYvVjutcFOFJZTV+CR3AVimGhFJDe+c9LZ5Bdb4ywehFVxuQTl0lCRYV5yksqEXMBfQ5X5my/hbseGVpge++y1rl22anRRNmrGl/XU9WM7AeNvAL6qH3mLXe6jkS6BYSQ58l5WCTPYjIgVJYTIYwjnXyC3l3Red3BYBatFUpYLkpz3ZBy+Hohab/GsGFaU9Heg7JloLC6H8o1CJTi1jLQnR86Hq5faqh751MlWi3pdl9es0V18aMJzi3IdHx8I91GSqBueV4aQxsrkMJE8REYc8xlWjYTcA1pTC/o5+g/2mXPRlynBHObEQEA+RnVoDzI0vwts4EqaTR3kxf9vod44lcKSK71TSFXNO57mZ2ZaNKpHPnFWGUAJfjS63f22f2CUMXC0vzx4zefLKSyeGN2YuAXzQY6LB1PocH7ro0im7Jyark46GvAvSzpRqZMdyM97VIlsllzlJ9R6/pogZggIk/x93A0g2ZTuson7tbgBGnMhPjsa6sAenq/CN7h1CxrUjWg+7bTC8xkOIDJ2gxCINR1tLqIyqOG8dzjiF2Y7p1PEJ1PcW0g4HYkng0hYFLOfq3U7EfH6wEXJRAGGjozsso8hLEXNxepf1NvBMCYASgsDTGM/5F/rmYIrCncGuJn+WNo/bg+03eeHV9KCTy09pd1jLT5i117SNpbKjOa/blW5yosQuyksExT9MO4KTgpI664RE4Vakg+UcBJEtA41fSWVVCI
 h7Ra3By2
 zpqXR88BhBgiSEGSRbg5ClvRJJt3c+KQaK51NP6KIkzvUKKRHYDZS6bYJJ+F82EYkOYZ9XCY8Leh3yui1PdBZALYx9XiUlHjHUXqzpaqKVIXuRyB98f+kLn007Tz9D+td+h20sBAabGFWSP+83FqYeMOj7dkntAneh2KFaTWFFfvaMjBbd3q1CuMyQXxO77flPwc+Mg/Qtvm+rPApTTVmLaaxuKKfxjugCYX2KR4qEy83MmdEVt+UWSEMboyj/WsEyvlvp6eUTjhHIyiJktymsIYIgyb6HQKrfdLKfHOl40bQsT1GNKMsMv9Y0rIaPeDYmTKZotq2ijd39jOST0reFfPRLzMVz2GfCfHHWFLjh9FT+d9lyqhD4/1Y1ugF3+Q8ts5dlZDWFRYTIA3mPBu8UstK20ny5nG4jn5fiROsKf/Jl4gRH/kY4XoUkyXQ6lkLW4a9OO4swIklnecPm/XizTJM+s0a/OGCHJrx43QHg93/ka2ZvJt4B7hPDCls4gu0ZoG8l1P198g7hPpKV64ACTOTyXkJqCzicrS21wwsRUV+8gk/iQ3K7uC43TjzwLitb9qGnMXTiyYF7raz1h4zTQMUoUZd1fR4LvYMf3ZAT6Ws/rRgUifxtN+C5caWZZLYa7dEDKgCep+k8b8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

charge_reserved_hugetlb.sh and hugetlb_reparenting_test.sh mount
hugetlbfs on /mnt/huge, which they create first. When / is read-only,
as in a virtme-ng guest, mkdir fails and the tests fail:

  mkdir: cannot create directory '/mnt/huge': Read-only file system

Use a directory created with mktemp -d instead, as both scripts already
do for the cgroup mount point, and remove it on exit from the existing
trap, now moved into a function. Its commands can fail when nothing is
mounted, so ignore their errors, as charge_reserved_hugetlb.sh has
set -e enabled by then. Also use the variable in the one place of
hugetlb_reparenting_test.sh that still had /mnt/huge written out.

In charge_reserved_hugetlb.sh, only unmount when the directory is a
mount point, since it now exists before the first mount.

Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
---
Tested in a virtme-ng guest on next-20261208 with CONFIG_MEMCG=y:
both tests pass with -cgroup-v2 and failed before. I only tested
cgroup v2.

 .../selftests/mm/charge_reserved_hugetlb.sh   | 38 +++++++++++--------
 .../selftests/mm/hugetlb_reparenting_test.sh  | 11 ++++--
 2 files changed, 30 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b2..812a7ba0d970 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -17,7 +17,13 @@ if ! command -v killall >/dev/null 2>&1; then
 fi
 
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
-trap 'echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages' EXIT INT TERM
+huge_mnt=$(mktemp -d) || exit 1
+function exit_cleanup() {
+  umount "$huge_mnt" 2>/dev/null  || true
+  rmdir "$huge_mnt" 2>/dev/null || true
+  echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
+}
+trap exit_cleanup EXIT INT TERM
 
 fault_limit_file=limit_in_bytes
 reservation_limit_file=rsvd.limit_in_bytes
@@ -65,10 +71,10 @@ function cleanup() {
     echo $$ >$cgroup_path/tasks
   fi
 
-  if [[ -e /mnt/huge ]]; then
-    rm -rf /mnt/huge/*
-    umount /mnt/huge || echo error
-    rmdir /mnt/huge
+  if mountpoint -q "$huge_mnt"; then
+    rm -rf "${huge_mnt:?}"/*
+    umount $huge_mnt || echo error
+    rmdir $huge_mnt
   fi
   if [[ -e $cgroup_path/hugetlb_cgroup_test ]]; then
     rmdir $cgroup_path/hugetlb_cgroup_test
@@ -291,10 +297,10 @@ function cleanup_hugetlb_memory() {
   fi
   set -e
 
-  if [[ -e /mnt/huge ]]; then
-    rm -rf /mnt/huge/*
-    umount /mnt/huge
-    rmdir /mnt/huge
+  if mountpoint -q "$huge_mnt"; then
+    rm -rf "${huge_mnt:?}"/*
+    umount $huge_mnt
+    rmdir $huge_mnt
   fi
 }
 
@@ -321,11 +327,11 @@ function run_test() {
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
-  mkdir -p /mnt/huge
-  mount -t hugetlbfs -o pagesize=${MB}M none /mnt/huge
+  mkdir -p $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test" "$size" "$populate" \
-    "$write" "/mnt/huge/test" "$method" "$private" "$expect_failure" \
+    "$write" "$huge_mnt/test" "$method" "$private" "$expect_failure" \
     "$reserve"
 
   cleanup_hugetlb_memory "hugetlb_cgroup_test"
@@ -377,11 +383,11 @@ function run_multiple_cgroup_test() {
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"
 
-  mkdir -p /mnt/huge
-  mount -t hugetlbfs -o pagesize=${MB}M none /mnt/huge
+  mkdir -p $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test1" "$size1" \
-    "$populate1" "$write1" "/mnt/huge/test1" "$method" "$private" \
+    "$populate1" "$write1" "$huge_mnt/test1" "$method" "$private" \
     "$expect_failure" "$reserve"
 
   hugetlb_difference1=$hugetlb_difference
@@ -402,7 +408,7 @@ function run_multiple_cgroup_test() {
   local reservation_usage_before_second_write=$(cat $cgroup1_reservation_usage)
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test2" "$size2" \
-    "$populate2" "$write2" "/mnt/huge/test2" "$method" "$private" \
+    "$populate2" "$write2" "$huge_mnt/test2" "$method" "$private" \
     "$expect_failure" "$reserve"
 
   hugetlb_difference2=$hugetlb_difference
diff --git a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh b/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
index 811912ae7d97..39891e17b9d4 100755
--- a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
+++ b/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
@@ -12,7 +12,12 @@ if [[ $(id -u) -ne 0 ]]; then
 fi
 
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
-trap 'echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages' EXIT INT TERM
+function exit_cleanup() {
+  umount "$MNT" 2>/dev/null || true
+  rmdir "$MNT" 2>/dev/null || true
+  echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
+}
+trap exit_cleanup EXIT INT TERM
 
 usage_file=usage_in_bytes
 
@@ -48,7 +53,7 @@ else
     do_umount=1
   fi
 fi
-MNT='/mnt/huge'
+MNT=$(mktemp -d) || exit 1
 
 function get_machine_hugepage_size() {
   hpz=$(grep -i hugepagesize /proc/meminfo)
@@ -193,7 +198,7 @@ rmdir $CGROUP_ROOT/test1
 mkdir $CGROUP_ROOT/test1
 
 echo uncharge
-rm -rf /mnt/huge/*
+rm -rf "$MNT"/*
 
 cleanup
 
-- 
2.56.1


