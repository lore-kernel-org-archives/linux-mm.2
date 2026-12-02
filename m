Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDE67606A680
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz+z6ChD
Received: by kanga.kvack.org (Postfix)
	id 067446B05DC; Wed,  2 Dec 2026 11:31:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03F596B05F8; Wed,  2 Dec 2026 11:31:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBD636B0662; Wed,  2 Dec 2026 11:31:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CF0EE6B05DC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:31:03 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 60C921203D8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:03 +0000 (UTC)
X-FDA: 85499582406.01.DBD9FB0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8230A1A0014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:01 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hz+z6ChD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796229061;
	b=2PfpC7V/YscKAVThYG5a+GhT4fnH1g5HEMp7Cy9+baxkqy9sH06doYb7MxsLXBEGCVEVJk
	gweJ7I6jKEbfkE3T4hAPWmRizPCwQUzSFeaPM6Tl+lJAW5MzyQTBm6ksGemdEib3jXwo/j
	8kS4SCose3pmzWRICOY0cf3ArDYPdhU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229061;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s0kwUWHl0Oi7FXO27zoPPCMeQLPEvnTDcwbRtIy3/mc=;
	b=n9B3EgO3c67Ak52JRy0r/yFPmffyawL7kay3gHOyPUwpQ8RTkZyfI75perjl1rZ2iRBTmB
	BWYEO+4JQN1uP8zRaC2qyo2IvqZKQFp56bMDYmQwnIKiW6G+9WFbYaQbWC0ZuLxTJZvpc1
	DpnK666optE6wlZGm5ZcJm6aHnnvBTY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hz+z6ChD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7BC245754;
	Wed,  2 Dec 2026 16:31:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453DD1F00924;
	Wed,  2 Dec 2026 16:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229060;
	bh=s0kwUWHl0Oi7FXO27zoPPCMeQLPEvnTDcwbRtIy3/mc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hz+z6ChDZCiyjBZ9dqlwDtNyhFxKXy7n1xN4m4Pb5Z3VGJRExsKn9MhlXlPFD1fDN
	 BMK8ih/dmdAhpgV+Pv4COdItjZrIyzkHZxbum0oKFKCx4kvdEGt8geNM2goRhlvmJP
	 pssxSsFOoaEBKbreybNR7zHtYrTT8CYC/p3caK1XdkD2Rik6quwuk7ETgQQ8dZejY+
	 lhgyx/wcAdHBV6QrkQYtg4NZUDdK/JmRQb6KqGaJ1PTtzTXet2OYk9ZCJldZVxsb2/
	 1Ax1c2DjYna/uoY/2kIva2SoEJ4fu96pRRIjP0+itD4W7k2B1l8nw2veoK/RUhKtBD
	 M6tlXhle3M3Iw==
Message-ID: <sashiko-outbox-246215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/10] mm, oom: thaw tasks sharing the mm with the oom
 victim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>
