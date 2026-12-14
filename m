Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13919606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YCBb07e3
Received: by kanga.kvack.org (Postfix)
	id B7AE56B05D1; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2AAF6B05CF; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F1496B05D3; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 667F76B05D1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3F76F805CD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:32:12 +0000 (UTC)
X-FDA: 85544189304.26.B4123B9
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by imf11.hostedemail.com (Postfix) with ESMTP id 80D334000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YCBb07e3;
	spf=pass (imf11.hostedemail.com: domain of 3eXwgawYKCFQwHw2492AA270.yA8749GJ-886Hwy6.AD2@flex--avagin.bounces.google.com designates 209.85.161.69 as permitted sender) smtp.mailfrom=3eXwgawYKCFQwHw2492AA270.yA8749GJ-886Hwy6.AD2@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797291130;
	b=wAGfgwFe/r4HuO8UiRfJ8vdOVwoW0oOej8Ut2pjDgFWOxgFbXTwKGoGXZY6vEP8mlbpGEz
	9anIowqtdT157sPWOiPklh3JaM7/bfdcbIXjSvQGA/Fa+pHFckI9n8yV/kXvBlIsG2sROs
	iO8yGtJPUHy70yPWQQDiMySMGhbvojU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797291130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nLXUNfLJ7NX2qRhK6ymfn6rsb+FSqsRMWKpHPjXf3sU=;
	b=3k0mIvGbLCYhYgZQxALNSMcte8IooTank4b+NfqlwOlRHjGt7Z6kMvZj0BYHQv8Qp6U7CV
	KqAHpB3G/9fKGfIzuolZlL+rhfJK5GwO7YKbX7tOAY4QS5sGpagNheXxW+Tux51JrCN8Uy
	L0+qXqKENOvM0lLOdTVFhQIaNQ76BEE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YCBb07e3;
	spf=pass (imf11.hostedemail.com: domain of 3eXwgawYKCFQwHw2492AA270.yA8749GJ-886Hwy6.AD2@flex--avagin.bounces.google.com designates 209.85.161.69 as permitted sender) smtp.mailfrom=3eXwgawYKCFQwHw2492AA270.yA8749GJ-886Hwy6.AD2@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71b270fa756so332587eaf.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291129; x=1797895929; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nLXUNfLJ7NX2qRhK6ymfn6rsb+FSqsRMWKpHPjXf3sU=;
        b=YCBb07e3CiHpWKg5OysQ+2X8jD5STyxw9o0VplUV2uPs84NNPuXj1WaNrDDeVPBSUs
         wh5NXkG+HXR/MtuB7cJv+4zjNfxYgSoakeSau13zNSfdOgoFdchJeAk05JVbVFdFoIUs
         rbUmU0unMK188LYnbnafiNjslL0rjY1AWyOzC4JlP6WpS08xDWPzLrJrzCCgS6lc+82q
         70prZfiF7NQMLtR1Upa8gFVHXyMB+tj2HFGRV2lTZhdYwANuTVpnhqfFM/W8QYMrOML9
         OeUn0ehUKdTxk5RBAfqK+FvQMmc66lSp60kKw9BJoCrz4z3PABndI7VqHTp6iL/v4VbY
         KENw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291129; x=1797895929;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLXUNfLJ7NX2qRhK6ymfn6rsb+FSqsRMWKpHPjXf3sU=;
        b=u91yvWZ/B4KvI7ukvdYvEz36sFEo10V5vf1mYbyDyjIdneVTrW8McX5HeoIKIjl6Um
         QVjJog4/udRI+FzhMAhKcxO7HHkRPgLPVWljTp8jImiaBmb0TCAvbm+wfbloe1LfxOXH
         L953TeL94dUusZm7RMDR/2rypNvbSEIt/xuyoK5eOh/30aOPsMw+2IsYZ0zXcfbsm7Bk
         tOJ+zKy1GFFnuFFN4IWGrfoRimvkqBuhWY8cf3ei1Z2w2J+XWxt08iy5GmET4gY8Usgm
         er6E9zrUgxDGydFsZMWZoRo57dQrXvxqmGZ+U8iOGL8EDp24QPH5g8xC7BuZW62hmGtq
         Qg7Q==
X-Forwarded-Encrypted: i=1; AL+hErHdTRcBdOg7vivvIIbWyIEOUgi4c/Y3/rrboGd7uJCaOX+V/hn5pVosdjba+SKntYa06Vc/0jaIXQ==@kvack.org
X-Gm-Message-State: APuU4Z8saW7DOCXKhWnv8l90F7qTZBdAi1W1YT4E13Lr6+09sQWcFtQR
	dx5v7xFrHG1TDUccaswi0kAwgpKCJQ/67BP1idMcradeHNWpWkQiTFpqusf9pxkVZk2LQf5E/Sv
	ie1cOXw==
X-Received: from jajg17.prod.google.com ([2002:a02:c551:0:b0:624:50b2:7d52])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:88cf:20b0:71c:6017:a019
 with SMTP id 006d021491bc7-71dfa21a5e6mr186434eaf.82.1797291129291; Mon, 14
 Dec 2026 15:32:09 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:57 +0000
