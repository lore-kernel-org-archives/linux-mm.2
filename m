Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 854B0606A686
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/Sdikgl
Received: by kanga.kvack.org (Postfix)
	id 28F6E6B0694; Fri, 18 Dec 2026 14:24:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 240586B0695; Fri, 18 Dec 2026 14:24:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BA196B0696; Fri, 18 Dec 2026 14:24:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 659206B0694
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:07 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B5B4912091F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:06 +0000 (UTC)
X-FDA: 85558079292.17.9FB76F6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id D507E14000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:04 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="V/Sdikgl";
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621845;
	b=eO9guq3YK1WsbvPq+rMspAP2LzDotieZYSeH/EU6d7bzq6/c8deFmspUZ1G7svnks7oA1g
	yQcSST1wxeBDszCoZ2E1teL8rObBwnPWMnJTBFDi6wVJE9d9FpDYXQu8e6KnM7h//jxFco
	KFDwNoaW0MoHA/9Nvx27w1Th4Umcn/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621845;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1PNeTKEGawwhyxAYOnlRfgBJ10mYoeSFzUAbC9stqFY=;
	b=qVGWvWGYTmrmwwSZJvNzLZYrB8QQvpCsJQbVqc3UI7fsaCM5m8THUbetA6QVPX+AD4eRMG
	+pbZfcCjE2mp8RUPDdGPIF258T91Qb6DfDgoOBFpxde2X7RHNJPIO5ZJDT8cZUCHmlBKcO
	vpwhpIx1pmWazhhf56q6FNFg2vpgPew=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="V/Sdikgl";
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3693D40414;
	Fri, 18 Dec 2026 19:24:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F851F000D9;
	Fri, 18 Dec 2026 19:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621844;
	bh=1PNeTKEGawwhyxAYOnlRfgBJ10mYoeSFzUAbC9stqFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V/SdikglnYUR7vg6W9xOu8e8xIaNudLRcCLYLtjzjMa47dsdj0tK4Z2Tk67r4WlGB
	 BYuDaTyB70twVFTdutPDKrZBp/0zGQZJdpBmzlGPK1OVtNmjTD2o4Bg0b43GPVxDZo
	 opHBzy3oFvowTEYBSnX6K/rpl3upXbS4FIAd7tk0QdL8SFZr0fBZPzVwEwZtLmbMSR
	 UBiIDKQJlwRgRLh4lGHy6tuf0sId4k2ML1Wa6BRmbquJej1zjg0gvMPEguSW3uBLhQ
	 oZenv94feF5poA4HMyHq3J+TlVWnL56lTmtHO9RYOCo5bIP5CYu/XBcJmpdL8QS1d6
	 NXPm9v1KI55jw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:59 +0100
Subject: [PATCH RFC 61/83] virtio_console: allocate before the pipe is
 locked in splice_write
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-61-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3166; i=brauner@kernel.org;
 h=from:subject:message-id; bh=vkYNwX57C8uW/49jMInBAuaqpW1ML1qC31/63zXLOdA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcAbT9rhjHe6Qec/ZSuNzcFL6jcPH5f3Xy/I
 KkHrfw9+kyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHAAAKCRCOsFbVPuyx
 LYZLEADI2d88x76dOQFbMd8FOonjNZyV7YWbB3yej/hT17ot2kAP0FKFDAjeJxUdIiNDOTHtdkb
 WJuGakb7KGiKeLIfII/93IiiH7mzy0MUcxnkzxl4qzLnKJuc5pJ5x6JP0cxBxuKKx4DmHnX/ep9
 mtz0M00kiYqEOl1hYPUaj7iJIndc7nPdhHQMANnBA02T9R1tZWhmjYVfjK08czfuiLYGvoGBLkV
 D/WQ/dnPzQrhxupRTfq6+ai8eTSjCrS5NMimbQQZW/hWN3141MtsEefxJ5tjJcm9cRo9fcoJnlk
 W4DXWfLqKFWgNGdhQIF4+5Ja/fsNILTTb6QrAGJkhAGa2UvqvYnDkHtrqkD2CQecn7lm3H2fAPE
 VBrShEXqpTkx+rkQ5rFTEl2inmfo8O9gStdCId3j49xUr1Gj8WXkfxY+taqq413VcM1Fi0mlB5U
 eR+LTRUhvfJ+1gACPVOnaoi19Y7LPBCHNkSTU5g1j9QFyuiwCIXWND/PweNQVLaMVg9+vlIS/QR
 +me1zJSz9XKjMkSUD/2nSeyzKjXIz5tRiEddXyzAXgSCm0//zDAHIStmDwUC5vxOZOebiIGW0NI
 oEO41joDB237UKSFGtjJeeX8GTTqR0LD/ZiLwjo90KNUkYqtj8X/nMQorqcUoeZ7g6zFuOiwwfm
 uFfo67vzEhcjGug==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D507E14000C
