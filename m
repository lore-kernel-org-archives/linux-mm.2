Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29452606A6BD
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPr1kXg7
Received: by kanga.kvack.org (Postfix)
	id EE1B56B05DA; Fri, 18 Dec 2026 14:19:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6AF76B05DB; Fri, 18 Dec 2026 14:19:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C95BD6B05DC; Fri, 18 Dec 2026 14:19:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 762CE6B05DA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:45 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CEE591203C6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:44 +0000 (UTC)
X-FDA: 85558068288.19.46DDA2C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id BA6FA20011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mPr1kXg7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797621582;
	b=LtB/U6TMZ3wmGH/NobNdhczI2V5atc6eWnscFT4ZfP4e3SwCvu++u23d0s0bDVy0KcCws3
	Sl2c6xd9myaK5fVtV14LhKyMsKsMdsfddc0ArCjz7P1J2Zy9IX3aI/SIVjezf9rZWySAaP
	kiJtEnhXIxonpfQsYA3ibyY+YuibQp4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621582;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6tstmUa/KvU4SfWu8b77IptB2st9AJnPkO89LLT0Nmg=;
	b=0AIWp3INXRNiWIQzHtQx/y3Wz8FSvvq0r0tblT5mTqO7oyIOVSTVRQ+PpoBMVGciN68RAz
	mje79AEoGyV1nkDZLv8ml5xBEisZ5aChNB9uG+weYj9H9YuxGyVJ5UL9+9CPiO0RosfBGJ
	o/2z7ziIykh5FYmule3MoqqjgOyxScM=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mPr1kXg7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6033662DEA;
	Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621582;
	b=c4crc7qUg9JA8+aJPUos+7LOaz3TYyi9KqVkVuAPbPmgy+54WndtpiG4CVporCv5bEnH
	 oMLZOwazMz12HoF38axOt9V3VvIo02d/EEGx8o6i/4zR+FQhkhvRulPGLt2ssyATw51kR
	 PpB7LpkvALLzYXzrFbTeNsb/eXQ6ejTJ5l3C+X0JMwC8zp/f1eKTIE3KM5fJT9gKIAVFG
	 0VeSjylUkcoKCO8Pm5PTcIMH5cpGoF9lqpzfkgwyDsPhlirOOt9ZHA5Z0b4ATHJznKrhb
	 7rGIni7zqRgu5mvKFGniQvusdOMW7c5RN8dPdr8H1VazG4TubNT6yM7mjV23FrUV6cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621582;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6tstmUa/KvU4SfWu8b77IptB2st9AJnPkO89LLT0Nmg=;
	b=sz0TcrtB2lMX6oNUooyP54RBG/JWUWXBFgmNR++HJOpogvUGql4v88Cpisx44t1WMhZd
	 6SspijaobgZntQ8fh9ksH7jmbfU6ljtW7Hibq4ywMTC7OmY92mJ5g5/KU6AGJS55wc880
	 JAZWczLfIwYRYJI9Zcpku8Whw1kTSMPozz1VtcIq0UcnpCnzqT7QgnfmDCfezc7a1Neqn
	 qbpf5zMqMUGwPm/Mv3BlWEu1M+H2lZQERZL5rQYkvWpisO9lceL+lI75kUG6nAlinkSl1
	 MFxbmDhLy06iGqA6JEerPZomzAZWs6+M/2zJZ2snkiHDj7zrB3/1e+dKMBCwmXS/udw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 247221F000D9;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621582;
	bh=6tstmUa/KvU4SfWu8b77IptB2st9AJnPkO89LLT0Nmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mPr1kXg7j5vPb8Uf04Sys1TxzFdB8+XgTkGxRh6I3kNQ7fj8oge3DJMggDBfvd47N
	 V6cF1vcUevZQlYuuQjbxSe+GRFSLyYfnce3umhP1jBNuLJZksN0v8crh2ME0YNgq19
	 81UmkDSYOe5yDfQj8SL3WuJ2BIMUh0FUxLHAfmXARcI0wMNkQIQCNP3Q8TsWUUW41a
	 ncpoEbtvYGT6SKooPU8elNyES6U59nOC7aVAXfS7cwfDD2NW1NIrfIOcsLw3qPl9Uw
	 9fBZ8JDfcyDoIOrBpHTIn6wTgyC1Agp444IuwgZY30C+YQcRQf3V/K7Wp0G+vQLCRd
	 B99R+WNiFdvUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A73E255496;
	Fri, 18 Dec 2026 19:19:40 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Fri, 18 Dec 2026 11:19:29 -0800
