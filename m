Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53186606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 00:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETCKWV1F
Received: by kanga.kvack.org (Postfix)
	id 27EA66B05B1; Mon,  7 Dec 2026 19:58:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 208946B05B2; Mon,  7 Dec 2026 19:58:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F7226B05B3; Mon,  7 Dec 2026 19:58:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E21F56B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:58:06 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 695C6120B17
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:58:06 +0000 (UTC)
X-FDA: 85519004172.18.7EBB56E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id C125C100004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:58:03 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ETCKWV1F;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796691483;
	b=YhEPq64FPCas6HrN2WXakVQU8sPWUZ0b26XqBma69VblYeU9uRF/1+H+vKRvUXcA//Pjk8
	3bqbtAvFmjzZtNxhE+vMCRmS25NZN0tLXZTDmvOePp8HyS+FwA5K5eSE9aZBphfwuFzwVE
	hY9q8VJ3rNoSWTuDI6iIsss5Yt/5/7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796691483;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4zcPGYAtJ3tlX8N8s4GgEzNKhpkI72FdAEjVfXjOsWY=;
	b=GFcE5AiXwmIsYs2Mn70qF21bxYRfJPMrjG8S8SnTDsRPkhE47qKO/QwWbz46FfqW6/5PCt
	1Bg9QKULkxNWDPrw2RKAT3F0BUBfYgpyD5YqUlwtnfi5jZCfavjibmAVqXSfPOdTl7zSj+
	VEjfC/AHJ92cRFdOZ4XfwLZz6MEQs4o=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ETCKWV1F;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9A9441610;
	Tue,  8 Dec 2026 00:58:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 204B11F00936;
	Tue,  8 Dec 2026 00:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691482;
	bh=4zcPGYAtJ3tlX8N8s4GgEzNKhpkI72FdAEjVfXjOsWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ETCKWV1FPeycJBxefYmzvSCjgB3cge00E56Lyc1csCgbBELDll4yEileHQHiL6KKW
	 jMpQzz6b371MXySlGvX0FXpAYu4u7PbsFehovds3S4UwPBCYgo0nEokjl+jFNXwajP
	 3B6GLDmC2jMUKRIybJ4Ld8++OXaSy5ipl1LkCTUlplE2kKjGBK/y/zJ5XuM+pOw01s
	 pQFXH0txdTeNfagGlWpkpKOl6dgc2557We7PnA9i1hQxAsXTzyFPIS/Qt+7vJz8cEG
	 lFgrlSKw8wlLs/SbCBQheXTrbGk04H3dAQcjlcXAyJQzvGFQSkwvj5mc2q74h5nuJX
	 RkKESJKqRs00A==
Message-ID: <sashiko-outbox-255503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 18/21] proc: look up map_files vma without
 exec_update_lock held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-18-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-18-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:58:01 +0000
