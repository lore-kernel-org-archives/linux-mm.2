Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3C87606A686
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 02:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RmPj96NH
Received: by kanga.kvack.org (Postfix)
	id 8B7C66B00EF; Sun, 27 Dec 2026 21:48:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 868496B05B0; Sun, 27 Dec 2026 21:48:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77D946B05B2; Sun, 27 Dec 2026 21:48:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 577126B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 21:48:40 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AA59780491
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:48:39 +0000 (UTC)
X-FDA: 85591858758.13.054169F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id E33CA80003
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:48:37 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=RmPj96NH;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798426118;
	b=HZgleda83zG/qP7mw8dddOzMey77o0cy1BYOMQLEk+baMEnC7eCTlXjuoTPQZf44PtOhRb
	WNKzvxKgsqip91l3lC8linCeDtrhTn2wBxzl2wsWlnzeeY1EYFrr/EnqT+LLbeNQwhB72e
	/CiWe7wHP6+aQrdol8wZim+IjmNulY0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798426118;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2vCTw/YLPFKRGEzMB71cXV792XxT/MNHhFE7TDE6NgY=;
	b=id0e/L/kQMeTJTUHb3mgKzfdAqwCt1GZHZNWlxpBkDOyYagEEelGQNHLKG4vYu51lzHuu2
	AjvvoHCFqV291anpPF7PQJ1KMRXyl7nWDLk7vLy2qqtTC/xGTAazkgdWHrgQc+UalVQxSb
	s097lOUiutWuV9W9VtRHktcPYHxTWDU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=RmPj96NH;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 52C1B60E7D;
	Mon, 28 Dec 2026 02:48:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848E61F000D9;
	Mon, 28 Dec 2026 02:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798426117;
	bh=2vCTw/YLPFKRGEzMB71cXV792XxT/MNHhFE7TDE6NgY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RmPj96NHdidXORAze+OCZW/5Wa2HKWx71YFdPPSDLOSCQi/Kf5fDk3TqG0+GDY06P
	 N0uMww47AMJrj1WZd/Z3derdWhlKmgkEwjTQPEyXtSE7oRbnkwcyidQq3aFzMFYUYh
	 Jjzb1xTK5rJf43rRB90q5zOugvFIBe0avYCaPzo4=
Date: Sun, 27 Dec 2026 18:48:36 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev, "David Hildenbrand (Arm)"
 <david@kernel.org>, "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, Paul
 Moore <paul@paul-moore.com>, audit@vger.kernel.org, Kees Cook
 <kees@kernel.org>, Chris Mason <mason@kernel.org>, Willy Tarreau
 <w@1wt.eu>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Suren Baghdasaryan
 <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-Id: <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
In-Reply-To: <aymEXRYTH6ON-ZuA@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
	<sashiko-outbox-282070@kernel.org>
	<aymEXRYTH6ON-ZuA@chrisdown.name>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: a4gnh1hkf1j1o7mi8ie95a39enwrnhkn
