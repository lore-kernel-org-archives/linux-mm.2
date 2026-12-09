Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A7AB606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyCAxFjQ
Received: by kanga.kvack.org (Postfix)
	id 5BDB26B05B3; Wed,  9 Dec 2026 12:11:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 595026B05B7; Wed,  9 Dec 2026 12:11:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D1886B05B8; Wed,  9 Dec 2026 12:11:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D69746B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:11:20 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 828681A0480
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:11:20 +0000 (UTC)
X-FDA: 85525085520.13.C6F7EDB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id E30DA1C0008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:11:18 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CyCAxFjQ;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836279;
	b=2RGjPg412SwGJlrsq6RVnZX98fP/v7G4SkKtQ7fZPn3zf0yNXRJ8mEYdsI78aiUrses2tX
	R6vCNUff55TmhPr2535G2x2s715x0jEfjeaVV7ANN2ljVZfokryIa0MmNs7B/6RxdOZxB7
	9fcoDnhWOaw3r7BNAJcMGYvEqL9AAgY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836279;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ea0tidp0LIgSYbJZQBCOXqrH0Ibjr3SYx0XUkey0aIU=;
	b=sPynmQZS9uE0iBZWCpUg457eiiJ18WPUZjX4kvFgSUOj4NmgSB1v+AJiNXakx6A/LzLXDw
	3KKfHR2olOJa46D8zmXJrgVV8O6xeudScRzagOiC3PKlMkxu/z621B8Tp0XkVSEs6lk+r2
	+dhWn35BM4JpKgAhBLT0k6x5gAa9yOk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CyCAxFjQ;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2B59541E6E;
	Wed,  9 Dec 2026 17:11:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43B3A1F0092B;
	Wed,  9 Dec 2026 17:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836278;
	bh=Ea0tidp0LIgSYbJZQBCOXqrH0Ibjr3SYx0XUkey0aIU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CyCAxFjQqQiGlct1VRkEelxgfmVPVe8O8iUlYcz55BofbkzirdTlFT9tiXDdtfVMN
	 2Q2MMCQysbG8SQzLOhhMiR7TdyxIXmEb0pXNJtICt3VzgFbFzNdshgAeuXxUDQ8TKy
	 Y71rJXSzFaCVK4cKGOGr49ClcWqJIaqItqan6URuUHRYHJwOMPbEqPimAgT3TjoCk6
	 movlUo3aJ4tZYVdNtW/q3PVGWpS2cgP1P7IJUjhU3jc4CqWJlYzYMXuV9MrgRyUaKD
	 FdZry9Ww4qUwSpEVOjpI5/e331CctWed4kWxIhPMSCWffjc/Bkhs4Cdi69/UfHbIDx
	 uemZb8TGmFqVg==
Date: Wed, 9 Dec 2026 18:11:12 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 04/26] perf: look up address filter files without
 ctx->mutex held
Message-ID: <20261209-loblied-bearbeiten-hiervon-c08303170c7c@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-4-c581732d7247@kernel.org>
 <sashiko-outbox-259019@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259019@kernel.org>
X-Stat-Signature: afp9ihp9pxxjqofotudqiqd75r3g6fgs
X-Rspam-User:
X-Rspamd-Queue-Id: E30DA1C0008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796836278-191451
X-HE-Meta: U2FsdGVkX1+7VgrLlRmGoKFPy+krHp5wmDDAr84CsxtiNSQnLwRZlUXfrrLXNY3i7c+6dfeL9mmZ2VXBBrdercHH3sVwxICH+YbSS8JSpX577LiC1sI53cUsb34ASdz09ai64zQRARxc4RabB1ly9BZSJgLYxA7jgzxEoyoCjXJZMFL3HYmahe1ut45H1yg+iBHkSsR7V+IyQSaMeq7d+NTKyijK7BmxINfSwJHr9YlHDxDZ8zDYAhnPf5YsoV0CPGyHJpePOqNlUcbtvmkdDEnc9FJF5qEZJFEKJuhpp/zVKVzqaPumqzludelqq4O9I1AQnkqID7aUaQ8JJK4EODOY00oz8rat5CrkC/rvbixIuDiyPNB+Ng6/OTwDbYko1PtUXJs4qEmFjpzx809Ag+5D/qzU1Hsr10s5u0CGcAGRUBdCl4mu3faD0tR40IGV003b1LZYzChqNAiNA5bavZ6+iIdF0hfR72aRVWo+466C7nDoQ6aiKXQB9oGu6vl9ZQQtZxAMsUC1uTT251d1wIUANmNY6FCMoxKT8eCK0scCfh8ho5aBRSom7sISBxuvxmSfX1I+g/mtGwF/8jr4ePw/xJzDyLPPySzCv29qH0FqgsB6A6SyLw2y2msbJLkKyHaDC1IVKzL7hLmoZNDXBXmKblDcjIOcgnivmfhw0H4bSLsWtuo4u8RafzQWzg3zrMaz7FjFRFw7GTV+59++ifKNQlEtL7/1puCUBE2scsD5NsugvOBPZRJnuYoArJbXXzeyBxYk6Qp7+Afw8VUl5iaNenYv0+Vtva8cVkdR5VSJ90YrdatGLTd1u4TIdC05BlylqeBYwsLsXcMAm5YxizqAyoCByyVYJlYQrK7r5b5B1ldlzRs9za0mfmWfT2JGpm9kVDjg8slxzGDSZUHf4igH2pLAawJ7FI+I8mjNPNVxPBQtqdNMjLXTAzK+KPRF2vB37Suo2Su0wvOlP83
 dqNFRFCt
 o91wa01RCEaUNxMXqWdUjh/vPRcMuFGOCsNBVyN+yogOmw+4Hu/Ns3ztUyCYpYQ0i00lJwLmzLuI5ZE9Ug9vge1Km7o5jYrWe4fW2t4yz4OYQwR3LSoqV/T8RCfE3raDKJZrWzzr+7cVpNo84HZSPCDFRsI6bGfs5TJC/KjVKECaYl0KwtXSWlJBC7pPyR7n1AwpbYuqb4QmjFlHqdPiwQrQ9/LEwHJOpnRMGLLwtrblQ7SF01uiXAT9a+oeEvx5vRa5dKhq9Q+F/wE7N0kBG/gGts1/tJE+JCqeiDcrVrN50Og4dRi5hUvLf6bUsndA1Zchm2TwpV/STLgDGhsuYwA1DMxUGDF+l9W11S7Uhy/1HpqMJITKJbW1MjJbMeKeYTUkhag1xT55B4WvT6SeyV0st+IWHZMi6gBMLwWzpowYG9GV+WqaP6+nVWMkfd1ujEdNw0/qy3nTBq7vqJmgexjpVZEnQgc5AOuznNSahA2TW2Iw8tXyu/kk4OEo6n3IdJoI7kGnJyg2CWRaFxzPvTEgRLKuegUorNpFv48kxS+6FwA4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:16:35PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can these READ_ONCE() calls trigger KCSAN data races with unmarked
> writers under ctx->mutex?

No. PERF_ATTACH_TASK is set when the event is allocated and never
cleared and the cpu only picks the node to allocate from.

> [Severity: Low]
> Does calling perf_event_is_tracing() before perf_event_ctx_lock()
> introduce a data race on event->pmu?

The tracing pmus are never unregistered and the pointer is only
compared.

> [Severity: Medium]
> Does skipping the PERF_EVENT_STATE_REVOKED check here regress the error
> behavior for revoked events?

Folded.