Subject: [PATCH 2/5] selftests/mm: add tools/include to CFLAGS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mm-selftest-cleanup-v1-2-cbd99a2afcaa@google.com>
References: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
In-Reply-To: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Lisa Wang <wyihan@google.com>, 
 Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=1826;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=S7MegH4wB2T/gKpmDM1DmLvwv2+W9RpAO8pExwh+BXM=;
 b=BSJHyJLKeEvjpyTnLnnD0ElRat49oxdnO4T6gd2zCK1pFOQJUvOpvcIKvSMzx7dv1eRW7FMdq
 9lLvTg8Km8KCE3hbiE+atSvF74d+KhWY31LXt2xSQ+uE9Im2nHTFJ+P
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: hc4s6boisgft4fmfakc7f5p7gnriki7u
X-Rspamd-Queue-Id: BA6FA20011
X-HE-Tag: 1797621582-376329
X-HE-Meta: U2FsdGVkX1/SjJ/uXUhoC+yAX3L3CoSyyYgZ8pdg7MI1qnfbeLHkjxehApcOTBc/RBdzk/q2Z34x6TlmEMbJVJhIw28ATxrbLouYQ51bwDVUKy7ky8xBuAG53ZDc3hddDgbsU7tXfFhB6xdJ/mnp6Ny//WCuZlAy2KYsX4DoFJC+W5h60fh3UQH9XTp2hHctkhzdDllVKR833D34cHlz5pq7PlRMiEUq71SQbpDjhKC+9+g18CtStB3fnBWiDKZBlL0/Dhz0hiXlu5avfqysBKFAHSd2dGRWQicxQg1JRHfzTMONulrJpGoweWVySFjentp5SuI+SQWUdWNr5Dl7uzjL8g03zVCKDLdyiqHEvG9HlAmItdDLOL7dQ9nqInWQ8X5vL3QFayXPHzkSV6XWi7kSv8Nrtby4nnrOzzxRVqLvvr7tWyhyC0IEKe2KlWnjZ8q5HyNp0b4xCCEioO8ls3m15xbOLlfuq/2hyG3/rZCDPg8VLW2Ws5dPt66q3a3vUxjKFyOFiIvjMWU8UVi4ZlKgekY4+jisIVYsg1L3+UrWZJifigK5/neR2cHLauHiqZh8NR3UCDRGL2SX061s36LArExdIHniXjaBrNq6qePIj5kbTdb7yvsxwrVNJsRpIZ0xrp9xfdE9zEp621wixBgP41NZ2e9BAB2XpHHKATzyVbcGZ7VZjzxUn17CjlqysJqAoHdq/XAh8vdQRfGUeLcdVFHRcUv5n8KsIE48E7Azhk+6fGdTRmyAbjQfj4ulUOzuTwSc6FejIY7MvrkK7I6sAXJ+lSr+4aAC0dwCr69URdJqCT0NAnhqI0HB/Uc4t2RkWBBzocMNvsF8qGkXEXfXST7Y1ULQgudIc3JPrmJYf3wQU5pJ2b/JIbixxnU4dMsd+YpbRxDVs2YPDZxlAGy1QdHTCfDGpNRBh+wkvq5BJHWuY5pUuIEVjVni75eB7YhIyJH2Vnd5NTxMFNP
 Ao7bTsk1
 LhmUtEPKdTyfd10u5HuXBFmgzjc4DO93Y8xHNuM1hkxelq76k2W1F+A4bErxkwDU7oeXUNxp0Cy0EKPZhL2v2S9bx7CRvRyoxMjJxFYY4iYozw7O5YJSMV3paxnm3pFcdbLWFNzrSTOMbCWbcOjhDDtCZ33Nf7N0zn5MpZl3V3eZw+EZgZpvhAR6MFS26+91r6pkV2VHC4opb22h4SmdnbvnQ4P4K438gV/2C33oXFJz3IowkaYcuchC7AgdGVA/tKBKdUe6ij15kr/cv3ay1tWvyTAHpK5Gaq4f+ld8nMsIjW4c8aZzBs+USh5tM5IzAHhPAppdeC8rqEtIza4aMURLMHu30DYUjivz0cZU77j+ifYyxSY1h5HFjIHRgHAxqEyy/csOX5r/EgZWZBUhzgZ9dWIaegWTQwj8YaXzu5NATnv3YTgc1hhxrMMpjDNNBghrQwnDOspvZNEuTvIQxsgJtTOdq+1B73L21mSNcqqgh+xq/1dBOLlVnIa0Rw0iVLunKr7VxFyImE5iKraEsC0I8m0+QP0W/PEoM0qrgLLpQsBahnQYYtcaB8sq5egO65iThXw4aHjD7R/zDLMQMV2uUviEmjhcMzvGSIPr4l7VinPYfgRKCKSPMEffmHakrByeB619H2lq93gShM/Au2u6tHI7eARQugFc867+esR30UZHs0nBbhS1DH7THUDbdGnSKQ+6C6i27Pa0f0JWA1oxsgNupmRp/CwJJNrR4rxGElab0SKM6kSotzsb/7stcKFZCnjZqZVUUaeLFvXmedqEjUG8HiqHScGAGj6HHXtYwkkwAjrkWwtvXu9Vfu9kI+b52
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lisa Wang <wyihan@google.com>

