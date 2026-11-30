Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3E7C606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRCbNbdn
Received: by kanga.kvack.org (Postfix)
	id 86BCC6B05BC; Mon, 30 Nov 2026 08:08:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81C436B05BD; Mon, 30 Nov 2026 08:08:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 732736B05BE; Mon, 30 Nov 2026 08:08:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 525256B05BC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:08:42 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E8B4E160A1D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:08:41 +0000 (UTC)
X-FDA: 85491814842.25.BF0AE7B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 291ED160013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:08:40 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kRCbNbdn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796044120;
	b=pu5V96kr7JuDuYsLeIRrxYRcb02J2aRf0E9OQJMcAEWoZ3teZiiOfHTS+AxcMp8zC3aGvi
	CzPhgHl4FydUGHfrEjVWkGakGph+PO6speNi/6LM40mufReZkuWYOxAweXtnJ+39Q9JRuF
	Ml7e9OZR0GsfBgdQsO4Gy4MfF/FtPPc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796044120;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CXskFgDZNBnHa3A6/kFxd/xXhgIgLjXKYo+UpHQ8fsg=;
	b=gBDHZeuRLGIrUMGcvfWw/q202iE7UYWZdjavTf4ocPwb+qQK0EGLc8vHno+qh/zCyORrU2
	fWN77SV42N71Y9ox9XR5xwrVY52p2LoqrTqqTkKKD4RKoE/pkL4O5PurzOql/Vis99KFae
	aBSy9Nd3/mCIXQ3UVpgtm2q3WktLeEE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kRCbNbdn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C487161838;
	Mon, 30 Nov 2026 13:08:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D331D1F00897;
	Mon, 30 Nov 2026 13:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044118;
	bh=CXskFgDZNBnHa3A6/kFxd/xXhgIgLjXKYo+UpHQ8fsg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kRCbNbdngewm8beCKJ96V4MmJhIl+oq2AvCWYly3O2FiCkjQCp5TmF4PWTlV3gccR
	 bnlZLAAxIYQ1ae3SaEXShWh9kkouOYPJKsT2JqBS7WySd4vGC7rPNtp9eovz62Ka7Y
	 YBF9oZpvSikc/wbK9p9TA7xqna3O5LQw0L2userNNX6spBg/cAtrdcVGxNoUG7JghY
	 ZVdKlHuwXI6GnD9ecXobGxhe/wR99VB5IXDnu6Pu6V1TU7N5ciqIacLo75I6llTjzR
	 MtKIcIM4nPa/T6TyCYF3fl5XeyN5ApUJtdlR6XS4UHK+7YACxdleKddVY7tPGo1oz6
	 q9m+dvpcCrh2w==
