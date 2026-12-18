Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2E8560704F0
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9l5BIQD
Received: by kanga.kvack.org (Postfix)
	id D5C536B05EE; Fri, 18 Dec 2026 14:20:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0D1A6B05EF; Fri, 18 Dec 2026 14:20:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFB2A6B05F1; Fri, 18 Dec 2026 14:20:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8A6336B05EE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:28 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F08D8160752
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:17 +0000 (UTC)
X-FDA: 85558069674.06.059E648
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 227C2180014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:15 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c9l5BIQD;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621616;
	b=aCpRtLG8Ddkl4wG4KmTsYVcpXz6PGq4FZqfonMEGqM4bPnMXugUMKURfhwQyWflZEpSQsr
	rOfj3rtUWZzDENMw6eJWMP9rWZr3h4zt4imcxtwpz5xURgeujydPpDxxWTH+qRxhjJIcJb
	eKaXQQ2MLXBVqKZ3z0kAZEMPUf32tgs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621616;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1z8GMHmudZ1mCgDuN7HMhSqOdnc+b2Ec4DdBaOUy7QA=;
	b=u5K4udd1OSCXz27ANXGYz2Y6QY8DzFo+bF/B0bTLRqyLJt7wz2cucfeNV0PSJX0mr9Up+X
	4mIFjPQPLWbXmcXSUiGG/sQxe2f5M187o6zTXLYAq9CjkYAMzAlvIloy9FM6B1h36TIMbF
	s1m7wtIGkL863dbATWG8vEywJXsqFk4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c9l5BIQD;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 911FF62E1B;
	Fri, 18 Dec 2026 19:20:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12CFE1F000D9;
	Fri, 18 Dec 2026 19:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621615;
	bh=1z8GMHmudZ1mCgDuN7HMhSqOdnc+b2Ec4DdBaOUy7QA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c9l5BIQDMj4Ft+h4Mp/WYOkw1miA0YgfAKNVuERVVOz4sPhilYcueoxw4Jy5mMt09
	 +/O1IkA/i872PvgXSp3odu57suorHCyzoE4szwG20qeYhLX19yS1LWwfiCxk5SJrpA
	 jfh71hWNZL+qMEH+JhQZBR+fZ5Z/gWv0cg8S91lWxf0MN876KTf6PBXfxkSi138gCw
	 /B3rvNWj/NylmO0KwJOdglBJUPbHZnAMbC6o3yANvE8h/SQoKPq9UlVS/KmJClnAgh
	 C3UD1uqO5bwqIaSExG4YjogMamxng646HTlys0KreOoqYkyXz29gYV4KpuBXpvzqNb
	 tAQSNDYosQbVw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:11 +0100
Subject: [PATCH RFC 13/83] pipe: don't request a full page when less is
 left to copy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-13-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1555; i=brauner@kernel.org;
 h=from:subject:message-id; bh=65lvmLotluxzf4UlSyJKvfvyAHlw9WsCzEo0G6JUC4Q=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYazqQgIYbrz804b2tp35VCOPC9knMjiIGrSm
 US9+HNpGpmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGswAKCRCOsFbVPuyx
 LSO7D/458Hv7YhMa4xfJKMkxF79aVgN5tHBeJm/+czIhpRldAMuxM+9jj9cWwj/PVUpKnV0Zx8K
 JyRKa/9H5qYQT7+BWeGtaUdVmCejxioWpqmU15F7lRjLgILA8DXyRpjQenVix//2KnVRohSkK9C
 vyAxFjSCLlFOxujOpAUeXb9iV3TvQYqYVrNFb4XHzQ6dzKgbV/Vlr6tnacIQcVWAaU4+rN2+lGF
 /ifXgcvrjgZOvNuDWdQj47nar3+ahN1+aILi9l4vKUPOu4XKKY8nNtFxcBE3UDCz+nq64HoNU0u
 UI6LBZq5lcGcQkZsToZHXI1koDFosfQu+YJPXbysYaoi9cDZ2Jy4/+CQX2gLZHPY+SJgwp4MoNq
 YKN56jYmQkgRmLYOSzGktH3oEQzGtdFM1LSWLmERal7qwBv2SgYR11oQlCuez+XVf+LAPdmKqxf
 RDG4Z/g+YuYKznS6SFPSZkKrdudU3kiARcyvJLoKkPlUvCaYgxyC+pbe02rNJvN6CKZAC5xuw4l
 H4LeaodasdEn3t1wX/oV0uROOIWPdHY6g3QE3G9BQ7/Lc//Oi5e+dqDKsgqPwYmKXcrhjdGwOhZ
 MIZBRU4iTsBo45YH1clIAie3aZmc6FRWU0o4mAaJ7vi+ZFAfwIgaSNe5aeH+uX1vMYgOWVfpFAC
 Wlf9YKMmB8dHBMQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: 227C2180014