X-Rspam-User:
X-Stat-Signature: djzshs1b8tha8owegqmuyimwxhgud8eo
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621844-420444
X-HE-Meta: U2FsdGVkX19pHR7hoa66xwZUZNytLhoGPsqOiCDrBxIGjuWQNVpkRbTOkPs2Y/vCmEJZRUyFp1BzLaBZT/B8akVv1NlCvxmjcb2XUoHSImptJJE0tm7FYuB+XLOv/y0B91/72bYzf07/MzAzc5xydjX/PUyH9fRnu+/n6jeTi6WP3O9J7CbEpEKq3daKzb2jJDwbHHd11Ej0hm2kmYde1ndFQr8s3ANOOoCRLWK1/F45H1LU931n+M/DO/v6Lnz7ZOHnhmM8Stk2k8i+DuMAUXYvUtnmRxHJl8CJHo/slkrTSI1/oIjxK0t8x8K+v+jEkteB1odD5RqQ50YPIfZX58uOkn+RP9ASm/aJ1iqlNuBgSTOZNhI/+Z9TK2wyQYgzu8FCvxQIguNobJYcnffxitkqhZZtXegUwh9eW7wSJqHFkn8u3QoKmJ2D11S7FX0ydZzi38dnu+rgPWjwweGL3qtKktb1C5eB4yxkNUMROUwT5+KYDgn7wdp/1hDp5lrpKZHCaOE9R4L2/FdD1QPcokbXhRU7L0GLl+qKQlD28bAY3iyvBHim1sw/rh2VaPchRVqPSoRQonqgFdIx6vDSoCAZjFKMMMpXYIw3ccPdMWfsg1PLSWHrE02dZa+AwWbuti3H8MH5ItSND/B8nfRKfra3Zd2O2SDhlB0QXX9Np/Pap3NcD0AQL/EEZFhDVuz3AZgzRqQgD0kMhl6bkUHXGPfdWhohDgti36H6GAzoFBafFAsFmbwi1x15+dnv8k6mYtqy+SDcitF0W2lu/OGppwqEbBMfqnjobYpqM+wCsoobI24wjLRyEF6d+dAoHqFEEPAxYWNIXJfB7ddc0+wn4ZFj/dACwUc7rPkxTWcaNLD9iK5etp3MDQf15vBChsTbDQ1nZdG4w/t8qwAMZLRYI0Szh0VQ1TFJGjsFbOpoiQzrNjYwJSuuywP2qmcQBuQ3YnlIUJyTsDGjVOsuvSK
 Fl4lDel8
 7wwPLbHY/7ceoS0hq8oHol/d/wUbqtHLMv1P9Y7HwzKRUR0ye8KP9rzgd7895cdSnoz3QVMSbWaXpWjzlXOX2JXV770zkOzK0kG6F3sCZZithJCWcOHOatgIb8SKMNNmCdUykz1/Jsb8BhBrAf6W+NBiBEpqGH7hiIq7hJqiot1ODYcKXs5xr84c1OqJbX6L+3JWvkpIyEVEpkLQ8wepM4pcxek6RglwtexBjRzh4i2uUViA5/3NM/kW8pxle7OS3KChNLAHzBpkL41BnKmhPSm8xjbucYS56W5ahBk4wFWTUVYo/0MAniqCUBrG4YGJdnu2euNYg/HWwL1lK9NiaA177rYcAFG693fzoHCD1hEMccNyZmS7SawXBCISOYO3uDEJJtuaQniYsI+vZaFNvCAESznx4JelACuLBLPHkPcn1YT/+VBL1Ot+1BbdptOAdNQCQwW5flyrCN4ttYPTCrqasl2WtTwcFY40zDB7UtjUdl9Jc+KNsB5+zX8yjnEYlR8KlMhpnJHlIAB0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