In-Reply-To: <20261214233158.1683994-1-avagin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233158.1683994-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-3-avagin@google.com>
Subject: [PATCH 2/3] selftests/mm: include linux/mman.h in map_fixed_noreplace
 and mremap_test
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 80D334000C
X-Stat-Signature: x3naytbqyr6j5fc4dg8hgakaujuk4co4
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797291130-408294
X-HE-Meta: U2FsdGVkX18adTT/nUrHkIavZeCFZoSGz3Mk0TAiu/OjOthHI7H4NuodjdjCF+JM+xc9nFiOdbBXAflXOHxGlTtXfI+AcMwDbZ8D/D+7A2Jj7ywUZPb15INlJ05OhxC7TW5/cpcL3pAKaIIbo15V5AtoHXGdRGHKdg+/SP58BHdmvcYLxOwMbNjT+8zzNQNgw1Jm4qTKezpTTrUm08w7G+3wJDDnJjFVhGkEbp2WredTJlUn4vbo2Sc+FzqwVLdurQz7M5+k57x0jqdQOST1dUnHAiJpYjLG7syFE8Csq339kna7jAm5+cLgjr1+m4PfMtaYZp56TSFp5K/GwXUTM5UtVILxKkvbe/KPtOk/PZ2ZI6doQDJs3/mna1IEUHF2xkXhZ42qXYeGMHyS61MW0T9FFtugqjsYlX+WPyjk/arhOc42f8mibyLg+txDl+3gY9Rp6aGb/anSqZwphf/rlrNHF7w4O2SkYOxZDo/vS1azQFaC/npdiV/WiCARQ3nGeV8nH/9Ab8rPhef6a6xdZMVok3PKEC3Q3WkRz275HTL4KivsidH9ADJTsxxcD7XZrrmgCUYgirDD77XmdRsUAJA+oqPOfjaLTIW3WzJk9QAz10a1zpkcXIo8gB/sOvp8TGQiluMLOD3JwJDy8F3Gmt52Hc1109nFXFxqX4Q6Oh9aVaRZSJxTNh37eRxVmd7+G9eBuhhO8ZifZhTf/FaVS0A5nXdUPEpcOR4jmGFaKRBBzo8BAibGG9ze+3P/mx085Meiod/9+BJIGdPiF0tuTKHjmzCb1e8jBtUIUYU95sueONLSeBLMuAGIB9y2fadEdYI9jJx8OhpLTCva+95Qs1CZlmW5T7KFeh72E6GpE/NJfiuZm7jjqop6m8CjQZbLveqRgH+9OBDiaqUr0FsnOoepmc2Y5oz7RzANO++pA2LsMyhPmw9rpG+46BQByPJsgSxxaBN3qCOQq3uGWt2
 Z1BtOK+O
 PXPgaQIzToWSu7tmRWVegYZEKjkKM9xXSY8/m5EuZBabCqKzu7pJjE6tjYS77/g88MVA4cYMejP1qfdjOgY4IdVcfvDC+Iv+AlRwLeFCbr0U23xbgjCYD1k4sSR2IEFntKZXVgPoPAWuzRBXRD1CViDQCIX+hQpssvZ/nPbYMUG6ditqde2yELCf/OkwOdfeDDzK665hiE4kCJoY8PmsEotUpO+c2YWBw++UkN8vEEWIWX+sI7c6KdLPe7gXSs1JTWd4NdR7tOHUA+kB+m1IGP/x8U48WESdvlOH7aTpuVsNnixjkQKkhkFclCHxzcH2T0FruOFEPOTZuYzrHm4q18lfjiRJjH3JjcABZE6M9TFxtfitp+Fadl9U7hFpPeLgrcPi7zEefc9titO4vkAD4Xj7Vm6Z5UvFOZ61YtKFhxD3zCg9c1FyJPqkZpJUuWbMwpsZKZo7RUZ6WBw5KuX5zRK/rCxVoxs0A/P8Kht7vnjsD7PY56mzWUr3qhv6KE4XqdGjJrk1dJxEB702+ui4I7RZ2mBIOK2iZhcQlnqzUG1Ki6TMXtiwA1Ee1crDDuBry2wfmeSJLSP1Px0yMjHzMeFW1VvO8GLdkPltZNpsZokPHgtnAMM7M6SCLR8PaBwu8YCZafxkMdbbRYQpL8BhpuycBxi/fGUpgSRRMgSLbgwhouvGkl/btIhijhlyAQG8FNRh05lbbA/dhD4zSpX0WMd27ARoh4e2KFgOF9GvciTNe1n2sXWaLtbRcFoY9tkxPogahFgXWP+IFlu81FBxfqRA2IarPZ03xGXDN0p0fZEkMkf0vjZQM+ZED8BOXGHntggqw8aID8I78asoRO/LiEH0TX1+4vHE8Ec5x
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
versions 2.28 and 2.32, respectively. The tests fail to build with older
glibc.

Include <linux/mman.h>, as other mm selftests already do.

No Fixes: tag is added, because this is a test build issue that has
existed since v5.14 and that only affects builds with old glibc versions
(2.28 was released in 2018 and 2.32 in 2020), so anyone affected has most
likely already worked around it.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/map_fixed_noreplace.c | 1 +
 tools/testing/selftests/mm/mremap_test.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/testing/selftests/mm/map_fixed_noreplace.c b/tools/testing/selftests/mm/map_fixed_noreplace.c
index 11241edde7fe..899ae8202e26 100644
--- a/tools/testing/selftests/mm/map_fixed_noreplace.c
+++ b/tools/testing/selftests/mm/map_fixed_noreplace.c
@@ -8,6 +8,7 @@
  */
 
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <errno.h>
 #include <stdio.h>
 #include <stdlib.h>
diff --git a/tools/testing/selftests/mm/mremap_test.c b/tools/testing/selftests/mm/mremap_test.c
index 31b484517bda..aeb6170d8e36 100644
--- a/tools/testing/selftests/mm/mremap_test.c
+++ b/tools/testing/selftests/mm/mremap_test.c
@@ -12,6 +12,7 @@
 #include <string.h>
 #include <sys/ioctl.h>
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <syscall.h>
 #include <time.h>
 #include <stdbool.h>
-- 
2.56.1.987.g2ec0ab4260-goog


