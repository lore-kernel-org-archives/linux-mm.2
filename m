Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB861606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9itALOJ
Received: by kanga.kvack.org (Postfix)
	id 6ADDF6B05BA; Mon, 30 Nov 2026 11:48:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65E686B05BB; Mon, 30 Nov 2026 11:48:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59AF86B05BC; Mon, 30 Nov 2026 11:48:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D71C46B05BA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:48:41 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6318680B1B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:48:41 +0000 (UTC)
X-FDA: 85492369242.21.44F17E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id AF6B780007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:48:39 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g9itALOJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796057319;
	b=x8bhtPjxIqYgdGMfu9ggU6EgTFfzL36l+/OfDneBF93fNPnkWectMwEZ5CNvpWd1yuA6O5
	otJT74LNQfmjop8JVjpk0L35H0PVGpIFHIw0YVaafNMdBVZDWHXW0wEvxDSmg0imxL99Bj
	MgqFtWMAqTgQ2GqRnpChdyPkHDSCHz4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QDlxTbBrsz6GKqBIcpuFBy4FWATVxhz0WginwkvUts0=;
	b=zz7xppX01/TK4oUxvdYP0oZExPuCVoFUSVq2Id91FsNAsjkzwkKjyXGYKiJDxNrDszcosi
	yJBj4k0aKjhhGkXAlRupfr63+Lzd9zm8KO/wEnGAS8vQWQlbk3yjCLi0VBY3yylfrytGHc
	9JkWVgdgguNiCXc7rLGMu100VlVC6GY=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g9itALOJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 35A5F62232;
	Mon, 30 Nov 2026 16:48:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DECF61F00897;
	Mon, 30 Nov 2026 16:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057318;
	bh=QDlxTbBrsz6GKqBIcpuFBy4FWATVxhz0WginwkvUts0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g9itALOJ/wvp/cbb2KVuXtbdn3knBqW92XwjhcPdkCurMwrCILFYp/sfpmCpkMwv3
	 5B5deabej22hWjyGCpysum0k2TgX/EXmPjgS3oqBL23C8zqwjuH3L+wlrs3kMyVLgz
	 747+t0GG9eFtpNG35Xh3RJgX/ccAw4jIFZMvrM491cBsZqK2KnVAMPFDBcukXEvJP5
	 5lBvOd/r4w8sh8umvJfFR4WtSWOaB2jqA22UA1h5rECjW6m/l/+wT77FX9B5uIu/6a
	 hvmHKGm62Td84/a2c4Vkdks1SxT0HaFFep/XXUMnsoWI0ZIZkAeK49IPnHZCDZ2IAY
	 JwWngDw+cvq4w==
Date: Mon, 30 Nov 2026 16:48:33 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chengfeng Lin <lin2530632123@gmail.com>
Cc: Dev Jain <dev.jain@arm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Subject: Re: mm/mprotect: testing a zero-offset fast path
Message-ID: <aw2onPsw6K2r6Yfy@gremlin>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
 <aw2fLfCw1k7_SUUV@gremlin>
 <CANGjgdkxcEXQY5ssDB6x9_VFFtYreUJYRz3T1wL63UAiUCMkgA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANGjgdkxcEXQY5ssDB6x9_VFFtYreUJYRz3T1wL63UAiUCMkgA@mail.gmail.com>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: AF6B780007
