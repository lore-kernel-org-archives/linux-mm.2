Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D530E6073A21
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PITJKVsX
Received: by kanga.kvack.org (Postfix)
	id 8A9686B0695; Fri, 18 Dec 2026 14:24:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85A7A6B0696; Fri, 18 Dec 2026 14:24:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 721FE6B0697; Fri, 18 Dec 2026 14:24:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E171D6B0695
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:11 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5A6A240918
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:11 +0000 (UTC)
X-FDA: 85558079502.18.EEF5507
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9604540011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:09 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PITJKVsX;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621849;
	b=LeBlhE2SV85T6rVlvq9bL8T0YT1b66SPAJyZz5SB6TQpliDUKGq5FS+IFA2hkG1LDvnt/f
	Za6w0xC46JFOEszv1L7ziuzPMDDQpLo7UgenRblmuJWvFbzzE+/F260OmGiJSug38BUGJp
	THD1kaN5PNADEI0mT+dJvG/rQnoYgyo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LWtfNzI9lHL6VRhenG50+Oykz2HewLtf4tUM4yKvzww=;
	b=wHvjxeCieV7COR4ycK577T2QGEMXNdXifQPEfXG9wPciRwKTihLJHnrhrySPJdR0eb9NMo
	7ri1bHPTqhWV8jO33CZBLZDn/o1FZ/g/8B2w/fKim36U3vIa0U9fw9k4RNx/UFxaULFI+c
	9Qb8mUnW6ocKu6uDPU/cjqk6Ca/G4zk=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PITJKVsX;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 123A162E94;
	Fri, 18 Dec 2026 19:24:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F591F000DA;
	Fri, 18 Dec 2026 19:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621848;
	bh=LWtfNzI9lHL6VRhenG50+Oykz2HewLtf4tUM4yKvzww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PITJKVsXre/jKHgBP4WsHInAZ/etb2OqoUK+NhJdfvUkGA/fKV9yr+XsL75Z3BmaF
	 pgNAkUSIliYcmVBmGP/P5bv6ZIpLbH7AqDHEB3pZ8r0nGUqsarStbZd6jZlt3Mq1PC
	 jtaYBeylGCmATK0XN1bOIWi/o38lUHbUuki64v041PWcO3FEgWqH/JINhjIMWvtPiX
	 BG0dc5wp7uN1/RVD+4Fnda8yHJxfP8S9yYPaQNKKkxgmxKudfYfejuHv/LdLrorLeS
	 qEY0cRCMnpPoa4FzBpJ1dY0ZGQfZrZXqO4MpzeGAcoi0xq5DNp5ZbGnsfjoJPwW6Wp
	 LaoiLShBeUNbA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:00 +0100
