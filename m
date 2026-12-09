Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8004B606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsALUgF9
Received: by kanga.kvack.org (Postfix)
	id 84D406B05B1; Tue,  8 Dec 2026 20:13:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8043D6B05C6; Tue,  8 Dec 2026 20:13:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7130F6B05C7; Tue,  8 Dec 2026 20:13:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 02C0D6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:13:53 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 73BABA79D3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:13:53 +0000 (UTC)
X-FDA: 85522672746.18.3B1D9D9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id C0C95180010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:13:51 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nsALUgF9;
	spf=pass (imf24.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778831;
	b=1AR6DI2KhhozPTCq3XhWwpdKeRoXCxL3zPd8gdGYTAI58U3Xuez6e8QwTkoSf9BXE7iBWx
	dC7vxNulqpvuV9sTkcgHMvjbBEKlVkRSBUjQchwUuLUOgckFygn2OqjizeJ385ZNz3NOWR
	/+DoIJTq6mnLAr9ZeOiGppmcqiIFjKM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778831;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sqk29tf7ttwcLdyfJfC+eQf9iXswP7tLRO0EBoeWWwM=;
	b=f19dLDAkoEJcBXBG+mO69haYCGmoWgPFHV5Qle88Q2cdnmETZGKzY5hyQxk0Tv2gNkRfwT
	ILpxl4HZ9zxEmgLFr6IrieRUN0ToTit2PDmtiomKc9+1BYY7oJ5b3hwJ4S01rYgiJyU0r8
	fFywsNA9WSmm6DommTV3astl8BqkARk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nsALUgF9;
	spf=pass (imf24.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D2EB61D0A;
	Wed,  9 Dec 2026 01:13:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D11F01F00936;
	Wed,  9 Dec 2026 01:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778831;
	bh=Sqk29tf7ttwcLdyfJfC+eQf9iXswP7tLRO0EBoeWWwM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nsALUgF9fh3hIySbHb9gU1duEs2N0MNkcSy5xpKshRfw8aSQkdBRqPW15kqYDIXH6
	 0FB8h93gr353gZHn4I7tfU7r5Ykp+w8emPPYt1wJfLwJ3oikzDLYxAP1ZMdShk5DpK
	 qc4qhnorjruI//MEAq37l1OkOFqsTlevt0Uq4BKslqfVvxIoow4aqhLT26jkb3sJG7
	 h6HHZIjtihKMQPvlsRM8LhcdL3sKzGcVpnPeHbuac7yBQ56b4PIzmh2VZvwo8H7MFv
	 rKkqYykXX+thedrPsWjYPMF0z9dwR2wjx0WeaV3r7S8IpmSHucGYe1iPq7FIFcc4wb
	 v5jAFHGHueghw==
Date: Tue, 08 Dec 2026 15:13:50 -1000
Message-ID: <22a2913dc33a3b77a2e917d248fc4ace@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for cgroup.kill
In-Reply-To: <axikwmKE7NPXTaYl@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-12-shakeel.butt@linux.dev> <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org> <axikwmKE7NPXTaYl@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Stat-Signature: kxu4tocurtz64rsguuf69yr4oczkq8p3
X-Rspam-User:
X-Rspamd-Queue-Id: C0C95180010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796778831-404948
X-HE-Meta: U2FsdGVkX1+nOtiTxMPs+98kPLWctTBM7PdP9pkPjwhQVjmvWSFYLpaz29iEfdQ6ccXMHajKy9rq24wdtI06CZrOeFzD2SEAKVi9nJ6X8IOXn03YWAadt5u/rHOTUhVhjw2GA2qd4yKhCDbAXD1ymTfREyVb0JCnvwmN2qNe1FTaEwLSQpc1hdBPMBvw+c3m/oY/OfAVF0PIsCa02na47qKdDvBvPQtwnR8g6yFjSQFcRTKAYPyQD2DYCjpbhHHk+eZIjkolGn05pnWI/tNfVyCqlQuZfi2g/RFUvBkyKHzlU5+ZTamcr5VhvgFLGF9dPQWugNVIcCCRo82yY6aL8Pfm68Nrr1YPIitojWPISPvWvk2HMSNY0L+vFk5v2AaON/veu71xnsX/gyDFXovcAmhivuz1189Tt1KJ2oymYfZfBuQ9RXrqoqVSV+JcMb0k+MRgfRULRxW62V5+BXxCG5vlsnSNQIg1nUGBauiUJUepRdTcbF1uNNbbNiKxHBGoO97jDjM2ZHjUDbw67IYtVUjvvbKHzILarTGMG3XvayThcwsOeKBYmvpVSrTLOQu7LcnH/8KdmGcWBQJR00qds8AeDfPHb+oJylg46Dh7UFqOukwtRXas5swfl5IndgshYT6dbid8E0xjuuYMOd8uxDjqjjM/eyzFFwUNxtpLSaf0PplcgRnalhW6Js2nmSMRrjil9c3/uIbGh79m6Fj0XRkEXa2hqw308QtzQ+49XipBspczdGZW3UmjzC2AKj1ElkV1rBsTWNdeuMgI6YGPwWQxAlQj8M8bZp5Zhy6//To0CuQjkSv9vTH1QUnAxQVNU5yDrdspV71VUFmPUA+Q0L/hFbVEoH1iWo0S2ngGV8LuAJJXYekIDEqItNsA5BmfwnJEp+dtClaG/yk8XVTU4kzDuvqa1QFspSaFl2DWFnUVc9l9M6ACovhovOoZz9E/lc9ZLreZjneZecVBMUK
 zn8pmCiD
 dVX0FxqakwdcMetSxygWiufcr6FdKflYmvZAkzWfOOE31AY4c5ny0NHAykvW9nEonH5uobad24WoiiFnycOwrAjB3THxbQicwxfI5Pwgy6R2IUyMaJW37EETdq0xN8P3kVw6FKWIRozPcHLmU5fJK27daJ6pXKppVF5Vh65sFm78Nbyh+jM0FNFEF+QzanA0MICulqg9Jp9EBnh8qX+K/IG2pcHno46cU/Temm3N/1WuDjrvK3V8fFNuenI2SOkP9z4BaiPa3dNd/By0znr0tupKb3kCERuslFCtNcXWK4vUL75g2pl0rcIyJe/sfdgv9Hahp1QlUzuH7gHsIHVtVBEs5oPNQmAsQfNfOs7f2L/ixdVPm8yJOcJxVQFdnQHvnZpwqSIViJKDjifK8Kf+/EaEdHENa/VSmLvHWeNbrkE9wcftYVjqRHdDhiWa+Jj+G2tsLbmpui+RGkRJwTZPeevi4+S58ChlpaV4nME/VkMaqVUX6IkpFO8aG8gHrA529vqQBCwX1/ASZ6By0EF9LfwDMyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Shakeel.

On Tue, Dec 08, 2026 at 04:59:38PM -0800, Shakeel Butt wrote:
> After thinking some more, the above loop has no limit. Is that ok? Any move
> inside the subtree during a walk causes another walk. A killed task stuck in D
> state can still be moved, so someone can keep moving such a task and cause the
> cgroup.kill caller to never return.

I don't think that's a real problem. AFAICS, the re-walks are bounded
anyway. A killed task can't be moved once it starts exiting as
cgroup_migrate_add_task() skips PF_EXITING tasks. That leaves tasks which
are stuck in D state, and that shouldn't happen much.

> Which one do you prefer? Keep re-walking or the kill at the move?

Let's keep re-walking.

Thanks.

--
tejun