X-Stat-Signature: w98ms7eoe4xscjswrqussn78nph84gwa
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C125C100004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796691483-956033
X-HE-Meta: U2FsdGVkX1/K2k0igLPU6R23BzKDzLnQHWWRU71bysoDdUQFCYf9TndcgfO6CSCp6H6xeGWh+VCBfyYMl1JtCokncu2gFgtKlIJ0vN9EJS1bkgIGAnrtAxfDiMj1r0AM9tqEVDXgFarH3p0V2OyDbQSj6SwIgCWCBHEBz2YQM7/yGZ/Ro8NLkE2sL7874uqaTG1m09k5E+zJrD9FLqQC7p728MR4PrHlcF7OKHHV+vl+16UZ+1KyfmYksfXt7HPJualP5T8CkQSqsqfxEy++WhCC22gh4TFdr/+5HO/Zh8rtJ8cwpKTUTITZrtL8wu7iX33ClLgB+Q1MxIBdJgfd0LAEcJovaheOjFGx15xBukIWbYIfXJB2o2Q75n1SiO6zpuX/2gzCqQXdsER9NlLctZEJFoRURS5YMiI3CP4M8snGNooz7nb6rZrbBLHeoDjnvLjVqDobl4E/398Gvke3dpWfPC4R6CHeb+gdLUbTUWVxorvY0WqIDNrGhZeYk49hgm05ZC3yByhrni8LLiREHhmpOewQHEKC8kEx4ODMQ/lA8VOVGGooKIDETtCoIP46OFAvqyUdXqJ3VZRxKBLgGnVM4NKVspmePeK0bwHACtF2PHGtqnR4a41mLbUR+S4L/w5A+/Zqiayj/T2qA2lxXQjAkOJgmHGADcPJ8A5N4PKm7t8lRoMAn56z+FJ+9i7QV2S8Aip3dlOg6v3JYcZVzszQUCYUvDzYB9ShprwN769hLyJFvLswBjRCkHwSG0CL2AYdugrPmY42nht/kAvwKfN9gD1rHyRzJJ86vAjgxAv68NDMI7FppAnbH3MsFdCpIA2EIWtlnDX82tr1GnoG6aDfIrxo131dQjzRfEbacTL8HnVWTpbfVF61RSSMon3CY2gEr7B7E7gQpcu+UXbnSJO0FRxT/7PxTexHzuU94NstVhsMuP6H5Nq8md65g2ggcCDD06POWIKQYmh3diJ
 eT1/JV+G
 Q2Pgiy9F6S0IbCgIfoUBVISLnX4X2md5OPQKe6px4ir42LnObLAbfbCrDuH7bYBCdYQ9BZg+qg7feTqf/GNoAs8dQKWEczMXKfoDJfWOuKTXCTmiXQHcJy0Icy+7Qok6K6w7ca64U3s3aSTWWcevSfXYjThP+7c3+FtINiLemzbBzhZ4JtUBmPyMmrPQsdbM/aUkubE+5ABLDAYohgXgphrTm154wTbv08egfmjllqmu7yICvSEwVnUXr3PN+BaAVirYjhk6lPraz2ePmLpQxPzj55nZdx7Lh3YgP0CYiXqnq/9Z2qwqh2cyi1byQ/gTGqCHV4CTuOw/ilh+SBweCstiAzv0mFUuiFG998nU1sCIXQYzj3qE5mqawz3OnqeudLPL4FmRGd5rhMs+WlN8kyIOThJOmbGLwDZFu9XJQZATfnAuNLNCau8iv7ZZn5eRiZ1fLC0e+y0BTuF5xDBFGlGBEmEQUOrpNKCytClzXm2zWBkz5Yv5ZtwS29xL/bGHqB7uwntN5Nylf+D+HeoUegr2mTUxeavAN03kCXwyqUGZOZx7TVzk6tj6zZCc/1bScfhmWcHDJuN6hmRvv44JPVPsqrJOIcmjabTSr8OftJm7XVmpwWBkeqJ6760KPpn6uTJ3BzV7nAdBLtnQdvVqAkuuI9iZQ0r8NC9k5FtKh9bDpinFnr4K8oz6TenLprLFeem2CcQtC8J5pbuPjjqxnfbVZ7VdPvkFFRDDjGek7rg9987mQ59tXtPE/51pjd7zC4gFxuan5S23vwz3V+hq38b0rImR62QUpvsKH2/6OiG36SV0DTGu685yoQmbmbY/rDK2H9PZQyR94BhRwf1t7SWVUmOAhzh5bcvPBx3xiSMVcqEg=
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
- [Low] proc: initialize __free(put_task) variable directly in
  map_files_mm()
--

commit 62d00d9c0ef869226ac5eab4bb378cd1f2199e7d
Author: Christian Brauner <brauner@kernel.org>

proc: look up map_files vma without exec_update_lock held

This commit moves the access check and mm pinning for /proc/<pid>/map_files
links into a new map_files_mm() helper so that exec_update_lock is released
before taking mmap_lock for the VMA lookup.

> diff --git a/fs/proc/base.c b/fs/proc/base.c
> index 7685660c36241..b28bd6c57e1d8 100644
> --- a/fs/proc/base.c
> +++ b/fs/proc/base.c
> @@ -2228,18 +2228,40 @@ static const struct dentry_operations tid_map_fil=
es_dentry_operations =3D {
>  	.d_delete	=3D pid_delete_dentry,
>  };
> =20
> -static int map_files_get_link(struct dentry *dentry, struct path *path,
> -			      struct task_struct *task)
> +/* Check the access and pin the mm with exec_update_lock held. */
> +static struct mm_struct *map_files_mm(struct inode *inode)
> +{
> +	struct task_struct *task __free(put_task) =3D NULL;
> +	struct mm_struct *mm;
> +	int err;
> +
> +	task =3D get_proc_task(inode);

[Severity: Low]
This isn't a bug, but per Cleanup API conventions, __free() variables
should be defined and initialized in a single statement rather than
initialized to NULL and assigned later.  Here task can be initialized
directly with get_proc_task(inode).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D18