Cc: "David Rientjes" <rientjes@google.com>, "Ben Gardon" <bgardon@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, mhocko@suse.com, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261202095450.296675-6-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-6-mhocko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:30:59 +0000
X-Stat-Signature: x8ppujcatfjw8tdb6fjbiaujgy6wbu4b
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8230A1A0014
X-HE-Tag: 1796229061-599566
X-HE-Meta: U2FsdGVkX19dAKIn5Hc6Jocl0DyVy5M1I93jBzjjPNrq75z6nIYSG5CRfzQG4c9Jp52F9zgMIDf06d3/+L28CHYJfKT0kql8QzBYMyBCdxWUHNK48mYnzRRYFi0koVEdEVeNsDsMohophZNjj+vw2Qi0BmK07m7q3r3MgxN7yOLI9zKZprloR9GDKE4FX+izsPycTrXj2VWHAmoWnl+BIHxG46Nq8Q/8qTSg8224XJJlgSTvQB5XDvvwcP3aLqJFdRg3dLE8pqrUzQNEmYitbuUKYiiwtJpS/GXmHQv9DSdg2U5W/lrJuAqjH/5f3gXuTWEY4qx9NS0NO5qE8Db0Pfenc+soZbJgVq6crhRcAGIJEYMcrQzSBz3ReKrj/PsJizzzlel9+XZ5TxnaJtDyE4W1zTBjndqHqvVGKv7eimjZ9QzSQ6a/XLzdGRNTCH5ueOZcIRhbqE0uNMaIpDDs3oxWQLZww/WQ8NVQmjP1FQ3rFKN5jbAkskR2HM0Psug42k1r2+bq6WZ5aUOUZtqBZHknGOVW9YAvTexjwFbCGegfM/03FyLEVSxgElnhghmsb7naueyguPkZj8C3ndxTtujZ75LJGvgTn3Fm32S5nIohbGV/V4jlI3dkt19hx+K87b5D1Bv4vF3MC6IyZJJ7siPg65ISMN+WTwgG8QmaoJy+B9Q1oJKyomREloXb84m0AasUmyjo/gG3s/g/Z48vMaEW054jxh7j2G1NyyHaVgNwhlsC60TPAfu1qJwTPpSTJZ6QU6t2RhUm6TSTXy6KmtZlLz3iHHf5JCuinrkZDqY2CqxifEjlJBolcRuOOX/PIvY77NbjBivzeHedlaq4hf58gbnKktDOP6QuThucFtFHeiAsPRqS+Tlm5+fglrRlTWOv5NLsTDijqwzPHeGDfxigaR3g11mMATDhRsvlsyi9deyuAeHwxlh4BAY1LjseA6W9njUa7F6phKEYD5T
 e5TlqgjL
 13+EF5KHDB7DAECT1/CRCHrd1KtqLPO/ODoqRSABOobYmX1eoB/c6xeLy07jSFINOhE82JRY2MmmQK+FSP4kqrGRIwm+AqDgy6ZuAYd6JydVDbZVPWZPDBT+7lPUlEJHWpqrgWxlMrkBKarH9feEJ4Kx2+nAcpVWcL0szdJRBmAzL4RdWAFJOYUJEexqwfM0f8HNM4MRWp3RrO2MtPSqXq29kv9AGqKXDz3S6sZjF3/aMqql5mKJLvP8dK2ROwg8a6xwbdiXzGXzDQE7mCZfElVsit+rtDphYAxZ4QBT3/2rTgeYlOVGhtkSBt1dpUsElyY5Bjbokq8yeW+wIdi0nSAO4mRX0RXbF/qbrgp3GHI9231Jd2e/EgdHtQ5V6KBOIbSoyGOjm6CXbXSi7c2Rz7UYQkV85Uwc3rpCLcCO32DXt5KavGLvDqccNUGBYesORMyb29UWDAAFH+9zD8fcPbYCUzl0JfArYbW5Ha9jBN26LYDhH7hr5AA6o7H6tefk9Ih2aTqIzQ3My56PVASg2fKR2d8udx5XY/ONhQt9ruTcqZJ1paph1fvMy97VKXUqHV9BshE3y62brb74enUbOrlahJgOF/nuY9LaS41kuSDmRoN2IQ92xlJcap4MTCVfDP3b2nUuzKmX81MG/kfP1c/2FYMsfszjUQpiBaI7tRSfnl7cqBmgtsS98IshL3zx2CB6QlR4DKPCUg4/cdZfZsclqThy557t2ErQsWSsih1ZlYKJi7PaKpq5Cr6nYImtuPhJlS2gUgyd6ZMJzZjQdrvUf1S/1GgROyCY1kLGIFHO/QlowK7+y3p8git11M6E6Ky5dLI5ITNZzGm1jcwKe+wiym+atIAs3BO9Ot7lt8hT+36RLOvkldAcj0Q==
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
- [High] mm, oom: thaw_process() fails to thaw shared-mm tasks in
  __oom_kill_process()
--

commit 342e5dd06461083fcf31f5a288fe32e31c789a6e
Author: Michal Hocko <mhocko@suse.com>

mm, oom: thaw tasks sharing the mm with the oom victim

This commit calls thaw_process() on processes in other thread groups that
are killed because they share their mm with the OOM victim.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 56e65fa1b08e4..aca0e816b87a8 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -990,6 +990,7 @@ static void __oom_kill_process(struct task_struct *vi=
ctim, const char *message)
>  		if (unlikely(p->flags & PF_KTHREAD))
>  			continue;
>  		do_send_sig_info(SIGKILL, SEND_SIG_PRIV, p, PIDTYPE_TGID);
> +		thaw_process(p);

[Severity: High]
Can thaw_process(p) actually unfreeze p here when mark_oom_victim() was
only called on victim?

Because this loop skips same_thread_group(p, victim), p has its own
signal_struct where p->signal->oom_mm is still NULL, so
tsk_is_oom_victim() returns false for p's threads:

kernel/freezer.c:freezing_slow_path() {
	...
	if (tsk_is_oom_victim(p))
		return false;

	if (pm_nosig_freezing || cgroup1_freezing(p))
		return true;
	...
}

When thaw_process(p) wakes a thread in __refrigerator() (or a thread in a
TASK_FREEZABLE sleep that enters get_signal() -> try_to_freeze() before
checking SIGKILL), freezing(current) still returns true if its cgroup v1
freezer is frozen.  The thread goes right back into TASK_FROZEN without
exiting, leaving the shared mm pinned and failing to avoid the extra OOM
kills or panic this patch aims to prevent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202095450.2966=
75-1-mhocko@kernel.org?part=3D5