Include the shared tools header directory when building memory
management selftests so tests can reuse standard kernel-style helpers
such as min, max, error-pointer macros, and compiler annotations instead
of redefining them locally.

Remove the now-duplicate local integer typedefs from the protection key
helpers since the shared types header provides them.

No functional change intended.

Signed-off-by: Lisa Wang <wyihan@google.com>
Co-developed-by: Ackerley Tng <ackerleytng@google.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/mm/Makefile       | 2 +-
 tools/testing/selftests/mm/pkey-helpers.h | 6 ------
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 0ea72e9979347..4caa8f85f94aa 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -37,7 +37,7 @@ endif
 # LDLIBS.
 MAKEFLAGS += --no-builtin-rules
 
-CFLAGS = -Wall -O2 -I $(top_srcdir) -I $(top_srcdir)/tools/lib
+CFLAGS = -Wall -O2 -I $(top_srcdir) -I $(top_srcdir)/tools/lib -I $(top_srcdir)/tools/include
 CFLAGS += $(EXTRA_CFLAGS) $(KHDR_INCLUDES) $(TOOLS_INCLUDES)
 CFLAGS += -Wunreachable-code
 LDLIBS = -lrt -lpthread -lm
diff --git a/tools/testing/selftests/mm/pkey-helpers.h b/tools/testing/selftests/mm/pkey-helpers.h
index 1531e1364b6d4..25909e3b9f7d5 100644
--- a/tools/testing/selftests/mm/pkey-helpers.h
+++ b/tools/testing/selftests/mm/pkey-helpers.h
@@ -19,12 +19,6 @@
 
 #include "kselftest.h"
 
-/* Define some kernel-like types */
-typedef __u8	u8;
-typedef __u16	u16;
-typedef __u32	u32;
-typedef uint64_t u64;
-
 #define PTR_ERR_ENOTSUP ((void *)-ENOTSUP)
 
 #ifndef DEBUG_LEVEL

-- 
2.98.0.rc2.307.g244b56dba8-goog