port_fops_splice_write() allocates its port_buffer and a page for each
pipe buffer with the pipe locked. The pages are allocated in
pipe_to_sg() which runs under __splice_from_pipe(). Allocate both
beforehand for the buffers that are in the pipe at that point and let
pipe_to_sg() use the pages that are already in the scatterlist. If more
buffers showed up in the meantime the splice doesn't take all of them
which it may do anyway. The pages that weren't used are freed once the
pipe lock is dropped.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 drivers/char/virtio_console.c | 58 ++++++++++++++++++++++++++-----------------
 1 file changed, 35 insertions(+), 23 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 36588f8cefd8..20a5d309d897 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -897,9 +897,8 @@ static int pipe_to_sg(struct pipe_inode_info *pipe, struct pipe_buffer *buf,
 	if (sgl->n == sgl->size)
 		return 0;
 
-	page = alloc_page(GFP_KERNEL);
-	if (!page)
-		return -ENOMEM;
+	/* Allocated before the pipe was locked. */
+	page = sg_page(&sgl->sg[sgl->n]);
 
 	offset = sd->pos & ~PAGE_MASK;
 
@@ -933,7 +932,7 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 		.pos = *ppos,
 		.u.data = &sgl,
 	};
-	unsigned int occupancy;
+	unsigned int occupancy, n;
 
 	/*
 	 * Rproc_serial does not yet support splice. To support splice
@@ -956,36 +955,49 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 	if (ret < 0)
 		return ret;
 
-	pipe_lock(pipe);
-	ret = 0;
-	if (pipe_is_empty(pipe))
-		goto error_out;
-
-	occupancy = pipe_buf_usage(pipe);
+	/*
+	 * Allocate a page for each buffer that is in the pipe now, without the
+	 * pipe lock.
+	 */
+	occupancy = pipe_buf_usage_lockless(pipe);
+	if (!occupancy)
+		return 0;
 	buf = alloc_buf(port->portdev->vdev, 0, occupancy, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+	sg_init_table(buf->sg, occupancy);
+	for (n = 0; n < occupancy; n++) {
+		struct page *page = alloc_page(GFP_KERNEL);
 
-	if (!buf) {
+		if (!page)
+			break;
+		sg_set_page(&buf->sg[n], page, 0, 0);
+	}
+	if (!n) {
 		ret = -ENOMEM;
-		goto error_out;
+		goto out_free;
 	}
 
 	sgl.n = 0;
 	sgl.len = 0;
-	sgl.size = occupancy;
+	sgl.size = n;
 	sgl.sg = buf->sg;
-	sg_init_table(sgl.sg, sgl.size);
-	ret = __splice_from_pipe(pipe, &sd, pipe_to_sg);
-	pipe_unlock(pipe);
 
-	if (likely(ret > 0))
-		ret = __send_to_port(port, buf->sg, sgl.n, sgl.len, buf, true);
-	else
-		free_buf(buf, true);
+	pipe_lock(pipe);
+	if (!pipe_is_empty(pipe))
+		ret = __splice_from_pipe(pipe, &sd, pipe_to_sg);
+	pipe_unlock(pipe);
 
-	return ret;
+	/* The pages it didn't need. */
+	for (n = sgl.n; n < sgl.size; n++) {
+		put_page(sg_page(&buf->sg[n]));
+		sg_assign_page(&buf->sg[n], NULL);
+	}
 
-error_out:
-	pipe_unlock(pipe);
+	if (likely(ret > 0))
+		return __send_to_port(port, buf->sg, sgl.n, sgl.len, buf, true);
+out_free:
+	free_buf(buf, true);
 	return ret;
 }
 

-- 
2.53.0