X-Stat-Signature: ptep6x1414x8ua18drgm7p73iog5qttm
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796057319-960508
X-HE-Meta: U2FsdGVkX19IXkjYYNOoEoYe4sFr+5wcvIVjQaHSdWYp69/Yxvvd9YaaZ0UiCR1L8NpkYADjFLRIsZZ2x1Ul1jQ8zU2hVc87AIoPzwWzPaPMagdIV1uO9WCdswuvGwilbp651BthIJFw5eShocxeQVpdZfXfZsLumWZP+JFqu8ev9VoceTGXfdlSJnkWY6DXOlTG7d93SPiMY+5GYd1f3jMFMIfb7P2mxoi/px2kH/kOg+1VE2l8F+J4hJY708iq0cKnnI9m7Rx93FrhSdWBV/KYAkLGvxNrq5D8g9ZlT3+3QJqrjykcRWYwESllGClpek8QmRwrq3l4bPbGWZTSmrfcED/KRuD7tiMw8iswQ/eBRrW0D8z8I6eNbzUBYW3aa6hY8+OQeR9oscfAsNtDmE3pUhmI8+bnJvxF5x5gg+lIjWDLvYdKc3mUYhiNaH8Nu96ksLu7GYvZURq3zojL1Ug186PSo0ig3Y1tYEZ/AtFQBzB8LOHVEsH9TMGuCmC4jmtiDfbL+8O4KtacC5YASJkxj9rRhNLbL448esNw0NVAKpV+H9s5gWW+/55ik8WxRbpMRxFd5X+rYhJVf8JcuwRIsNi90qRXcpdiqLBNTgGi2MxWx4poSSRxkHTYgXnETYHUkMJFqnqgEmwqWQGcRjzud3vAgdP1aPHbHY3jCI+vmj/+ZTgC0zLnk6VV4oHSKcpWSZ6I9LnDJye5mqFJOJNvvx7wGi6cz3m1UlDgXNURWSOYCufj3u8LnxZ7TAs5dCYkpoWm2R49vP6ZnmE7HUd4z144YRpuyWw/Xy0fexEUZig/routT+8NRXe2ptAOhH4u1dkdVUqqza2bB1wVNmrXYKiBJvBKe+F6hcMCYhW5a0XN1G8k06N0Za3z8hpPLQPOMN98UzaOvmfv/NeodDukj38lSpgzgTRB+P4BYMGFGj5fDtsJ44a+6udJEwlyzuVrmmiyhzhSqoD3QA+
 LiUtIZCZ
 Kkdc8a5ax2pRka7TJnl701tcC0oxVNiXsciyjeWAftxPghM46QMIwFuvWEsp+Y0dzwER8FiyICzASQ4yYf8AEMrPhA+5shUgKw3VJgufD988WZa+pJdwgmwOt7LVJrSMZUqGfvv2sFAqPC1cLzY4nFeQRxlquIDaBoOyC7GngxRhnyagormmCf2lo7OURG/V3Qpc6Z90/hP4KQSQa/kB4G359SI6CWVLpr8TRyketvHwjZfsFfBs0ZWYIsQDZ08w4bn/uD8joTwzFuXxT49VKWA7PTxkjfwp70YAotrMkqd88hXAGALw4k/Yv4fN7OBY/ov0Bb/dqDvrwOwOeAam+beBKlKzTAPX9dRuq3kVDluTS3SgxWxX8qboeeMqiABledFzpYGo+E22cG5HqcQheH4JhxdXjcyv5ijKkyiAfRnXgzJAnsSQnWuef1WEjdkM2Rzl5mmqPj0zPiS158FUG5dYA1XlgYjvWmLO1PtR4apNemOMaRIKD1ApM5w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:44:45AM -0800, Chengfeng Lin wrote:
> Hi Lorenzo,
>
> Thanks for taking a look. I meant to share a microbenchmark result,
> not submit an RFC or patch. Sorry I didn’t make that clear.
>
> I don’t have evidence that this matters in an application workload,
> and the follow-up test actually showed a slowdown when most offsets
> were nonzero. I agree that these results don’t justify adding the
> branch, so I won’t pursue the change.

Ack OK well I don't want to scare away reasonable discussion either :P

Probably the easiest way to clarify is to prefix [DISCUSSION] to the thread
but I don't think we really have a great convention for this.

Always with this stuff it's a bit of a 'why are we doing X' vs. benefit
trade-off.

But do welcome feedback + discussion, sorry didn't mean to dissuade that :)

--
Cheers, Lorenzo

