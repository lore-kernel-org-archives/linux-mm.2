Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDFFD606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Po/wlksf
Received: by kanga.kvack.org (Postfix)
	id D429A6B00EF; Tue,  8 Dec 2026 11:23:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCD756B05B2; Tue,  8 Dec 2026 11:23:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBBDF6B05B3; Tue,  8 Dec 2026 11:23:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 923596B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:23:29 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 280871C1933
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:23:29 +0000 (UTC)
X-FDA: 85521336138.03.DD837E3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8543E80005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:23:27 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Po/wlksf";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796747007;
	b=ywVBtpM1xxI4Zn1JOpRugCG0a+S7YJECFOPfHBD+XMQNblWM4ry9FEXMDNL9NR8lp7wXUG
	r36udf5lfI/295CTXfk4jyxtfRqAWzWRZhGYb3rT7kYvS7bnZMK8Qk36HlbBr1cCEJnc1R
	A8wja1fm+c9hSiBrFabJxSzuALxrooE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796747007;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IdZNBcuP2Kfulkih5UmUj799wZ8MB+TWoebzLk76zyY=;
	b=P7poXWp4/8eDHUa6/AyMxLvZ+mvGHGGFBo3+F1tzTxvY955TtKrn2BXo3oXOSTLYttuPM4
	M66VDts7M6UPM5rZJ1NjapSk3wrVquUUOKwUpHbznBpV8kKE6oXIW7qOisQ0RBtaGfPq6L
	+WOdGA2D3mDASan0QvtvsflH2I73AR8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Po/wlksf";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BD87062260;
	Tue,  8 Dec 2026 16:23:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542551F0092B;
	Tue,  8 Dec 2026 16:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747006;
	bh=IdZNBcuP2Kfulkih5UmUj799wZ8MB+TWoebzLk76zyY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Po/wlksfzGIQZ71CKtW/hC8PvrTpIRhafIykmLldzM8HjgpKpNv6Fl3R+zfi1JOtK
	 6HoT6mf5ymoZSznbjjooKEu1y+MqXWbSQYufXcyXvc8HlVy9YO28gF+yit/rCLGq/w
	 7qBRVBoDWDXi3MMm2+SFL5vz3g8FIvBtWdycbIYBd42n0z7bz2BlLWAqTol/SzdLlR
	 6dOOlWePrG61zffDgANm4BvLK8/9e3DIDzojUdSRUB/U53qs1qQdLQWPSrPvyie8A+
	 mwUPLNH6hmv/5TG3iywVrFZo5kJlrpX3sForcjzpiULLGy+LnIezT//jXiTPdS/NNh
	 kMve9/SfKStRw==
