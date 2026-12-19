Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2D0D606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itbs27+U
Received: by kanga.kvack.org (Postfix)
	id 7FCDC6B05FC; Sat, 19 Dec 2026 08:13:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D4426B05FD; Sat, 19 Dec 2026 08:13:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 712026B05FF; Sat, 19 Dec 2026 08:13:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 104A96B05FC
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:13:45 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4AF6980CEB
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:13:44 +0000 (UTC)
X-FDA: 85560774768.11.803501C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9156D40014
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:13:42 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=itbs27+U;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797686022;
	b=ejCiZbXgf8Qc+X2flrGas6O1+OgqnJOibOWeRlRUmD8KO0HxNL3Z/NCJ1oVoM6svIVKwmj
	pUwvX0/V1sneRTIRL6Y7hg9BpPaXw7QEHpHK9cUA8lviQe/QQmzY9nzC6BJf+v6pKSvdJs
	2pbR4PZPNoyfZJ4fDqFxtjaGFHJWlrA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797686022;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PbO5praPez/HLzJJgFN3z32D0/Q4ep0Pilwh5uyfjd4=;
	b=MP62sy26e1Vg7391EbApGwqv06MCPrrrgtT6mYCpNxdx69q+qficOatshKOvZWe2HbEV30
	8/g98niAULM6guM/djlF+3nowa6ahcal4zHX8//PJIxrDAC7hN7rtdBiXQeRDvxfZI20Zw
	9rBgLd7XZggKwsFtZ/ekNfAld5ge7MM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=itbs27+U;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D759140434;
	Sat, 19 Dec 2026 13:13:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533551F000D9;
	Sat, 19 Dec 2026 13:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686021;
	bh=PbO5praPez/HLzJJgFN3z32D0/Q4ep0Pilwh5uyfjd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=itbs27+UNJb7LO9CXV3zoP0hN5GKDfzyAhLkYaYNkdWMIZ+aCNn/DIzhR1dVcWwDY
	 XlypgNngZFCG1y2lSXqW4D5g6+CEWKL+HTIE7dbSEHV/Q9Bpq3LhJtMvjK9sx2sABw
	 VshDOKImqR3kr5WzzLa+z9RsnWDZVl6eZ7GIfOFNBmnNPKUCbxKyUMGjbECK1YeHdF
	 kzNfSsKcQo1z30Q02yP5w29lzqDN8pWNUAwUbsoq+2b97UbabKIy4n+UHON7hBjAeF
	 VP3YX2u9ut1Cx3cZuOXJEY7UGJ9kIJkSV+qNxWxQbiO1y5+FV/LCWtpKwknL0Wc3NT
	 G5P5FoG8DXcuQ==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 73/83] selftests/splice: test splice() from a socket into a pipe
