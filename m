Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F198C606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKjb3p10
Received: by kanga.kvack.org (Postfix)
	id 1BCAD6B05B2; Sun, 13 Dec 2026 05:50:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 193736B05B3; Sun, 13 Dec 2026 05:50:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A8D66B05B4; Sun, 13 Dec 2026 05:50:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DA0786B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:50:40 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D307F140D9F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:50:38 +0000 (UTC)
X-FDA: 85538641356.06.5651675
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	by imf23.hostedemail.com (Postfix) with ESMTP id F121A14000B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:50:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hKjb3p10;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797159037;
	b=uOJn8titw3HO4ZexMvSA9yi+TliTIUS3VlEMpol9GC9rHynXh12eL6qglNOCdM3P/g1M1l
	1PVb49J2O/ejctLXS9Pfv6kKI5ckH8pfY1dpUunKBFd/MYpmfD/C6+E7f7o9R/m7FBPIfm
	TGVOAbsgYSOniMRsDZ9LGqrMVklIMGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797159037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ny1KoLWfngdABzaSRO6lOXdMInARs1w2YVowzN8rvYU=;
	b=VWrIaiFtAR5MpjVYfnG3fvlsWRb9M46c2Z5b4m0KaFOALGuLVtwIpjt4/hlwEb6eivrcKq
	ieL1sLoU796x9NBihbVgcSBsfSnC3KsGkrpK9d7TEqztMLXutGbZxEmse9L1odbG+Cs35N
	RPes50M3ug/6wG05bOBIQl3wd3djrKA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hKjb3p10;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so121676a12.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159036; x=1797763836; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ny1KoLWfngdABzaSRO6lOXdMInARs1w2YVowzN8rvYU=;
        b=hKjb3p10tNq/6Mv7YdsoNo84Ii57bEE4lrzlvvmxXIeiW76cCMkolrPVU/tHNm0GgP
         huQPuM+zrdNoqqu8db0TR21djJTAnEIirgOB6omKDPC+WpKkth/5Nm6kbuYCrciUmRsb
         eRNQrD3T4jlmchEJdmZ81L2Bi8qP7SLm20SfXE6YaO0RyASuFKwwoG08pf629IlkPdOX
         WLBSOvtD3NenZJxcEY4tlpb41o/TbmiDhoKAGXl+QaTpmjrDTblZ/exoAsr9a6oT2V56
         y0JDfvUsJ5zpIpIk/RS1O7o4vngpYzBc9GF11f6sr0OYdFZZO2RZ0516yTEZ0nNjr5mU
         GD9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159036; x=1797763836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ny1KoLWfngdABzaSRO6lOXdMInARs1w2YVowzN8rvYU=;
        b=Ov/dqaZHLeNNx8pVQcORlVbl7Afd7i9RHGsu83SRAxUP7Q8XlkLiYYwtv39+OjwClW
         3EyOmv8FmFRgsbRrwuZHWG5OIQXbYXNNo84tM+iWkVDzD7f1nJxBkocE9O/w2Gwdd2Ic
         FqxoNi6IUVcDeHawgOSrHWi4HPPMAZE0i7PGQQI1o/NCQ/xFommXPHqZGsUetJOXWy+7
         okIzlGuqrQKxXwARmI5vaxfd4eaK6n4B8F8UTaOPbXdIqhzCnh0gq/6vU8e/eb+faGSJ
         MaBeK8gPwEB3ZSbCgYtBKqj1qb8nxzSFEXXLEYx3fi3s0IYAkU64iZqPVyYjPXnR/0dJ
         HAzw==
X-Forwarded-Encrypted: i=1; AL+hErGGDI4RL8hRS22/aHaVq0XxoOG+Ln6sRUimhu+UkKFlUmBk8ER186aVM3uJPGwKmF3YiA2q/YqSjw==@kvack.org
X-Gm-Message-State: APuU4Z9EI2m4qMaxBmHlYrhqbInxbKnbGTHYraxwrurDgzKd/Opqp0pC
	eiI6rceflWEJ93mTYiMKY+AKpWT06z/x5JZNn/UnPA9xg+36SUCaGpqH
