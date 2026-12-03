Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5681606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 04:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Js8RMM9S
Received: by kanga.kvack.org (Postfix)
	id 5E3416B00EF; Wed,  2 Dec 2026 23:00:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 593FA6B05B1; Wed,  2 Dec 2026 23:00:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 45BE86B05B2; Wed,  2 Dec 2026 23:00:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0BCA26B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:00:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4997F1A0569
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:00:15 +0000 (UTC)
X-FDA: 85501319190.19.905631B
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8650D180010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:00:13 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Js8RMM9S;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796270413;
	b=VM2AAUrIrCb8NFK4vkKfoUQUyF2TaiYoXRXswPCKCk26Wf11Akpovqptx0wOeRu5BaN24x
	PV+wJzcf69BrGmfKjH2E64aN164g8p6ztZ8s7K4BZ5giEIG71IqqnSH6LQ4YzduHdym6AW
	vsJlPqvAt4rTGLLb4PAwWDNxY44ChNI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796270413;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=xCsr1kNUTGEtgs8f6RPspEANwfl+aCSCdNE2NR6lb6M=;
	b=dAyR/m6ANMsnDoMw9RJpl2cByb4vvR2N4GKzT3I1rSN1016InCcov/MnB5KgoL14TGzQeX
	5CvKsul0hisULJequtCkMGz5Hs4/Fgob6Ib7cIMir8LL290MmKhMCBsJJ9gYn/KmmY9LDs
	aKEB62LBDyZoCdwgBR/W05h0UfVejtQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Js8RMM9S;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f0640cb381so8459725ad.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 20:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796270412; x=1796875212; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCsr1kNUTGEtgs8f6RPspEANwfl+aCSCdNE2NR6lb6M=;
        b=Js8RMM9S6N/52PoS2INi28ITiNrSPUX734zXayo+AuPzMNs2LnKgzM95QY24tn5ps9
         +/eNERJoSy3YXyy7VOozI9Te4pUy+hJLnkQNHQWEHLxFeaY57z2gOXnyAyggz/oGMhCg
         ByjvkJUB7wlJO9/kxWEbOF4s56rBdityAkwuTGJCUZqA968vEH2Js+DfXADk0lzjg3DJ
         BQxovBd5SQvKBh94DU9LolanUcv7jj1W1itmLMg9peeXDA5K1ZQrQ4jJAylDkdFPbD/P
         72m6En9OY06W44LUgJ9nzNU/VLLbFtissRHbiChs84+raXlyqwzbzUY09D1HC1W9JcTF
         IaIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270412; x=1796875212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCsr1kNUTGEtgs8f6RPspEANwfl+aCSCdNE2NR6lb6M=;
        b=yXqavzJWf5WyPd4gQivMMMT6d4efiza+wAlQK2yjZSVL779kCvnqL3qpn+2imw0hrO
         ILL/82AnWVsZeri6LnP6Ky3pR7BoXFE7Xo3phtwNdtazj45BeaQNc/p9f+/luDUS+Ddv
         3ItQOmcrtLTyV3c1BilumdgilNxiNtTqEI1hvHKtigG4nFeSCCff3wWayT1YT/yGVc/7
         M3SuSTr0mJ2ygYevNuNnrxc7xL2RFJNp2uatgDdAwWB2fwhTj8oAbVIZXQB1BSVht8qa
         C5KuW8AgIBV1gGxLo8Cnz/AW9a1zn3oM+43ODNc06IzdhuoSfayPr9iFGcBS2KrHojlH
         fybA==
X-Forwarded-Encrypted: i=1; AL+hErErn1wwmYWMWx4PP3Y3NUq/KG4pg+5/aWn5hfyfW7hkmbQPMxmWlXZTLsMIH3P5MggqRJDnYFekLg==@kvack.org
X-Gm-Message-State: APuU4Z9VLJwY/HGK2I/oWsyevg6lgdKDWD8o0EKfxQjhyo3gBKrrR1iw
	SQx9JemAuS3c2EuHdpJ2iFCwsi6wYSIoQjyqcxK7zembk9OFTri0743f
