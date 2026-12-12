Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23452606A327
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 20:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxz3Uwe7
Received: by kanga.kvack.org (Postfix)
	id CEEE06B00EF; Sat, 12 Dec 2026 15:21:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C99116B05B3; Sat, 12 Dec 2026 15:21:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B87B06B05B4; Sat, 12 Dec 2026 15:21:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5A88F6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:21:50 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D4761160A07
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:21:49 +0000 (UTC)
X-FDA: 85536451938.28.A09E910
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4762E1C0010
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:21:48 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yxz3Uwe7;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797106908;
	b=W6EJ85cAmj/PqHdgIjAo6dYFeH1pMCTNlpjmx1nTtpx+TuyXMSC0D94WMJBVa+b0Kmlt88
	OyzM+1nas4fn6wQ/e3skI8TLCdj6t9fvvquZ6G8baXZuGbwt36S+UimcuaO6QcngeNevH4
	8q3DuIHv5bLaMMOvzsSTeoO3+hGwtEw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797106908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tKKJsEcbf2wcvv7y2vDYaosSA18c26hLPFUgKEwPZnM=;
	b=2LDL2ORhB07vfXZ2c5YCwNrKllI5hQmmMBGyXkQvqVeIrd//FRcQWBFtOfuZlThd5u3OUq
	SC2MAykbzTDUgCu1S59cjCIiisTCD+vW69RA5v/eNeGlMErcgLf9cTUdhxThkSO5gdSAzI
	dZQ7CVGuxEtdCsbVE8oRIjxoGAZhwBM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yxz3Uwe7;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B75A560139;
	Sat, 12 Dec 2026 20:21:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C061F00936;
	Sat, 12 Dec 2026 20:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797106907;
	bh=tKKJsEcbf2wcvv7y2vDYaosSA18c26hLPFUgKEwPZnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yxz3Uwe7LB8Dievf80+kPlirlo6frWzzRxNAV300I67qELJ8+xwBxv5vh6/ynNqhd
	 DiUxHevxpBLdgFd/We4jjzzuiETzL/EBOMqs9lAcKjCV8oC9iCA/hy2v8XyNYN/95s
	 0aHba7SFTHrSC/KQ1vaYYnvqusPDlRjriDRH+TnOENwx5N0bos92u0Vosjny6r5A8W
	 l+RzZcamaefiiL06hNa/5W8XFPfPk2PLVvBeY2HKwuIOs9z9iVcQwtJvhO0A3nm6Xi
	 G0j6uDMt0kHXyV1HnsGyOJ3yPh1HK4hyS5GNxi2zRqiEOdYDeX3yHEu2ox9pQBh6W4
	 2FK63cr/BT8rQ==
From: SJ Park <sj@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 6.18.y] mm/internal: implement mmdrop_async() for !CONFIG_MMU
Date: Sat, 12 Dec 2026 12:21:39 -0800
Message-ID: <20261212202140.664425-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026-12-12-1-daily-reply-0022@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4762E1C0010
X-Stat-Signature: e8c166sz5o1hhog33keqjwc6cjo7qxna
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797106908-905274
X-HE-Meta: U2FsdGVkX1+D3b9KTNWHk/rsozlt/uaaHCKbhf8TCrQqWGQXV7Y5lAjvr6Hc23ae3Q/ewXGEMTS076OHEHRqdNdSjCSLshiOD8dSyfA9YscPdxQvGdZ3P46ZJthW8ZtHlSL9qDqfjYmjQuXx6E8ZPVfKi6IOO5Qu4wmDKinpix5SK0D18FIl4/9X7JNi8UqtlY5+UmL6bblrO6EYXzAMv8lOa3Cl8BAvTDzVZYlYOg5cUUk+8Rzl0ujVeW+gAwPzq2TyB3VGfhvFCTDA3qB6bGnF9ahs6pwQbgowFijVJc3wjB1TPoIEYj8Vxsyp5FDcF2pmy5QM8V3lg71KdIhw1UH9ad5rqwCHfkvJ59P7ZPGXBLdS8wQXvtwq9REaR7AwCg0OUg4eFSPNKol+SozzBF3WuROtITeD39AV+LxIgA939bMjBONJaT+FP07y/ilPT32ZbarcShfcj/aZPyrwFYD2LJDilIPPmK3NCUS7c5W9ivNI+BVfS7gX2dXtXBVkhkTrRoQH+SShXvrmPXb67RA3D98z++9gmp0SM1IYE6w49jTYFvH2piDhTfy0YMIZyZCrrXFnBCgefhLNQ5oj6JF1TcdfsOzIpguIz0OZxrVT7+9sEv2JJNN2fH8ODy3FkbCKUvAD35diOCyKcydPYf6yFyDdibtf6kZxKNf1uHgFiiq9u5kEXTuDwjNh8gUe1ePlyrrXlgrwPwNHjSoKcgktHsihzhk9CHPaJ+Ni860ebkfO5paHDY74wfn8lf1nw4PU/ExKuqYcrdsBzvqAsIFvyaarLYkMJGM7MHht8MXRZYn3ex0iHSR+NZnvIaT4xVMOeqRhcDgw+vQs3zGuYY3RznDmnmF9ZnKlXW4mrp3eSGfa1x0v5eXG87fcwGvQGTAhMgjdXo5ZlS+AW/RsGP/LxTjgaDLWxvprejd4oX8mFnrIweM976n8+BuyiYVAr+zpLzCWY0DtxyNd5fs
 gRtuM0TW
 GOzy6kVwtQAkZr5CH+Gh0VRwNayfTmuoZ+AM7VKUzkbk9uM16K0UQtFCtSljUhQO2/duRcivbEWAe21PByBGGRIKqIAjVP4gsF6GyEQQRD7QmKF1vEY/SzAQ0po47ayE8vBso+nNMVRMCt+iGCyo8FxFg4VUW591CyqyO+PulR4Has8rZW+c1I2HP/Rzz7FnfIyqFITgNTIa1ODT5mocNHn7fFSV2uDrXbJuHdOmogNAUFY85eQJOi7Jbj08mWVbCdCZagIGKJ7laQYdHUrbDeVhAFCudmwq8ba8jSrM+//MT3cWNwjVKoQ7g/gYWMjwDKJWQphEDo5KBZYIB5iCiuz0HP5PeYKPLQ610hJw8WJ45MH1CQT7XVyqKPhy+UkLmCeqHCIcUiAzrCTlVPvU3XuYDhKy+i34+Xt2fMip+/dlBVEVO8I49Zo4O/J2V5ScvVBPpei0bIqsv/xqhL8enAJKXASfC5Q7FsMf7WW2Eaclwz5kfzpYkNcbucDBmuhSpypV4IWp1ZLcQjU4vt9p+p6xz9WF2/hOQm98PwCKO/GtAWHY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 15:02:06 -0500 Sasha Levin <sashal@kernel.org> wrote:

> > +#ifdef CONFIG_MMU
> >  /* mmap_lock.c */
> >  void mmdrop_async(struct mm_struct *mm);
> > +#else	/* CONFIG_MMU */
> > +static inline void mmdrop_async(struct mm_struct *mm)
> > +{
> > +}
> > +#endif	/* CONFIG_MMU */
> 
> The empty stub leaks an mm_struct on !MMU. mark_oom_victim() takes a reference
> with mmgrab(tsk->signal->oom_mm), and free_signal_struct() -> mmdrop_async() is
> the only place that drops it. Before this backport kernel/fork.c had its own
> mmdrop_async() that really dropped it on every config, so with the stub every
> OOM victim's mm_struct stays allocated on !MMU.

You're right.  I provided the diff as only a proof of the root cause.  But I
forgot my own intention and unnecessarily rushed posting it as a patch without
properly taking care and wait other's opinions.  Sorry about that, and thank
you for catching this.

> 
> How about moving the mmdrop_async_fn()/mmdrop_async() definitions in
> mm/mmap_lock.c out of the #ifdef CONFIG_MMU block instead? The file is obj-y
> and already includes internal.h, and mainline has had no such block there since
> 47e725702b0b ("mm: make per-VMA locks available universally").  I haven't
> compiled that here.
> 
> 7.3 has the same layout and the same link failure (7.3.9-rc1) with its queued
> copy of 44926897b6c2 ("mm/vma: drop mm asynchronously in vma_start_read()"), so
> it needs the same fix; nothing has been posted for it yet.

I agree this is the right fix.  I was trying to find a clean dependency patch
that would do that, but failed in time.  I quickly confirmed below attaching
patch fixes the build at least.

I will wait for others opinions and post the patch as a fix that would make
sense be squashed into the original patch, tomorrow, if nobody stops me.

=== >8 ===
From 255241d66236189e8e32e49301ef005ed0375e25 Mon Sep 17 00:00:00 2001
From: SJ Park <sj@kernel.org>
Date: Sat, 12 Dec 2026 12:17:51 -0800
Subject: [PATCH] mm/internal: define mmdrop_async() out of CONFIG_MMU guard

Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
vma_start_read()") fails build for !CONFIG_MMU, like below:

    kernel/fork.o: In function `__put_task_struct':
    fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'

Fix by adding a definition of mmdrop_async() for !CONFIG_MMU.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/mmap_lock.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 2b2ea9507a63e..347380a2f835e 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -454,6 +454,7 @@ void __mm_reset_vma_seqcounts(struct mm_struct *mm)
 EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
 #endif /* CONFIG_PER_VMA_LOCK */

+#endif /* CONFIG_MMU */
 static void mmdrop_async_fn(struct work_struct *work)
 {
        struct mm_struct *mm;
@@ -469,6 +470,7 @@ void mmdrop_async(struct mm_struct *mm)
                schedule_work(&mm->async_put_work);
        }
 }
+#ifdef CONFIG_MMU

 #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
 #include <linux/extable.h>
--
2.47.3


