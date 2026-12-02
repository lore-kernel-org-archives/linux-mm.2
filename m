Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 075A4606A33A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e6AL8Sz8
Received: by kanga.kvack.org (Postfix)
	id 16C816B062D; Wed,  2 Dec 2026 07:38:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1445E6B0638; Wed,  2 Dec 2026 07:38:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED8246B063A; Wed,  2 Dec 2026 07:38:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CB6406B062D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:38:57 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 66334A0166
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:38:57 +0000 (UTC)
X-FDA: 85498997514.05.9FD3460
Received: from mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	by imf06.hostedemail.com (Postfix) with ESMTP id 52C22180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:38:55 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=e6AL8Sz8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of cui.tao@linux.dev designates 91.218.175.81 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796215135;
	b=fBh/TGyzkkreaox6kUa8yQXlvrun/iJpmI+lp5c3UJlUcUp7OBqmnLXjJl3LaVblCRPYNU
	zPvSQ+grcJpA6KR+8bYhx9w8H9cUi5PzxSX6fRATbosEB6MZzl2/qZnAh7PRUwO83ZvBsx
	Vx8w0kVPMqFD6R6kC5zX+zqDL3B8DYg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796215135;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=adNIAuorcqw+ToJ3OZNjoD2pSmAcrYxkk0v/I7v86ow=;
	b=nIAWvj+ML2ckOIbdlPciA/RLWTVP6oAsYEmN62Sr9wfMZy4y2hb85tOPzMsvsZsToGhBNt
	kl5Bph1QlgNGXlmIMMq794ehz+0ousjxcm4//FLkzp1aLQJvYDn59Vp16qiK27BrxlWFkZ
	wRLCnINlZF0IGqFlwEniOOu8shW+qpg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=e6AL8Sz8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of cui.tao@linux.dev designates 91.218.175.81 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+nSheZwXqN7SZesVrwSYM+E/LKjspw/NLLpNsW/1w9s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796215134; v=1; x=1796819934;
 b=e6AL8Sz8gwBjTkNC3ukrbTLh0q5N7AmNwbT0Z/J4RgoUlfxFDt84OUIY8opUWlbz6Dk3s72W
 sUfCtZvt8UDDy4MH7M4QcZguM4xKGL9F2vVmgD1iyJfgiNCzDgv1RQlAsuIKZ29T+iqUF+OdojW
 /MjX5TI/50XvvWV47jM7/pec=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e6b29bbaf8b749af;
	Wed, 02 Dec 2026 12:38:53 +0000
X-Mizu-Trace-ID: e6b29bbaf8b749af
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: brauner@kernel.org
Cc: hughd@google.com,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	baolin.wang@linux.alibaba.com,
	andrealmeid@igalia.com,
	krisman@suse.de,
	linux-fsdevel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH v2 2/2] Documentation: tmpfs: document casefold option constraints
