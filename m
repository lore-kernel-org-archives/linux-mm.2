Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65D2C606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 23:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaxd8dYx
Received: by kanga.kvack.org (Postfix)
	id 6E1DE6B05B3; Tue, 15 Dec 2026 18:35:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B9756B05B4; Tue, 15 Dec 2026 18:35:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CF606B05B5; Tue, 15 Dec 2026 18:35:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 428E86B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:35:12 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C5B5D1A0A83
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:35:11 +0000 (UTC)
X-FDA: 85547825622.09.EC8C961
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 0E99B14000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:35:09 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aaxd8dYx;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797377710;
	b=gs1H+ZYpcYdQPX3HrUQ/Io/NPs/Z3HpgDQYdNdDz/xEkN4cSdt+lrtBtNsRMdgRJIRhTz2
	Ejz94+MwU9JeJGNuUFbcC5hCqs+czNK9SIUqsBq989DJmBK4Pm9ulrMOtxYBeZG2JlpgXy
	UfEo+aHAa0yOFR8DOcGrJM1OHA0V6JU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797377710;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i6oqpHe1KMoEMN0WpL3nn7g0QeER2kHSwykmCxngU8A=;
	b=0D2VGIzTKPQDjE+vGteddLutgLLvavKCWa+cep2jj2J29dH243fH65Aj1N0Cl8CaUFlSwK
	8BG7qso3xgR5DfLx+waIl6AEQb79BCL2FpU6FWGHcfQsPdgFcvD/28HUPRPX8Kfs+w+/7h
	B3Y7KVsBwVBZqKbXVRdgzM+lud+jFdQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aaxd8dYx;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7FD966122C;
	Tue, 15 Dec 2026 23:35:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7B41F00936;
	Tue, 15 Dec 2026 23:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377709;
	bh=i6oqpHe1KMoEMN0WpL3nn7g0QeER2kHSwykmCxngU8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aaxd8dYx460DIBB9soJMYFx53DkX/b3VcHoTtn5s3y9oCPSXAuIsoKUPpkB4IOGRT
	 jDE07HaYHZ5vixxgz6FDJI+v8AwsStaGbD+WqtI1i9BjGLwzbkwYYuMBN07XHqBFYw
	 C0ldg0iNyQCxBiLWBKhyDWviyBkuXZaXam5g5ZqX+fG29wn5lbRN/UGEuW+IQLAlsc
	 aZHx05uVI2rVoH+NAb0owqeRkEtGFjpX6rt7GHTuzrIASoL+J9D6/2hnxl9mLeFrft
	 KVultTP3d+y5cgsAlRkew1gY8JSpO5vSxvETxP1hJrKVKyaz9St4WnYKUE76IJzdgT
	 HwC1/5IP6Cdsg==
Date: Wed, 16 Dec 2026 00:35:04 +0100
From: Christian Brauner <brauner@kernel.org>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own
 cgroup membership