X-Gm-Gg: AZFdTZfo1vbd3o3HuwZT0idBu4qenDnwtZ3haomFEgeJdc5ty2/xFc8QOAHfYvxEy1G
	KXTwvm4nIwyf7bN/3pL4dvOzSCe/o/3s4YvhweSlYSXIrDno5sCVXxS2d7eXjDgF9abRnWODly/
	LlkeB58UFGK72AajTPq4pW4/SiV2vAIGNvRYjIQ7XQSRfrlPczquUuEJSENHZAX+dkzyqLhdGKb
	uTv/T4ty+5P7o18aBAnR5AIh6fS23Dlb+7mGi0HaGf6IQMPMOMVSQAiOyQC8OeEj0wiH3iBmobZ
	0Z8RAhoNWKG5bc0E3uq+BbOdyKYkqMYqdcfWw/4VI8eSHZrlvmYgvtqA7F3mENogadoId0B2KGH
	CrBHF6CI05t4rwm8khTYWyhV/ERPI2mfM6bYSlxc07BadK1G/728Xexzzj2EiklsEAnY/A8MRmD
	/yMOByel8q7fzTPZ2aiGoU1kcAWCI4tYjiRIc3HTN1IxdKSZuFedKsQGjFWpwNfJRX8v3xrJyZc
	vHg9axfOuFHaF00lxS6BZACle2Js8tAj7IBvS316iCxlwtId+IaOtysbhrK+IAnN0nJAkqzOv6B
	21YK1EnOOMIifTBhs6Pu0qEMrq/4d99OmVzwFkBwhfQkeMlnx+0=
X-Received: by 2002:a05:6a20:e211:b0:40a:5649:4ec5 with SMTP id adf61e73a8af0-422f4c75a8dmr2996308637.57.1797159035637;
        Sun, 13 Dec 2026 02:50:35 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc011e6sm858134a12.30.2026.12.13.02.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:50:35 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Sayali Patil <sayalip@linux.ibm.com>,
	Zi Yan <ziy@nvidia.com>,
	Song Hu <husong@kylinos.cn>,
	Li Wang <li.wang@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/mm: wait only for the signalled writers in charge_reserved_hugetlb.sh
Date: Sun, 13 Dec 2026 18:50:29 +0800
Message-ID: <20261213105029.4146866-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: nxwzqnyn7wiubm4wmpaqdg63bprqyk15
X-Rspamd-Queue-Id: F121A14000B
X-HE-Tag: 1797159036-86885
X-HE-Meta: U2FsdGVkX1+hxpwBIeqfDyUAOY7GGXkRM42qi8J6lwmaAG8IvUyyHqMwqKggZ2AeVtkluSoJM1rb7HWrXSPW1xcthsWF418qJyK9vQus16irbwOVmC0gLguwDx+8SBxKSi2e/J5I6qilVhmbwrG9+Bsu6BvModHuxb2cB/2VeSsZs6kBnub8YHTIMIoHP6RBmatgLrcvnTsDxXugH5JOP9wGTrS6BvV9df7yaEivkIGgL+cj0ksDCA/Hqw7OwTnNeAozMJPpi6CuwZBjlvHHEKAO0xMJE2pjk+ryt7x5SWa+E0Hpz5bqSBhN2tlu9gwxXnOmFDoKl/Mk1Uf7x2jReC1/+d7+MiYzuRLBGTDxk54lbJ8kCCqSVy8ZkgZReuKEZJ1Reyz+nTVhuqCFye+Nx55X4w3Jt1X0UdSDmR35jVvsCCooNB1YNb6NOIp11Pi+h3OjTyECNHDGhvjPzCQjgMvlN1mItg3u6xYcjJcm+a1fwVV40LB8cF6HZeifBaFC+bjanuuoegPb+pZzkyFIaL5VzyRfET4a06jLUesUEKdj3PEM3E8elRYQFUKm+K/AhFY6dZoHoJ3vDV2u2JSLwRMg/OWUFH56EdLgiL8iCxRN4gYRZjJNUJjHdGEQfs/lB76pGPHPleRqlG16QAxEKA7AYVSfaHa5/L0L4Con5Z9J5avBtjF0PMPSoGcmJmkK3wu5nUfsHuGVDkysPtgEdcqciVpjol+Pe7GjABrQUv4VLInU5Z8mAL3NOX3hWuIgo6MsipG+6aBfjZCEBtCHInZhTUq9RZAbCyPaG7BhF0mcr1Y1qF6apmjA97p6dCc3A2qByIBWx7/57E1QoLURlum+5+Aq4bgyMiRsfyyWuxIRfAGk4ZU3WfOnM9ofrdawLQLM4fOzG6mx7gUXmKBvdB87hKTXnrtAIizPw7obuKOsY2bR9RPQaWXwhC4EQUUje2KWpIMd7o9epOJ12cO
 w/alUDDA
 mHuvWaJc8HNdCJ8d5QtJTcuqwFDAH9mayb93zz5+B7B5F9iKeP2mX8V9WTMLbZs9c6uRShPU614Z+bnsZFOsRXRGuEz9CERIjX7m7bu2HVgCxP7VvN6UInM1OERCuxFFdikNWie7sZv9wpvWzt8ztJLPnH9/AfpS+5vml3jXgF4WX8L7U1LwOucMyIgzMWdcV2oq1McevX0AuHpvr/6yRhMXK1Sy+JRZaQca2esMUqL9Qc4tbrj9Wn7Fg5VQ5LeNYz6jM9BSsGb4P8qUQfZmHqOEMbmyWICweuPiVpiXZVgafxx1TWLvUguWEg2wUeleFJ1fz59hF8nNUXdrErpuH3b1SI2aW1LrcjlxCHMs3ONfO/cbm02UstZUcovk4hdjR2IyOXRzgmfkFXShKlUqtXrvF3h64b6xG9OLgXiyLpM/RwfplfNjc/pCLmU1ZdP2xUSPqdEuYK5+XM6l5070ehUOicddl4bnkLWRRpHUWaS2SK4DRJBMgGB+UtJ8nG3kEfBHKt9komyCszx84c9KtDyTnOmgJ7kfyvSD7LH3Rj+fR+NAA3ZuNYc2Hl/3WCkElW0WizG0KefyscyBLj7P2g+ksmMtKv3LPGsXGaFG/eJ4dofYZlWzA+8KB2QHhQmef8t9CpSdDTPQGIEy/wWnuGirni4aaelNpYPuwjRM5bPzfADpKb/WXvxi5MLukS0q4ngxIKgZioexzRAh6oktqHa90CzhsxScc6987UTSGz6p/ganUUV/h84WbmgdLFpBAUxw1FOQdp4hgOaRwyWVCP7TXSrs6IDfsZdRh994odPmGKwpga7AMA67IPg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pgrep -f matches any command line that contains "write_to_hugetlbfs",
