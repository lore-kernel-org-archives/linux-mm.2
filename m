Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CACD6606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 06:29:04 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id D62486B05B2; Thu, 24 Dec 2026 01:29:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D13746B05B3; Thu, 24 Dec 2026 01:29:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C288E6B05B4; Thu, 24 Dec 2026 01:29:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5895F6B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 01:29:03 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C0FFE1406A6
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:29:02 +0000 (UTC)
X-FDA: 85577898924.26.AB2D921
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	by imf09.hostedemail.com (Postfix) with ESMTP id E2861140013
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:28:58 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of luogengkun@huaweicloud.com designates 124.71.93.99 as permitted sender) smtp.mailfrom=luogengkun@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798093741;
	b=efXGGH8plBgdDk99hUcOp6TApRas1AYZ9FeHzKs5MbAxdVPF0oPT0kaKip+BkhCRreRcJw
	/zky98muxPFJswr8tlinJyAIW8NY8Gl0UWx4zzZty+wjf8/MHicYaJaN/rGOi1jeMNuhY3
	O3yGxKdI4Qu0BvqL6dMWXD9w5GMlql8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798093741;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=QYsFzSPZtaqnUGPHTDZWmX3u/emVEB+SCOHliGvqQnQ=;
	b=AnguFdA0tjpMGQfGojXrTFmlXwbixmWo1I7cNtpKIrvyeZlNyNqq1ubs4X4LETw3rFa0FY
	Gx7njQQ7oktBSvF3OU5i2uPnDGarcrfDF/7tx8aKuHUgpZSmK4A3po3xICsLbgwIVigTtd
	6wS8qE0qOzUZwJYpSmTE+xkHyxNLz1s=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of luogengkun@huaweicloud.com designates 124.71.93.99 as permitted sender) smtp.mailfrom=luogengkun@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvzSW6kSMz1c0TM
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 14:27:55 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id E622B40561
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 14:28:52 +0800 (CST)
Received: from huawei.com (unknown [10.67.174.193])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgCnj5afuyxr_uU5CQ--.45053S2;
	Thu, 24 Dec 2026 14:28:52 +0800 (CST)
From: Luo Gengkun <luogengkun@huaweicloud.com>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Steve French <stfrench@microsoft.com>,
	David Howells <dhowells@redhat.com>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	Guo Shaohong <guoshaohong2@huawei.com>,
	Luo Gengkun <luogengkun@huaweicloud.com>
Subject: [PATCH] mm/filemap: Fix repeated folio access marking in filemap_splice_read
Date: Thu, 24 Dec 2026 07:00:38 +0000
Message-Id: <20261224070038.3514229-1-luogengkun@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgCnj5afuyxr_uU5CQ--.45053S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw48WrWDuFykXr1rJFWkZwb_yoW5Jr47pF
	W3Grn0kFn7XF1q9w4fZ3WxuF13C395JF15ZF1xXanxu3WDCwnY934F9a45Wa48tr1fAr1S
	vw4ftFyfW3W5Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9014x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIda
	VFxhVjvjDU0xZFpf9x0JUd-B_UUUUU=
