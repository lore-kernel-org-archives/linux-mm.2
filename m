Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67834606C686
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7V40viv
Received: by kanga.kvack.org (Postfix)
	id E20FE6B0655; Fri, 18 Dec 2026 14:21:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAAFC6B0657; Fri, 18 Dec 2026 14:21:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C72316B0658; Fri, 18 Dec 2026 14:21:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9D1646B0655
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:05 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 095808095B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:05 +0000 (UTC)
X-FDA: 85558071690.05.BB8A29D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4C0B9180016
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:03 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m7V40viv;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621663;
	b=ds6GO2lMIfhKatcvXCo+WHgkU0W2aycPqXWYl/OH2cYiD5Qwh4m/fIJ62YxhckMQaDXdtB
	lyXXakf/Cu/l9ohP8hDUX4E8o9FWE+tJSYSneJSj6YZ3yw5AsgrHQDG24yVmOZWeYqp1IT
	d8mHcj6yfOoNpYWFjXX+gRmibzAqgLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621663;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bniviSYXV2cL+8qs5UEovaYkilsweJoPctmYr+2NqP8=;
	b=oSiSTuk5FwXwGVKFzcLL91xCFivpLgGNduBx/1FQ3ehwI+L3DIb7yXVfd8P8eGMqUoId3s
	y3u0GcMSBiPJ6/KSLS1c4jRWZ4BgxIhj6W1IQdyjTw/dqbJk1TgqTIn7wGHdFjIxK3MFFK
	PZH0wHlnv5WtfraDUSQMU9raUoexKTM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m7V40viv;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D6DA8611AD;
	Fri, 18 Dec 2026 19:21:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513AF1F000DB;
	Fri, 18 Dec 2026 19:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621662;
	bh=bniviSYXV2cL+8qs5UEovaYkilsweJoPctmYr+2NqP8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=m7V40vivusOeeAXlv+bfQmElzcWXdawftkOXK7Q64Y93PBmZwFGZ7k5Ffx1aYTtNx
	 tY8oYZPpBUgrJ1Lp0KkkTanbh8DNNbV7W3J3fTE7U86WSGQqUXkGhKIhRbK1pmsVl5
	 wtLEj1Bt6u9Wcs1NZJ94TJsQJSLbupbNzwXx6KuNp4iuEX1pmc5NVieYlpFEHaqcRI
	 QnsPalmCombZSmhEdAA76zfkFn12nUvFzojBxYr54Ee2mO1TAGbQBH0FqOZtK8ihaS
	 spZ38/aS27Oz3ipFMhZboew+ccAGjI+i0d5fz93vNCadmnlgljTjuo0HxneEjwtAGr
	 T63kn5uH7bapA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:21 +0100
