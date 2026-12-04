Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF0BF606A33D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5qNKOTi
Received: by kanga.kvack.org (Postfix)
	id 928D56B05B4; Fri,  4 Dec 2026 12:32:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D9356B05B7; Fri,  4 Dec 2026 12:32:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 816C86B05B8; Fri,  4 Dec 2026 12:32:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 503466B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:32:39 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B2FC01404EE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:38 +0000 (UTC)
X-FDA: 85506995196.12.D614BE5
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	by imf04.hostedemail.com (Postfix) with ESMTP id A72E040008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:36 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o5qNKOTi;
	spf=pass (imf04.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405556;
	b=av9+e/tHtJ75+MspdRe4devhIDCqpudCykIqJd+fCCb/SvqFQLjw1Zp95MHDMIQMn3uc7e
	tyoo9hVo75KkXJeDLFNZw78bWWwplGTZ9uKd0PKOLqNa+ddk5togIMefGPoPfZuC7IGsRx
	k6+tH/agHPHzUuQkKLnv4ShkYL5sRq4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405556;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0cAylOfFlOkDWPWfpP0t+Ot9lyeJcKLyPIbIkklZ4as=;
	b=PvyInf90n8kiBO7T/Af87nbpSlKBaEwMi+K+dT7Clq1NEKFUPTTSj3wZ0qQIqb9BAjzBNx
	Xi03DP7JOIsnYwMLS1Tep7wsedIRK5tRrAaZTGPyRLbCCihvlTbZh+1Q5dCwFKKgL8/gV2
	6qLUVjkJ+gWqNmSA5HKR5bGI+9PmZvM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o5qNKOTi;
	spf=pass (imf04.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1340447a91.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405555; x=1797010355; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0cAylOfFlOkDWPWfpP0t+Ot9lyeJcKLyPIbIkklZ4as=;
        b=o5qNKOTiPvYOoZQ8ssvZy1bLh1mHPVJFFR6xQleZ6iy92HD1JOfRQYKjU7RY/B8N5h
         yMomMyYEm9bzs1UvZyV2XPtvb/FlN2li9eJLm7gTzAnnOlkldt7Ujc0ChT6qZecCSWiC
         CfTgZLpQ0YhmP+hcZa1i51BNFLm5+7bqA4LSKkM+glcuac5yNIt13A8xrRpFfVk3M1pM
         tOJAQn3EcvvyW3L23hdubH5B374rdl0TaxF+o4ArTWbhgpgEz3R/xv6oVo45kcWXfwz7
         uzxFrJ9qOACB54WlhG8kapw19ZPA1QmQCHCYKJ+ryVrFPsfJwDscKCJJh8AsDk5vPyo9
         oIwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405555; x=1797010355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0cAylOfFlOkDWPWfpP0t+Ot9lyeJcKLyPIbIkklZ4as=;
        b=YtgAQ8b2FRvr453wIDLYpCCNoWF5utawRlp6ASOQ39IWiG2EM7JqUTkWZi0zXN28xO
         vFsNS8rWlMi6ZzHCmAHVf5skaGXvFCwYRTkhvq0uH6rPQzUw1o9Rl59YYYAJgIGt/upZ
         URa13BlDXd5tGn6Kfz2k6o3wErNu1g1Cm0rudRm1ahyrm+UyhxjjNkNjvvZ+yqItNaef
         ZXkDFUJtiC4cvZqQ8nwwSggyAzpzfLXZ8VjRliaovlg5Mt50WneQls9si8w1IaEvU6kq
         GLM2D36qLMb/Bz/un3Hh+U+lnAs+uU4NcXLpbP6/P84eZaAt3rSOH3Ue3qyjbjW5h9h9
         E4uA==
X-Forwarded-Encrypted: i=1; AL+hErFmxaTnEp+EHwmrwPQzlVq3hmDvOHFz8y66eLqxLWe1Cz1jtHPg2BvoOm9aX4MQ7KZYUZnK27xDuA==@kvack.org
X-Gm-Message-State: AB4q+uH5MNS/Hm8MnLoLHPX926aULOujqWl8JctL7B0oIPdBK4PG/or7
	+P7+DnlFovJrZePzklEenr07JyewRH5mwAfKESioOpRAZHYm76COn/kL
X-Gm-Gg: AZFdTZdewkSR6QDj+n/uG83StU/x0Z2CV+aDyVrJ4uYESHyihXQYv1PRqgk5P6P3qH9
	WoUec/KOgLC15p7Wrjkvdy1lGecY4D9i0ge2QvxuLoRqTZ+Xtb29SEHF4vWuKVfK4YPIHu9mDeg
	pf85XJhG/VRfzjOg07XT9G+gp1UJiqMdKq2IsR+r7KctELNv9totpLXgvr1GniOYSvvaXHbjYzj
	LF1oteBrxqReK/eQpgolwgyS3b9sBcouS0QBOVTs/E/8gesfB2wZ1P64vleN9nPajt3SPwwTo19
	9EjWiFhLPEYd0wyMqexh2gVJ0bQ0oTaqpdisxhjP489hs0nSF84I4I3bKGJ3ocZnmQEgjedXRr6
	Z/w4ZzU9x1p9sj3BIyEveTpYMI8TuETXyk9rX1HfRPXHMc6imcQT8IyJau+rIDB+scsAgmEj6/z
	tGhI9IEOi9scyi7wFlRHGueMqqF7zPnJ9bgrA8/ASu42toxa5jzgaZ5HT5aDx3ASbmq5fJ3XBEe
	87dMJF3JRMvtqQiWe0n23ai3H/PP2m3o2LRGt3vEnfS8Byr/xjuuEOeZccReP1KZpy4kudcf4Dv
	OFr4DZQBLOLVLaz30Se69Q4sUa/UHjppsEAiig==
X-Received: by 2002:a17:90b:2802:b0:3a8:786a:cfed with SMTP id 98e67ed59e1d1-3b5e0688c99mr1691294a91.37.1796405554382;
        Fri, 04 Dec 2026 09:32:34 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:33 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:31:58 +0800
Subject: [PATCH 2/4] selftests/mm: don't use killall --wait in
 charge_reserved_hugetlb.sh
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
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
X-Stat-Signature: cpfa7ut386bnz6izmpd38xbg7ekoas3m
X-Rspam-User:
X-Rspamd-Queue-Id: A72E040008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796405556-965360
X-HE-Meta: U2FsdGVkX1/PW2QpXyBc5Q6vxRol9JdH6QNU4CfCaMB3e7dgheRTu6iR16GyJApcIXYmBzJaCkt0BzvryQO3915UyxFeXxkkXaW0RDLseL2praTA4rLzgUWBeI0xANjAyr2IuCvBCJm8O+2v0hTGlDpcCqSm7vp6z4JdLegRoNb1BDWIxBaF3Ej/9YNj9ouHv1L6ysXNx2vqjOfMnEfOmcthQQ+tTqrWxS9J+lN8jZhB9cYjV0XVq2o0VWjxhHIAkdPekXQ3/2KoHd3ThRT1akhXq6V+wmpUG9PUrhAbcU3vP/l+mgMV9APTl4FquOH3Hgsn8XDyEiQXFnQ8AyZ/2aIBhGVnDZkZz6yBWyWdfj07tRzSlWMC2aJmKEZQH4SLl9RnUk2BL79W41H7cgYJ3eY+Hkt8aKz6fXE5EkALg2Wt69rXsIrWILt5Us+g709EQF6+SUglaIu2JlUhxoQZ+/muItPzkFP4aEbfvcv+cRR3PaH1pbX0QRIVmy8WieGKCYkAcbgXjsQmzT99GhrMpNATb1G356fOpHZ1XMDEd5y6m2l0LH9h9G3x59FUdQfP1YulFjNpGu5ZnsMsl3SE1wmT9nGFT2MgoxO0ciycmrDQ1XPhDzbg3RvgAwPN9YdToYCs5NwJyp4hcLdokiAwFsJNXilrqZNbScB70b95dl6NzTnimpZ81KnGVaxZc3A3Iq2RlSFzQzXmolanJ/iSSDpjjLwCEEMy9gaVbEO8THSB5qTcgyFqQWAWGGDS4H5sYOSOJMu/48GX21/UzH2vzVPTAhq8mx1OV9xUW88frknt3eFfeu+IWCAcWwkhjPfcpsOK+U2T27lF3zStHNI0cJ5TE29Xmxy0pNW+t1iUi/ohr2VeZgjUw/l2MZaZbhbEcOH/PLqfY7Te7KZa1bamD0f2oOjoo8FwQBsQE0x7hL7PsgzeONlldNdYaEfleZzAOF7Ee9yCLCbZYKkaLKn
 9040gwY4
 gAPV8gCY8tRTDiFqy71X2ypkHQLEm7XTO7LoP8PeR0Ga5v9oMceSnl7sxozPO0VQJOIyc/zHc8YJvCfoYmWjRpMkkKnVBDWYGKFtB+Mi/SeY7rL83A/wW3fCrAfbWyz/bsUqmB5E07yl0t3mSGEZAPqGEbsw9qgz2mQaEIqg62LRUt5z2MwCqB8dzRCJOdDPb5BF6c97xesz3p3gAlhP4q3tfXhTo5LDvKVClTnCEsF8ud/1hg3GIJ85gE+Q7miD1XLcfEvVg6sx/RcBy3xWtt3T9PQ5WOU7t0BNzBjqOidF2YNYGHUHrC5ltyhO2rMeCHoOah63+XussXehCndIIgpQ2YKcTIvobbuy5vJnqsJMWaa0U10UAq8id725Qc/XDIjhteNIGHWLcmpqLJMVKX+D+twwgNmYnDpb+ktKMRoHT+Usz8MdW5pTAlwC97ROwABVEqZwJBUBvDBMiLgSjvpAdGAGaYoItQQukIGkZRv1+cNQLfCV+gHgFnryrw6FaxJIdnG/lzysF87SD2TLFWU3z5o3ErywWuWt8PDAoLyhTXUkXIgu/XB47QAbCwar/ClvQT6uG1iF9i1GHNEvA1OZGRnRMADUzPZ0XkQFetNd8vu8jmsWFbcZALkbOS0aCGo3BL7YdVXabgtyTVlyHsvGnGDEXm5A+TTCmfjrQIVLOjJcJ1pHB85vHAKRbxcG6VPgm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

killall --wait checks only once a second whether the processes are
gone, so each cleanup of a write_to_hugetlbfs process costs about a
second, although it exits right away on SIGINT.

Poll with pgrep every 0.1 seconds instead. With all test cases enabled,
this cuts charge_reserved_hugetlb.sh -cgroup-v2 from 144 to 62 seconds
in a virtme-ng guest.

Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 043cc1b1eb5f..92d6a66e6a84 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -286,7 +286,10 @@ function cleanup_hugetlb_memory() {
   local cgroup="$1"
   if [[ "$(pgrep -f write_to_hugetlbfs)" != "" ]]; then
     echo killing write_to_hugetlbfs
-    killall -2 --wait write_to_hugetlbfs
+    killall -2 write_to_hugetlbfs
+    while pgrep -f write_to_hugetlbfs > /dev/null; do
+      sleep 0.1
+    done
     wait_for_hugetlb_memory_to_get_depleted $cgroup
   fi
   set -e

-- 
2.56.1


