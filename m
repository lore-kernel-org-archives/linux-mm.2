Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1AEAA606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cr1rwdTw
Received: by kanga.kvack.org (Postfix)
	id 1E8826B05B9; Sat, 28 Nov 2026 14:00:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 172036B05BA; Sat, 28 Nov 2026 14:00:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 060ED6B05BB; Sat, 28 Nov 2026 14:00:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 82CDA6B05B9
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:00:47 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9A11F1C3FB0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:45 +0000 (UTC)
X-FDA: 85485444450.27.0D02866
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id F1E99C000D
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:43 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cr1rwdTw;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892444;
	b=WG0IaXWlVFVFE+PuwpYdLU/IhOMBVd+RirlBnrrTim92wjp3/eIb58tj6kMH64Sm3LI4Ha
	0ba5Bd8cuzWsFW2JujOY+gtnGbvIzYlcjQ75vMTooiPqvSICnPc8g9h4IhQBGQLixNv81i
	PwbqbG3MOUC+x4HJT9PV5ZADYbJMjAo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o7wpSeL6G0QpGcEme2lV9PTUvLXdPq2HjfhafRLkksA=;
	b=4pOW7fVTvj+SY/zLDyPe4uCMlBoIuNLtVj5MQ6mUT7InX18jxyqX/LjWl/+gFn7i9R0ZBa
	okZIgmXe5sX5IVEfsBwfS7N8hkRJGJyrn6SwxY/UmClacO5r9hlu0y7Su0WDOh3arS9sdm
	q+FrrKBx0DWAEd8IHX7IH4NPl/7faZ4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cr1rwdTw;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AF2B643969
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BED61F000C1;
	Sat, 28 Nov 2026 19:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892442;
	bh=o7wpSeL6G0QpGcEme2lV9PTUvLXdPq2HjfhafRLkksA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cr1rwdTw9zz0OqAA1vysLjy6R89wFhEArHGtPUQX9i9FxY6IM3o1zw+fbS43mzzWH
	 jmzsvjVZ3H8nVBNsUHsX+xs6jFhT7Sg8GPqxsqEtltVQkJaCFToB1kv19k3F2YI9tJ
	 zmWklA24J8e9XFsUE5MWYhcagujyQ1/kM2E6f+03iz16FLwcCQgGqfe/VWHMCndruX
	 3+WEFKv2QLJxFBp/DiVTyx7MgC3oWoEGDQomwojKZEEAkhidhLkrOfc/R8cL00ACi2
	 iUZZWwf50VdS0dOJBbSEs+P8RK3brv0pR0mcdg25FNXC7wFItp1rW+D57GOXaCp7XJ
	 KpOGx7jSnU/Xw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v4 6/7] selftests/damon: remove unused imports of sys and time modules