X-Rspam-User:
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E33CA80003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798426117-655810
X-HE-Meta: U2FsdGVkX18a27jLEVFcgaT42ZrOqOcvVglMxsiAD+Sk1PviRZp7PusPr1Psp+G+TZOn4uhC/N9Rfow2t6fCV2Hm2QYLt4ZyLyJenwu72py8/nLMLstgqmnUMdom8NrsPOhR6x59xzKL41SVKkefS5O1Kia83E0dx+a9nznRiav/pMDT9Mozmq0qVl/cSzHUeEPe4pZcXk6YI1vKTUgo8ZSNXHW+Y8rRDYkKdkI1UYGZND/kg0oPbVgfibFqLdbbkGAhwhcx6a7P5EJyovjsoHW1BQmduYyJcGbB6myKCjpXJ+Kyx8qCbnMwWxzgdXv+di7y28VArCWXB0w7nrvD6NRCQyqQErgM/Yq20eTNHRUl3zZoEMo/XgmCE2nNi8jdQL7v2YhYJZTyGRO+Qv+DaXjHS/hW2REOiXseSpdPv7JKcydcpZcMl8nSRYWEgfFf7BLWV8dK32h4QSTkcJo3Op63RnczUkX6DHBuCZeylNm6NQ87YvSezlValq2DEERf23rnfnLzy5mB4H02YgaPr+CsGLEvpWTbzKatXOYPbnFQ9ut/TUva/Zw/Ihe5HRA9/7FEQo0mnGVvpmYlpC7tTuckXpY2x7jPjE6SgV3poGEaiIiK3Ip+Z7EBI002piK8vl11nMQtzj5RIGGPmxwd4flXJI9/e5liLzaTmvuEUjiPI+eVBHp8e5RP7dFnlSxQz8wY9wOjrCSRkYTasDTfXeGofnx5d7dUVuJZxt8o4Hrod2wvQMwjU66GaV/gEgPc1ONecZsMfs5TTtQzSKrbMj64N7wZygnkGHnJscsz/6SpNP96P1bQn27PLXaHr7/xy5k/VTvl3JcsvG9eSeLOeUaIIKKRlotlQuw7MNClAjoPKu3c3JL0BU2qpnnFNkkSTcoIysWC0SovQGeax67qfi6hnqwD4F1+5UpjE6CzjB/DhvQis8c0+KCQVTwMBGJ+fkk/31Lm9nw5mVitKLX
 qbssMd2b
 jBcYlDFn7U8KeEWIj7XAKcLXWgGPOoHnpB6MNn6eliJKO6HpcjGLX9Pxed7yigEWv23UdGMBAiCXQqypzNR2a/goL8xDCOWsWnJyIsImIS6A8wRtPQs4+scmHTgZQkiy5Yi8+wT0TBxf/EgPBL+WsrxlgRDGoOmsiLG6E1vXzRHez7u6yd8GYYJMlV/vpysHnx7cUZ2reTrouyXVQ0ZzHcolhao5ExnlSiFvtIUBXADWigYwmyeQujXyzBz1ETI0YLQwEs5sJN4ZUURMuqQZ8ttFj3MuXT6CElElI7BNs0OG4UU8Bmn/aegc4NfJV+5+HtUyR+g0+/ox0HCkau28IT7pVwpvxEjOxShHa/c4+xKQnDeyUciZpOFHZE2R0FgOb3oBb9gR11roSvxlUjfqROXNhLgxgYxlVgbYC5NuWDQJWD68+86TIe7Ocx54CwLPKCKgN6nd+KSMP0yct5d7Cob2WwCul0iDsvLyxRmgJdWbRKq1NhFErOcR7QBfjD5qTjz+L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 19:56:13 +0000 Chris Down <chris@chrisdown.name> wrote:

> sashiko-bot@kernel.org writes:
> >Does routing get_cmdline() through get_mm_cmdline() add avoidable overhead
> >for kernel-buffer callers?
> 
> It does add a one byte read and a page allocation per call, but I don't
> think it's worth a separate path for.
> 
> audit_log_proctitle() caches the title in the audit context until the
> next exec, and kstrdup_quotable_cmdline() is only used for Yama and
> LoadPin's log messages and GPU hang reports. Neither is a path where an
> extra small read and allocation would show up.
> 
> The read at arg_end - 1 is also how /proc decides whether the task has set
> a title, which is the behaviour get_cmdline() is meant to pick up here.
> Copying straight into kvec destinations would bring back a second copy loop
> to keep in sync with /proc, which kind of defeats the point of this entire
> patchset ;-)

Sashiko said another thing:

> When setproctitle() is detected, get_mm_proctitle() also reads a full
> PAGE_SIZE from the remote mm regardless of count.  This hits
> audit_log_proctitle() on every audited execve() even though it only requests
> 128 bytes, and doubles the PAGE_SIZE allocation in kstrdup_quotable_cmdline().

Minor, but easily avoidable?

diff --git a/mm/util.c b/mm/util.c
--- a/mm/util.c
+++ b/mm/util.c
@@ -1027,8 +1027,9 @@ static ssize_t get_mm_proctitle(struct mm_struct *mm,
 	if (!page)
 		return -ENOMEM;

 	ret = 0;
-	got = access_remote_vm(mm, arg_start, page, PAGE_SIZE, FOLL_ANON);
+	got = access_remote_vm(mm, arg_start, page,
+			pos + min_t(size_t, count, PAGE_SIZE - pos), FOLL_ANON);
 	if (got > 0) {
 		int len = strnlen(page, got);



