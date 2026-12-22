Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAE20606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 07:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=TmYQAk2q
Received: by kanga.kvack.org (Postfix)
	id 201576B05B2; Tue, 22 Dec 2026 02:57:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D8396B05B3; Tue, 22 Dec 2026 02:57:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09FD76B05B4; Tue, 22 Dec 2026 02:57:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D90936B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:57:05 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2062B817A3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:57:05 +0000 (UTC)
X-FDA: 85570863210.05.43B6489
Received: from forward102e.mail.yandex.net (forward102e.mail.yandex.net [93.77.172.66])
	by imf19.hostedemail.com (Postfix) with ESMTP id 213661A0002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:57:02 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=TmYQAk2q;
	dmarc=pass (policy=none) header.from=yandex.ru;
	spf=pass (imf19.hostedemail.com: domain of dmantipov@yandex.ru designates 93.77.172.66 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797926223;
	b=hOfeyRH2xKLMoZns/MIqWjArfSeD3MtoNa7bK8KVcrRToNLVMa5fz5a8KNuuf/a6QquVjb
	93gMcNj3/+DSE1CLPz5HRntpTsNwuy0SxLGgiZzTt1q6ZvHtyDFx+1G0IYhiIZby+b+FH0
	AvIQ+PdZEA6jzDR9ucgMQb5mm+B/Urw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797926223;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=6h0ezNrTSp3Cy+DdZMJTOvtH8nhlP7NuWw2/vuxgDUg=;
	b=mLi9JOSW0oxEjKoza2oW8U+mcloTEZLXSHmJw/MmYWJsvKiQwWlusSCqa2rmH285VMWP8P
	QxLERDB/aTia4QqKAXu3BspykWi34C9Adur+ivF5LB5djP80kmoq7HkqK8MjHp5RZHd2FK
	GKzyXpawQOVFIfCOpy7GM+cDFtHaFPs=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=TmYQAk2q;
	dmarc=pass (policy=none) header.from=yandex.ru;
	spf=pass (imf19.hostedemail.com: domain of dmantipov@yandex.ru designates 93.77.172.66 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru
Received: from mail-nwsmtp-smtp-production-main-59 (mail-nwsmtp-smtp-production-main-59.yp-c.yandex.net)
	by forward102e.mail.yandex.net (postfix) with ESMTPS id D8CF480170;
	Tue, 22 Dec 2026 10:57:00 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-59 with ESMTPSA id vuZo60uem4Y0-7Xq9K5qf;
	Tue, 22 Dec 2026 10:56:59 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797926220; bh=6h0ezNrTSp3Cy+DdZMJTOvtH8nhlP7NuWw2/vuxgDUg=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=TmYQAk2qaA9BtXCypaOcDGsJH1YDRX/ZOiM6dA/2THGERWC+vGq+dpueKgb4WI9pV
	 QPyr1oh4XU7RP0v8xDJwhi3jzSx9Bwqu1cG44rUN7BF682CMv4lm+/bV3zybfvAFHO
	 GaHwJ3RjxhLd6kOmz6niJlBnLc2GtrEGjBwyqEVI=
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Matthew Wilcox <willy@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yi Liu <yi.l.liu@intel.com>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] idr: fix memory leak in ida_alloc_range()
Date: Tue, 22 Dec 2026 10:56:15 +0300
Message-ID: <20261222075615.686734-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 5hipn9adhk9ff6g1b93pw6wse95gduwd
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 213661A0002
X-HE-Tag: 1797926222-955990
X-HE-Meta: U2FsdGVkX18eO5RnCpmM2aAbZwM7Tkw6IARNncrch484c0f5BAauDe6edRekeykOiKzMSk0K1xTOBkg+1Oqb//EROgK6cVquLZA5CDWwUJcihWS0Bk96Xuf3ul1MHXsUxlvZFhN4QJh8Lk1/dx2au1zPRTDbtPyeBf5lLFqyII5OjT4jIs3u8+t3CsVL7FnCrpXV8UByvKrnRoazEDXq6zbym+VD9fpw4j8tlNFPJ2WYXqhRD8eXtJGeKFVXx9jE1mOMFmvAs523fs710f6SeB+PlQkognNmNMN4Jll+kjQDwztM3BlNUVo8miHOwCLVwc02hTTJI8D2Shcc/FqFpVK170bNaSDZrfhRRJoYxG+doXdy79mogBQyNKgR/IVJoLcV5+jHB0zzWhYHfvpraaje9Oh8xvgAjmu10WGwP6wT37L6+YCyvMsoNF1lmJ8v5h5+Zx6heMafvxn9zg/F2mRgWKuUmR0LTx5uCATdWHfrlYEh4fbL0V5TuBv46wefAlPo+/mApCo7dVzm40hXoE+jSsxdVRfZLCnEQNnJOcmKIpzyyf0uW7BpV14HIsvuzTv/5y0wZzMgtfyBdfvsxS6XdzTQ70HEBi/7tp0U1/jrMsSmhPAk3kIMw5aHkJ/qgxe4DVMckUYaWPbXc/H23ZEXwEuRrVsaTtPEQ8RS+pbnYaYvQhDnMUD82MDdDwsci5byj9csfFBZpsZkowMmB1KELrlEZbrnXJQqtswNXPhMLhEoKeAjb2MMQvbVPEq72+7to2j3ufD+EgRTbiL8juHZfROaVzOkNKfRmNECgPZ9rUlff8aMr+PdJeu1brN/vMDp/N1vAlMMPlEWT0raci8S4p8N+mwZLQpvy8T5SOFFEZiRVeOYZqXz4DV73QLhueHtcPu3g8y0pZKYC0g+We+Fltq/qIX2lT704UWGSJKZ/uLXjDa+EmZmLoMuhHTS/NCggsrK3DeAlOSYg19
 /4jb6kmP
 nrV+xA6BvdbRYjsubpzZInWllJiP9IjoP5eGICxo+JQ5bnS3gx6XRNU9z0dhU2vvA2uI26zaRHd6cnpEj8geOb0J1w5bhh7qXgbhWVs47MAvQqi1JKEUKjJDii9iOX2RktQy3pjjeQRPramTqeBxq/kiM9WMvAssAeSog0IrXDBjRhwjvXeOCqL+IzTCtSkjBC3Bso3+kbW3D9LFlX4x4+eonG2hAXXAmBIqiUlwEsNCdr+RN6soqd3j3fsg44kOTuMoS3TG/QEDXCuVng9A1o/L5ienA0rW2BneQ2WSE40QMZcTODRc9PyDn0Eqtmp9MZ3hB3Mx3tHEqnTt7x387INOJWPgQuqjtAcfjqdouHYo5N9yAyBqg6hMxBmA9tAvylQa+ULH+6VDWpvtSnGEHMYb48tD3AE3WJ+tM3mja7Pzg/Lp252752xfFg+eKN99hQrNwanouHf40mtgiiU+S0UdmXL66kKE82QCEjNFi7PYN/+klPSQdQJiTz3YHFRNls4hJ390wYmKu7pIQrlZc3DfXhytpmxmw09hXQ5nQ/n4P7KRqIrDcrwklqRII3+ma/V+gWOS82D3p97Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Local fuzzing of 6.12.120 has reported the following memory leak:

unreferenced object 0xffff888110631400 (size 128):
  comm "syz.0.17", pid 10383, jiffies 4294958067
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc f1da05aa):
    kmemleak_alloc_recursive include/linux/kmemleak.h:43 [inline]
    slab_post_alloc_hook mm/slub.c:4186 [inline]
    slab_alloc_node mm/slub.c:4231 [inline]
    __kmalloc_cache_noprof+0x16a/0x2d0 mm/slub.c:4392
    kmalloc_noprof include/linux/slab.h:916 [inline]
    kzalloc_noprof include/linux/slab.h:1151 [inline]
    ida_alloc_range+0x576/0x700 lib/idr.c:447
    hci_conn_hash_alloc_unset net/bluetooth/hci_conn.c:939 [inline]
    hci_conn_add_unset net/bluetooth/hci_conn.c:1089 [inline]
    hci_connect_acl+0x1ef/0x480 net/bluetooth/hci_conn.c:1679
    hci_connect_sco+0x43/0xc10 net/bluetooth/hci_conn.c:1741
    sco_connect net/bluetooth/sco.c:279 [inline]
    sco_sock_connect+0x308/0xfe0 net/bluetooth/sco.c:640
    __sys_connect_file net/socket.c:2054 [inline]
    __sys_connect+0x254/0x320 net/socket.c:2073
    __do_sys_connect net/socket.c:2079 [inline]
    __se_sys_connect net/socket.c:2076 [inline]
    __x64_sys_connect+0x7a/0x90 net/socket.c:2076
    do_syscall_x64 arch/x86/entry/common.c:47 [inline]
    do_syscall_64+0xbe/0x1a0 arch/x86/entry/common.c:78
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

This leak occurs when kmem_cache_alloc_lru() called from xas_alloc()
returns NULL. Propagating this error to ida_alloc_range(), call to
'xas_nomem(&xas, gfp)' returns true and retrying causes an allocation
of a new bitmap, blindly overwriting an existing one. Fix this leak
by just reusing the latter during retry.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 lib/idr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/idr.c b/lib/idr.c
index 69bee5369670..e0af0d4dfd4a 100644
--- a/lib/idr.c
+++ b/lib/idr.c
@@ -456,6 +456,7 @@ int ida_alloc_range(struct ida *ida, unsigned int min, unsigned int max,
 	if (xas_nomem(&xas, gfp)) {
 		xas.xa_index = min / IDA_BITMAP_BITS;
 		bit = min % IDA_BITMAP_BITS;
+		alloc = bitmap;
 		goto retry;
 	}
 	if (bitmap != alloc)
-- 
2.56.1