Date: Sat, 19 Dec 2026 14:13:32 +0100
Message-ID: <20261219-symbol-geohrfeigt-spotten-06d1de19bd48@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278617@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-73-363587629cf2@kernel.org> <sashiko-outbox-278617@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1102; i=brauner@kernel.org; h=from:subject:message-id; bh=etoHJTTeQdRYwy0a12NJnJhOkxwtmu/yhlOvRMcZCB4=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoL8jJ61q/mxKmOYcKKgBKdEo1pWjYK91JbJR cOc6bj8DU6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaC/AAKCRCOsFbVPuyx LYiQEACMJi1hY+YbITLa0nUmY3XsNsOGN7//3CuYtVIfm+D7YNUUpWodjI9yQgOOeew+c0gc0yh EnGy3tj9zCM2yaIUxaMZ+EpEEyfobikR7WFWvemXMdk82h29os7PUloCNHOVC8ooX/6usZhxbW2 dq7XBABg2vC3k8nNVda3mQc0EQLiovSvsBHQzkDkO3A1T6QXQC3AIytexmyQO44ZOYSPRZTjOGc CYeOoIgL8WA6EF/20JRn9mAqdjezjw4nvLchmJe2+GxVJz20LxXvBq6tiDzj62PwN1Fqz/epvDq NH7OduX6Mua9c8NJws1gdpfh2lclp9gtzgTbRq56Y8oMwQJOy7IKcmDb2RTRL9q3cOi2TFl8wNr /CGiSxJ9wtF9Ejoo08yDZ+zH3ZQDrIWDIz/7R6Q9mqsebME2rYzEGl9p8buW8OE6q4a1OOpns1m /VEXbWf9mBrbLfSALiMeYUWXZopyJ09vPyvJiPUMAndHGKkYh4nUhQKs5SKdFs2DN0fBWvbZUUN 1ZlbTnKZeOAwqosWrfVds3/bnxhXNhKmbzGHpj9ePI6OoXXoNGyJ8sTi7Ks+PBWVKkeZxPOTkMv aYmmUv80tKVQRsWQb8ezzmccnQDOmUpVNSmdt1a7GhC/3AxeHXBoDwLiE/fFQbsF2++iARYOIwF g4
 38FrxrEw
 5sb5Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7s31iwpyzgocsibgxzkcugrt1sax6drr
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9156D40014
X-Rspamd-Server: rspam01
X-HE-Tag: 1797686022-157668
X-HE-Meta: U2FsdGVkX1/8s0oMozPyb7sB/KjdlaoPw+pC6Pbn9kHfXhMRmW/QHNimXuhiVevCptVlSP3/Fg9BXcMo1srPZUzeZYA4hlqrwnX2NKI+sU/+dVGJrIF0hSM4Jj/djsRk49ogZLZgL4pfjSBSDLAQCibBFEpp+i1D6/KMKvIAQzQIjwUZpEO+fq9EufQCAyI81EqQ+jSD3ycVVqe33oFqc5BKunFZgn7Gv0p8FTH7FujxtWavGYsE+F7ngMtj2zyfhOLvhxJqRs7FgsHLFOvu9g8MfiwbazOZiT5WIS0YiNbDcil21A7h6a6qBUAa+mkXDRfxC2Zoshfq8Jt8clOtWTmIuzcQFx84eqU4gXq+jXxPzitN7fR3ifRiyDDd5VT8rRNRp1fEQjiqnTb5B5b80smDvJgomjyJddn2zU77tHskUlc+Tt8c7X2K+tpUjfwS90ta8XLqybZJCa7pWKXoJhBxbyAiAkMeX/Ml3G7+9VzrT8bRFUkM9V7slEa/n0NinhgfvzzhbQBtIgVgISUSHSc6rzxzP8bwDEl+6LgT/YSKX8bcMU+uL4KgV9tI0tbU8FJCLJuRYpN3IhUvNaQSFZF+hL6tMjapAjgKJm8PWna/Fl1cyTAuvx3w87GXTnFH0EE+xqcqGZG3ob9PSMKD46J0wvcNkYTVJZHeLAIT3OQvJ2cwikkRPzevWm28TgvZ+SUqvUPqUeqi6AW/2v+n2votUCOCsSRot0LMuaVaW+IIUYxbcsc+uPdCpfL7A/WvfUELUTOBUCRlWnFGZsG2EmsNi/lBxXpG2r3yKo2DyJAAcXZ9GmyK/8l7yMAANgX7GS5wTHfI5f7yLBL6+6OD8nc6K6MDO1ZRNf56NX8xYSRCsMAtBqyWH0r8JzyxpRsPZTJUYjRlfjSyCIF50ZX3Sh9cUfxgc8APO3kaElZfeYWmKDjuKDIwYugEwbgRgh+zbLgrbGbleTnltGAFxhH
 BbIOWxyS
 y0OM2LpO7Aia+cMZQaoxFTusbVR9G1C2DwbO6AtkFIKGA4UjpjDKqWiGaz83bLdiR+qz7rpWPaGLid6TeMpJNat4O66L7q2LgmTqxLPZzif1/5dSZwfA7aV0xtKsit4bYLdbITGRE0Qn1VE5YPKoD6RzIDvi4fz9g33h4UIiH92+TlCELP82e+ZuUOrFUC08YvryzG1tgtRevfCsJfIq3Yyoa+VhsLpviNw9rOKl9kibe3KwTOb6b3dDO2X2IN6gJ01OIKHiWBSmR9eKjwdD2rjOY854q9AErpb6M9H1gXf4LfeImuyqqzB8hk/aZfgDij819VYj4l+k4nYMbLt2KnJz0WLwlmP4AIgC3RW7gEB/N8j6xHydwiCgviHaQnvlSfqStmXm5ThqLRkcPBALkceQhjKePBj17FiewcGTZDq2FmynycvA+Gp9ZdcXIqR1oXEHpe5WCbzqyyn5CsAZhy9aoSPLHR/u+nyByrZ0CIpk29QUjf2YR+imGU25cpwHY6SD0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:07:26PM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] selftests/splice: SMC UEID leaked globally on setup skip,
>   fail, or timeout

Will fix. It doesn't break the smc variant though. That one works with
or without the fallback.

> - [Low] selftests/splice: assert instead of SKIP on pipe size or socket
>   family limits

1 MiB is the default pipe-max-size so that works without privileges. And
INET and UNIX are in the config.

> - [Low] selftests/splice: KCM lower TCP fd self->aux left open in
>   close_* tests
> - [Low] selftests/splice: rcvtimeo_second_reader() accepts spurious 0
>   return
> - [Low] selftests/splice: leaked fds and mmap on error paths in test
>   helpers

I don't think any of these are worth caring about.

> - [Low] selftests/splice: orphaned child blocked in splice() on
>   reader_leaves() fail
> - [Low] selftests/splice: send_often() stalls 16-18s in
>   rcvtimeo_second_reader

Will fix.

> - [Low] selftests/splice: unaligned netlink reply buffer in smc_ueid()

The other netlink selftests do the same.

