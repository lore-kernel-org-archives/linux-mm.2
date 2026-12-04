Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F26B606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rx6zFSVJ
Received: by kanga.kvack.org (Postfix)
	id 3D2016B05B2; Fri,  4 Dec 2026 12:32:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 382996B05B8; Fri,  4 Dec 2026 12:32:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 298E96B05B9; Fri,  4 Dec 2026 12:32:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 921E86B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:32:46 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 25F00A804A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:46 +0000 (UTC)
X-FDA: 85506995532.13.DBCA8F9
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2C661180003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:44 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rx6zFSVJ;
	spf=pass (imf06.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405564;
	b=l9CUHxmsnTcc85tGptmYCcv+ulGlGmD9rhDYB2Z2CUdD0pefRSr2Jey3Jgdy9dpirnM7IL
	IZRkfGUyOdcK6tZ7f1RSOizIWy9EdIOohANNy0Be69ClDJdvW6CfKjyn3xkkl3dC++EOuv
	Vj7jIBPRFxuijxulcfb21SJrcyPsWB8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mxlWbZHIQO13peBZ+o7BLt/u3ldoW6AA7bIYAzMC95w=;
	b=qk1SdBWhEutHYRJK3xJyjUwKWXvsjRpvuNFOzpaceHJYoB01XyCPpkDcOh47ykFHnRU8NB
	hGF8cq8Ou4h4XgA47wGkNBoaPYY1XHRaukAY7kQzcWCf1NWNTrLMAewpiPJKEyT2COoGTu
	lfzGrGxdM14J63Hofly0tY6yOtqkOOk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rx6zFSVJ;
	spf=pass (imf06.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so623625a91.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405563; x=1797010363; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mxlWbZHIQO13peBZ+o7BLt/u3ldoW6AA7bIYAzMC95w=;
        b=rx6zFSVJxYlgHqsj7Ic2irIxjcW04bUfDJrGUd1J9Vfrleci0ARe8Axtm34ro8nNuE
         +vzVLDo9EFoD0Y/bHD8FKVr4H9YltWUGAxvLpQk9gBdhRnZ2w9RjgEeI+6atZT8a8WG3
         Nrs416iNo1FnORqyS9/0LYwIDS0EmzWc/BATtDm2YIUDOQtnpguSe7JLxMH/KOijthUq
         GQp8MRBu63faRA/mxKxhQMQSCttVmR9foOywCnPQSpHah1h6WLEEIKbZh53HV0+2fr6+
         cF4AmJSS3wy1e2FvPQ3+YhHxeCLZTjFah4YuWtKofgMAV1hhW5FMe5W/lNVv1j1j6tlX
         3TEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405563; x=1797010363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mxlWbZHIQO13peBZ+o7BLt/u3ldoW6AA7bIYAzMC95w=;
        b=z3yVJDo1VfXVSu7rc+jnwIFfb6QgSR6nfsQrrufKEuJN9vjck0pC9pFqbPz7nSHC7u
         rlo7j9HJsEZYgCNNHouUnKQk8xlJZOy121btZ1FwjYb9ZyYiJgmbTSFBoVwudAg/8L4s
         7KD7e5H1yXKXIshl7BpMaJ3KSDaxBdkc0VA7B+I/qN8VhIpI6BPTTQKfZDNZ6wnheWxt
         2U7GTV1+zRjnowZNq8ztguPsjjVQxrt4FFpBPD7kb19guCZydBF2CI/ks5grL11hoQLN
         gXA16kIfrOVmSw0oofIU3JstAXri+l7VF/iy0SrAN/6aLGfWP1WV5CqS8CHkv4kNLqhE
         LPaQ==
X-Forwarded-Encrypted: i=1; AL+hErE6WzsFsl/+94PyDlvEYaAz810yyMBNPRUQ4sOG1mYZKaU9TDc+JohkhfNYV6Q1e2p7xSAxUWk6FQ==@kvack.org
X-Gm-Message-State: AB4q+uElz4dqJBirzuAQHX3YkYBToB8XxX4sBcLQK9MMDlaCf1SwQ1hz
	1qymYotUaaIlb+Qviq4Cf/cC0TGM4Zn83cSAmKUwjif3wIGLhAdDvjnE
X-Gm-Gg: AZFdTZdwIHqPOpYpP+angUItaZAEDZx15G64KIrDhpaIR4GnL3NZXVt9wma20hwo5bW
	FsuVLhyYGApEp7NWg79jb2Rv3dQOPd8r2TptAATkqn9wZ6dnxHJSB0DBaX2KMZzX8WfnLRgHHfj
	DmQfMBs0QOjQ1ISP3W83ODkMSWjyYHIHSp4yKvoyERTsHWa0FhuZj4xxozwBNt4MSprdHr4AuDB
	3tj+xn4b9XCdwh2TDVDVzY5dVJJ9u6mJfwxIsN2Ggo2gv+4NyS8pLMVySB1XNBhpjdStKZxJxo/
	0qymmu+VmW4L+MM9pYM5xVMp5/pY/i/bhvUeW6E5cu+6XlX4mFsKBF0jcqIWjZU5YsCGKZJc9Oe
	gMgfqweXsfE7feMCzMrOvEOBFIN8ik6UgEW2K/agVHKUzF/C2AS75RBU8Ht8BGHE7YAOUI5Lqaf
	BoojR0HRh5uEqydqSmPYVWcTSy8eMWy/qsv23p7FLdLl9ABmuDWfKMrdiTN5gIDIs4ZGRd2N9Da
	ir0QbMTSysuSm7RKK/WH9kJm3aOpZQNpekifojkZBOQDIZVaVC8m+s6fWERUS4wSaXwdKpYZB3X
	ko4+pYzP8itotkLWoY3zmLnL7sEtc0bF8UPReA==
X-Received: by 2002:a17:90b:58c5:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b5e05d66ffmr2194864a91.20.1796405562801;
        Fri, 04 Dec 2026 09:32:42 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:42 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:32:00 +0800
Subject: [PATCH 4/4] selftests/mm: fix and enable the multiple cgroups
 hugetlb tests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-4-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
 Sayali Patil <sayalip@linux.ibm.com>, Zi Yan <ziy@nvidia.com>, 
 Song Hu <husong@kylinos.cn>, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Wang <li.wang@linux.dev>, Kurt Lin <lylin1023@gmail.com>
X-Mailer: b4 0.14.3
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2C661180003
X-Rspam-User:
X-Stat-Signature: 39ek9x1cu5fyjmkfu7z9swmww88ioekf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796405564-251963
X-HE-Meta: U2FsdGVkX19ugQcm+WAlaBxEXVqQ9e2RVzdEpl0vkuiRx4rwOtsa3+eVkHK6+bEnU7x9Pz4Qgj85JgTec7UUQyaeOquXs9EhRzt6erGXJlg7N7FiTBc1MfT/6QDVJ7vGYQuVKL5Jd8KUQajBp5H1Q3CB1X/AVUqzyd/WOdlWVSaboMKU/EsU2pF01J5KSYQRO8NY1AgXJbQE8Rr2abPoml7LaXrjt2efZG7H+203X5DQPGnb56ajHhicPj23xxOqpYrP27TwAK5YpLgI3grfA2ozYwxz+NXVFTO8MuzaiOTMmHSJO296I9nYwK+CRu08Zo2t/n20nTSJ6e3uUfzbVmw7odrRBoN1SR8MOH+gH1gniGk0RD8SMz8HF5eXWBEifw0lvQt/hJLNVxsLvEB2iEiY2sjnyDeXwwmbwI3XNIU/vDbB4c07jrBim5RslSDN3Q4kW/YAe3H3o/HkF8ZkIUKePI9196sF3UpMYatBQdHOEJpkv2RQUcNJMVkz2GN5MbK/nOr8HFZ5ZSZZ7SRVDZivXKxxIvIblyhzz3d0Nryeg2YJZ+D3ER3pzZQZNwHlEYQwa9Bw0H3nh6VbSUhoIzhzF0WRTr9NVfR+k9GW8XUqZsqRSu0gzkGZIQ6TkkHfWJpxoc6uXFc02U/XuGOUcDPaHm4wpzn6SyvmbAv5Ce6DbDSJ0uNiS0kvrsXJPmrsUCscV0HfWvkYDt3PPwvm1zJ6Eu8A4DjnpSrtGHrAXWQB9BiGbNlPiAUU7IxeHLmU+q5eFt8YBwPATQVfG9wi7vVVuDEkD7JamZXEf56rpBPTcRN9y449eiCQ3HUYL0JjzqS3UX46EdOyoh6kPpMid6+pMmV5oxOncO5VxdKe6a8P1S1pXpgBgp/bus8BasysXiWHYuVuRoh+FHJT7PnxN0HD5F1OcuVH3Lpon/Sk6MKYyvuCcGSfbU/1T7WsEsAvCYfrm3VEcZMAxFo7VfC
 c4bBL9Hb
 sL2P18/e8+7mxE+8MVK7AYDyX6zf7yrpI1t6AMjhWDAPfIm85sInHRLDPONUTsYQMRbeLh+qgTuCBGdKAu3t/gQHEyV/bioYzmRdXaQuF2ZH3Xr5meGLVJUUDiQJTylMXMFRD+uFKfjsyixRNZNPTA+/YuPkZT+Yg162AQVelfimimIDSDGt3qp2lhD6sJNsSXT/xsvgty7c/vCglyqdt0fWJOGfzzWQx0tMLjrlgERettUJwmyYX/QHp9Msy20TOXv2xP3r83i9Kb7n4kldvzTLkutLMsj2ss2c+m8GWc7cG08Vsa7rT28LPf2Xhk2xZrtD6C6wAow/r1avbO5Keqe/Cs60WdqOCqSXObHTkF48oiyNLzLLj1Tq6Iy0UaCc7rYM0fvCIEewtNtKvsD1MqGEaYE0FFAOiP+rhpAf/bEZvMbJYkYhZ8YCOaR9nzJ7WaoKr9lgXiBS3To1UfDY51PrtMQQCsz04fbcMZjaeGkejyyHAbA00IH00BWa/dEK38nlQKaCmGzA2M++rNWFumc3Yt7X07wIzgtaOKYjCiKbqW66cjXjPNlLTmBsoz3KM9TNK+24L/EtFxB99XWAd2s81lUSXTzJF3+J4iqgq2jZLXo8FbNg42LsEKI7lWpw6e2F9mLw1cdVeMm4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

run_multiple_cgroup_test() has never worked:

 - Its sizes and limits are page counts, but unlike run_test() it never
   converts them to bytes, so all reservations fail.
 - Its checks compare page counts with differences in bytes.
 - Its local declarations, split over two lines, became
   "local x= /path", which aborts the script under set -e.
 - It calls cleanup_hugetlb_memory() without a cgroup, so the cleanup
   waits for nothing.

Fix all four and stop skipping the test. Each cgroup is now charged
exactly 3 and 5 huge pages, and the write in the second cgroup leaves
the usage of the first one unchanged.

Fixes: 29750f71a9b4 ("hugetlb_cgroup: add hugetlb_cgroup reservation tests")
Fixes: 404c04e010da ("selftests/mm: fix hugetlb pathname construction in charge_reserved_hugetlb.sh")
Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 .../selftests/mm/charge_reserved_hugetlb.sh        | 59 +++++++++-------------
 1 file changed, 25 insertions(+), 34 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index e43b7bc1ad1b..ca84c353e28f 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -283,14 +283,16 @@ function write_hugetlbfs_and_get_usage() {
 
 function cleanup_hugetlb_memory() {
   set +e
-  local cgroup="$1"
+  local cgroup
   if [[ "$(pgrep -f write_to_hugetlbfs)" != "" ]]; then
     echo killing write_to_hugetlbfs
     killall -2 write_to_hugetlbfs
     while pgrep -f write_to_hugetlbfs > /dev/null; do
       sleep 0.1
     done
-    wait_for_hugetlb_memory_to_get_depleted $cgroup
+    for cgroup in "$@"; do
+      wait_for_hugetlb_memory_to_get_depleted $cgroup
+    done
   fi
   set -e
 
@@ -345,17 +347,17 @@ function run_test() {
 }
 
 function run_multiple_cgroup_test() {
-  local size1="$1"
+  local size1=$(($1 * ${MB} * 1024 * 1024))
   local populate1="$2"
   local write1="$3"
-  local cgroup_limit1="$4"
-  local reservation_limit1="$5"
+  local cgroup_limit1=$(($4 * ${MB} * 1024 * 1024))
+  local reservation_limit1=$(($5 * ${MB} * 1024 * 1024))
 
-  local size2="$6"
+  local size2=$(($6 * ${MB} * 1024 * 1024))
   local populate2="$7"
   local write2="$8"
-  local cgroup_limit2="$9"
-  local reservation_limit2="${10}"
+  local cgroup_limit2=$(($9 * ${MB} * 1024 * 1024))
+  local reservation_limit2=$((${10} * ${MB} * 1024 * 1024))
 
   local nr_hugepages="${11}"
   local method="${12}"
@@ -392,14 +394,12 @@ function run_multiple_cgroup_test() {
   reservation_failed1=$reservation_failed
   oom_killed1=$oom_killed
 
-  local cgroup1_hugetlb_usage=\
-	  $cgroup_path/hugetlb_cgroup_test1/hugetlb.${MB_DISPLAY}${UNIT}.$fault_usage_file
-  local cgroup1_reservation_usage=\
-	  $cgroup_path/hugetlb_cgroup_test1/hugetlb.${MB_DISPLAY}${UNIT}.$reservation_usage_file
-  local cgroup2_hugetlb_usage=\
-	  $cgroup_path/hugetlb_cgroup_test2/hugetlb.${MB_DISPLAY}${UNIT}.$fault_usage_file
-  local cgroup2_reservation_usage=\
-	  $cgroup_path/hugetlb_cgroup_test2/hugetlb.${MB_DISPLAY}${UNIT}.$reservation_usage_file
+  local prefix1=$cgroup_path/hugetlb_cgroup_test1/hugetlb.${MB_DISPLAY}${UNIT}
+  local prefix2=$cgroup_path/hugetlb_cgroup_test2/hugetlb.${MB_DISPLAY}${UNIT}
+  local cgroup1_hugetlb_usage=$prefix1.$fault_usage_file
+  local cgroup1_reservation_usage=$prefix1.$reservation_usage_file
+  local cgroup2_hugetlb_usage=$prefix2.$fault_usage_file
+  local cgroup2_reservation_usage=$prefix2.$reservation_usage_file
 
   local usage_before_second_write=$(cat $cgroup1_hugetlb_usage)
   local reservation_usage_before_second_write=$(cat $cgroup1_reservation_usage)
@@ -418,7 +418,7 @@ function run_multiple_cgroup_test() {
   expect_equal "$reservation_usage_before_second_write" \
     "$(cat $cgroup1_reservation_usage)" "Reservation usage changed."
 
-  cleanup_hugetlb_memory
+  cleanup_hugetlb_memory "hugetlb_cgroup_test1" "hugetlb_cgroup_test2"
 
   local final_hugetlb=$(cat $cgroup1_hugetlb_usage)
   local final_reservation=$(cat $cgroup1_reservation_usage)
@@ -524,15 +524,6 @@ for populate in "" "-o"; do
 
         cleanup
 
-        # The "multiple cgroups" scenario (run_multiple_cgroup_test) is
-        # multiply broken and has never run in CI: a backslash
-        # line-continuation breaks its local declarations, it passes
-        # reservation sizes in bytes rather than pages (unlike
-        # run_test), and its assertions compare page counts to byte
-        # values. Skip it until properly rewritten; the two scenarios
-        # above are restored by this change.
-        continue
-
         echo
         echo
         echo
@@ -564,10 +555,10 @@ for populate in "" "-o"; do
         echo Memory charged to reservation2=$reserved_difference2
 
         if [[ "$reserve" != "-n" ]] || [[ "$populate" == "-o" ]]; then
-          expect_equal "3" "$reserved_difference1" \
+          expect_equal "$((3 * $MB * 1024 * 1024))" "$reserved_difference1" \
             "Incorrect reservations charged to cgroup 1."
 
-          expect_equal "5" "$reserved_difference2" \
+          expect_equal "$((5 * $MB * 1024 * 1024))" "$reserved_difference2" \
             "Incorrect reservation charged to cgroup 2."
 
         else
@@ -579,10 +570,10 @@ for populate in "" "-o"; do
         fi
 
         if [[ "$populate" == "-o" ]]; then
-          expect_equal "3" "$hugetlb_difference1" \
+          expect_equal "$((3 * $MB * 1024 * 1024))" "$hugetlb_difference1" \
             "Incorrect hugetlb charged to cgroup 1."
 
-          expect_equal "5" "$hugetlb_difference2" \
+          expect_equal "$((5 * $MB * 1024 * 1024))" "$hugetlb_difference2" \
             "Incorrect hugetlb charged to cgroup 2."
 
         else
@@ -609,16 +600,16 @@ for populate in "" "-o"; do
         echo Memory charged to hugtlb2=$hugetlb_difference2
         echo Memory charged to reservation2=$reserved_difference2
 
-        expect_equal "3" "$hugetlb_difference1" \
+        expect_equal "$((3 * $MB * 1024 * 1024))" "$hugetlb_difference1" \
           "Incorrect hugetlb charged to cgroup 1."
 
-        expect_equal "3" "$reserved_difference1" \
+        expect_equal "$((3 * $MB * 1024 * 1024))" "$reserved_difference1" \
           "Incorrect reservation charged to cgroup 1."
 
-        expect_equal "5" "$hugetlb_difference2" \
+        expect_equal "$((5 * $MB * 1024 * 1024))" "$hugetlb_difference2" \
           "Incorrect hugetlb charged to cgroup 2."
 
-        expect_equal "5" "$reserved_difference2" \
+        expect_equal "$((5 * $MB * 1024 * 1024))" "$reserved_difference2" \
           "Incorrected reservation charged to cgroup 2."
         echo 'PASS'
 

-- 
2.56.1