Subject: [PATCH RFC 62/83] watch_queue: allocate before locking the pipe in
 watch_queue_set_size()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-62-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4567; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lWF4+hfSGe7V8uIN9wB/uZ9LtiwNlj5Vlvc1Ve1Pq48=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGslhwLIibvTKOIEvYArVaESankMlW+hPISD0EVpZ7d598uUp
 IkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJYcCAAoJEI6wVtU+7LEtyswQAIgC
 zsQeOzGEbF+upjB7tyD3fDLj2wQxs8ybqrcRQxu91MghX7mBaZwSmOOv6LxDzndFPwZvsDUCAWp
 4OFKK0qmt15GCd2DLa2RixDXohzHWUf7mW1irTNYmzT2nG0mhdh2YVIlJcFjTEYH+eyDE8esXOd
 2i2LJjFdAZmLAMTa3WSTCrOdm3z+bvvlXbvrEDEsXBe/ZiDjs+O6HKEm8ImAP7qZlgDQ8Tmq0SH
 92yx0f2rsYfma8+mXQx4wQ2kSaiLMuKDYiSPWcERralSxHHnpeCJy2r9YhrCXNEyPUXMvAcLIAk
 OkJIUHGCr1uKrTwNdOsieq0LD9zOMdZRsPIOaWTbA7rMWcRKBSAPvW0RnBsBKBuKgyRLjDZ0pdz
 ZF5ZPk6UeHp/d6Hl6vLiRy9M06b6zrL8Kh/cQR/D3GNMvP2NDcY0YgaGBVVW0tIMKgJOEeG+1GJ
 BMMoHxPBn6HrI2BxKi3ExtSGOd+sdr2K7+6M/F5rNX0qyAo2EaQqwhFEYpJ0mG4Rcyo+Tkqbr4U
 iqofN+UposlMm0byXdOe0hMtt13PaS1uFucdXUG2StrcAMiTImaRJL6K6s9JOe9jxArNsGiNA/E
 MtxZB1tAg5PVMRUM8Bhl/ai3bFFBRcJrr56Q4/YOZ4EFbf50nymDuEpmdtSxQtLFkw+JUlvBxN9
 cWqYJ
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9604540011
X-Rspam-User:
X-Stat-Signature: jehug4hgjh9cgku9dj7shijfkgrimgi1
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621849-479351
X-HE-Meta: U2FsdGVkX1+4MLBsoZ8gir4uzrPZQnn0Ab/PVP4PuDVl59YJn08jWmW9iiZ5zVWwl9jWGwz6n9bZQ37G2U07k7erJwzxhUhW0wMEsimk0JPkDbFkDvFRfjCh8z86BfQwtGasHBTshgheUKFtrUDuQ9fGGq/sA3akwIgTvOdLebWTupkWMR/6I/FKBiQWzoCsE1mkQNs7OJpXvFtUTUNxNrGz5DEcn1JuHEuBvlRo5Pt40A8ATaexEDcO09kRuvP71OBjPxwlbMPzQz4J2D1L3PzHGsDDkIXISmKk0HXFZc2jrw7X6JIyC8eNIGrAMWhiyglmwnexOwHV7RQ4GtYnWrrlNBou23PUK28TCvDqrlblKzyHfWJmawaKOMmD3Q7DZKlh1LnmNSMnrgwR2EttLpmVlf5reZGU5EJd34WCziklDOwZyS1u37lOGftCr4Ms13B29VJD7Xgz9cL2Eougd2OU+AaxSUrxtb+0VqJrvngxv4XW1jqVDJoc4XqrxvOmkBR48ijDzm4vXjzj3kEIpo4J3atOwTKJAhqsqSDCG3cM97SoalfVtxtFvtOEoCl0pMA4WqFv2CQL05UP3FKqBfOPnp16iXn1u4ooizH4yl+60Bmamc9QEoBxM52UDu4NBNHyEBq82att101iIkps2iZwH93xRubbKQmRZIU+d8m0SarpGXf+dqL2xVdeN/hyVBF7pahNvEgtnx4axyvHNF8GbhX6AyoEDEaETpJDwWk8E8as9zDeIYLyJ5SKID1Rp3RWiXhy3AIuCYTyc8r2akKYKglb57QYJLIoI+3uWpcAaN3aAGbXjZxqLDu+wjswZj2tMksGVq+bbPOkthTKe28RvQGSQln36Qjl+Hi+SUSTCj4c39g9Q464Yp8ZR6mTkZW3NVA3nSGEZSAeOQ9Gt8QbbA0NN2rE/Lgs64OMSveUVMe+u0MEjCwFlKVboDhj6tgEG/z0nwYwsxsBzPV
 VvYVC4vY
 IKP+nUnhMLFrpa7WZz0CTWY+0OM/VLhv5wm9aD7o8XyAXy9tvbb7XEbA5cu5+Bn7ae1f9yTIJe4VbaJ7DPlsMxxkLqkqeaxDT1Z9PGERiUa+T8Y/L6vxdU6iueiBDBjE9vGDjB3l2Af/jKLVDMJbU62sLouf33YJ9/66dpVP5NTPStr12+8XApsi92F0B9VpDPuHIb6C9NRiKe8edMkwCdxAWh+JI5PDgDTL7glLOm4EgxdSuj/sJzjFmFQq6tsHMW+DhQj8dZRwjqubzZqeknfVZWJXDFL8wwgJTQ1R7q4TlKDZlLKv5uckFNHbGFKSPZfGpNURqLvu4kc9qbb9pfwtKnoU/8oSUsCk0O9oKAnNIE/QESJ/XfcTj6/mDlYZr8OKObjJSCCgB/9C2DcWkNdODmellEMzrSqB7VCNK1rQtmslabU24WodeuA07DOqlNo4NP7E6WvKKtZUHlg2eYIIC4TkV1yBTLBV31EHZQOa3qVyrZf42uK7Q45IUDDb5MGBUZlEBrQS9FOU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

IOC_WATCH_QUEUE_SET_SIZE calls watch_queue_set_size() with the pipe
locked and it allocates the ring, the page array, a page for each page
of notes and the bitmap from there.

Allocate all of it first as it only depends on the requested size. Then
lock the pipe in watch_queue_set_size() like watch_queue_set_filter()
does for the checks and to put it in place. An allocation that failed is
reported after -EBUSY and -EPERM as before. Anything that wasn't used is
freed once the pipe lock is dropped.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c            |  9 ++-----
 kernel/watch_queue.c | 70 ++++++++++++++++++++++++++++++++--------------------
 2 files changed, 45 insertions(+), 34 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 8d60b0af080d..e91b27c1dc2b 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1638,13 +1638,8 @@ static long pipe_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		return put_user(count, (int __user *)arg);
 
 #ifdef CONFIG_WATCH_QUEUE
