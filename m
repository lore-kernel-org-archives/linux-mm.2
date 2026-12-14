Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EBE2606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ff/kmZQA
Received: by kanga.kvack.org (Postfix)
	id B6BEC6B05B4; Mon, 14 Dec 2026 09:27:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B43196B05B8; Mon, 14 Dec 2026 09:27:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A59386B05B9; Mon, 14 Dec 2026 09:27:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7DF9A6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:27:41 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 081F2A03DB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:27:37 +0000 (UTC)
X-FDA: 85542816954.05.188CD07
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id EF09D140018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:27:34 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ff/kmZQA";
	spf=pass (imf26.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797258455;
	b=QONbmsgaoWgPM/I5A0WkHf0vF8sW166Biu8WDt4cGzlO03cS2JmsTMZg0He9rtog7ArYwS
	Bq2bKRn1/KY0ULMouPTuUjAtZLKcQrsmXmJJy5fl2t+61iIP3YVaEcPU4D6sHgz3ktAXbN
	dFNKcWARWDnxITT0Jif8ob3RCf9tCw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797258455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HaBwu2HWo5CPOlmXbMYYD/4o8xjSSE5jqinnAEjlLVA=;
	b=xpOo5rHhZjtMlIOGggGjiRaQrTWYCHvU4WMsbl5c7wMOmq+Cx+uYrZE8rW5q2q2jz9V8fn
	mCLXN3P7syzLFiSu5D/nrTWP0oqfJaXKclANrG+nFc7kfVMzO91o2vcn3xFE6C2McqOow8
	E2XkPfx/Xxn5IFv0L+xcgqHDUDlCWwY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ff/kmZQA";
	spf=pass (imf26.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 51666432C1;
	Mon, 14 Dec 2026 14:27:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AD11F00936;
	Mon, 14 Dec 2026 14:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258453;
	bh=HaBwu2HWo5CPOlmXbMYYD/4o8xjSSE5jqinnAEjlLVA=;
	h=Date:From:To:Cc:Subject;
	b=ff/kmZQAo9dCxv2ZxcDLqzKezblhDdRzE77IZvlFIk1bmCF+z5Z47/Q3RlNRkH7ti
	 Zlg7gA5UDhAsfoifJcUx9hfN/nJd/NkXS25ku/U/WQF2Kw4vnpTZ9cSIVZVhJzxP8I
	 c8MWO1zqKGOeVtxNzjKghbCbVXgfUTbe5YBBNSoSXpuFZqCG7I3Baggu0tqhY5U5Fu
	 40DU90s2MJHsdhuzYWqY4tZIVbW37T/58bpnReuJYaxJbmC6Ltfov6kL2YrOOoAXzr
	 V2t6HBYrbbOygkUvp2KnmEyGkwjq7mrcc+7jfFz1Ftv1lmR70JPNFP6z0XAvb45/EI
	 O0diXRoEoh7uw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 9FD31780043;
	Mon, 14 Dec 2026 09:27:32 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:27:32 -0500
X-ME-Sender: <xms:1Pwfa3iwpLvOXFWxwqElngCKJ0udYPuPVQJMR-Uxg2l0EQI7-t6aSw>
    <xme:1Pwfa-3G2XWEkAoq-BmjZeanfAyAMZ1mFoIq82B5PZ3rFc43N-kgWGj6_8FD0E-wU
    K_wlIT4m1G2yJ-PW7mPSu2Mrv-HqmLN97DUztBExd2OLiYlz2wtbLfQ>
X-ME-Proxy-Cause: dmFkZTEnE0q5Xd3wdHETPtFZ3SmSGjQIMgvXU8cGzA3YRZsnNGkSY9EdoVUvMuGSgh6HsQ
    l0qFq68vZHBp27i5s3kfTrlo/9CJzLvvenBky5nf7LQSENNKniKGVBTMSeCEsk12OjMz2F
    uPOy9TpgWqI3D8y0qky0+8JVw1slfE4tJf0s6j/8ud0w2ab7TyyLTltr0AYssmDWSBrtvp
    cS0psriRW2eF49OGSuA+qKEH9y97wPxKObpUPdjMnsLJ1P0siF7kKIZzBGhs9aP2BspLOp
    kChLFr7LyiZykMCzGpLrzPtsUU5/lmNdm8npCvb0JCGg2HbVo6eOPUKn5M8M9TUzjGIrMl
    exslb4VAtoSe7cQYxpdmQA9Cq5/0rkO7q9Lima3gIkkrRxTh5Eg1cUhviKrph9VNpYXGdZ
    KqPaWa/kbICcVIZNHIbJYzWZrc2GN1RFjVht5jMJMNfbqe+T0DVXoJB24evmsmIxxNm1G8
    bpIvZswhM66KIrnZefwT/Wj3aevtArLUsM6ejyw98teiYQwru8sf5X/uEAsSUwCM4pKM8S
    tysQUuUk3S+TaDKY64ZYHDpjxO3W6UUp+wR8UhYDclB+5NNHpkpxtoh4f2e0DI5f7RB+G6
    MqBbOioVwsPSHQOqTHIItMw6suSkn89sCuo7gEi6iDODHuCf0cGxNPBOGYiQ
X-ME-Proxy: <xmx:1Pwfa1E8ox-JTosKnLUJTKAWBvzFwD95AxLeFjAZ_IC42Qezvfwy-g>
    <xmx:1Pwfa2NHQvB_RYaQA4ho1CClJtuzOGwUT-i6e9VjfLt3NunnKIQtag>
    <xmx:1Pwfa0JyalFaTHqHwTXxYGgQfOT00BQg7t5hFJP0wG_YqgII41cRXg>
    <xmx:1Pwfa_9cA5tkVbiuTz52efqNN5rBPZmFBoCNi0r8f42EJPFSHfAl2Q>
    <xmx:1PwfawHsYKshhkiyXORv7uldi7GWDkAVIFR50mL0JR0Sj0Z_-jHoo2on>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 6B47BF6008B; Mon, 14 Dec 2026 09:27:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AvVVN66ni9b3
Date: Mon, 14 Dec 2026 09:27:12 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "John Hubbard" <jhubbard@nvidia.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Message-Id: <20261214091555.2661-1-mason@kernel.org>
Subject: [PATCH] mm/gup: don't return -EAGAIN to a killed task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EF09D140018
X-Rspam-User:
X-Stat-Signature: arqrzzshow5snyq54jdifph3dwtykdk9
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797258454-932492
X-HE-Meta: U2FsdGVkX1+dpzaTkPpS5SKGA+t6OWIR9KPR+QmFRCa/mVN8r75uPR85CX60DXsRFastOr/CXaq9HR8zYT01LsX+SS8/eYoOj8VFpYWmDczz7URf+DFYCR0CINe4RRATpu1+6aXDKbxhbHBBP7Qfx04DVwny5q5UxMHXi7fPGGBzN7WmY9+HqAEwKGeDw4nPRW63ZBaqdptKoleolz9/NpC+shTzLlDXRZFivh3+tdcV+83Xg6CQT4CIflu0uYW85fWfQYYz5iDQM31g9+TxmfRBQssx+SLGaionj8NWEYCRlQWtRh9zuU5hi2gOZBP9ZZ488soex9/w4Rcn+UsF6XAE+l/CjYYH6STJHELOdP7MvguSTVlsBSuEPOJJLwz0b1Y0FL54933ilJUavEEWkXrjr69h31bpuE4GqFj8DQ4kDRFQxAAU8e/Sn6/u25GqXny1jZFam36dtzOjVahdHISEOjpWMv8ZKFBMBuZsdI3r9h4DGwtNaTXL5rlfodjc0dK7H1IxuXDRo9iCINa3GLLKtNU7LQpFx4lTOwU+/LDslUPcDsIjLlft+k2Q9g68MixbQrko4GYAwl44ewCtpJ88+mlF9SXG8AEUI9kTgxuP17EfI8Bd6QWlOr799MmXb1UlH9qox/bHFNRSmA289aqv1/bdbfPKiPLhVwLBuHchUdCJFxzyvWk3D0OLXZRaW4oksZdVsumtnqDHJoo66JKaFWXSRwk2XBOGgtxndk68GmTwRTTiFitSHDs0uJiZ2ixwKHRLnLvRknY3kyWT7tuu8lbZ8fr3zVuSANJ1FOy0kvz1D/0ktnHloDpocZDmRr2lFvrOeUk5W9kcd0rWPKzDRhb2LNh3TXf8tmrQ2ShbCVF+qFLy5jXpzHlxPbf7bc/sGf/iNJWhGu3w1H+kl4QznD77yIJeybT9Y3aSGQACOgAuainicj/v1B5MmFuacW7Q2MIMgjqR1dfR/uk
 Y510lKQG
 1OB2CXSLdI9b0uVnCO97NVEMTf+pemJHU92aier2/kx8ylal8UVsdZOjFHjKgNhnZaSI2RMN/41ZOYf0vj1Ya3NsiO4gEi67T6OVHCLnPO1ZclQjBmQ+KbGpqukRwDz8sojH5spnoDeZlQxn//4MsTqV60ScNVNGDoWpJjhKVsrfhuOEFxm9qHtnQIFYTvzC0GjzpEPRiYQGAmnYdJfhVs6IUK2K7mk5pdWqIb33FcxqkjGc5ag3Xf8JJdP8jAfe8ez3RMCylxIx6rYVPWO4zsrzQDpLrpQjR3UFIb2DBUqRQXTA/TpXqNmBZIiGO9yfDx6vLd/TqG01wSQP4J6ATln4K9efI2vIgk+9OpQoElEboPvmfhvb6bPsulqzD2a5IEQ8f9VfN72XAhOUF/ilJTEDbGW5+tHvaua5M+hLEBzQ1wzn5e6Eem+olaiLkp2R57dSyKBd+i/zkDwsoHmFM9+wn6tsJjmLSJQGYVfSSFR9gdPqIrfR64QgFzo4AbPHxdxMM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

XFS writes data to the wrong offset or spins a CPU if a task is killed
while its direct write waits for the mmap_lock.

__get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
its initial wait for the lock. XFS retries a blocking write on -EAGAIN,
so it spins while another task holds the lock. If part of the buffer was
already written and GUP-fast can now pin the rest, the retry puts the
rest at the original file offset.

The fix used here is to return -EINTR, as GUP does elsewhere for a fatal
signal.

Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
reports this -EINTR to fanotify, as it already does with GUP's others.

Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")
Suggested-by: Christoph Hellwig <hch@lst.de>
Suggested-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc7.  John sketched the same
change here:
https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/

XFS used to only retry unaligned writes like this, but since v7.4-rc6 it
retries aligned ones too.

It looks like no caller needs the -EAGAIN.  For example, KVM handles
both errors the same way, and io_uring now fails the request instead of
queueing it again.

The iomap patch is here:
https://lore.kernel.org/all/20261214091555.2643-1-mason@kernel.org/

 mm/gup.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 7605da0e06d8d..b87bfbd1a634c 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1679,7 +1679,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
 	 */
 	if (!*locked) {
 		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+			return -EINTR;
 		must_unlock = true;
 		*locked = 1;
 	}
@@ -2013,7 +2013,7 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
 	 */
 	if (!*locked) {
 		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+			return -EINTR;
 		must_unlock = true;
 		*locked = 1;
 	}

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