X-Gm-Gg: AZFdTZdCdRewHe9603ACE8qEMQIgFieDWinirHGZW+H6I2zldUvQKhEDBfK9iboVRWB
	Zra70rtt6RQkwh1shnPDO3PdC9uTdaI0aTedjUfRGJTc/2IcBWyX+/wZYyHMMWrfVu9EMNZ408i
	XSDNDkwhvQzQukJPoUYukgNrosoShcf5vKy2sY4r0O8Y0kjLsu12J0tf6XVoptyxQzBjPhzCarr
	IPxBKDxAYU8ZfEbp/EimpQdIlrwhwTbxKwRXfbFspb4vDvVzN2PhL5Gh/+9+lrP8lDFL3/uSHZH
	Nx7wlRWT3J+KWd8nlg5XTaH2Qra+dj+QOMaidVE4eNrgvfnymEJJyZ/poFvNi+w6cn1/Qv+aDVr
	PgZE+8h3NFqv8SQdLk5Urytuhl8SW7HSms/cumhhEW3nuErlyXljha2x0ruV2yqpH9kJLi6U+u6
	T2crxAXZNZHm5k686WgHfD0MYpkE2sjOPsGWc8SGn/sK07dl0GVA/cC2gChntbvLmFLS5W9kgn0
	/gVd3Wd+1V37Z29zlrIp4NEFwbKJKhl0lGzCAowNh+33PW3m+bEa2V79Ebp4VGZOXxJ5CqXacko
	eybOlfZmIx43k6rXOaTndgBQCl/sqPOgyVZFA21d46H9D1KyWrgi3DOIuCYO1AmQ79tBGqqUBCT
	4D6X4pYmq
X-Received: by 2002:a17:90b:2543:b0:3b4:33a:4cf6 with SMTP id 98e67ed59e1d1-3b5ce28fa6emr1106400a91.4.1796270412225;
        Wed, 02 Dec 2026 20:00:12 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea770asm23649704a12.3.2026.12.02.20.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:00:11 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [PATCH v2] mm/mglru: fix the outdated can_swap field of the aging command