Date: Sat, 28 Nov 2026 11:00:31 -0800
Message-ID: <20261128190033.164440-7-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128190033.164440-1-sj@kernel.org>
References: <20261128190033.164440-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: F1E99C000D
X-Rspam-User:
X-Stat-Signature: kopmggj3ribx7bx1f95dta5kd5u8eibm
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795892443-277973
X-HE-Meta: U2FsdGVkX1854Qdi5gVE9CNDP646Z/AmoTc0t/wQ+CQH7/kNundSRkmtnwRmlyC1FmPqN7pW3gvsrbseAwkS4qvmGgxZDh+5sP44Q0YVEtshxzGEySprfFByyewqqgkrPlQCp98+xaZD8OAzjIZy86WewZwBrI2sLI5z6gF8spceQnoc78numk14ZyJMyOCxoMoTab6cYPLprDYTekOUjlJxwYXuw+4vr5bt0tSt2v7qNrJm0w2BS3/L1NWF+MTpToI+709p2NDBrCJA9JKnq2dproR8gpz+j+1Q+0CLxWDXk0xm0+k62RAOCcPepX7pJSspbQy3Br03Yw+mh74iub78GxGzp2Dp21T1og+YxwRHyjYDhQgY7ufK0U8qSnV1uoQ+15ZmZyemJrY2HvPgDlIJvmpAFzPuxTvATq3T/PQRRxrJA1eeA29eyGwrgloU4u+ikSsGiI8Mb20pTS2hEdviY3xDZdXUycHwwV6HJpFwgY9En8bx8FlyIrPZafv2lp5Ix1tr3Dj/2ZdjdcH8ousnzu9bJGtOHfjn+PnvhS1QTbiEDXojR8sAGiFVsEvlVvoz9Q2fC4EVUl8tl/xnHOHUTLWtNkdIMsJse2BqTe2coCapP8cOYks9Kcs3EBa9SBOXHztasVJ+v0tqDZ0ZmWLuFcTnnz7RvPgqsFw9JwsdgJ8gexfA+BPzw8RFRFTKPIMnRg3ZrQxemz0ybwzoWSnQSM0I1jEkeqaPlnc3CZBAgmOhNmLNOVQCA71JK8u3ewx2cN2NrgKBhxJI/Xhf2AKRWJJPoy+FUNyW2Fzz374vbULo/ITXSc9jMFXEwaIQ8QEY4X5yja7WMvh7wfrGQbcGpVD6HjPbU9aL80qeu4yhzinptwZkiTnTc2R8+9eRNvKPnEAad/UNFhTWRFtfVUtiOgL2chQuvsRdeunpiJkT8dgbxacTIRJQc2FuphTxMgrlejrmkKtNIab4F+O
 tUAysvwn
 VoTFq/VDmDtOPxw9IoRHtD4TiwI2vTNE7tKmqkovy+8T4ZuktilicBpEbbbcbTMSoaCCpkBZ+DkaKpkoPtXBkNRX1KExCa/faInpXl3qmVRPxSp0Y/VfL4uj8Rvw99FQip3aTjSw2TGgKBOEghWe3KhCs4SIj/or1EjsQdR6f7mwJ+f4ZmY5V5cfCLia1/L9YJA3OJrFiyfCM20JXueIasXodnOQvfqtuQEnrVgWsOm5tG97ZPV84y5p0p9puuu0KBx913GXxL/PUemMm13dUSDVfLHaD4kf3uzNij5DTJwimF0wA+v2s2LuRFAGlb80xuF5VvC72gVCJ7shvnjDiQSrPD3LmOa4E5Mn4QHATnUcUdRdM8IhvyW8fV5xCjR2W4yituEd9F45Mpf7ZX8wvvZihxiI2SGyjqD19PYKCiL7oXweNnP3ShXolDM3Xk/SJbNkGvEvEAPQKRexSNgs8Dnuj/BGKXvZRFMP18s7tpm6JjVUAFL+lNRRbVohp5Dqv4M6q11b9Vb03fNy1nJXMEwBujQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sysfs_no_op_commit_break.py imports 'sys' module but never uses it.
sysfs_update_schemes_tried_regions_hang imports 'time' module but never
uses it.  Remove the unnecessary imports.

The issue is found using flake8.

Signed-off-by: SJ Park <sj@kernel.org>
---
 tools/testing/selftests/damon/sysfs_no_op_commit_break.py        | 1 -
 .../selftests/damon/sysfs_update_schemes_tried_regions_hang.py   | 1 -
 2 files changed, 2 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
index 81774ddc55ac..5664f75186ba 100755
--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
+++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -4,7 +4,6 @@
 import json
 import os
 import subprocess
-import sys
 
 import _damon_sysfs
 
diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
index 625761c243b5..326a14f04053 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
@@ -4,7 +4,6 @@
 import os
 import subprocess
 import sys
-import time
 
 sys.path.append(os.path.dirname(os.path.abspath(__file__)))
 import _damon_sysfs
-- 
2.47.3

