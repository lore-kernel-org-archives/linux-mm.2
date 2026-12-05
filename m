Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DC07606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 23:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NetoKGO8
Received: by kanga.kvack.org (Postfix)
	id B18706B00EF; Sat,  5 Dec 2026 18:50:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC9576B05B1; Sat,  5 Dec 2026 18:50:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B7F06B05B2; Sat,  5 Dec 2026 18:50:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 645376B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:50:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A78954077B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:50:26 +0000 (UTC)
X-FDA: 85511576052.05.307151E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id D86F540007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:50:24 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=NetoKGO8;
	spf=pass (imf01.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796514625;
	b=nVuXFbVee5idww8+ywAs8mPhCHbjWinjKREyG9Qjbp+0t6fA4ezYx+w1Nx0INRemaYYioi
	BP1wVkTSLnp+BubEw29AQZOPJZlPPDKeHLo63KQ3mdWphXigvwRzvxz47fmznuaX3ibOns
	CuEEhkThol0ZIS6nsPPsi/AARhKC8tA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796514625;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dSnMON8dqwkXR9JgqYE9fOSObLO8JoWW0btD///fWzE=;
	b=gSnUpWh/blmsagI6LG7NDlpcybHUxqJ9rLd+zFxD6t3n+imQA1xrYNY2KWqh/EbTTN6llP
	Ym4Coezr4z3vq5NAfJUBSUqVVhrrLxStR+zs4T7F+KKB2osec1oLWlvJjvayyPpYqS4bIw
	rJLgdfcLZcAULp8FMEsjDfmibVPTovk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=NetoKGO8;
	spf=pass (imf01.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFB63423BC;
	Sat,  5 Dec 2026 23:50:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870EA1F00A07;
	Sat,  5 Dec 2026 23:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796514623;
	bh=dSnMON8dqwkXR9JgqYE9fOSObLO8JoWW0btD///fWzE=;
	h=Date:From:To:Subject:In-Reply-To:References;
	b=NetoKGO8WFglrkF59zv79b6+dPzukj9p1NRZas/3se9X9RQ6Ot5/kJExdPpch/QTb
	 cHtLHeCvf2qUEVm2Gkja2UVf1FYLFNxIEk3TVGHxrdRCEVIwNMNjw9ADQBVE8qK0nI
	 UIUk9LIWVIjqwMmcSTUbTI6v5UtOxWpxqCURW92o=
Date: Sat, 5 Dec 2026 15:50:23 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Ziheng Wei <zihengw03@163.com>, Jason Gunthorpe <jgg@ziepe.ca>, Leon
 Romanovsky <leon@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] lib/test_hmm: hold devmem_lock in
 dmirror_fops_release()
Message-Id: <20261205155023.075eafd003c2d06fee0d88c3@linux-foundation.org>
In-Reply-To: <20261205143401.46fc7200cfde7914ca7e34a6@linux-foundation.org>
References: <20261205074354.83986-1-zihengw03@163.com>
	<20261205143401.46fc7200cfde7914ca7e34a6@linux-foundation.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D86F540007
X-Rspam-User:
X-Stat-Signature: oyh7j1kjkcecke646hir4w4gtnuhoymm
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796514624-897100
X-HE-Meta: U2FsdGVkX185eke+WnL0k5/DdSi4fsPnLV/5oxldFyC/DAC709denrDpcrRRIriLWpZFXGhvLnRlfttdsZUuvVLx+BlAiZQLTPZuQAUADXtzTyXJ2gK6MZYQbnDJdgCjFBRFVu1epeXLV3XQhIah+f2oWCgKgo9ljPUgrN0HTz842bb58OkmZUwfR5juK9CXWnvTkubFXlA8hJEtogUkyBQUsJ6CiQUOOxVVA8xVA0u5MnyIYAyO0pOjaEICEeeufYcuR9SwsUqY1G/LXM9wCOBZTR+Sz+Awf0/ZKFyu2sle6SjP4PQHIWufLUz7Abu5HFc0m5RbiIi3OiVM76QFFfer2DaFIyQd1lsyz9UVmKPpOymDDeBDTgRd71xaJP5QrG2NMJyGzxQyA3KuGNevJ6+7Ur/Vhgb3en/vI1z5PMbKyCQMBbkR27gHpbBFFkaVBH5ev8+sTAw+O1PU8d2CrXTk4VyYJ9SfeImUFz4x/ajip2zXvBXNt0m2fUmjjIL1JFfmnGrntyqYKOfUeQENjLuyP0XNU1YfYEkA1ohxqCpLvCKsIS1Sb5+eWR32QNYYupDOoH49ALcaEcXXofqedUbS87mc9UKI6mhmbQb5rllreLmAsxDhzB7dSDld9KFTtisT3TjByWRCSBlHScHejgzLVXPgOWluzblzhD3dHdG6zhr0aJpyVf2vRWLP8cbK3wy4X5kDG+xdJgDQCfnbo4UTLTG6Bslnjeg6vuGgLhgieXf3JkZRH21WH13SnWKcRauuh4WMTQ7qUNFwEPFBKoydAIFujKxiB7yWlQc1k+7FkFT5UuSVRlHRKDNbWzxi+Wb++1uZCUU3+CxRJlg4guEoEU6Ktj6LOrVMN0kFQEBXARgBFPIyevLLfGgOMotZLGT1x/Wg7Yr6QL1Yhn1F4O/BSQjOO7f5Y4JRtcRwRpfgz/4QqOdzzWaOd+P1ZfnNNuh3pKI6HnvFWTSMXC7
 6V1rYLFy
 /WP5C9G1h/B08MeinbvMRssflNLfvea9MZqNzBgDzh3/r1sUMxcuvay2MNswF60AWoGM9MQ//hilApNBHvI4ZEJx8SQkF5aEgD2YEpfPs7wu3JIotMyVNpDCCf7S+cDjq16jbTPEQuskawdaHP/aOY2yaLLNmg8hMirziuejXYWYlDvvpCeGJhQ+2QvwRM8pEJdq/hZx8jSUXtb5+kGuledhMF6uff6uGhcOSHuCqjorlUBZquB42X91WFQoVq7qDWse0lrr8Ds+4i4QyofMvIPJ5VH0r9PAQAb57GmaYpq7QIt4FJilQEkvtaTGV33lEeL4uqt02p3wDVgLBpHhjzzkC0XYI5oPelQmOvDznLAUtGN9fms8G3RufYDf+eE9myto8uG/TSIGVcYcX/MyDiWzBEzdpe4b5KqhEMJvyq2gtKiknavvomotCzCqDQWwlP1XASfFe1zMZ555ZWOSuv8TAU0lECIzW0/UNNl8wIukETyxJzgggYrfRNBj5pYXZxhpBeBDDem0jXEeHvYirpuQ1+CYj4bK4fCqBgM6hpLkJldssa27GQqdYhFDKhO5nSpqP3jyFexUxXt+0sQQjZdbuZouZbhITEX6kKiQ3x3VTMPtbzu5XPtcUsJuC/9Gn83r05TtGgPWyeDhiPZI6ifvEBDYHRu6fQ3Cl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 5 Dec 2026 14:34:01 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> On Sat,  5 Dec 2026 15:43:54 +0800 Ziheng Wei <zihengw03@163.com> wrote:
> 
> > dmirror_fops_release() iterates mdevice->devmem_chunks[0..devmem_count-1]
> > and calls dmirror_device_evict_chunk() without holding
> > mdevice->devmem_lock. A concurrent HMM_DMIRROR_RELEASE ioctl calling
> > dmirror_device_remove_chunks() under devmem_lock can free each chunk and
> > the devmem_chunks array while dmirror_fops_release() is walking them,
> > causing a use-after-free.
> > 
> > Protect the devmem_chunks walk in dmirror_fops_release() with
> > mdevice->devmem_lock, matching dmirror_device_remove_chunks().
> > 
> > Found by LLM-assisted static analysis.
> 
> lgtm, thanks.
> 
> > Compile-tested on x86_64.
> 
> That's a bit concerning.  Please find a way to runtime test things. 
> Your LLM might already be able to do this in its own sandbox.
> 

I A/B tested it.

: On A, close entered the chunk walk, then a concurrent RELEASE freed the
: chunk before close resumed.  The test detected the unsafe access and
: stopped before dereferencing freed memory.  On B, the new lock kept
: RELEASE out until close finished.  Both operations returned
: successfully.

LLM found and fixed a similar race in there:

From: Andrew Morton <akpm@linux-foundation.org>
Subject: lib/test_hmm: serialize chunk removal with migration
Date: Sat, 05 Dec 2026 14:37:30 -0800

Concurrent HMM_DMIRROR_MIGRATE_TO_DEV and HMM_DMIRROR_RELEASE ioctls on
the same HMM test device can crash the kernel.  Chunk allocation publishes
the new chunk under devmem_lock, then drops that lock before adding its
pages to the free list and using one for migration.  The release ioctl can
unmap and free the chunk in that interval.  The migration ioctl then uses
pages which no longer belong to the device.

Serialize device migration with chunk removal through a separate mutex. 
Take it before migration acquires mmap_read_lock(), and hold it through
the migration and its result handling.  Chunk allocation still takes
devmem_lock internally; removal takes the new mutex before devmem_lock. 
This keeps removal from overtaking a migration without holding devmem_lock
across the migration path.

This affects only kernels which load CONFIG_TEST_HMM and processes with
access to the HMM test device.  The race was found by source inspection;
no runtime reproducer has been run.

A/B testig: on A, RELEASE freed a newly published chunk before migration
prepared its page.  The test detected this and stopped before the unsafe
access; the migration ioctl returned an error.  On B, migration completed
successfully before RELEASE removed the chunk.

Link: https://lore.kernel.org/r/20261205074354.83986-1-zihengw03@163.com
Fixes: ad4c365221b0 ("hmm-tests: add test for migrate_device_range()")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Ziheng Wei <zihengw03@163.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>

 lib/test_hmm.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/lib/test_hmm.c~lib-test_hmm-serialize-chunk-removal-with-migration
+++ a/lib/test_hmm.c
@@ -116,6 +116,7 @@ struct dmirror_device {
 	unsigned int		devmem_count;
 	struct dmirror_chunk	**devmem_chunks;
 	struct mutex		devmem_lock;	/* protects the above */
+	struct mutex		migration_lock;	/* excludes chunk removal */
 
 	unsigned long		calloc;
 	unsigned long		cfree;
@@ -1586,6 +1587,7 @@ static void dmirror_device_remove_chunks
 {
 	unsigned int i;
 
+	mutex_lock(&mdevice->migration_lock);
 	mutex_lock(&mdevice->devmem_lock);
 	if (mdevice->devmem_chunks) {
 		for (i = 0; i < mdevice->devmem_count; i++) {
@@ -1612,6 +1614,7 @@ static void dmirror_device_remove_chunks
 		mdevice->devmem_chunks = NULL;
 	}
 	mutex_unlock(&mdevice->devmem_lock);
+	mutex_unlock(&mdevice->migration_lock);
 }
 
 static long dmirror_fops_unlocked_ioctl(struct file *filp,
@@ -1650,7 +1653,9 @@ static long dmirror_fops_unlocked_ioctl(
 		break;
 
 	case HMM_DMIRROR_MIGRATE_TO_DEV:
+		mutex_lock(&dmirror->mdevice->migration_lock);
 		ret = dmirror_migrate_to_device(dmirror, &cmd);
+		mutex_unlock(&dmirror->mdevice->migration_lock);
 		break;
 
 	case HMM_DMIRROR_MIGRATE_TO_SYS:
@@ -1879,6 +1884,7 @@ static int dmirror_device_init(struct dm
 
 	dev = MKDEV(MAJOR(dmirror_dev), id);
 	mutex_init(&mdevice->devmem_lock);
+	mutex_init(&mdevice->migration_lock);
 	spin_lock_init(&mdevice->lock);
 
 	cdev_init(&mdevice->cdevice, &dmirror_fops);
_