Date: Thu,  3 Dec 2026 12:00:03 +0800
Message-Id: <20261203040003.16978-1-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xhs5ymhjyftme3reebbx564kqrr9by9q
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8650D180010
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796270413-429195
X-HE-Meta: U2FsdGVkX1+yDJl3bwgszgu9i2H6C/9QOhB3IZxFbLpMlqcmlfwcvSrPmC0AzvIv9injoBk4fA9N8q1Wq1GKErRPXM0y4Z+MHymF3Dyhb8f4FeECLl51SPECDojI2muXUS+dLfs9GQaU5ox7io48r+yxhCTfaOGROEPHKxInC0PeqM5b5GPuQ3XjSWQrLYOTse4w8j5DYTNXFkwchn5KqpAYWZsYKp+MGzpD8NEwjCjWGoMZ7KWZ6ceGx8V6xxMV4rSDatLzKj0XJtP0le5fJbroPitJA2fTAUwlIUViKkj18+jcJYtH7lhMKPG4sFca42CGxcoEav0xwvLVX/Utg0dfLDl59QxUbr+7HcjgVq0CDYhN7yk7GELTvwL31qhu6rtMMcJAGTksg3DNIDYhi5PwwZsda04iEAPCWbM7Z1fPJwE2TWwXnYWR5j9WAkvhfMfFS2/pw9qypGKFfUrGCrZ9aTLjyKRsYzmbOyK3aQQ11XDdmOvIJz6IO8QyxhJhQTjNEuSv/FWNZsyzcxQbZddtXab8ClUPM4+TJoDdGNe8oCqY93/iFSkIA/YHNQ3iTOBKdNxEPiuqRX7jWXs5AfxREN9kMW9F7+x4hCOXFKHgsOpDRpQDmB0M5DnEemdKsxBQwK+VBli2F0zlKwul5pRDb7cEDYAbQ9vC5loxSArXhT5yd7T6JNsglT9+BdW7pu2LOw33xfhMFDJ/I9uArc0vZlERcd0zxQvN+ixuK+nQ9xcUhLFjRUCyxwrTauuXqETQrb4Hk4mn4MqYlfZrcdn+fvm1YtJ1nOHRyR+lgg80eRW2nx2F/9Y+7jbzW8wSV+65gTPNdZj8oenr+UAS0wy4F2lO+QtIpNTdhFkwuHlIhudoeAU3mvqvUjzbbbQQaHYGK5YJjZZ77mdHsCr4/usS1sqxQdWq3E/z6nmRMp4RYVd6f/q+Ni81zZrr9sR8RsJNacB4yGRyS1OcpF4
 PhV14K86
 le1Sj3rXhPVjsD4cU2M4FCu79FpcfeADmVbrEHc0rVrIt5hNmbhvkov0Ijczwsuev14YTE2RAdrakeoumtPk/IBEyGXatAFrm0aAXrwG2om4vhks0lO1rstX7FS6XOFLMlF0GkhX7dtojVOL7cDwl+M5NsuR9KU3lQ9sYlXzSY6i3jRmQ1TP80L4GHsY3RCofilD1r1aOE/L+sXpVg18UwmWklnr44UpC3xgBmIoSiVYO7nR7La7cNyFMVCY36sYuatme7R/FNCxb/UoZKB8XAHvjkRH6qhPJ5TKjHHeV82Qgp6+nah76SfDepbT/lWqW4288Q9b5fe6NIGVEOGGHUkO79mj2JLp5YLWPcSuUPsRQafjpLFVA6112JRl5z/QQ/DtFcMxDkD3SO5na85NrDE4PFT7as4mdjATQ8WlPYIrhe1UN9Cjn3gUYh4LAtxpDQomVu2NY5ZVbqb/qcTSSZnKNC4py7BygYC79zO5ywzktOep8ifk3lcVFsChBSLLyFaXjqcU5NhreWvPjqqCms18DLqDB7a2O+v60+lQy1+NFmf/viRcSvdkY9UwqtpnWyIuncY2bgrbzdHA27BieJfFF+saSQfBYWETbAeCw3BzzZ26Z1utG6/c64mAEsNWcr9VEM+KCH3+GPev0jHTEAeMISDmF/g07G2zrjCcB8Mgq6vsUkuSiJwHxQUhh5oX6Mbhnd+nFcLKqPXpqImyxxhTTbYwhwpyiLAqd+8CfUxE92+TKsKXF1/qzC7PfLCAjmJ5k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

The fourth field of the aging command in /sys/kernel/debug/lru_gen is
documented as can_swap, but lru_gen_seq_write() parses it as a
swappiness value, the same as for the eviction command.
Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
anonymous memory only") added "max" to this field, but documented it
only for eviction.

For aging, the value decides which VMAs the page table walk scans: 0
skips anon and shmem VMAs, "max" skips file VMAs other than shmem, and
any value in [1, 200] scans both. Document the field as swappiness.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
v1 -> v2:
 - Reword the subject to make it clear this is a doc fix (Barry)
 - Say "VMAs" instead of "pages" and mention shmem VMAs (Barry)
 - Fix the From/Signed-off-by mismatch (Barry)
 - Drop the test notes (Barry)
v1: https://lore.kernel.org/linux-mm/20261202121419.4026587-1-hanchuanhua@xiaomi.com/

 Documentation/admin-guide/mm/multigen_lru.rst | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index 9cb54b4ff5d9..7c2c6af61fe0 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -122,10 +122,13 @@ the former is the largest and that of the latter is the smallest.
 Users can write the following command to ``lru_gen`` to create a new
 generation ``max_gen_nr+1``:
 
-    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
+    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
 
-``can_swap`` defaults to the swap setting and, if it is set to ``1``,
-it forces the scan of anon pages when swap is off, and vice versa.
+``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
+and the valid range is [0-200, max]. If it is set to ``0``, the page
+table walk skips anon and shmem VMAs; if it is set to ``max``, it skips
+file VMAs other than shmem; otherwise, it scans both. For any nonzero
+value, anon and shmem VMAs are scanned even when swap is off.
 ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
 employs heuristics to reduce the overhead, which is likely to reduce
 the coverage as well.
-- 
2.34.1


