Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54656606A681
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=elG/RgBP
Received: by kanga.kvack.org (Postfix)
	id 5B3A66B0816; Thu, 10 Dec 2026 07:47:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58A866B0817; Thu, 10 Dec 2026 07:47:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C77D6B0818; Thu, 10 Dec 2026 07:47:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E6B4A6B0816
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:47:43 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7D7A71A06B1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:47:43 +0000 (UTC)
X-FDA: 85528050006.08.FEC9CBE
Received: from mta1.migadu.com (out-32.mta1.migadu.com [95.215.58.32])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8372840007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:47:41 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="elG/RgBP";
	spf=pass (imf01.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.32 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796906862;
	b=x5DhbXZ2h2hzLoW2fh/lTsJ9TVOAKp38Eas3XsWfp/JNldrHKNbAX+cBI4DItRdELpxzdN
	oTXijlPG8TCTBRYbiGD3PiFNrYUYflUuvvmIsmh3KtvImcLdZrftk+q+BOueUOUjYSp/Xf
	5bo9+uOWUwuGwXSUSWWqZFr98gAo/ao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796906862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=jrAJVvQ/VTk/zadRDDtjAiAUXV/tIDIGAp7zhF90wjY=;
	b=dOmph8O2lMBjvDbxL93OB7nDS4YylJCeCZi3aILVVJvi7Y4t9JCCtJ1d2XQ0IbNAj9tvX4
	4XxhaovUyP9GD+fbzTmgfukY1ByD94YQi1T98OuVXQe0HDkO/eMtruNsnGiUMwuCNEiWFY
	l79hg5424XgCVNMgoJ6m9Rle318eTyI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="elG/RgBP";
	spf=pass (imf01.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.32 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9JvOdJEE83miWnA0poWdG8Q2v9jEmQ2Yv9HGuPdwTX0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796906859; v=1; x=1797511659;
 b=elG/RgBPtoaarDgTtTb/K5RVn3PPC1oBoOfGx+NN5kN9qFO1p10zTFcafAAtHInjf3smzycB
 Hajxsm3cdwLKIgVCFis4bbVBb12G/ieIR8rYrFTVNoZLY46GilTWv8XJD+uDa7TRO8uynTSVXiZ
 9smfuYleY04FHspvOuHvuNKE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 82c7944b8b2608cd;
	Thu, 10 Dec 2026 12:47:39 +0000
X-Mizu-Trace-ID: 82c7944b8b2608cd
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org
Cc: cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH slab/for-next 0/2] mm/slab: fix and simplify SLAB_MAY_ACCOUNT for kmalloc caches
Date: Thu, 10 Dec 2026 12:47:04 +0000
Message-ID: <20261210124722.154275-1-hao.li@linux.dev>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8372840007
X-Rspam-User:
X-Stat-Signature: xzaiqttubkkyf9gcd1akwxikt3h4wx4a
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796906861-455775
X-HE-Meta: U2FsdGVkX1+yKm2BQUm/kCqWAGU4RsI0kUpCfEHfdaz/sRaYg1yD0PYuG7nt+m9maMfywbIrbZO7Pi9rcqJCDLGVt+HaDZrlRaaFMlxD+PH0xbnVwEpf24N0zIg32UBYh3s1nWUv16c+ITQSNlToSBnNtp+Wioyb6G7cuapiowzI5CPMwHAaFspfdkIMWLG537ZTobXzzirQ8ETQCw/3qaKSpYXg3c0jYZLqAFUoZAuXHhRW9oHAz7ezzUFh9GZh91SeXlG/EyAkbVTrKbMt7AbxEL9BKokSwKx02HGdUXJgiAd+CplO8iWPogwt29ylLWIIzXV9w504MaCxelf6VcMdItmQdJvS3xaIYWT3NZKWGxzIkEEkv73d9FYaIgvxgmPvrAvsbrmvNbw560471p4Jb2CE9ZI91F4XTHzoT34UCEOqNduopfTGWdlxek2agfy+/Vc+QuXinR9bRYMsxVtyX4/Mzp9ym1pKFZeD+RiAfAXsy0SwnDPNZILJIIJ9cbN98Y1QieEQMEnS6CyHyVKIaWV6IdSTSQcNejsdxxcoC7cn0XSZOUYfT50r/ppvRQ8xhGhaiDi74CVVULurv4qvoWw7q1VS7qpWy/FJdJgc69U/JtP/i5Rkssjt/V7Jnj/66bpK2RKB9sU4LIm6/vnTP/6gpcPDhXCWW/CnQ3mbWaFscUGm6ZEYtmUL+rc6LqoOE61hjuhPdTGn3xMn6XxTRxqQi0GJpg3rKWeC858RQFh1lCrfBkN+4y91gAa8W/4kaBBHI7IjaLS0ZvInPsnzccwh2pD0y11W6RuItu/DMm11qaZ20L+jr7hK7rQCrkVIICSetwx/+o6aFmKZFZzYtF9JVoRmYg5q7splymrOsSyCKdF8kjjPavgcJkwy5XZ+Mt6U1YuamBj9wwkzCxFvi+6ZDHQ9kpHQ3pPWKVq6btpvqcuHD9rDpOaPJzX/xBsoCgtEF82ag/VUHx+
 v1jPDo8G
 qgXKiuGFkD19PEbJQnSNd/MkjyVpqXIw/iMesq1FNM//Ui2SxsmW3DIWpbZgYkDA0muIa99GEfahCeyUDlDcMa67Rlw/6PkMRO03XvglQipqPb4sUQs35yTy87wxvYMoNL86DwKI/bI0sGtkhbteCSQq61KS8SbBcm0rGTSgNC3yfnlJOSrharCX9YE19KUKswKSMSOXx+JiUqCSJ8z67mSbiCSpW2dKkqH9qDS4WeNin5/mBYJEMI6jp6XX36MyXuSZX0F8tq5ru4c/PUs/UsIeUGcW8TGcYJGJJauX9hUrAigfobx1BTtC0zDzvRtFAMNN604hSnYFs0G1DyxNz76bJwCPCIeNPGCmuzOAnyKgOE9Ls/KE6z2+kGwFASd41m3chwLB6vn5gjUcbebMyacfFSfAT9h0l1OfYJDL04vgQmIxhWl1+aj9nGJBSIsx70dNO+NTqOtRoOrM3VqC3NGyIAwNil3iwVFFHf3N9/+VRxiQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When slab_tiny is enabled, SLAB_MAY_ACCOUNT is also set for
KMALLOC_PARTITION_START+1..15. This is unnecessary because allocations
with __GFP_ACCOUNT will never reach them. Patch 1 fixes this issue.

However, this makes the "if" condition quite complex, so patch 2
simplifies it on top of that.

Hao Li (2):
  mm/slab: don't set SLAB_MAY_ACCOUNT for kmalloc cache copies
  mm/slab: simplify conditional logic in new_kmalloc_cache

 mm/slab_common.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

-- 
2.56.1


