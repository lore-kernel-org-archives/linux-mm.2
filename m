Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A041606A33F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0IdbnZE
Received: by kanga.kvack.org (Postfix)
	id 5EB5C6B05B9; Wed,  9 Dec 2026 12:14:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C2B06B05BC; Wed,  9 Dec 2026 12:14:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FF976B05BD; Wed,  9 Dec 2026 12:14:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3005F6B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:14:45 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BB7CD140323
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:14:44 +0000 (UTC)
X-FDA: 85525094088.14.307D942
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 578081C000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:14:40 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o0IdbnZE;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836480;
	b=S9uig8T1qOes0J39vBYYzxCvqlm+nHVskdPkbKPe2XWdH+FU3uKYSb1oz07VzkglUhHsc2
	iWBuVSB7I+bBOwXdMSxAqhbiS38orAa88NtNGtOFOab6WbmWWBfKugIJfnTyzeGqFRhx49
	Am5ZI/F3VPdN1zEJ2fhKGdyamZsm5Ps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836480;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c2gsO/6dEqc+IYw6WdNcVOMWf9lWAR3x1SCyuZDCPFo=;
	b=xCqrMqp3y6HT4/optwzBLjMAbMe1Hboe4gJ3Y9KtskJM9a6seOB+bN9GFVEEdOexI2e78G
	kjBmSO9er2u2899u/nCeasvnv3rFdqwvdCcoGUsOPwGD4+Pe9XWU688LnuQKSDZ5ppQJCT
	xbAIn1k+pX4ldYW3SDNrliiQrzeLDFo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o0IdbnZE;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3A8142478;
	Wed,  9 Dec 2026 17:14:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27A01F0092B;
	Wed,  9 Dec 2026 17:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836479;
	bh=c2gsO/6dEqc+IYw6WdNcVOMWf9lWAR3x1SCyuZDCPFo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o0IdbnZEs537smiTS0qNCV2fAR+wDjsy1HCRhGGmT26hOkAxHbTI0EFOn/3Yqczv3
	 0DQ8iZan1pPenOH0SDAtozN8v+L0SkYDCnrvhDFNbNGfwXwk0+BjE06PmRbp4Y0WaE
	 WDjWJCrrdHMzo31tQpoD65pL8LK/bBMkQr+4ABaZVQ3y58up2GT1DmY4guhbfTYaxC
	 /j1hX87GqAOO+lL8A3QWT+I3mpL61uSNyqjUMPLjZMQaop4flICxL7n61D3AIQXL3i
	 taw47nI8IM8B6gP4AlSxQEbGGyEqK2BoSmNkUE+wBPrvOZBDLN8vwipZWuy6udQOlR
	 357/bOAXshR0w==
Date: Wed, 9 Dec 2026 18:14:34 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 14/26] exec: drop exec_update_lock after the
 credentials are committed
Message-ID: <20261209-jetzt-anklagen-gesegelt-657067604465@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-14-c581732d7247@kernel.org>
 <sashiko-outbox-259049@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259049@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 578081C000C
X-Rspam-User:
X-Stat-Signature: dktgc5tguef81n9g8qgk3qbtmky9mcos
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796836480-971418
X-HE-Meta: U2FsdGVkX19GY4fsOREolZ6rIfhx+S3W9xepwvqx2gVQnW5HmGDW9YeJsl44U3bDHxA1S6m47ShPIowVi2WrmKNB4WmY8MY+HYu3eilwqSBCANRmNUFZLyC6nEWZ6A7o3ra/GRibILY1cOTOvRiuMK7pwg2kEP3O/F9zVM49IpUN2NQXwBbfV/BcR6gZbJ4wYavWwUfkMPM16eX056gceS6kzd0HVQsytNh1fH4PjnynbAACUFyCrch6MiXSQac0Z2w0qSy5gsmM8qLGqDblUJV0i2UAtmOmwJA43T95VBXmcfXHVd4HruYwB5pqIeD9euJZJFocBeU6+cyl718/tkbs7j93OKaA7kqUL2z6C9y4A0trUDy13c9jR27rV5SwE+u0EW3yPXGljJ9dbbTSEmmy8EJGVsqOijhVLfjfbVf5k936qxlVEznP+vnOAQvMT+zVjHQ5BMtrk7bqdxR6DnDwQqS6TDx0dFEeivSrORTclxCcsXBIPaG4I02QnR689XemQ573ZhAbI/WWj0n8fd4R8AL+CBbltnEYe1MuCUxJ4WpPr1GwZLQPV/2Ub+12sIHIwfUPYZOSAgSd2sPo0q/5GGY7JxBD8JkTnveLnuKccHrszEKIhuM+LlVNDzBPSnM9SXSZ8GpvhH4hbmcr22gvcfSlWAvfl6X26Dpi2Mb7XMyvQV1woS2KQmPtFPKKajGrib6Kad8CcGq6ewQgae07sDZijkrV5GDetw66/s42Hs3vE6OodHpR+mPVyrR7oyansZA5VPz13jm75dFnXab36IOtmILgr+6e/wpwzJqU0PHp0JjQ7eAhX5ZaR6XLP+ptNkSUYSirq+KRfnAHnDNjZL7Pq78uCtlzD638CvkuRlZ9Fr5ZWm+9qvQRRHFOtvPviC2P6ORn5hDHCzjHw9pdk1mL0CPTf2s4jXCDNweE8UzsdVzhfmGQhgtT7oRpmYoj7tkLAsj/BceZGgp
 8e2HFKhT
 V35tRPW1CuJrUsp4La3H4l/wNhc9y65fEKonpT3HReKi4tctadZo6Y8zftMO8Wrgpr1dMpbVuSGvj+TrPplyjwZIQ+T0kEoXYUlGLWkSDSi6w+ICDhle4rCmM8iMPOkPJn6qZKPy1ivICabw8Uupm254MuqgUTcrrgF0eHe2K8E2Yd715KbR8ai2bk84na1u8W8TM4k793Dght/CQif+rPl70YfGX99itr+cS55iTssOSImm1URTyVjME7Hk4FNnuwDrwHe6zkMEIHTJ+xQeHNhJEe+0DXA9rdy9aVRASUwcaUv7JluDeDCCMY5g1SKe6mFhzXseScv3ohckIAe11wUlPI7B37i8eZj7XjDmzgGhwkHsXNLpJ6HAbkFav6BKFOHn6KHh5hDffIggm8n+e4cpAkVnEyuGF7ZCRcbkP1slqvWnwcZE6GZ3V+ix/tucmoRTFwBLll8yDJYzSpqAd+awqNnSBogNpJMt51hD22WudijETdtcPHD4rrU/diPmwHHXuu3Z5oENHYaw2w2ttHI2IjEH2BwdSAnfIXXNpr5JUpi+wYadNFE+PD0D3oXAMw3RhjZPtELZlSJ2+7m3zbarSKuAIm0TWmnZ6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:30:29PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can dropping exec_update_lock before SET_PERSONALITY2() introduce an
> unmarked data race on x86-64 mm->context.flags?

That's a single bit.

> [Severity: Low]
> Does leaving me->mm->task_size = TASK_SIZE outside exec_update_lock
> introduce an unmarked data race with pagemap_read()?

Fixed.