X-Rspamd-Server: rspam03
X-Stat-Signature: 3oomgko4d1cobf3ys7r1i5b4j67ey84w
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621615-933515
X-HE-Meta: U2FsdGVkX18H9oIIPVx5/rr9saakJJ1hI5EE0Kxia9pDcx1FzOgwVrYwR15CzpytjqTrACu1y/tn/WtHwTjsPBz4trW/U+hPmZzwq2eAvPLHyzfXlH3e+nAMaY9l5DmgQH1MLMYbNd/Fyt1KRh1jK7VN/nKnytPbA9n2kYfytzIJgA1UawTvBNVy/ljGcjpT2D4uoj9n6iluEjkHooKkKgOpExYDlBhlAdO2HeteL6otEfMUDgoXj5Bn7WOG4HONlV3J1UYOVAhPVDoIcKpd3qYXfy56X4RvhTW1yx0QJ4lEnf/Jr56qDsvsuVKHXdQgQ1fSsVOoc3NssqMYANLr3tw1QesmZTafguN0cnLWITKy6aDBykgMe5GiCrziesTS0WJxgDb1ebHa2f/g1qrDEvb6ZxTMDDkS9qaQGJAC5YF3h3TAxn5i+ND0OYaHo/whm4QXDsG+6lA36zb7YWro/OM22t3jJqxwH3ziU43BxEXfpTL3odGAEleIM+RosUrijKDXqANsN/0tyNLrPghC/BBaKmfQYoymK7ku/oEirOoSSgKZN6m8WSr+YM8VhGoQkFYE9t7gusveTwrp0VeDX0/wo9EjTJfZ16F3TPw8GIC/+Lsjp8Gkep42lzQHcODzrlc2WlzLKzYpN9f66A79SRkNueYjv2LiHkAUIdiRsTvOxURGNb7y7APeYdwNncyze1zUPanH7/8Lw5XdrB2lWdw4He7txqvJEKKeGv0K0p9ouKaK4brQjxsIY8Lpl7XwurF94BaRiYimcSFwTw1q7oUFrEuXm8ltzADEfGaxTT57It7GlufmxHRcYZlztB08KRbkZlD+pZ28bkCxkWtXlzjJScJqJKBEZJPKWUHu5krt4D6gGaAae3LYM6c6L0qleTvXGB7e5nDJUgjDacneOfNEGlaVLXwXWwgXqIP7pU3PecqgOe4l2w0tdix8E0IHLLqM4DSe7rTXmLedPl3
 a5jtURHw
 x+T3XSMWXwNdFwggsiNajTP2My61OIuTaXCd+u2ZbS9m3CJbOgRzE2ekjQYhRfE8CKoUSVZLLXrL5onf7sPpcF/ol4DrLJU5cLiW6+XHG6xn+fwSH5RY2RrlM9LRrKre50qt2i0SI7wLymeybxkVffuNeNOFkNR5Ix/FIlb+vTppKLeAVY6nIBqe4T4wB/x6cYuyNxh5SXcnfMKvXytafyvkgA0+b/HA7SxRMsFDs7bjIvdD/YjExDAUF0wXuOHfK0adfUnAUQoi8/cJytkDqNXy2N3EF6YuALLM1SgfGlW5nNP8+qUorRRG+fbMrtzJonHd+IACNztLFMP22UaJ7m/LJkeU7yy4jQvQ2cULMmKqi+N1sRu9Uxi/+AKADsRtcUgNr5IjrsR1ROIok2wZB1pq9l4o5MCI39eB3EH0pQwq078t+z9egt+5dANKrfNLBRXICYzb64x6dOomrD8bqAqP0t5GTUe7mbGdr+BLkV9HQyomwkYE4UaEfSQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

anon_pipe_write() requests PAGE_SIZE bytes from copy_page_from_iter()
when it copies into a new page. If the write has less than that left
the helper copies what is there and then loops once more for the
remaining bytes. It maps the page again and calls _copy_from_iter()
with nothing left to copy. Every write that doesn't end on a page
boundary does that.

Only request what is left if that is less than a page. The check for a
short copy stays as it is.

This gets rid of 50 instructions for a write that doesn't end on a
page boundary. The min_t() adds 3 instructions for each full page that
is written.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index d0903aa16a84..1517cc492381 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -543,6 +543,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
 			struct pipe_buffer *buf;
 			struct page *page;
+			size_t len;
 			int copied;
 
 			page = anon_pipe_get_page(pipe);
@@ -552,7 +553,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 				break;
 			}
 
-			copied = copy_page_from_iter(page, 0, PAGE_SIZE, from);
+			len = min_t(size_t, PAGE_SIZE, iov_iter_count(from));
+			copied = copy_page_from_iter(page, 0, len, from);
 			if (unlikely(copied < PAGE_SIZE && iov_iter_count(from))) {
 				anon_pipe_put_page(pipe, page);
 				if (!ret)

-- 
2.53.0


