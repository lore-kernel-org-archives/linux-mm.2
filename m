Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9332606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGS6Jfcx
Received: by kanga.kvack.org (Postfix)
	id 9FED06B05B2; Fri,  4 Dec 2026 03:06:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AFF86B05B6; Fri,  4 Dec 2026 03:06:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C5906B05B7; Fri,  4 Dec 2026 03:06:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 651306B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:06:17 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 29794140296
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:06:16 +0000 (UTC)
X-FDA: 85505567952.03.2F94408
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 86A6418000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:06:14 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AGS6Jfcx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796371574;
	b=6Y2Y7zrltaQnNsTLAaxcoqU1x7Or+BwU5W6qIwqWdhQfzmtW7T2yOEXslgEvGOSsl/W6bd
	uuROJX3WhRvDqHvV3Sl8X51PiYHTm8ke6O//K18kWbI2+rSPkX0ffLX4ha7oCQNf/4pdsb
	oBbofD7AA9w8HtD94W4pyLk/EMqqVec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796371574;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m6k4cLSTs4DfWnq3rBC/cpoSaFXHO8optgL0VeJ6l00=;
	b=aCte2cJiroWmj8RrBIAt5ooheF8GaL2wHN17Ppwse00jcPZYpWvAUUiZEnqu9GFwTyjGZc
	xR67EHxCbOcd/exGOYRLyb/uGiuoQW0DpCsihr9W4Fwqfmmx4UOiEdYegKr2bW7YEx6SXn
	HM8GjnrdU0AUNOVW5yN0OWR+GHp3dyA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AGS6Jfcx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B158040AC1;
	Fri,  4 Dec 2026 08:06:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67DF71F000CE;
	Fri,  4 Dec 2026 08:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796371573;
	bh=m6k4cLSTs4DfWnq3rBC/cpoSaFXHO8optgL0VeJ6l00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AGS6Jfcxhq7VFzzmZp50sKJxFpR9/7Q5b6n5tpswUA6M0eUL+FZu4efybHrss7qcr
	 iJvmhVBnWS54Oa9KsqKhsAzbnDcA8f9J2Fg+b1ZSkCS/BMn4v2aI990CJcKn034ncY
	 2e3pGKfIvZrD57+ZWqURhr+5SKWytGWFsvsFeairTZoQbXWT6o3bQVn+QuEJC2UNdn
	 uAlumqRvty4ES6mrnGRL4Wj0C5KexXKRj1S8QyJiI0jx7Zff+XVzz7oFJbmLMkuV0o
	 IfceCyIFi5ZnRRdlGl8ETRiN9kKmWI6VE81ZDf3JWYKw+WLmFWkc59gNLJ4WTFmr04
	 VgK3HH4AYb+kg==