Message-ID: <sashiko-outbox-241159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] mm/damon/core: preserve region age differences
 during merging
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>, "SJ Park" <sj@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com>
References: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:08:37 +0000
X-Rspamd-Queue-Id: 291ED160013
X-Stat-Signature: 347q937su78xomgf7hanrugnex35hrr6
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796044119-964438
X-HE-Meta: U2FsdGVkX19PKqrN0kk73zeLvLpqeEFQj6PC3o1K7shPD+jigJb2Xa8VeDbGqA8/TPiUyKfViQ4bVXBem9hMo+5mjLuBttnHD89DcQlt/b6DfoW1XifljQHKr/UMoh4Mt5YEz68A5tuUIwRSG1uyi4KVfaqLUVtrvOTcJnF0nn10CDHC43UhBN+CeLch7/lkvmOlj1ZIbO4mDXqavnYaG5ABPvTgAtBE99s68MSPrcRwd3j0SamdAhq42Zjd3seEy+86qERzSWqsFAW4dicneoQT90wdPXG5qgvCYi2EafewcA1ScSbJ5Fd8KBG1zjkO2oadbu3CA4juKjDuTt4E2qt8oG8LTuS5T4KGWAlINbBx/TL3ZYdd7I8IoPQwQmQJ233EgLzzXSG169s+/Rhc1kPZ86B/xU4Owtea70B+xvSZScu6n6Crd46dpNIjDvDGefrwsaIBEQksdzcQzxn5M5Y7XJnHLPnEQzRcMxnxAmfZyvPr2QbWqXvVLzLcBeShdcOXnKQUX7fYXjL6V0sC4vYQcE+ptX7Y5vANhxMZO91vWg8Z5/kEThRfX2yhTO2+dwWkaxfLqEmlgwsyIX1ihkkb+9RtsTuGwPSDxHdz8ZlQMG/+5QVverZ0T5O/cdWR6aYou/dvr3OyAvEY/pDb78I0G2s4I5EBr5B5Euca8QOV40mHLs4fj66tLhLdz3Pmv3Jjyzt1LTGNAuP1tTcEbr0UBR5lCZxEios8Be/mYl/20Ri+ir4gaeBlh3NekX8FfsDpVI8URdiJ/za9k5xcyEFRZp7FdUrR2uDZVOPG/EW4hTD4VULiCjo0FoiumutknYYo4HHqLr+IFG74wHaIx5maxuJuzOR4E+dJZzT1TKgl66PX1Po5VXAJueZAEj2o7iImW0h3EoXARTpM0YpylGbdlfeLKmE6T9T4LlbOcoM/ZWFZC/qDWQAKYQ3Bxu8zwJe2unxRnEzSDR2Zq1j
 LhvFX7jY
 xxCKxXyPFI3uZHbf7LsEt5PPyNL/gW4H+vDpCqYS5qXH9n7Ayxe8s0VPgF/HE2i0ey6QVHInA3Uw76iEzfLp0BAFbkcOkFnG+s6yd457lTaLvL5bxDTRLegrGuijnHwxemT9HtX2FSxH5dpHctqmkj0iXPSnu3YhwDvP+eWEg8xXbGR8gItaZcw4R11Co+tIGqDzeyGQYxqUa/wbSLXSljsa4lDmiMMWNRMhyDtCr4l0JYPdcRWJFYTjP+neNUwJHbTAOlHIsPSaA8RNN1fjKhVLPwdWRJDpvxOeXG4y6g7U1peSV6bTAXxk0LTYhjA1kORhAn+tUqmQpUynn6LCV5WSjRdFAgVEER2KlixKYXXU8sz8wW2Ap0Ag/q48RSeQpvzmG15Hk3Gk0BM1c6Pj5rKyxmQPnsAfT4tEwshVqI3LPOLpJG4zZD+Dws4MDxROlF/w4X5jeCde4xKRjD5y4WO0d1UDIOCiqSbQ6LZbb7Mw8y8xCAbAHqfYR9LBAjy1NDzG9YGxMnxNs3DA0o69CGlYb1RAknePhJxX+JmYD3dq72v+mR4j1EmZYiL8KXmWHbOP/yPFo2rpimxNCUSC9ZExFQ9sBXxcZwCkqZTquKkecNjCJ4p62+BPJI3tWCsiFn7MVRj7UW6X/TbnI1KgKOrkiuiyW4UtV4EAeEl4taYdrr8ay2LJGhepyGP/26BM/gZ8RKHBC5pHbnl/pEdSh9T7UgLo5xTdIpwl7DCyUONmoOP4RLd9gneQVYOXTP5DTxcou6WUXby1qJVtYSxC1IVBUok40Vwm0tW5S3eMOIl6NscOcP6AAok0VGA==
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
- [Medium] mm/damon/core: raw nr_accesses check in
  damon_merge_regions_of()
--

commit 31ad98d8e8cfd0d1ff1566fceab291b4a0aa0418
Author: Aveline Noir <jm5905938@gmail.com>

mm/damon/core: preserve region age differences during merging

This commit skips merging adjacent regions on the first merge pass in
damon_merge_regions_of() if either region has no accesses and their age
difference exceeds both 10 aggregation intervals and the younger region's
age.

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index b791a2621bd62..70545b3e16ff3 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -3745,6 +3745,11 @@ static void damon_merge_regions_of(struct damon_ta=
rget *t, unsigned int thres,
>  			goto set_prev_continue;
>  		if (damon_sz_region(prev) + damon_sz_region(r) > sz_limit)
>  			goto set_prev_continue;
> +		/* Preserve age differences for DAMOS on the first pass. */
> +		if (count_age && (!r->nr_accesses || !prev->nr_accesses) &&
> +		    abs_diff(prev->age, r->age) >
> +		    max(10U, min(prev->age, r->age)))
> +			goto set_prev_continue;

[Severity: Medium]
Should this check score and damon_merge_score(prev, false, ctx,
use_probe_hits) instead of r->nr_accesses and prev->nr_accesses?

When damon_has_probe_weights(ctx) is true, kdamond_fn() skips
ctx->ops.check_accesses(ctx) and leaves nr_accesses at 0 for all regions.
As a result, (!r->nr_accesses || !prev->nr_accesses) is always true when
probe weights are configured, preventing adjacent actively accessed
regions with non-zero probe-hit scores from merging whenever their ages
differ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-damon-pres=
erve-region-age-v1-1-8701093ad356@gmail.com?part=3D1