so cleanup_hugetlb_memory() now waits forever while, say,
"less write_to_hugetlbfs.c" is running.  killall --wait only waited for
the processes it had signalled.

pgrep -f also stops matching a writer as soon as exit_mm() has cleared
its mm, before the writer has closed its files in /mnt/huge, so the
following umount can race with the exiting writer.

Take the writer pids with pidof once, signal them and poll them with
kill -0 every 0.1 seconds, like killall --wait does once a second.
killall is no longer used, so check for pidof instead.

Found and tested with the help of an AI coding assistant.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com?part=2
Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
Andrew, this fixes "selftests/mm: don't use killall --wait in
charge_reserved_hugetlb.sh" in mm-new; please fold it in, or keep it
separate if you prefer.

Tested in a QEMU x86_64 guest on mm-new 1bfff9916632e:

 - With a process whose command line contains write_to_hugetlbfs
   running, the current cleanup loop was still waiting after 10 s;
   with this patch it returns in under a second.
 - The exit_mm() window is real: polling /proc/<pid>/cmdline, all 40
   SIGINTed writers had an empty cmdline while still holding their
   files open, for up to ~230 us with 5 huge pages.  I could not turn
   it into an actual umount -EBUSY, though, even with the writer
   starved on a busy CPU.
 - charge_reserved_hugetlb.sh still passes with cgroup v1 and v2
   (84 PASS), in about 62 s as before.

 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index ca84c353e28fe..913bf02e81027 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -11,8 +11,8 @@ if [[ $(id -u) -ne 0 ]]; then
   exit $ksft_skip
 fi
 
-if ! command -v killall >/dev/null 2>&1; then
-  echo "killall not available. Skipping..."
+if ! command -v pidof >/dev/null 2>&1; then
+  echo "pidof not available. Skipping..."
   exit $ksft_skip
 fi
 
@@ -284,10 +284,11 @@ function write_hugetlbfs_and_get_usage() {
 function cleanup_hugetlb_memory() {
   set +e
   local cgroup
-  if [[ "$(pgrep -f write_to_hugetlbfs)" != "" ]]; then
+  local pids=$(pidof write_to_hugetlbfs)
+  if [[ "$pids" != "" ]]; then
     echo killing write_to_hugetlbfs
-    killall -2 write_to_hugetlbfs
-    while pgrep -f write_to_hugetlbfs > /dev/null; do
+    kill -2 $pids
+    while kill -0 $pids 2> /dev/null; do
       sleep 0.1
     done
     for cgroup in "$@"; do
-- 
2.56.1