Message-ID: <20261216-gewollt-dividende-hergab-6e16e2019632@brauner>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner>
X-Stat-Signature: x6fwdec68qs1ch8m9r34to1ja961ucd8
X-Rspam-User:
X-Rspamd-Queue-Id: 0E99B14000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797377709-743198
X-HE-Meta: U2FsdGVkX1969NsjcdFgh2Hx78DSpAnIl3cEKzoCANprrSENl8NoAuW/p9trX2YEEFC277dcCz0k8FwYzZ1Awx7LNA6qvdaQ+jYhh6FLqBvP7ErZAVUQFQwXVdgU3YEz4yYePVmhhSl+jSP39VU7nQjEUBMZ4lXPXmVf47slqoTT+TE/pjlJKeOGbX6pOE9X2XJVLtPqCf5afnplhhGJoBUwdm3cLPUigEqit4zrug/WloNi0+/nb3Lja1xV/lonZU0gxMsYHPdO7IPD9zbQ/7PxKSnuNdRoa5tqU9tMNkqGDjbuGWdmKcm40QaufjZ9vWyq4zybcplUVY/kYOvPHsfijCmxLt+6ub5mzebFvZklLS/91WzFym+mJE1Mbi+up39ZkTXDGLxShUljfKn8HNYQvVKf3KBCGG9xr2YNX40xI44zU5IOuEu4CudrIuNRC0z8z0OsDQshTI01QFTWghJJvPo7Ju4C7XdBuNGXNIovQ0C+qSEbGb0tiYUuaNgbOWIuvYX4iV3BEyLnXE6+CCbxI6SYpDPM9jzULirJfay4ywH6RYFcuUwn98FzYNcouVrQTdHZCAgfthBOt6W0WydO6qv26vdF5x4JQoeOEuTCe8oBhGRBUThW56S4MuEkLk1ZM6srrqLALcAj5MdB3UkoMX2d/Sa47kvL/3memh8spx3U2p3VJ/JqUh2GUXoIcPSZ3e1rDKIWut7q37hwgrNt9gV9mSPHiyG0Ajbp4xbzBH1+uivYgBTt+XH7SKjT3KxZGW5maBGGClkFX/POfKHl/IQpPpf6mx9rWvvpmttw9S0iX5GBA8owKZVorbvatUJNTmPNi8oRlywHG03n4analn0qRpHnfdVr5qfocqy3IGTePYQQScWdasmjoOikn6GQAIxIa2/ljpN9PnL4ahKgkBWR9LLgW/qibJ4r1YLIDUNZzZbcbZbHYyA/fOs8clJhAZHoAAII5USMyxX
 AtC8JdZY
 SvoiYe4w/rUTrDEqtptQ70BFKBCNPCzYWnT0xSiXPI83BHw2NPC9aEQX7+qr6J56C5Xc5Z2PreV4Z8eitPVfwTdMgQt5/kck0HmoblllFFUVGLOa9fkebgkMz9uQSr1Ko0bieUBwxmdrJ5UbsKupJG87jz6eLJqtut+hLbXPHR9U937EPksWD9kmXghVDdf0u81VIZ28r95QPB79hjUKWCXXSJ4riJ/ekZLb4Q0wHXIspGMuBwymxcibY6phFFfcjmbQSJ8M4tFOr+m7nfAf1P51ZNhC3uMsdgKdfPCSUnJvYlOabEzw8yi5pgsRuMKwsOVmvYPrcCAh5li2HfcKor/bL1LaRhDYjxyFZa00eAB+jA49iCIMm5oAVD5mZKvI6s1ebcE39WKeh8ZjpNzW3far4BNxj0be+F/s4PNnsFr/M1D5oF/7NbOo0PA/nweVkJETI/kR4pEprd3XIPSu27rt8YRdANRFGLgk2QSpCBcwOsDbTvppMAcYt/gJZnUYrb/jAQ53cBB4YBL1bsMcPFh5xmsB0AXYt0MHIdfX9P550dKg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:33:39AM +0100, Christian Brauner wrote:
> On Tue, Dec 15, 2026 at 10:53:29AM -1000, Tejun Heo wrote:
> > Hello,
> > 
> > v2 (review fixes, prerequisite applied):
> > - Use get_pid_task() in signal_get_leader() (#1, Oleg).
> > - Initialize ->cgroup_threadgroup_rwsem in cgroup_signal_fork() (#2, Oleg).
> > - Keep showing the cgroups of the thread in /proc/TID/cgroup of a thread
> >   which isn't the leader (#10).
> > - Mark the css_task flags precise in the verifier so that state pruning
> >   can't skip the check (#12).
> > - "cgroup: Don't miss migrated tasks in task walks" and its follow-up
> >   patches are applied, so the patchset is based on cgroup/for-7.5 alone.
> 
> For the signal, fork, proc bits,
> 
> Reviewed-by: Christian Brauner (Amutable) <brauner@kernel.org>

In general it would be nice to see perf numbers with this type of
change. I suspect it's fine but it would've been more reassuring. :)

