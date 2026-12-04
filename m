Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA221606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHFksX7E
Received: by kanga.kvack.org (Postfix)
	id 8658E6B05B7; Fri,  4 Dec 2026 12:32:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 816EF6B05B8; Fri,  4 Dec 2026 12:32:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7537B6B05B9; Fri,  4 Dec 2026 12:32:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 45EB66B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:32:42 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A43341C3CE5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:41 +0000 (UTC)
X-FDA: 85506995322.10.7226956
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	by imf27.hostedemail.com (Postfix) with ESMTP id A67344000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:39 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eHFksX7E;
	spf=pass (imf27.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405559;
	b=PikOImL+/BjIZ1LnJoc4+wM+Rzl5x80GeSEaBlzvCM5GxWpceWCpAZ8d3hjWlj5FmC0VcU
	F0LP6F53GbfMH2I14oGc9FVFxLGmlMM7t3HD2TSP/383FYezWxFDCOBA8PM2JIXZjqmsTm
	jWepE+YTz3ATisgFwjXfhdaBJmYe0aE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/TyiC50bj0ooGKewI/YKEN4F6sVr3G4rqoQOt6YU2Dc=;
	b=1FPhbtbyooOixJqAP5iYAugu2IeX8gUWZxmTcOUJdC7C5hzQgrZY96/qfx/lkCZSWdMzrr
	y6O1YnhKTCC1r/W5IccUy0ZJDcDdAhbIp5fAXbHuRVyVNsVDCbTwkAoIPDzfhysXSaz189
	gXJ7rXQ4zM3aYtx847X5mT2C7Z1N9Nc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eHFksX7E;
	spf=pass (imf27.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso644829a91.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405559; x=1797010359; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TyiC50bj0ooGKewI/YKEN4F6sVr3G4rqoQOt6YU2Dc=;
        b=eHFksX7ECzJ9SroOBIMByELQtmKDArpj+smGXVZfRdoObyHmNFbOUx59Y/gI6FSTaJ
         6CufXqGukKQy32e32CE2AcJ5N1GE/mUiAWKApHLkWBFt8Nfy3tVggSmQqWLgREK00JBy
         KzuF4qDQ6dVlffGvmoqpmUt4Qtfi2MKVGsIZQwxs7tyuZLTYRHMThbzMBbdr0A3xVXGc
         31WIXazzpFI917JHIGpJfSv/H7rGnAEW1i973ev9vlduZIFhAAUCCply7fLkZ+jUzLc+
         RNFiiAECt6nXll+TWcNY2EM1OGZHH+VAzTIFXuQAxOVjzaU+DbRMS9QX40ZzBWld/IIc
         kzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405559; x=1797010359;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/TyiC50bj0ooGKewI/YKEN4F6sVr3G4rqoQOt6YU2Dc=;
        b=LBt7Pqkxx+fRsXXg8UjtH71qJ22Ck90Xg0oZxfEy9AGfxuI8dbqb5kX0jBOfUxaMQi
         RNFfv5G2QebmTiYyeJ8rxLC8GMfFAOp6buKPcBBnLYqU9zu+eEwXotAN1ufP3cVE84+J
         RBN8VZ3vKKiuJdCmDaJU8qXDhK66AnVC6aHr6axC06kuRNhrMlN2wx4FKuf5IEb+kIFe
         dhhSO9S4B77JcqxU79fGeGhuNbCDjZFksT1F1b8xLYwPXFrafi2xuh00guxkFUoH5Tnh
         0um0EEb7p9+ztVL7qsMFhTYzTRXVTFcoO1FO8sW6ihpCk1scLEvAIjtJJ0lsLWsLGC+z
         J5rQ==
X-Forwarded-Encrypted: i=1; AL+hErHpD5+18O2Inu6ghewRi7KecPfcfV7qzEH0uuMrlucHA2P/mv0O8eXPjxn7sxIu//CQQ9BehJKI5w==@kvack.org
X-Gm-Message-State: AB4q+uHWJCM8xSEW59XqI2o+PAYDTIWmLjo52clfxRtXRAc4PYKsstb3
	rsJlJmwS7NBQmIHfF7RFtWKUSi4Vmdzd7wEIGxLvh6XuknnG+LDZZc2t
X-Gm-Gg: AZFdTZf7w1mLedUC9n6xuRzklX29Hz3EKte+LbKrROI6qchr9scyueYoEHwDssJshpg
	nuuvFOYSG0xFaUdefnCt9JebFPT9hxos4KGAwEFB/eiVfc7yEyildBGKQsxsJtC8Wc8w0vk2EXf
	ZF87ms1q/OmOp5badk5aMf0LrGL53zyHuQbDFFsce++mglqnfDu2Qt5dOmLmpG2eNkjLCWJykU6
	RUl52VuHqa5EXB1OQhB5U+gmnIrpE0Y1UWqKN1XCBq8WUdk37+ZomI3igxw1kS7XG0koVPlIJLe
	57cpxB8l3CZY/LmTsvB7qKCpq3wk7nJLJywxv+1I3eAiVQs3SllrcLktPEobFF2LskXlDDDIu5/
	vKI5umna531O8AVdmvTijXuj6YET4C8KInlZKtBS27nK8j9w5nv/WOGx69qOd20b59w/oWH09as
	GY5CThC28/R2wwJAi3eGryJE9+yn0nXPKlbIkCKMeLjPBq0YU/jEA3+q8DfzNrtC31cVAjgvIe+
	kiRCV+hZaWgonSZV+cE9Z79tLkmiWS9cYG3qNor4LtB3SxMSHI8QpKPparWAUrlZZzJc1p2Sscd
	w7SQmOVEvfBtGkBslrdXY1ezuXpyBYMIzCj5sg==
X-Received: by 2002:a17:90b:280a:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b5e0649312mr2356472a91.17.1796405558509;
        Fri, 04 Dec 2026 09:32:38 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:38 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:31:59 +0800
Subject: [PATCH 3/4] selftests/mm: restore hidden hugetlb reservation
 scenarios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-3-e88105afc12a@gmail.com>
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
X-Stat-Signature: 7o3x1t16it5g5to7xo9e5x586ame1um1
X-Rspam-User:
X-Rspamd-Queue-Id: A67344000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796405559-479963
X-HE-Meta: U2FsdGVkX1+Z8ndECKgf0on4jTbIjOUsHA5WTNHQS3Eub4jf9uYacIqzd0DUUJPJVk3Sh9JKaXSHQ/PGSOH6Wg53W5m9fnBD2HCa9DJT5J2WySOw1RcshcwJBUcu5JeIVDYHZUa7ybYZ8NgTmn5sAJqGT95rvawQS5Q6swSYsC9t5nyUBaJW+Ur55SkSHSCK4gWqP8+D9MVKKBYqI/mSRZpZAkcmFSLsecD4x9h7TuJHdLpTIiDVDQ6HGEcrz1S7tw8/+lNNmd5NwpgLWILlFzSpGRyFa8FW4k8xiQgGfi4kDnGErlkiUJ1v+7X7/ljNEMHEbm//TkI7Ag0sp9D9OcHYm5gBm9SGZD6E8OD2wGfhCg3gowNvhR5FJkI35PqP9UmY8Wgv2qDYkyhYwifOCx0VDZ6GH7i/RkcMM8aKQ5GL9e6u7ooRwkalVfmx+Six0CX40jvawa7Hx23YoUzQfdGoKsMHCPvwJ5rD90BzsqJBospHYyWP3DRj+zKkB7tD8yhb7ZKKkezOTbSFHn280PGu7q2Dvr/igJ5ToQvuHjjkH6dmxwA81mPygBlQWD1P9YNOnb+6a1OaMX6eAs0Jx5x8RerxzGybv2UNw2376fdmCrBwtCY76v955bbORfAvmeoRhYrWo/GwwqDXeBflN5o9NfDxyk5KJ4K2bcYtdFIe1RDzClnTwnXSGZMgNA3OQ7ia0ZaaMPEDL21XJmAksUT4mPFULPGD75/5fusvuLbe8FJ+3y6lD7qtoyUfpfP+3NcdmAFV0KmbYPZjKuzOfikoWkGGApSGipqncKye+cUCSk7I80ORmLm3pMKz281pz9MrI/QLBKINe0PRJ/ts09BfjQYDnxeL1qDzU8sbBXrVUYh3Cp8u0UTkGqVVJx04a3mdGFEpMBTxwK7KR1+1rVt5ejLGmD3oxHNYdBnGyw73W05ZtEkXMFhX1ApvlAZUbExLOB1hidf1tTKBjCl
 OxLILTGn
 KctNgP9NySaSIsALbiwBBFcnRhjkE1vxJuWJL+v7mGm7OW9t0jCidyMlyfFFdixsMpmDOY1PzBcyIBE7uvDhDoUNnJ8U1lcmd17aemSZnkDgsdxFJvpVNxQcaAWemDkuvGssiuU4ANoGNXmCf/CY5R4Bs2f597vlzZJuicwm/ftWnhb0zjn2x4OZSjyQU8yGODzN/OD9Y7f94i3EO1Wq+z0+oG40cQumB4JsI+pZhb7GU8zn3FkAdJWfQT+kthDZRtMQAqPYoIis9OQjxqq30ymbJ14ntnBLT/yS+wmdOKIq5qUqm1AE2OGPUwbeDrFEqY44gNQwqZ0HFoTVlftHqITTrXx28MnQLAqTyBAtovskfTYWVf8l4GTsyRzlZmnE5YqxLJ1AjXawHTglwKxawPhgg6D5Q7RzsPku6PYUJciv4LtXAaoEOtXNagAAYSNYhXtGy0A84g9HR27PwBjLAjYjwkN02J2GeYy0NlctrB8eccooFXAh8PvlnW1HGFJnDJnn9j7HmDIOAjna78J+d3cyyZ/Aj8zAbS83pz5CcVWUWyrRl5V6j1yNuaZB7jpd1/g7qllOIFbU2Ay+hZf6dMz0ffCVrvRXuVW2k4QVLrlD1v7BlFFcwEklDxdduo+WNU8W0Qu2N5/08F60=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Song Hu <husong@kylinos.cn>

A stray 'continue' in the main loop of charge_reserved_hugetlb.sh made
the "more than reservation", "more than cgroup limit", and "multiple
cgroups" scenarios unreachable, so they never ran.

Remove it so the first two run again. The third,
run_multiple_cgroup_test(), is separately broken -- a backslash
line-continuation breaks its local declarations and its hugetlb
reservation accounting does not charge as expected -- and has never run
in CI; skip it explicitly with a comment until fixed. Also correct two
`[[ "$method" == 2"" ]]` typos (harmless empty-string concatenation)
to plain `2`.

Signed-off-by: Song Hu <husong@kylinos.cn>
Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 92d6a66e6a84..e43b7bc1ad1b 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -450,11 +450,11 @@ for populate in "" "-o"; do
         fi
 
         # Skip populated shmem tests. Doesn't seem to be supported.
-        if [[ "$method" == 2"" ]] && [[ "$populate" == "-o" ]]; then
+        if [[ "$method" == 2 ]] && [[ "$populate" == "-o" ]]; then
           continue
         fi
 
-        if [[ "$method" == 2"" ]] && [[ "$reserve" == "-n" ]]; then
+        if [[ "$method" == 2 ]] && [[ "$reserve" == "-n" ]]; then
           continue
         fi
 
@@ -507,7 +507,6 @@ for populate in "" "-o"; do
         echo 'PASS'
 
         cleanup
-        continue
         echo
         echo
         echo
@@ -525,6 +524,15 @@ for populate in "" "-o"; do
 
         cleanup
 
+        # The "multiple cgroups" scenario (run_multiple_cgroup_test) is
+        # multiply broken and has never run in CI: a backslash
+        # line-continuation breaks its local declarations, it passes
+        # reservation sizes in bytes rather than pages (unlike
+        # run_test), and its assertions compare page counts to byte
+        # values. Skip it until properly rewritten; the two scenarios
+        # above are restored by this change.
+        continue
+
         echo
         echo
         echo

-- 
2.56.1