Subject: [PATCH RFC 23/83] pipe: move the count of the page pool before its
 pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-23-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1191; i=brauner@kernel.org;
 h=from:subject:message-id; bh=vaQ5pzu0urhy+M1PZI1zwpVRbuLCGBOz9Bg/XVKlSZM=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGslhsOhwyi3Ogs9JycNJ+ZRHh+mNhRPrXFEaCHn+rT3xiDPd
 YkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJYbDAAoJEI6wVtU+7LEtbwIP+gOx
 WznoltuDs9OIk9mDOswsp4nuKLF98UheNy34loiIvt4ANe+F9EuI5AlvC+B7JBENrrGYVKFKtVr
 OjYtfr6G4bZS4NQgmYhOcT1oVYazGprF8LBp3jju8q9Jy50P6TNN+ke4eBEsOQlEVrkEZ+KBmgw
 ERfQmGIMv+MPn6jlKnM0zat1ux9AbYTc8TN4kFK+XYGrNOulDMbC+XYSRPv0/hSHmJIEU5xcKXd
 jkXpV8zPQFYYN9O8KaqxZUYP10GJWfB32VsRInPJZY2EdGbnC7tFUG0ZZReKnTeGXB+BywEKROQ
 N5sLKTLtRclpKOTSXwBkwL/J24+d8mvAnZUGXNK/eGXx4uOhrUNkysYYTkkOk6DSEvJKcBSg25l
 VAlRSebzRXXsh6oKd7qSNZKhOq5lh2PKFfDmjbA84Qk6ee9vRoCguaVr/ZEAblMBzDJuPKD2izI
 L4iePYdps9Qliq+g7lhBL/PFpsDA8IiO3RUOp6cGZ1sVo4t1qhnXee6x7FE9h/Sxk3Xz/uj9Z8E
 jqTAT7H/3khy/tc12BWzm4E3isnVa1ogsX9YK1Wx0j/EdemsawhxCa1MJPTXJK9F7OqdBqWHcyw
 NRhqxvYxL4IUiPLrnLTzDXc40JJNQpiDcXF36fiPP+hZq63GoYxW36gCpEce2q3LZDstTe6rVGi
 j5WVS
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4C0B9180016
X-Rspam-User:
X-Stat-Signature: k6jyzksba8o1kh7qgx5aw75qchamwdra
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621663-676628
X-HE-Meta: U2FsdGVkX180tBbLeFoNUO7upBFFNfZ7nXm88zoz2SPmlHLaSY1i+GLMVgU4ORi/jqv83O7j+ysRS4EonvU10KyrVuSWGTFUiQcbWycEYpQMqV+TL/6g0MeZXTOzWKWW+e3Y3rcXVzOmJTxxXTl/iSyqgBIkrQGZMvnVJxF0w74Qq1xLabR6IUzyz+cE1EIB/4iGVFfxrPBJ8Ru/Kzrs8wJ07O4mD3KQKRYeAt72ReAAqmqfxu5MvlcgvonzJA8I8vCIHYJFUv8phsq+zZXzWtGT7lBFMk1H/GmUlTMOlsk9+vAB1iLd+d5qu92jHJJCJ53Urgj3gpSfIKXL16gr3GdT0jiefIAoIr0Twl3YzXPckuQGyJaXhmR+axpghKXeG5g2WmOSe3GS+GdQzwzuc+3YUmNiRaz/XwbN8LbNAsskSnq75Q33Tn1PuNK9N5re8+etw1jVZHhioJwMKgTBFhZX7xdOtJGd6/2k2WQJxK7R5HPb0KEt2ohhWjEROpzyZdED/W1baJiDk2/2HowvWLLkMvCphP8xcfiPV4ijiOyHIzLayNGmz180Kgfe51EQGt5Xqf1/VNrTVlGyhHnMnW/qQ9hT/ngOvAvJuvROh3W8TCTAi1bpC340cGH/9K8jMV3zf8vPxek6WWHeCx/r4ikwtfz0RzzfPtUe3EPZavQqHukuUNCWoJSQttcbPIioWRGmvH7TW7zLUgzAIRwJoTo7ZczRW+T18DnN61OtwYO58mglqkDL6vwtfKACvIrVCSOmnrqSszORYLc80pMxsKEA5rPTusA4qwEb7jXdBbrU88Y2mApvrQRnqS7Gkh0YiL8U53Wtdjx55NkJY+U3zy1pYfqbd9RFHVgmTpXCaC57sTpQ/wV//IgRETDytou0r41OmkPSqb1RnBfUThzDKYlWkAGoYRRMGacEojpG/ShX+WJ+XJp+RNZ97alThqMR7FsMl20DdBwVBGm38fI
 ernA1rtN
 rMkGMVAsrMDOkYs2neLY1IdYSvdhu9OnAV1g+2II2plcDyqGDiGx0zXLOIE7iBnwGL7rfVXWslL2/t1foz1EgQE6LUS+FrEyWE9XVoNckHJiiLC/y/GIyS8GunBGRQ+Z1njifJl4ZC5aMI33+h2jFPDsC+hAHMw36VYAVxvgHJD8OBjzXZpOHy3eJQh+Dr7W0kP6gdO3tmaqrNaiDdqW5wb+Fn3zXd8cQFlhhkn4vDpCm8xfNm3Bqv2E94kMhfZSwQQvFkKeQ02yvBQIQ7gXNQQjeOVAX/ObCq9GkqHdS49djPcNtBw1mGpfpsdmrTQxB9mSjhjTqv2KV0bYuMRE/ngPhn44gC3QGps/npYO3Pz8kBqiRNeic67iUEmKu/4khxxRPLpZI0fPxnkO1ipGisVhVAyXvNYC6TSBmFbTu+VWK22XqD1u0DDicw4wcgfRBaes1f2yNRReDZZq2t7zvyiEQvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pipe->flags is an unsigned long where pseudo_edgetrigger was a bool.
With CONFIG_WATCH_QUEUE that moves the page pool of the pipe by 8 bytes
and pipe->prealloc.count ends up on the cacheline of pipe->bufs and the
fasync pointers. Each read and write reads those and most of them take
a page from the pool or put one back.

So move pipe->prealloc.count before pipe->prealloc.pages. This keeps it
off that cacheline even when the next patches add more members before
the pool.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/pipe_fs_i.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 8cb2fc9e8056..a35d8564303a 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -69,9 +69,10 @@ union pipe_index {
  * and trimmed down to PIPE_PREALLOC_KEEP after a write completes.
  */
 struct anon_pipe_prealloc {
-	struct page *pages[PIPE_PREALLOC_MAX];
-
+	/* Before @pages so it doesn't share a cacheline with pipe->bufs. */
 	unsigned int __data_racy count;
+
+	struct page *pages[PIPE_PREALLOC_MAX];
 };
 
 /*

-- 
2.53.0


