Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3779C606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDrbbTEE
Received: by kanga.kvack.org (Postfix)
	id 51B076B05B1; Sun,  6 Dec 2026 09:44:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F2836B05B2; Sun,  6 Dec 2026 09:44:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 407C66B05B3; Sun,  6 Dec 2026 09:44:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 215C06B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:44:27 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id AE973A07B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:44:25 +0000 (UTC)
X-FDA: 85513828890.17.36B12F9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 12F1B40005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:44:23 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lDrbbTEE;
	spf=pass (imf27.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796568264;
	b=1UKBg8HsJnVaz6ChM6tXJ5+7UTBi2lllWnCWj76+yH/z/+e7QH44Wf9WLkUNznnZ2SJvW/
	b2indAiNuB5N4wBHAgaf+z2hCU+mthyyoFe4c7eQWZw9/rAnZVCHm/TizHcbaMxSex2NKJ
	Bweb6Rw3JPe4SsCVoqa4Pvdp7yxP2V4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796568264;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P8ewx5qsxZmYDqp2Ci75iE+Jb+C2Nwyx+wAL+2tnss4=;
	b=iTULYU3aNH3zfd9jknvgIXBNWb0saFZVDvXWQUe26esChVtYgQdfFXhyrnq+WS7QA36tkG
	reywOjnLDHswbI+foA9BzCbjn5aj1x8CK9qu+7iyFcY2VHuLAb/mk9pKS8bRTPQ7O//MTa
	gR3XgK0N72wdMbNjv7vS9KzaLHQZefs=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lDrbbTEE;
	spf=pass (imf27.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1396C4067D;
	Sun,  6 Dec 2026 14:44:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9AD01F0092B;
	Sun,  6 Dec 2026 14:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796568263;
	bh=P8ewx5qsxZmYDqp2Ci75iE+Jb+C2Nwyx+wAL+2tnss4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lDrbbTEEL5N2yiJs63fPc8mwJrpWSFFoIfVRlPy9N0mEMP1XhWAdnVyj2LrGwW5ml
	 FHmaGXSKLNwjd3BOCc01MSJg2A3YdOA7TCe/UqkQLXucwSDv7e0mbndGISUTQcuPPz
	 52Y7n6j7IlDjjJ0kQU7YRI/e4mgzcKfCVDqk6cidC3KdccLuYUy73c680Os2X76Y0y
	 BbtqHtOBgI/6OwWHQVMjU2sy1kgUZXnSVUIiZm99O0BVRd+hjrAHyhd1IvWnyIX4pl
	 pcdKwC9/s0Zlrs3jiV+MzpPkPHPeojsfUH8dkVRbipItKDBXPpWGuqhFLnVIb2GF2R
	 uP8WQ8cNhk9NQ==
Date: Sun, 06 Dec 2026 04:44:21 -1000
Message-ID: <1ad048b68bbbc3d89b6cc388190e2ed3@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 02/12] cgroup: kill a child forked while cgroup.kill runs
In-Reply-To: <20261204184041.1489976-3-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-3-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 12F1B40005
X-Rspam-User:
X-Stat-Signature: zhimbh1hyej5kiqfhsjmu63mjhjmk16m
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796568263-213584
X-HE-Meta: U2FsdGVkX1/HcuP80j3jf0FMm8xz73XsYabeQPH4AEeJlOT+fhFHLz86a4Mvyi6GSjZs8vvJEgqULNR7eJWR/aL2+fw6F1bAXT9QuO0ds19UT4UF8BThY+ZPbiNX+Hm4KVXm+lWvcdsWl4xn01iQtVsAI3csg7mcm3ou4s7JlaLrS9mv5L84Pmo4UURUd3Uwu5bMLjHCTA5unPV6mJ3CVSM1g/D8wbLzysyz/11epITLaodZsMfMUtqf5RvjsIHW0vbRQ4WoGHRxRaZg1cs4Y3+mU1F87iD5TfAjB2gxMS7fNxShCoWfZKtp5DhIrlozmYXkaoY3S1btGt9G2K1rQcbOPfeuty7WA+t8NW0M5lxZBBTCoiFAH+HM5AO+59sihC2auQG13DiUCaodXCLyXN3XrdsxoBvNBslrKPN/oxKoRviIakI+LRhjSpY5WEkYuUtGynCdFF30gHddgEQlaUmPKHVX7H8VqyjMwDphzBzbaOTNv6aIGbZ/YYTHUCsljVXalo7xMBHYNhR+h9yBvF2XEdcvjoo3Z5nRr6LK3knKgwlAqjS2XqhGOCA+JROpGLdGvHdxDebDIFpkyRtEJkOPfNyNLaPe8fTpkYAo1Xz5rX3t+Xe7nsh3GaXs3psvdfcbV7gXxbK6Qq4K8gxYVwahbYAjY7CAw0hOQhkSme7IaD2S8Dt18jbnbgqayJrc9E2xQ+IE+u5rKzk8RIKuneMvoMrqrX9ps2WlKD7QkK8I7PrteibnBap53Rxmcsv1X03YQzs1Rh2+WpWUqcxhTwlHAjz+D6pqC/LJuszdZMozWjtZI399xS3fFbv98ubsqM+c6ttoxGFD7v6OQ8iAGNC3GOzx7TTtBUvTAUwBF2Ub2vwPxU2LKrzLa8zOM4x4zMuJ9ffAMMELMb7SCM539lgbu6aj2LjAiV+Xwo0NpsvmrcZQPaTLGdK8JEuPfKQGljPesZRik8OegBZbMSI
 O4B4GM+e
 DtMKhthbKJH86VQD8+S1V5EkVqU1DSmCoaV76Wkc7mkRUwQ9K6vVllh2ejvh+Ug6JIUgzKpxYmdYS5qxNRoDgYqGQ292OLLx04fGZx684Exnn+P1sa4WSaeuTuSaK0fUtlYZLFKpu3Na9NXdPmrVgrIENfhmfzd6zaq4IyIej1hdKDHO1r7TH9FtV1aGCajA3IrfMF+C3RHlAOuX5t4g2s12yZS7ojdrsREpeu+ND1iQtO71a1ZU5t0RVZG1j2A5PunW2NRGuLB1Q+Atv9n3IHBMyKr2mI2L+sjTPISAAilsznHEJ2hOucbEmkh+ltBTmUqVA/ze1GeKuEVD5X38p0mI2wOAXiwUWGQLeX1VQNICQ0Q4ueLocurmpJxwuTmUw37kkdvuMXudfeyGYpqKcmY2ZQ4VQP057DiidjMrOqqfTEmag01+rt2mysoBm8UoFw1KthKWhAYZTP4l27WGxYESLKPaX7BTb7g2jDJYktLrIoZY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Fri, Dec 04, 2026 at 10:40:31AM -0800, Shakeel Butt wrote:
...
> @@ -7208,7 +7220,8 @@ void cgroup_post_fork(struct task_struct *child,
>  		 * child down right after we finished preparing it for
>  		 * userspace.
>  		 */
> -		kill = kargs->kill_seq != cgrp_kill_seq;
> +		kill = kargs->kill_seq != cgrp_kill_seq ||
> +		       (kargs->kill_seq & 1);

Odd while the walk is in progress and a reader that fails if it was odd
or changed is a seqcount. Can this use one instead of open coding it?
Something like:

	/* __cgroup_kill() */
	raw_write_seqcount_begin(&cgrp->kill_seq);
	/* walk the tasks */
	raw_write_seqcount_end(&cgrp->kill_seq);

	/* cgroup_css_set_fork() */
	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);

	/* cgroup_post_fork() */
	kill = read_seqcount_retry(&cgrp->kill_seq, kargs->kill_seq);

Thanks.

--
tejun

