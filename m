Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14B0E606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 05:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKnB/JJW
Received: by kanga.kvack.org (Postfix)
	id F1D8F6B06C3; Fri, 18 Dec 2026 00:48:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF3F36B06C4; Fri, 18 Dec 2026 00:48:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE2366B06C5; Fri, 18 Dec 2026 00:48:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AA2C46B06C3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:48:45 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1BE79A03DD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:48:45 +0000 (UTC)
X-FDA: 85556024610.15.6AA38F7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6F750C0004
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:48:43 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WKnB/JJW";
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797572923;
	b=qFgIl7eFnRFX9SAMBbZYRwoAOZPHQESdv7vufNIxC262QK/RmoFZ2KJRN5gf3iD+x4hyyJ
	gxDlbR4ZrcnW9lmuL3bypmxtAKOQMZGRAo1shpyNp/8B83FWcoyk9+Yp0J9UZeqU1geurx
	gtnpBRRXhg3V75YgoDUduXIzjLKO4II=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797572923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qvSISy0x6QThfKxaaWAEjzb3enmfXFYhL3hY+wU5KiY=;
	b=m2K2p9Euso6F8VI2rO7uC33QZMsIFfdBpI60F6SuZnZC6mhl63kQ38qwKXujnazAWcqISD
	YnzniCrvqRwWOJ8LKXncmLFXsUCUoJC41fv/RNDEzHE2EX4ZEfn06zV3S5XE72QGRfiial
	GxzWkcSrOwxNwPkCIf0UjBDtUKvuuWY=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WKnB/JJW";
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA8E36136A;
	Fri, 18 Dec 2026 05:48:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F0C1F000D9;
	Fri, 18 Dec 2026 05:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572922;
	bh=qvSISy0x6QThfKxaaWAEjzb3enmfXFYhL3hY+wU5KiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WKnB/JJW2xa58dDcWoZiHriHN1lpwe8RWhmHuZyzabJTsvZtD1GfioxLtZaPlth6e
	 nzLtXcBUjXuBXmiokz5OpAiMWQmgEtDCf4dN1yUeqe122oW+CWxFuT4pFfX/ZObSwa
	 jz6LQmc8hPzss1kNzk7oLT+Es/Cixb0Sx/RUvIaHh7DpFb7AEnO4wzXJoyhDRleAs6
	 AjsGgXG9LzBeFxW2bUlORzqXwiUNs0zRqE31j2zHloJw2VQo2Yewq8rxqcuZrNCfqt
	 ovfbLr2J1a/XDqxvkAac0g3EdnOryNypcHenM7ngwp+Cte1LY7sBFe5BGlE2tqS3ND
	 LEFRzgdWlL3XA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v5 0/6] mm/damon: PMU-agnostic hardware-sampled producer
Date: Thu, 17 Dec 2026 21:48:24 -0800
Message-ID: <20261218054825.184609-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6F750C0004
X-Rspam-User:
X-Stat-Signature: bn7wtrh5mk84iy6rihnbqooap3su3b9y
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797572923-957866
X-HE-Meta: U2FsdGVkX181K8ki8/Nnw5zW2y41OC0wlN9J8bDqKhoX7r93KL6RwQs9mmS7+BI4E+c7CRRbcCqIalkflxOUpQfj3VaPRC6HtQ4eKjwKOR9P/14YKOqLYKk79CSFloC56ulR9Mz5oRzcRUv60C6h9+DWlJHzuM6d03Ax1s1SuyO4iYY2Flvw/QZqdg73YmuTm9FPZyZaCgnNUWWoNX1fz/2rDI0w8W4sym1nAy9u+uHyq+7J6A6Gxm4e+ht7OC19HtEsbxG3cyE4lJDeGSaqU68dkYccyh/a8PTkt5fXpaMtXozIEt08aPSuOyKYrGEkNg+uiYzSvXJY5gzE2Jddh0TExWyWtVUjoPPdAUbIBG90DqFCETopfbadYLodQFZJFh98l8+HCLKDG56AziuxYUUj6WZotDcb29qFYfV4+BOd7hx9zQ78zVsH06/uldgB9GnKDYIthi7S+gp+MlY+3WykozJ8grDzbtpJpo7twC+7jfFbJHH33yv+8W8ao9FyOwMZbmycw2GjusYLGMCBQDnR0jM5rzDvSHxpzk3Uxpu0kTJHMYvo6jZtqLXMNm0k1NWbQxyarEfi0JnaYYg3QvXgc7KlbyvPnRjoKIPw333nK84wZ4qpgyNYP1flAPflg/x3JdCzcHHSBZ44KeovhIPHW2RXrfIVR4JdB8laC+Hte8OFHdR7gZxY33WslXyLq5BN/rmiHOo1NmwJ5EkMyE9nt2CvM/Sq+x5hCSFzwWiNFa+e6hoAGNsNo//r/nA8fcwcNfK9ob41VPBm+OxZKWF0FHqzYhAsrCbuVAo9/3DwV6Sgi70JUVrmEv0LVZvAUD3X/ObaSHKtvfkW05BK7+4zpHZU0BfvbbLGzamUFzQHTViwxFqHR8WOuayNuh0QCuevYeXM5MdY/yY6SMCH+Ld9qiN15EdhfSwaQ1d8XwC9QPG2a+znPMwLkwPlIrG+7gj8v4D1rTZ4zT91D4M
 WJ5qm9L5
 M+iDlfGeLly0XzbZqU4QqZxxi5JxOF/CFoX3KjUySDUAdvc3it/X9iOFpTFNMecEMNsMo+GZwyJyigscS6gpHEC2ThskKCU/OpwrDokk+YQYxMF+Nx6MTqbdruYPqMOeykIcrAkFRBZEJ4AjokCboyiBbD9JyCyL9paGpNgf4hK4cfwfcn9QFPEKHpvmw7eZ5/49iShfyiIwtMfYw/G7VJlWrRoAUCxgVNeyg3PSRKEgjjHSRcZjSOqB+MPhY9GzzlkWcXEhCBl6F6VbWFnPuwFb89tEp3bpC6xaUkNYSn2F9wHmx5b4SrOQxZHvssy+PVgUPgKLkAWXoJfH1Za8jzCnN0abwdyuGErWCQ0akLbrxUNlGM7StSeQ4SJfxExccCDy/27fPn5LjsRu1+eJS1BF/Y8E4fy8x+97zjqk5xdstLQ0o1vh/K6SiGeHI31WhHZcilJwJClbxQdW3jvn8udAquf8hb5Ceiv7NZp1ps3R7wd6K8JwHpuSIg0Syec7AuiS2Wark/ZdZ0YXeN7aPfgF9LPzZ3t0/UcXp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Ravi,