Date: Tue, 08 Dec 2026 06:23:25 -1000
Message-ID: <bb111514d227930662791327906e8d6d@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 05/12] cgroup/freezer: don't update the frozen state of removed cgroups
In-Reply-To: <20261204184041.1489976-6-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-6-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Stat-Signature: i4bz5dqg3enpnw1zuh8o7ofryptc5iqq
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8543E80005
X-HE-Tag: 1796747007-50557
X-HE-Meta: U2FsdGVkX18+0sO4pz6/aMU4TPIdcg5Xj1wxFp2lIC7qCdSHdQc58BWZg22W1wgYsyCPhYYKrzFeoqFq0GeqObVSQgNrOs7moUCNiInKkQfRc5VUdqrR4nIaGx0qNEsxwzVz+cDH7Kw+/ZEHFlh27UUgJyJ7IVzEabc8waqo9dFY8pQJhBYSyhd7qXrzdXtEGgeW7ZNxwiCV4DLSqjMB2HJ9ztJLcjpSyHHYdgfynV8tg088lTrYN8JdZl2yOP/WeY+52i07OoFG/Ne7QFm4nh3T0V6lQLeZFlzE57jjkjCVK8WlXXF1PLz++WQ7AfdoNPzqwQZPSrJuCuDi2UI6I8ezQNFSEDtEWbm8OEkNZNen/UvI85vg7GYeCTa0Rj94k/WdWFQ9XWYUYuNnJPo4zUWL9OAqekDQhS+gsljEoCiIJOjA0Z2VVR4K8IX5xQRYbxIpMhcu0n7svP15BhZ7PpOURUPaQg9guBJ3W3OitlH3fk+0tlWUau/qt4TCTQg0Nj27+U6zWHBp1P3pX0BgGhwcjqhjIQ4LLiGFKwKxA6sabsH/b0BaVuJH5u+1kfV0CuUOHsYXW6dB3zlaY75e6cIv+MFEki1WHM5q9IwZE1u/gLxvgF4tOqe1uv7n4D/uxB4Z24QTjuBpHJ3kQv//6EVkFcEwze5/yd3JN3fu9O5/bqd7cGljxxgZTKMs5OgeDOM5SUFyXIG1tK/xj0DT3Ivqavceuxo7rZcp8Q3u16nLWj58w9Sc2nypC4lEYVLaRqQn7C4KTKSURQyJUyJT+SOteHAJWm3TgaKVe4/Idyk91hfn/qWCLm/U+1l+srR+F8BRHOzwo1bfzk3cUzy9JQVBBRsTnb/QUmKNtadVdSqG3LEKAe0eVCVSZjfqGFiCPH6qsdVnYidA95uruAzq0FOiI0gG+NlZK6zT21fD04pXLi8wGNu7S+G/w49l7wV4uC9caPZOzw1dsgGkl1t
 C6LOZ1v/
 hmJoNtjgq5pnHbcgv4CYQUiMGDBVXkatIFZ4WahFicEuoAaiMmBozETBB3nwi750SuyLtbEY5UD1nbaMbn1rjxFOR73eidFhNUb0tooU0+Q/CV1FtRCIUJv00rCyC5ZeOg2pw4HttL4QvXWQAJ6UDyZRp1c+EK02rkr9Beim/mcsxLvD5xVbXIPnklhXtXV/OLXrTUDHjmmiRtCSXsGMDJywieAeRBs7I99oolhp/iOToKP9jG98vMLVSA1x/EIdvaGArQscJd5kVv++avaRO1VP8CjMj/YTsIBDwwhrDzGd+SuBG8kNp88ZmC3/LmUL9Ws7chblJKYv+ukDTjGJnYAF6baHbZgYpH19feG5DrrZzLdRsPAqTmt1RtEqvgOXSAkUgi4vqBFbhfwmsmHWbZj0oSW/UYKfdZUl1lyoy3d71LJvVwdsb5FE3Lwd0HhH+4Cz79ZCUNsYX/SyZSCFJ9lF+/js4i3nlgzDT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Fri, Dec 04, 2026 at 10:40:34AM -0800, Shakeel Butt wrote:
...
>  static inline bool cgroup_is_dead(const struct cgroup *cgrp)
>  {
> -	return !(cgrp->self.flags & CSS_ONLINE);
> +	return !(READ_ONCE(cgrp->self.flags) & CSS_ONLINE);
>  }

A cgroup's CSS_ONLINE is now cleared with both cgroup_mutex and
css_set_lock held, so it's stable under either, and only the other bits of
the word can change under a reader. I think asserting that and using
data_race() on the read is a better annotation than READ_ONCE(). Something
like:

	static inline bool cgroup_is_dead(const struct cgroup *cgrp)
	{
		lockdep_assert(lockdep_is_held(&cgroup_mutex) ||
			       lockdep_is_held(&css_set_lock));
		return !(data_race(cgrp->self.flags) & CSS_ONLINE);
	}

As this is a different locking rule for that single bit, can you also add
comments explaining it here, where the bit is cleared and maybe on
CSS_ONLINE itself too? The bit is set in init_cgroup_housekeeping(), before
anyone else can see the cgroup, so the rule only covers the clear.

AFAICS, freezer_change_state() and cgroup_get_tree(), through
cgroup_get_live(), call it without either lock.

...
> +	WRITE_ONCE(cgrp->self.flags, cgrp->self.flags & ~CSS_ONLINE);

and this can stay a plain store.

Thanks.

--
tejun