-	case IOC_WATCH_QUEUE_SET_SIZE: {
-		int ret;
-		__pipe_lock(pipe);
-		ret = watch_queue_set_size(pipe, arg);
-		__pipe_unlock(pipe);
-		return ret;
-	}
+	case IOC_WATCH_QUEUE_SET_SIZE:
+		return watch_queue_set_size(pipe, arg);
 
 	case IOC_WATCH_QUEUE_SET_FILTER:
 		return watch_queue_set_filter(
diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
index ffb28b9ba69b..9ed5e47c5fb6 100644
--- a/kernel/watch_queue.c
+++ b/kernel/watch_queue.c
@@ -243,7 +243,8 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 
 	if (!wqueue)
 		return -ENODEV;
-	if (wqueue->notes)
+	/* This is checked again with the pipe locked. */
+	if (READ_ONCE(wqueue->notes))
 		return -EBUSY;
 
 	if (nr_notes < 1 ||
@@ -252,6 +253,33 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 
 	nr_pages = (nr_notes + WATCH_QUEUE_NOTES_PER_PAGE - 1);
 	nr_pages /= WATCH_QUEUE_NOTES_PER_PAGE;
+	nr_notes = nr_pages * WATCH_QUEUE_NOTES_PER_PAGE;
+
+	/*
+	 * Allocate without the pipe lock. A failure only counts after the
+	 * checks.
+	 */
+	bufs = pipe_alloc_ring(roundup_pow_of_two(nr_notes));
+	bitmap = bitmap_alloc(nr_notes, GFP_KERNEL);
+	pages = kzalloc_objs(struct page *, nr_pages);
+	for (i = 0; pages && i < nr_pages; i++) {
+		pages[i] = alloc_page(GFP_KERNEL);
+		if (!pages[i]) {
+			while (--i >= 0)
+				__free_page(pages[i]);
+			kfree(pages);
+			pages = NULL;
+			break;
+		}
+		pages[i]->private = i * WATCH_QUEUE_NOTES_PER_PAGE;
+	}
+
+	pipe_lock(pipe);
+
+	ret = -EBUSY;
+	if (wqueue->notes)
+		goto out_unlock;
+
 	user_bufs = account_pipe_buffers(pipe->user, pipe->nr_accounted, nr_pages);
 
 	if (nr_pages > pipe->max_usage &&
@@ -262,12 +290,10 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 		goto error;
 	}
 
-	nr_notes = nr_pages * WATCH_QUEUE_NOTES_PER_PAGE;
 	ret = -ENOMEM;
-	bufs = pipe_alloc_ring(roundup_pow_of_two(nr_notes));
-	if (bufs)
-		ret = pipe_resize_ring(pipe, roundup_pow_of_two(nr_notes), &bufs);
-	kfree(bufs);
+	if (!bufs || !bitmap || !pages)
+		goto error;
+	ret = pipe_resize_ring(pipe, roundup_pow_of_two(nr_notes), &bufs);
 	if (ret < 0)
 		goto error;
 
@@ -280,36 +306,26 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 	pipe->max_usage = nr_pages;
 	pipe->nr_accounted = nr_pages;
 
-	ret = -ENOMEM;
-	pages = kzalloc_objs(struct page *, nr_pages);
-	if (!pages)
-		goto error;
-
-	for (i = 0; i < nr_pages; i++) {
-		pages[i] = alloc_page(GFP_KERNEL);
-		if (!pages[i])
-			goto error_p;
-		pages[i]->private = i * WATCH_QUEUE_NOTES_PER_PAGE;
-	}
-
-	bitmap = bitmap_alloc(nr_notes, GFP_KERNEL);
-	if (!bitmap)
-		goto error_p;
-
 	bitmap_fill(bitmap, nr_notes);
 	wqueue->notes = pages;
 	wqueue->notes_bitmap = bitmap;
 	wqueue->nr_pages = nr_pages;
 	/* Pairs with the smp_load_acquire() in post_one_notification(). */
 	smp_store_release(&wqueue->nr_notes, nr_notes);
-	return 0;
+	pages = NULL;
+	bitmap = NULL;
+	goto out_unlock;
 
-error_p:
-	while (--i >= 0)
-		__free_page(pages[i]);
-	kfree(pages);
 error:
 	(void) account_pipe_buffers(pipe->user, nr_pages, pipe->nr_accounted);
+out_unlock:
+	pipe_unlock(pipe);
+	/* The old ring, or what wasn't used. */
+	kfree(bufs);
+	bitmap_free(bitmap);
+	for (i = 0; pages && i < nr_pages; i++)
+		__free_page(pages[i]);
+	kfree(pages);
 	return ret;
 }
 

-- 
2.53.0