On Thu, 17 Dec 2026 12:59:56 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> This RFC lets DAMON consume hardware-sampled physical memory accesses
> via DAMON's report queue and probe interface to drive physical-address
> DAMOS schemes.  Following v4 [1] and SeongJae Park's suggestion to

Please update the name.

> prototype alongside milestone 2 [6], it rebases onto the global report
> queue and reports/producers/ [3] on sj/damon/next.  Patches 3, 5, and 6
> build on Akinobu Mita's perf probe proposal [2].  Patch 1 fixes a
> lock-free publication race in damon_submit_report() and
> damon_report_exist() so timestamps follow publication order, readers
> start on completed slots, and slot fields are snapshotted inside the
> seqcount retry loop.

Thank you for continuing this.  I will skip detailed review at the moment,
since this is still an RFC and the report system can still able to be changed
_a lot_ until the milestone 2 completion.  I'd rather focus on completing the
mileston 2 for now.

> 
> Questions for reviewers: what blocks this from moving from RFC to
> PATCH and merging to mm-new?

In my humble perspective, the midlestone 2 completion is one of the clear
blockers.

> - Does reports/producers/<N>/ align with the direction for hardware
>   perf samplers in DAMON (overflow producers now, Perf-AUX later)?

Yes, I believe so.  That's the direction I'm aiming for, and gonna confirm with
milestone 2.  Because I skipped detailed review of each patch, I didn't check
the detailed interface, though.  Also still many things are up in the air until
the milestone 2 completion.  So cannot surely say something for now.  Hopefully
more things will be clearer by the time of the milestone 2 completion.

> - Is any ABI naming or shape change needed before this freezes?

Again, I didn't review this series in detail, and therefore I don't really
understand the interface for now.  Adding a patch for usage.rst update would be
useful for faster high level review of the interface.

But in the high level, I'd suggest not freezing anything before the milestone 2
is completed.

[...]
> Reference sysfs configuration (working mode):
> 
>   D=/sys/kernel/mm/damon/admin/reports/producers/0
>   echo hw_sample > $D/report_type
>   echo 1 > $D/perf_event/type
>   echo 5 > $D/perf_event/config
>   echo 1009 > $D/perf_event/sample_period
>   echo 1 > $D/perf_event/sample_phys_addr
>   echo on > $D/producer_state

I think the overall direction of this interface makes sense.

I'd prefer more human readable values for type and config file inputs.  I'd
like sample_period file to self-explain the unit by its name.  I'm not very
sure what sample_phys_addr file is for, with only this snippet.

> 
> QEMU 2-NUMA run, reference implementation/test harness [7]:
> 
>   Sample source              DAMON consumes        Action
>   -------------------------  --------------------  ----------------------
>   PERF_COUNT_SW_PAGE_        hw_sample reports,    Hot pages migrate to
>   FAULTS_MIN (perf PA)       probe_hits_wsum       near node per
>                              filter                node_eligible_mem_bp
>                                                    target; cold retained
>   Wrong filter_producer_id   Reports ignored       Zero migration
> 
> Bare-metal hardware PMU runs and live CPU hotplug remain pending.
> 
> Once the shape is frozen, we will share references for automatic
> tiering built on this producer.

Looking forward to that.  I will try to prioritize milestone 2 completion.


Thanks,
SJ

[...]