Date: Wed,  2 Dec 2026 20:38:34 +0800
Message-ID: <20261202123834.2439906-3-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202123834.2439906-1-cui.tao@linux.dev>
References: <20261202123834.2439906-1-cui.tao@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ti13kpm9ydyujhwdxznnezqybbj8aypp
X-Rspam-User:
X-Rspamd-Queue-Id: 52C22180003
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796215135-398750
X-HE-Meta: U2FsdGVkX19WEcqxf+O7831/Td0cXIVnI735im8UaAd+T9DbvKlO2RmqCIypsLjbgKuMjh0xuABwNSWGl4qVNVOVyQ0vpYwx+ESX7BnuYLmYQMlph69SzO9iR7pTk9lzBY1EZ8D+G8dvX0TVDlhGvbXmqrcfj9AYOTBFR0le/EwimeYfzLMDj3E8uSwdr9YIwiFftqDS/6VaNSv6EpVp7PEfz6EBsAN02Nrlr55HWqgdcjJGUPyQcr9dL9qOs5ug2DZMP4iLyp8wp++eTB55yEGpnQCWbdANYoFfAzFtBVBaWtrX1VCXAmj3CiY6bTmnlfYjB0vFL9fotqUy7q52dgnmkSqi/pFXaoRr5/AlAGjiw0VKh8how4sj15m8kf7pslk2uFTJTyYj0dxOFkYbcpBk62NDNj9DA1XEjM8HwuR2h0yzzIWu01IW6MLUcT83PK25VJ8HITBPi5Pjc03sXg/MmYk3E0oNz+IE15nHN055yle9cjxMqA9DUcQfuStt0SRORDVlz7Mc20uBL4cia4lxvQUEvOCpSOwWyOUPJWdvTugq6jyStzNFOS3xVby+qSkYa8hAFN4IHiRnh8O3AGTn58GaUDyQxwr/qQ7VkQLKMud720C9jW/cm6fi0YXnhhB93pL3JoBSVdAgiz92EFV9tBSVIufV32brA23H7cNYjYZzFIdhuPS1eA3kgy6QLmagzL1LqrVwvdeZmtkmeUyLGAUiucrbWo9wiCrjg7B/ZHHsZuTrX+PJr/QCJDUCG61Y466tryAZUrHrJkA9w5B1IFoFK+86htGSeGbu5rC/xbFptRxpfMcfj374hYCezek3pwl9MUt6Cw1ceqPGHKvT64SbaNMbatXZJ8O8cesyoFnF20XkLrmaZ4QGJungQdomG52ZcXVF0yayj+wTbhSnsMc6PeeOW+kDhiU4MXO9yBo9u3jYdbjZm5fCoJUMzRez23kZpnNpMUPHX9m
 b/qtEaxe
 qDMRhwFEb0UKV6bXRQJNbqhEtb9059t3GoKc0d/MdKTkdxYUCpf2imC52M7sEf5OuoLEh8hj/Sn4bqPwTur8lQzxwrcPjy3z1eTWRCMFeWGGUWxu6/irrZ5zg2tCIm++6ZHUmkxF1rkHgpX110zXVTSol+bPw7tFO+KW3YxSFPsDby56B3PaCQ3HdFLEO551aZp4+EF80fGDAlHxuYCOC4jDySemD8eS9SoCyCtviZpNKgI2iBjSjkkBl/ymF+GyUkfIv95Hj9bVm93QvFj2HM31m5O3qZ8kkSxKuQ4Bi5ixV3sM+WDqzU8y0PjhnEbj5/022JDUp73MnStBBCUTz0zj8btR9KS3iyQtoPPuFnasKvhn2Zcsvr8GY8aKkIFZuBXtmxcsj9LQpzB77s6uzAco4IpbKwsvAY3BL17/ALEOKm+FiaMlMLnYbnwWoil5H7983XXvKGPRh3HNYfVuAxFZZEw2fuyRZI73TKd+PLCcPp7cQ1R1RC7t16ObrzvgOH/ox58SAA+UmYcQl797mhwMv9/txpFR/cGcnbPCb1OQ5aUE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Cui <cuitao@kylinos.cn>

The casefold and strict_encoding options require CONFIG_UNICODE (both
are refused without it), strict_encoding must be given together with
casefold, and availability can be probed via
/sys/fs/tmpfs/features/casefold.  None of this was documented.

Also disclose that both options only take effect at initial mount and
are ignored on remount: shmem_reconfigure() never looks at the parsed
encoding, so e.g. "remount,casefold=utf8-12.1.0" succeeds without
changing anything, the same way as the mode, uid and gid options.

Reviewed-by: Gabriel Krisman Bertazi <krisman@suse.de>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: André Almeida <andrealmeid@igalia.com>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
 Documentation/filesystems/tmpfs.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/filesystems/tmpfs.rst b/Documentation/filesystems/tmpfs.rst
index d677e0428c3f..032fa55b0411 100644
--- a/Documentation/filesystems/tmpfs.rst
+++ b/Documentation/filesystems/tmpfs.rst
@@ -253,6 +253,15 @@ strict_encoding   Enable strict encoding at this mount point (disabled by
                   and directory with names containing invalid UTF-8 characters.
 ================= ==============================================================
 
+These options require kernel support for casefolding (CONFIG_UNICODE)
+and are refused without it.  strict_encoding must be given together
+with casefold on the same mount; a mount with strict_encoding but no
+encoding fails.  Whether the running kernel supports casefold at all
+can be probed by reading /sys/fs/tmpfs/features/casefold.
+
+casefold and strict_encoding only take effect when given at initial
+mount; on remount they are ignored.
+
 This option doesn't render the entire filesystem case-insensitive. One needs to
 still set the casefold flag per directory, by flipping the +F attribute in an
 empty directory. Nevertheless, new directories will inherit the attribute. The
-- 
2.43.0


