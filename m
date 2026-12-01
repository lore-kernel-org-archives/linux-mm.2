Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4840C606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BaSVr2Q5
Received: by kanga.kvack.org (Postfix)
	id 504476B0642; Tue,  1 Dec 2026 12:41:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B4666B0644; Tue,  1 Dec 2026 12:41:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A34A6B064A; Tue,  1 Dec 2026 12:41:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 125476B0642
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:41:29 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A96FE1C4A20
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:41:28 +0000 (UTC)
X-FDA: 85496131056.02.6B210E7
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf01.hostedemail.com (Postfix) with ESMTP id E0D1F4000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:41:26 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BaSVr2Q5;
	spf=pass (imf01.hostedemail.com: domain of 3xQYPawkKCG4bQZSTgMZSSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--penghuang.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3xQYPawkKCG4bQZSTgMZSSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796146887;
	b=nb7j7PWEAw6MsIjW9iraZcBp+P0vkCTqk0rRKm3Y0NO3yceOygPgZ3Yp0DV2STW46oHjJo
	VjcmpK7C5+1Y0qtVRHpwFZ14KdEqpUsT1hINuNF9EWVKfjEY649o9iCDlQvrUDlqCtq0GE
	seRbJU/zUu/Qbs0FKSt2pBRR4xwioVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796146887;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5kPfKEdHQ/ebffkcSc66mOsEcL5VkEJR0KAlu68t4Qc=;
	b=IJOnoSbDlKGVh4jUBfiqXKdEhW7dNQIaluyB/pF0ac5ZpjiJU0j6F6S1sgRVoXU1Rh/OYO
	/vkySjkoDPmhkZxNd8hCnomMIob70iHX9MkOn5xEzfrAn4ktw0mFA0dd4IBmsQCYyPuv68
	tB8PVMM6Ii4j9JXizi3d49G5qO7s/dY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BaSVr2Q5;
	spf=pass (imf01.hostedemail.com: domain of 3xQYPawkKCG4bQZSTgMZSSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--penghuang.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3xQYPawkKCG4bQZSTgMZSSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so17532804eec.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 09:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146886; x=1796751686; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kPfKEdHQ/ebffkcSc66mOsEcL5VkEJR0KAlu68t4Qc=;
        b=BaSVr2Q5D9yoL1cacJav0BfqRaj8O+xImZ7Wdj/VO8zIsn3J3XcyhlrWAawxF9OaBg
         XKfJhrHI+xShc+w+1dU2vSf72idAn+ySW7lKlEf4HrMhbaZLlKvnEtMNVSyqEajotYkf
         TqleV5VwFuScUyPLumt8mGDKYuO75NfbNcu57ypTIFN+1O8aDmX+4lSdkSAQwvImSmF+
         a4AkeQ2t37v03c3Z7D6gHKfk/ghlicykmxoFDD5cm9BRxEM6CDYMTY0TyihkFsn1R/dJ
         1RB9+AnD6HJwr/Xv+dgGP90QX5qRQjdPAhhBDnMDJ1yYYVQmpsL4qQ6aHxoovBOj55u+
         KX3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146886; x=1796751686;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kPfKEdHQ/ebffkcSc66mOsEcL5VkEJR0KAlu68t4Qc=;
        b=m+KUwINZJJYm/Ul1KMzSnWUhNdn0HrPH0JZGUcO9fYDr8+QU3UjtRfzVAgmRQRK8G7
         ueig0CQ6Lv7A2GuVIN91SZoiogS4g5u2HAWb0yskpsDy/WLCkYiEUWf1C28Mnd8gwD0t
         6KFxkfZ9fGlU6/exe/+Wi3swdElQ/cHWz8fTx7Eu5mam9nQRxc27qdvG/ue/9nsVPOjZ
         Bkqk9oO5ruNJ15wxAGip5EYD3EkYV8mb68P8gw6hf86BrOtd2wd5zeJADDk9w6pIEvmg
         Civ+EZ8xeDhCvu6vOUAlA9RBhFLEJ122mz7S/4RYQD0zJEODxzadhW1g6omZoaV+Izc/
         FZVQ==
X-Forwarded-Encrypted: i=1; AL+hErHFEgN6k7hqCpEssvkOCwzrk4UKyGUluzty1HbY3OK9rq0AdxJIzk8W2n4tKRB+8fqGZ80ssofUCw==@kvack.org
X-Gm-Message-State: APuU4Z8vgp5W1anArKMnuRoIBb5ELqXKfa18SixsyoFtL1BVbjEUHXcy
	EO5iabxLvMk6Yz7kgSAa0EOL2znzuNCrb/t9T2RpMYJVING1kmVMqhG0PH0fq/j13YLSxoz/66L
	6RVBjIaIlw2SmUIYa8g==
X-Received: from dycnn7.prod.google.com ([2002:a05:7301:1407:b0:384:71f1:1227])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:e0c8:b0:386:c724:cc68 with SMTP id 5a478bee46e88-386c724ceb2mr21012091eec.2.1796146885128;
 Tue, 01 Dec 2026 09:41:25 -0800 (PST)
Date: Tue,  1 Dec 2026 09:41:24 -0800
In-Reply-To: <aw6IE7NugiMw2-ws@infradead.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
 <20261201062738.1047159-3-penghuang@google.com> <aw6IE7NugiMw2-ws@infradead.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201174124.3578350-1-penghuang@google.com>
Subject: Re: [RFC PATCH v2 2/6] btrfs: untrack i_rwsem before io_uring encoded
 read completion
From: Peng Huang <penghuang@google.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Waiman Long <longman@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E0D1F4000A
X-Stat-Signature: ootrfmrga5zsqi431t89dptxaprdwghk
X-Rspam-User:
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796146886-191791
X-HE-Meta: U2FsdGVkX19DTbcUYm9yjA+dtEis9us4NvCF4PCBxDX9wGptlqEUZdg/vGwRDVrCl2bPPzAj6a4t2RTX4bXmL0I3Mfju2XZVNObezbyrlOd8hepqJJ7n6q9jqTBYMqEA9+LedW6OMfhPHtYdkVYHjvqxdXmxbo0yh16lrCcjCNov36U9I4UqnyqSTSFOWsTNjy0oF7tlF14ZTWc2CiDBHbuULEPQol9U+Ynt8ieN0TARljYIUk5Tvr1ifzo67KL4buqJbOkGIhvkOOWGDf/qXfLbh647TKq22GawE006HnkXY9n+DAvLgJPSfgyKyj8lga4s2EtyjjkyeWglSt1lDB6pZpBdTGb2kNhI+yUz7pcKTwFekTgitz7BymoQ3HMSzNMFV3nvfqYoFJhY8UUSfjCD1XUrsbD+rgas3OCZeHTgkX8PopFaHPzDw9rkDsqBhcuFeO18p6EgZurfZGy3h7mgUjrWWO8XgqNujTRp4O5BRWPc9lUK6VDjNmFwpRjuX+H49dwjf3q36GosVIum4Dy6Q7kDpOWOTsMYyhj4vDzV2xYOVK2pep4AxtttEbub4c0rjAKLiJ0iTcJnh2wkSuWw3Ld9MrYKBVpZmrGKObBr9qPhdTHHwT5MOr1YszVGKzJSOCdiB8nLYpPfLbKXcdu3Ucj3ACzFAGmQPw9MBgjmn+2KeRChq85d8YHMtSPNsBdD4UMl8wp1uOtQhb1jN5rGeMKhwfUFyNNZ8MDCWpvXhf913+k0CCUxBIxJfa404rcHZQk9xtoxCLlFwmAAZIn2g3MwefGlm00pvST5ISIqwC5Q/cg8zIFmX12QGbQL02l36vNmIn1xZQ/++m7HX5s/4k7pfDu4bj5NIaG9FDh+xRhrf5l+8iGMWmz8PCwmlZO7m9NwDzc6b167N3orCAiC96S7UQXf1GcRAXYxYTZ2jS/9p7F6cF/7LayMt4xqc3c6zHLa8LLKgBCwRXQ
 w0KTR4mX
 MLeoaWsP2m/5gIKgFTWxasxW5HqqBIo0k0NgZPDCgpqvMgU99zBYPSTKCdRosEh/8WOHKvYuXZJ2brbXiMJKm6dT0y03mu3OEEmsO2vU6GcelH+Q5ly01L9+EAwsX6nNNlDPfyaUR8l0lwi+49Y57ngs63p8PRPJBfm2tw0Zhs7VUoqR6pR2kdPWnwrSJOLnuw3V1SegAqNq0CJt/UH9n4fLaIHtZnrOiYIerRZSzC+qSFrbcQ4lA2av+unn2d1Ol11jLBgcoF8YyqAr9aD5r3fpuERGkxlVsVC5wZt9Uwb+XTbrYDG2ghR7/G7eFUXIu6lfnw6HyOUJtWqsjcLlUsnLTHpp9pwyD1M5smKI9dftKSl093YhJHpthXIfDqoKd/db3IymQFkygzHrf8OoTlNKchgzOSkI9VFp8Wmh8FXQMJlRWrQWPsfvowcfvspde69Gng9IY6DHad8Vafogyp2CC+SF4CFdfCYeUbR6Be4H5No/G6LNQj1n65aoTe7wUfq624G3BMto7CZHkBPmNW92YlfoPfZagje8VysUNZlxGFf9of7e1wMbpBtnReuO1WNsaQ0nPhXWRlXFJxQMmRzxSXNqW5DpmhHTycfJQH8lIgjL46U+O408b1TqHY2ei4m66Zs/ot6oLapGK66k1GadtLc2jWjhBUQr4nEEcjzX+XnYWl8jLvlsbfXvLzvsF7R2CjlvCoIECkfhKe5P/1i5jrd5jeWZ7K9hb9INEpNtc35ipT/dVQbiV+TxcY4HjCX7gwgvc01Hr+W9XVKe94GLDFAivCavP0qPY0Ymwysi+uxr3vSfUCmeSbgmkzZO559ZZRxjM+QFQHnDxsk0lG4fpsOgUVzuscB7gCFo9TFLiJRs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:40:51AM -0800, Christoph Hellwig wrote:
> I only see patch 2 on the btrfs list, so something got really messed up
> in your patch sending.

Sorry, I used per-patch --cc-cmd so linux-btrfs only got patch 2.
The full series is here:
https://lore.kernel.org/all/20261201062738.1047159-1-penghuang@google.com/

I'll Cc the cover letter to linux-btrfs next time.

> But we need a better interface for that, something like a disown just
> before returning to userspace or the caller, and a "take ownership"
> called as early as possible from the completion callback.  Let's build
> such a proper highlevel interface and make it all the right things
> instead of encoding implementation details all over the tree.

Good point.  btrfs_uring_read_extent() and btrfs_uring_read_finished()
already call btrfs_lockdep_inode_release() / acquire() for this handoff,
so replacing both that and rwsem_boost_untrack() with a proper pair on
rw_semaphore makes much more sense.

One small thing: we'd want to disown before submitting the async read
(and re-own on error) since completion can unlock i_rwsem right away.

Do you or the locking folks have a preferred name, like
rwsem_disown_read() / rwsem_own_read()?

Thanks,
Peng

