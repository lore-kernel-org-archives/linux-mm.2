Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 151BE606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u15hZI87
Received: by kanga.kvack.org (Postfix)
	id D85DF6B00EF; Tue,  1 Dec 2026 02:45:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D35F06B05B1; Tue,  1 Dec 2026 02:45:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4ABF6B05B2; Tue,  1 Dec 2026 02:45:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A48476B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:45:57 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1D2AF80D51
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:45:57 +0000 (UTC)
X-FDA: 85494630354.21.87664F6
Received: from mta0.migadu.com (out-67.mta0.migadu.com [91.218.175.67])
	by imf20.hostedemail.com (Postfix) with ESMTP id 2F9AF1C0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:45:51 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=u15hZI87;
	spf=pass (imf20.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.67 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796111155;
	b=rduVxdHM919LaaWJPOMF4liJEkK2R154prJPfrotjyWcyuRVskoj80xEl6rAw+5pENbPQp
	Ir8bbL1sU/NURe/kiG7jLD3Tlm8tBSArJvpAhncJqSC5kBGVDxJIf6Y5asNacXIhmM6Fqx
	cjbX9NXoHSqy/tXQXFeurDuScX4P18w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796111155;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=RVrAS/ozSOP2HOhEfA06lQ8nUX8b7TSIrEdpX1oEF54=;
	b=Y3oWcMq+WIAiQitYeKg/rUpa0kuo4HCHGcdwbcB0+GYr3dcyubVjFYOEAsg3iC2DlcPdJb
	eVqdzZnYsKhuwlVkRAE9Y5Min0BqG09/DC6EOwlgpZJ0mXiEqheNv3tr26pLR44WYat8zl
	XSKdAee3ibbWnY4hRFh/Hngc0pC205U=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=u15hZI87;
	spf=pass (imf20.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.67 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0lk2kxRaqeiAfPCA+WzZnghpzyGklN5pWwcmpuVG0S0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796111150; v=1; x=1796715950;
 b=u15hZI87ZA9MZdtSy+jy94NI95qluLWsSYDm6NJsCe02a2sv40YfvYNB0bFHc4FS8b7Qqei2
 3QJk11zP0hYIOvms+B6e2ZFE23G/HQcuAeekLtpX1KKLg+94wwFRtZmMiLCporUd16Z5LRrdb4n
 ML+YLSBYtys3lQXAdKl2dKAU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 234b0b5d3e0fa614;
	Tue, 01 Dec 2026 07:45:43 +0000
X-Mizu-Trace-ID: 234b0b5d3e0fa614
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	donettom@linux.ibm.com,
	kmehltretter@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org,
	xu.xin@linux.dev
Subject: [PATCH v5 0/3] mm/ksm: fix ksm_zero_pages accounting on fork
Date: Tue,  1 Dec 2026 15:45:24 +0800
Message-Id: <20261201074524.539495-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2F9AF1C0008
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: etb3f3ku6sahfm6ttz4i7cqbghbqr779
X-HE-Tag: 1796111151-126799
X-HE-Meta: U2FsdGVkX19k7/iO2w3P4qnvsLkS7Z/t+EtxhMlvArRh+HeYkC1i3AdYrXF10QSNhg62a5UBzUG7QHVt2fUllvboDeK8wfxT9iJmDuIrluFMD7JFscRgBne2LvoPSLfOh7nnOYnUSX28NB2SS/E8mzeixrT3uYzFY/+uYc+zdbWo78JALJXl+dsHJfQ16CDN4CMkQ6i6t085P+6MbN2zqJ41Aca0DjQZZ1CnyfttTre0a8qYZ+fCQJ4Vbss8mOsZ9Hxy2ru/swDmx7dRXhStIPLsCvuhd8/TuNMl5dMdmivhiuFVCh93jjMER4KHCkzyqCte9MjdzuZGqXaKCJ4wJE43f2UCPozcExlTnYvKmxd2/yhZKkaPyKI4aIT3nhFBeMor2ZBvfu73mZoxEYZUT0qqNeMBR8KBslqXHXtowgZ2KzKcuyI/wDZsvOyHyI9IRoYFxnDIOmnZUMsJcdOgCu7qTbSSsNUUUQqPxrHJDyhF5NowgYrN2loPQg8Lt5ASbNC9T3GHA8tfhFDbMCd7iVnxs7wmSKd41zIx35pjE+k9XFzw+z5VMLBIEyxXZVuR1YYawn6ldmBcCFQi0luDV0B7mKwI46Y8oNFG3fZ+Lm4UhRCZNeE8T7nra/ZZnu7puSpGEJ/FZ13GFz8m8+7+sbzJ58jMkUcOF3ETxBNJ5AOG5BQ4R31jtRgTjy9BjP1L1JJ/RCIV2rMqyexy4Y9j0k2ncBzh3X00Dw/2IsX72G0FRQJujk4maR76lGHzmE5mtnESN5vi67P2mMzItG6EQ/fdjRtRy40G8Mp71synZL/gagRQfEhpOn9/YNPvygwHHi5h5KcZeMNH1jIq7t7FjdTBsGQy/DyTGr83L9Rx+qCq/pJZ5O7YEPSYhpaCxDwGu38dJwh6/wPfw454v/pZRfRpWdREmptDh+jaQTRxFIdHoj61yQeAw3qbrcfsSbjk8YGmjbfUcxwz2B330iF
 Wmo2nJLK
 pXJza5tsvhFH770RhT/xvqdlTt1l9BXXJJSvGz1RJwX1ZAMKsWZ9YwG9f5ahm0KPogQcNrwY9i0REd6q7eLkHLlxmoyvWVS8F9QdFxlQe9s0c6aaQ8Y4AmloCVXva5wjRYqsbUgYLOrTf48Ln99OHnQZ5P6TRteNK0T/OLPEMBfub54gVXVCKxVJ3bI4l1/hQO8LUYFpg5xWf5s9yyOhaSppL8rcm/CN/PR0k2KPuEl9G/pkEC/39bQmncOSGm7Hf/elVsMSNsE9QMl2KRdhOCAA4i46RV1iRKCvuoXT3sbfNhayXsj7rX+v63oh1fM8scVtrdkQ/XkKW7LZ2Utofl9K/6uDiHsrwIJdxpilMb+aleSwj40N/728BNbgmxhPrKw9YzZPXBdic88eQA4zxdCL5wD0K2ezBs4EYHRQlMHLgt0N1JgfSSTPdQBjfJTeylLHzcYonS6D5kejSrx0s1ujCPHsgxO6w2E25MX4CZATE/VJyCilaGcgW2TvxtmrCESYe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Currently, fork() wrongly inherits the parent's ksm_zero_pages counter
and keeps the KSM dirty-bit marker on zero-page PTEs, inflating both the
child's per-mm counter and the global ksm_zero_pages counter.

Patch 1 fixes this by resetting the child's mm->ksm_zero_pages to 0 in
ksm_fork() and clearing the KSM zero-page marker when copying present
PTEs, and documents the behavior.

Patch 2 fixes false-positive and racy bugs in the existing KSM fork
selftest by dropping init_global_file_handles() in the child, avoiding
8-bit exit status truncation, and pausing ksmd before fork().

Patch 3 extends the selftest to verify that neither ksm_merging_pages
nor ksm_zero_pages is inherited across fork().

---
Changes in v5:
- patch #1: Rename ksm_fork_pte() to ksm_fork_zero_pte() (David)
- patch #2: Add Fixes tag.

v4: https://lore.kernel.org/linux-mm/20261124130143.128411-1-xu.xin@linux.dev


Xu Xin (vivo) (3):
  mm/ksm: do not inherit ksm_zero_pages counter or PTE markers on fork
  selftests/mm: fix false-positive and racy KSM fork test
  selftests/mm: verify ksm_zero_pages is not inherited on fork

 Documentation/admin-guide/mm/ksm.rst          |  7 ++-
 include/linux/ksm.h                           | 24 ++++++++--
 mm/memory.c                                   |  5 +-
 .../selftests/mm/ksm_functional_tests.c       | 48 +++++++++++++++----
 tools/testing/selftests/mm/vm_util.c          | 16 +++++++
 tools/testing/selftests/mm/vm_util.h          |  1 +
 6 files changed, 87 insertions(+), 14 deletions(-)

-- 
2.34.1