Message-ID: <sashiko-outbox-249367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/damon/sysfs.sh: fix typos in test messages
Reply-To: sashiko-reviews@lists.linux.dev
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>, "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com>
References: <CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:06:13 +0000
X-Rspamd-Queue-Id: 86A6418000D
X-Stat-Signature: surhw5mr3xeaguneywnzhwdjq63s8mg6
X-Rspam-User:
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796371574-560002
X-HE-Meta: U2FsdGVkX1+gJ8DqS/HNJ0DvUFWURmWXkxWWQAVfDtUh+cSD5+WWYzMWrcm0vMxCMuLnw/wTqszetr74hPSbBWmqIE77iAuL6rdC5Gf4BXCZszjOhF1++e640MNVeqTlsxVcQiheBjEZXYoiHpJUQMtsgbVUjTla9ynvGGQKrut3qj6fchjOO7SfIBYeBD3MsTOYb3Daqq9keJ2+sfezViRVsie/GKEwEm5lykIdLzthi+qzjpQMLID1qinP+uZ/ljw5nJdRXU8uWyzHbYS67NRoIPflCEDHgS86v5EK5bDS1SroH74l4pwhkouZYjLJqU+v3oPAI9Lu9k1co6OOowF+or3oTmTzD0NCjqbW/Oa1DtrkuSn9+SPeld7c1xCg+yj5tcx3nYzda0U9I6X3+mPJB4V0j/AUwM+69pD1i1wV7AJBxtqHLVnH+6VzI7EFxu4gXvcEastioSsJAjLnGP6p7RivJcRaTzLC7blVMrd6MR8EMXYQ1OsGW5Q/q6yjR0x3yi2/a4lAjARWkJR3A3LxrX4LzWcMGxwn5u0eS7feLaV/uzqrqBKfqx5eGiA8bMhwg3uP/44523ibvgDnXgoMOULh8o7g1F/Zrb8NzPrr9roH208Lhbl3uWfNUz6nl7Sx0jZeUCT5RIvfG0c6azFIT4W6Tv0knxl9GJ5QqR/0XUcZ7Wr3mN3A/Xd8QvIu8wfaHnzwSVh+ilD2ofK5zOsgK5ZAyZ4NSBXtAsU9Gtce/yRQf+Yny9OSO/2cxk9f0cdRI5T/ywXlCKrLj+ns+rrnl0RjCSEshUY1H2xA/KcwLmyLfIZoqPRz0Z6mSDJ5X3XxpaaWR4feOpU+d/dDvIbaQyjC4F/aXVdA4zPuQfF/mM9Nc4FoUfdu3Yo9rghvmHGXZWgn0l5CmzAMFrCw6CMXCqmn59K7sAMg7k0j76mGlknladHJyZjyL1IhH0YxRLlGsehkdgPCZ6RDJdL
 C19+xmVd
 iTvojtZ2sy7REplPSWaavU2XCCsCTYKY6LXJSu0HMuBmStbcuL/qQIxGxLw7ZF/sypu/Omp4d3c1MCRt+7srBMVkWyvA7D9Rt/+gsd/TXAERgZ4Aee0ET6rMeRQXIhgPYOy+ErujN9gLrll9pFYr5S/EP0z6iJPI/0ibNEYduKC7zleyD/fqXctvL1nIrBStylTDlw5IgwaTE9nFv9dfUQ28atMjI76+oYCjlUa+7fL7+QBIREoZpra8Gx17JS7E/NFrFX9FeMigEn9TtNS9EGRW2BJrp43vKrrq/4bmwkAFExSZB5h9s0eJcC4p16Qy8JEgdXG/hPE1nOFQIgZ1U0/Pr9TnLE5QxFILvLpU/zK7PO0RptffDTnzXLfOR6/OUY2hthgF1NVrzicwLaFj1NQ3S2UHthSHdanLjH0xynq5ygIkVXX47MYOOEKmSvVb+VUcjCc5vBD6NZhhGq0rjl6OpR5D9xXhZQHSwpyzys4xPIf+ASOQfdEEBZO0ERaaClAUVGDWUzcqDqoxJ/xoS7YyW0eMZc4tp4RO+DF07SW4w/488jinisiRPlOOmaqlDudmWnD0lRPN32rumBl3jHAo71YMwK3p/6yurEM9NqiTGAKU0kM39KqxTyDV0GNcDuU985HVbZSVvKbrlTOY7vM5eeX7Krgm3IXa9jx4B1ZtToByxIElwTsqok7kmN2zlIVwro3TwkMtSiBJFt6jbtQH4SkPCwne3bAl9jaGKP7Pm4gKTaTCoiuAWyR71gU6lNuLv+Lja1NfUxBDSUBuz75arFA6e3jGRrZyhyESrySpaJ1oA6kD3zugbXy7GfieMUadOuxUlS2MeO4AbZxl/V/ykk/LSJAIf9gyP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/damon: Fixes trailer subject missing trailing slash
--

commit ef3314382acad2c1418085f0e9edd8f47833b3f1
Author: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

> selftests/damon/sysfs.sh: fix typos in test messages
>
> Fix typos in the DAMON sysfs selftest failure messages:
>
>   "invlid"   -> "invalid"
>   "uinvalid" -> "invalid"
>
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
>
> No functional change.
>
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin=
/reports")
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

[Severity: Low]
The Fixes tag subject is missing the trailing slash from commit
e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for
admin/reports/"), which causes checkpatch.pl to report a subject
mismatch.  Should this be:

  Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin=
/reports/")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CADE88ABCCD135D3+20=
261204080240.374858-1-zhaozhengzhuo@uniontech.com?part=3D1