X-CM-SenderInfo: 5oxrwvpqjn3046kxt4xhlfz01xgou0bp/
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E2861140013
X-Rspam-User:
X-Stat-Signature: 7ib1t5hcyaf3wa6nu7kz3iwp7w5zyaz8
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798093738-11238
X-HE-Meta: U2FsdGVkX19a4lTWyAwak9blFtdPa3a3vMTLlnGDKLyY9EUWxh2Soi6zctSwgaRi9m9FXIsAKvgO+YCCQQatE4Wr8ZVwn1Xh82gcyQq1zjxyHDa+PDg+9V/9mJ2FAJ8Fxlppjp8c+KEzj22bTp6SbRjHKWu37sv+zh9Pi5mgrtFnvjO7xCbD9DeG8vVlv9qCvE1WbgIX+x6PAT3IrMXsAsKIBwJZqTi/CzctyE0WV5dPIAGoT5Y2QfH48rnQr7+k002E4hysuzHQ1l3gMf4XiSdERLsLs584B6lFgrFFwAgHJ8Q8Exi2NI/LvKSAY58NwJnaJLAfVVZK6X5w0ZcAbyIKdbUr7LWIcwJL+Q/lgAPIcxZLw2XBhB+Ai7Av8u6Bbxqk+boIqywvVpYIMDFydKxIqrDURAJBT+E/qCSAwLxuSiWD9DB9Eyg9gRuFLw+0uObvA0ewZq8oeqYrAeoLXBVDuJrrpLWtDRA5w0mMwY+h8/wXXdK1rMueBi40/bhiUKOBJbXWMvq3eYMo0JUybdKSLY2+ESP+VX7BT1IjF6sblCaz+e7o6cS7J4LZ7VYX70oOUcR5n+vPO/bzjka9QYfy8/CnNDzU3n6F/vaIpUWclO75ftWS/JkrI9YENjKa0FEbkFes1Vlt4T9rw8vxBnv8bpoB77l07VMM/OQGyskdYdWf8S2XCmEvT13Pmwp15YJeuioTQ61uoWI4mDuoJYGhviqOq3TeiSpAkZl4u/j2SHUNTElmGhDtPFYAtenL/udYs4OE+TjNMV6d3MXOwAoOAfrc+rJTnBDlSWS7z8gnw1DULzVDqQShojbB7d8AIj9fZyJX4UeQV9vuCxSYhxVFZ5eyDyIIlR7GbRwqGvz2fyPlnNczyZJdYoUJT14xVmHaMsZLoH+du/N+dm8o/qo3i+GLOkfur9/UcbEgTLvdKU/rURYz5r+GmBy+aYE6+k8Q6mG3FhW35Pd3BIe
 /LYW6GgE
 5ONWfNaEHhofETGnaFLRzaI7/TToKRq7if1F0fNFIX19UHmlGdvMVik8CJc8cs2VhalS9W9E3CwxWJ3lUfAD9zDWrVQw/OQhmkMfkaKZ+FDJzMEtf9hFj5r/lonUlncWLXBQA9v237rWhDvCeIHbTemG2f8gIgZIoqC8SOdrdKC5DPGjai9H9/8PjG7ZeMW2eyPfRNROZcW8CRht0gUTTVs9pLZDpZrR/aV1UDWLeOIvSia0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A single sendfile() can promote cold file data to the active list on
the first pass.  Unlike filemap_read(), filemap_splice_read() calls
folio_mark_accessed() each time it encounters a folio, even when it
is just continuing where the previous splice read left off.

With 4 KiB pages, the default 16-slot pipe used by sendfile() holds
64 KiB.  Reading a 128 KiB folio therefore takes two trips through
filemap_splice_read().  On the classic LRU the first sets Referenced
and the second activates the folio, even though no byte was read
twice.

In commit 5ccc944dce3d ("filemap: Correct the conditions for marking
a folio as accessed"), Matthew Wilcox fixed the same problem in
filemap_read().

Follow filemap_read() and use pos_same_folio() to check whether the
first folio in the batch contains the last byte of the previous read.
If so, skip the access mark, even for a seek within that folio.
Keep marking subsequent folios and leave readahead updates unchanged.

In a test with a cold 8 MiB file, the fix kept all pages inactive
on the first sendfile() pass and preserved activation on the second.
The table shows changes in nr_active_file and nr_inactive_file from
the cold baseline, in base pages.

                              Before             After
                         active inactive    active inactive
  sendfile, first pass     1952       96         0     2048
  sendfile, second pass    2048        0      2048        0
  read, 64 KiB, first pass    0     2048         0     2048

Fixes: 07073eb01c5f ("splice: Add a func to do a splice from a buffered file without ITER_PIPE")
Reported-by: Guo Shaohong <guoshaohong2@huawei.com>
Co-developed-by: Guo Shaohong <guoshaohong2@huawei.com>
Signed-off-by: Guo Shaohong <guoshaohong2@huawei.com>
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
---
 mm/filemap.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index fb2895bcb75d..5066d008aea8 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3163,7 +3163,17 @@ ssize_t filemap_splice_read(struct file *in, loff_t *ppos,
 
 			if (folio_pos(folio) >= end_offset)
 				goto out;
-			folio_mark_accessed(folio);
+
+			/*
+			 * As in filemap_read(), avoid marking the first folio
+			 * again if the previous read ended in the same folio.
+			 */
+			if (i > 0 ||
+			    !pos_same_folio(*ppos,
+					    /* prev_pos is a lockless hint. */
+					    data_race(in->f_ra.prev_pos) - 1,
+					    folio))
+				folio_mark_accessed(folio);
 
 			/*
 			 * If users can be writing to this folio using arbitrary
-- 
2.34.1


