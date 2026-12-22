Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E074606B3BE
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LGEjKgTr
Received: by kanga.kvack.org (Postfix)
	id E45E16B05B2; Tue, 22 Dec 2026 11:11:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF62D6B05B3; Tue, 22 Dec 2026 11:11:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0D066B05B4; Tue, 22 Dec 2026 11:11:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B16516B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:11:14 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9D2AE16182B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:12 +0000 (UTC)
X-FDA: 85572108384.22.85B8951
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7D2798001B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:10 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=LGEjKgTr;
	spf=pass (imf02.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797955871;
	b=JjeJUV5wF5XrrJjVm7wT/bHmOQPLXn1WlQuQRo/CfUf+VkXl9EQqgjPo8kFUhHqmpKFFeV
	VTFddtWQYM9MdT5P2qU/4HY2lE2SmX5VyjxxsgfvYaUlZuzD7X2wy69sIV45dpVRJRH4f8
	kceqr8tp44dcojUPhscF4EHfdPSn7mU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797955871;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KXGIMxd6opsFc4PY9ushn5osdh1r3TBV+SInC05gwoU=;
	b=qJT0ozxkS7fbp0Y3bVSf6dh516ZSHivMtf8rWIf8nbgIK4qlZUd2v07R6yg3I/nxjOqLqu
	WdzQAvA6Hfr+dyMCH5Jn7B+knrk60tEoDtLTMqUOI7hMBlD/tBELAYj3Ri3H6q4PbV/Yfw
	UXkfe4nmhS4Syl8BqL1Ofwy8zF6ZU70=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=LGEjKgTr;
	spf=pass (imf02.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 94B721596;
	Tue, 22 Dec 2026 08:11:06 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8543F3F628;
	Tue, 22 Dec 2026 08:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955869; bh=Xjr11z4rIIT9g59zG9ey+4/WLu3wKWq3AMWmyvn3XvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LGEjKgTrBYjZZETyLczFLCRwyWHJcinEIjJBI9NsVawG2h3MhYkFGbXb+cRqHTvJk
	 bZubj3E182FmWILNZ+JxReIOEJprGXDzStpkBsyCMpHwloiDh6exizCkjZ6MvoiFyN
	 HUWI20pVhV6plo5SoGtYPy94h4ykymXMRhkXCGik=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] mm: kmemleak: do not block the scan thread on scan_mutex
Date: Tue, 22 Dec 2026 16:10:53 +0000
Message-ID: <20261222161059.2390225-3-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222161059.2390225-1-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7D2798001B
X-Rspam-User:
X-Stat-Signature: 76rpbrjt6dbb3gbgmcfx3ow7b5jrhgkr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797955870-524696
X-HE-Meta: U2FsdGVkX1+JD+oNFyyQ6lrSNT7R2ccZVRWmwhrhMxkw9I6Zz5XQhxLlgj9cuNJnHLQe6NSSPSKYXDE6MHHhq4X6OHuAzUdYjYg/iEX1/OorDI0iz7ETpvn1ZgjVy1JztWUYL1mKEqSYEWeL53vaPxwS1FLD09VjpvdKKxOgpYWbQkCQh7Mme0Awry7QgzBQaWvOoQe2nPu0k+9vG5EcTzyOwckbukTdyw+ieefEeBUb7EkSJnsURS+L/5tSrvyEG53uPOwsj6LMorEH5H3NCCP547qcNUXGP4NuvLeLoUhMbG/o8r4Q2p0+KxbH4D+pHUfRJovA6ibBarK8YJjStGu6iP/TOf3Hh97VX/2/Ul2sIUBxcN9ghgDcXilFvSDQY1P8XALWFM33A1BfwioTv+K3KD1i6185mhMSmSKBeEPiK3fFTlHA3FkvMk6hds6qWvq86J+xSLwZ8pd6en5LOOhfBMEnk+YpnW2/84Na28A+W/+KaYrrMxCCdy+rA6Vn/bby95E3nNkbWcRDSwIe8duxNxDG4NVEpNfsZH2fbMxOI2vCwTmObBET/sVKScLnD/DADK32CFdW84wA3XSWuZbuEv4DINyFV7duvt0A5M2MN0DS0eQoGZS/UkNRdx9AE9dYTg9ic5s8DGBsdDc87UxAFnR8JRD+fIHgf7RwTqh0iaS+v8Sl3pBw6r7vil7aleVV9HSRt6HHrJQhHJcco9zMq9Z0fxOWarDco3k2pv48XjbagpjiMLemCbXnADKzGYD/SX8DW7N7U7KPHobx/B+Kh08oZtcWFyuUbNtG9sogmcjuSDe19QSfXrDfo+CAzv5ojYWHQV5OScte/MsdYlt1DSPnKKojdkwguFE+ESC+Oqr3yc3RtZ3TyfVomQl1PTFcb/AaY2iBj3stcgwzJJ29bQMWzXKthXlDML7poz1m5qBFXxM5R9Blxc++azMR4NMMQBimKMaPc9azuqN
 ngZnYnQ0
 6xaRfqCmdN9AVndYkfvf1dcC0fCjxF5eVbWRiPYPxZmIVv0Tx3JbDV6Ym1yqxw2oJjTznpszeBg2nFzDZqMN8/z+Ff2M1nh/G7OU7BzqtfEEfUKfezVFiiLB0B5WNfthZcqd5Lu0K0RuBkuoSjzU/gCy1hnhSqX3y+R8qemG5XeKRKcU+CvpGzw4Mf7Y1ns5TNF6YDQqELbFOTE1GzRf29RlunrSVkcVzrJtu/fWft2PVFkcsxug4pzvxXHjUX7En8f00F2EMdD2k+GBzffq7RZvtv6AhUZWxwaFpzv5Am5pib0VLS/AcYPqpB0BJ1aabNto0IsGvXJ37q12VuUGu5caG/1ur4LWUKcgcV5wmVrHHhNFfA0VTACufl4sq7O4QnSFcEjEULsBWkTVU0getwrp745wBT4Aq8HWWzVLXhcffXMJr0h+fJPQ/Hft48nr/uh64rUbiNGEsiRIb7TW2F3fypSaNkU91KZKKu2ON9oNR6WLStcwbBS9D4gtpdDXkcYeeCERJF1BwCsikpk+9nujPvLKEJqtqgr6llOSxrkhXffiliymeSw6/Q6xwYfivj9xHWGkgENd9FH180xT5dCrt/a3kPEnh1IF5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Writing "scan=off" or "scan=N" stops the scan thread while holding
scan_mutex. If the scan thread has passed its stop check and waits on
that mutex, kthread_stop() never returns and both tasks hang.

Use an interruptible mutex wait. kthread_stop() sets TIF_NOTIFY_SIGNAL
since commit a7c01fa93aeb ("signal: break out of wait loops on
kthread_stop()") and wakes the scan thread, which rechecks the stop
condition and exits.

Fixes: 3c7b4e6b8be4 ("kmemleak: Add the base support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ebeb15e5-7e6f-4398-8d28-5a750a157d70
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 886c11341136..14bdc35b0cd9 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -2267,7 +2267,9 @@ static int kmemleak_scan_thread(void *arg)
 	while (!kthread_should_stop()) {
 		signed long timeout = READ_ONCE(jiffies_scan_wait);
 
-		mutex_lock(&scan_mutex);
+		/* avoid deadlock with kthread_stop() callers holding scan_mutex */
+		if (mutex_lock_interruptible(&scan_mutex))
+			continue;
 		kmemleak_scan();
 		mutex_unlock(&scan_mutex);
 

