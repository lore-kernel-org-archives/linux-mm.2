Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF92D606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rws0QyNI
Received: by kanga.kvack.org (Postfix)
	id AACBF6B05B1; Wed, 30 Dec 2026 14:02:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5D016B05B2; Wed, 30 Dec 2026 14:02:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 971EA6B05B6; Wed, 30 Dec 2026 14:02:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 359E96B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:02:42 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9507A80192
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:02:41 +0000 (UTC)
X-FDA: 85601570922.07.C0289C7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id EBD462001E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:02:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rws0QyNI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798657360;
	b=n2IylmWfPJub8xm0XUopJnLHypfp7i9iFtgRh4d0K8swzLC1Tt35YS3X+kHmaExN27hLdt
	u+vxme738PkVYijcvEtDRxEOjtz2QBy+gNSwlHvpTI1HJR0aXPjJs67sLY5NYdekWTqEus
	UHLaoLQGtC8mFQwtNVxVXSrXs4oogm4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798657360;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kiLAOmELYG+B1AoT87iNsEFx4GCz9Uma8Rc1ZmS6D4Y=;
	b=VV7JIRw1VCZkuFG9iT+ifkwe0iBs3pmWv4Ajl2jHYWXmqAngniitbnUvBXLwPu4SAKJpjY
	W0XyqqlQX0W7i7XxSq2Tt2MOlukU0WdR0KinncXruKdi6lJK798ACSxYKAM3b37+0Yi+hb
	/NrIA4VNc9jlwVYoRA+hIfykIRL+xb0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rws0QyNI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D6D66023B;
	Wed, 30 Dec 2026 19:02:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83281F000DB;
	Wed, 30 Dec 2026 19:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657359;
	bh=kiLAOmELYG+B1AoT87iNsEFx4GCz9Uma8Rc1ZmS6D4Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Rws0QyNIx6A2Qh+j4cjj6mYd6t5TUqVA9UM82fYbD0rO9BCgVNJKNqjspRMPEaVau
	 mjAPphI+tcCKJRnC5fnC5548dM6AZKn3IrbfIuJEOjKve29khpBreIQe2GCa5TsumA
	 FHzJng9Iex9+fANXtOI4026f3PlMgjBri1wl+o8gKa84HnAZSHBKxwTw+K8BCrqtc7
	 JT5kXr4bSy/SxLHNHr+tVRf8wo4iYKylvBjbbN4Klf+5qIyOj3NYTyhWI0baU5SZ/5
	 PFikI+9v9EplGnrvMdhETnSTdUJkjyvJAbIa3w3qL9TaQyvnXUAHeprmkD6eyymmqo
	 PzAGgzh3ZvZHA==
From: Roman Gushchin <roman@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,  linux-mm@kvack.org,  Robert
 Kolchmeyer <rkolchmeyer@google.com>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Shakeel Butt <shakeel.butt@linux.dev>,  Roman
 Gushchin <guroan@gmail.com>,  Muchun Song <muchun.song@linux.dev>,
  regressions@lists.linux.dev,  LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
In-Reply-To: <azUDW5FXYgqZIZiS@tiehlicka> (Michal Hocko's message of "Wed, 30
	Dec 2026 14:12:59 +0100")
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<20261230095927.237372-1-mhocko@kernel.org>
	<20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>
	<azUDW5FXYgqZIZiS@tiehlicka>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Wed, 30 Dec 2026 19:02:38 +0000
Message-ID: <7ia4h5fu3835.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: penfccdwbtu5t7gx11naruedbhxno4me
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EBD462001E
X-HE-Tag: 1798657359-129078
X-HE-Meta: U2FsdGVkX18oqdfQZG278cFq3WOvkVad/gJM2T36LqMvycIyYuHgHjgam0OH79hUL4eM5Voq5f0XbXu6kP/GYriQiklbnlUOLZpwhiait6oy9l1TIk+T7A0BhmD56Xn8f9Mt0RpiF7PzuOL028mpAerPepHaAIR47IODiGtLsRBuiQqEhfDdY5z/ww58bkuLpzUuoroYk1kP4mi+HZW/MVWmEJiXCg7QXbkkXdwjb4FNOL5eVW2mf0v+DQCYa0W4hwJZe990akwpDFI47wsxsgxAdTqLW2w9om/wjDQKrJIs3p3p5dReuAhr72tlXYhzNzp/6bpWjfyYHvwj7EWBnMaKrUaSAeqXgYS0ViOiIvc7iKEkPdyO/gyhMTnRKdiAKsx5QEitLAhwIQ0LKlyfWG7MgV1aPHGWNmOU+36oOXFvNgJltthxDhgWMa23xO24Qh2ZUA2OCsTfyzraQpyh2fQ4qHdWealFnjmo/wgAe6bDZSoGgT08cqLb/Yx4mdeBouXstoyfBJZsIRqR4zrSfeIJ+iqTfIsxr4fm0WclBsLEZm4U7aW6Wi4OrOpXoXfBSDLvY22Rq64w1iAU6PH2QJ+TqGijRqq2exPrzGlFT2AsHqEj++2qGuZHgDCjy7/C0zjcZIekTFrz3L/z2Xgi/wPg1onk2CK9d8agwVpqdnwHJh2y1m8bR9oA0gDrf5ujQdAUN0IT8vK+dJq9fDhdoiX4y9KC03fr/chUZB4yWrIaxRTwvrFEuO85Zk3hpmicmpnnevb552NzGMAz41sR/lNzo8wmvFKrmi+PnGwWGEmNasEYP7P6zRM31CFp4VzFcg88OjIqwV/1HwZpdMCju+PHfnb2ZYOg+8kLbzAIh5q/PClxg4D1GjhGolG8BC/3+chmNLhFMWMvHVhBEraPFhabtlcBWPfUDjWuf77tB5vf6F2qlVM1Np7HoWVcJ7WiI/ctupY1m8paxWf45q9
 LUBBILGw
 hnY4Km1zNT+XAvyoa9//bK3qHF//RV9VToomjLw1leiAbdbgKypceBhC3Tjt13o2znI3m78tt8JyI3fMawK4X14gj9K1yD82hsEoCEr6OqcgYsnR/WMggZ+PpHp3fenDC35PuzM0JE+xYOkr5LGKFOQQ7E4R6WOU+z/stjpSIN4+Qc7rLLlwMprckyUyFh1Jg0nvNsvUI1uXQX1U1ppeyOApyHNft6MiNEfloQ+gGs4j9JuF2VoYJGA0/IVeHSltL86iJdc1G+T2hX5ee9PX5mIi+yHiraK/dCDMGdAFJcrxzp7AmD2Wd7/gSUPmwIfBtSnntUzwnx3dk4YUdQH1oz1F0De8mU/dmLQ1nlClsXONFX85dvsw5IwqljkKDXBol4qmecu4OoCNd13+odacsFDxQ3j8A8ohPoIJlrE+mxw7h4ibtud3As5t7QsYak5/qt6LrAMnweTiPCOD3n27wFVxFDPa6xB0Zam0BRSZYgSLhYvZM4VW2cC9v1v9kTnxn1z+VPi/01Ju7ufQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Michal Hocko <mhocko@suse.com> writes:

> On Wed 30-12-26 02:30:57, Andrew Morton wrote:
>> On Wed, 30 Dec 2026 10:59:25 +0100 Michal Hocko <mhocko@kernel.org> wrote:
>> 
>> > From: Michal Hocko <mhocko@suse.com>
>> > 
>> > Robert has noticed that their arm64 systems with many cpus cache
>> > excessively and this is especially noticeable with smaller memcgs. This
>> > causes a bigger discrepancies between memory.current and memory.stat as
>> > well as cause early OOMs.
>> > 
>> > There is no specific reason to cache 64 pages. This turned out to work
>> > quite well on typical 4kB page size systems. With 64kB pages this is 4MB
>> > which is a lot even for systems with moderate number of CPUs.
>> > 
>> > Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
>> > current 256kB size so there is no difference on 4kB page size systems.
>> > Long term we likely want to make this more dynamic.
>> 
>> Converging!
>> 
>> 1/3: I'd still prefer to restrict the 256kB change to charge
>>      caching, for the reasons mentioned earlier.  I also see that
>>      changing MEMCG_CHARGE_BATCH will alter the behaviour of
>>      bpf_proactive_reclaim().
>
> Dunno, it feels we are adding more arbitrary scaling for different
> usecases which will be harder to reason about in the future. Especially
> when this is not backed by any real life data. My general take is that
> whoever uses MEMCG_CHARGE_BATCH is basing their heuristics to scale with
> batching. So they should stay in sync.
>
> What do you think Johannes, Shakeel, Roman?

I'd redefine MEMCG_CHARGE_BATCH to be the same size on arm64 as x86_64,
as I initially suggested. Andrew's approach is fine too, but having
different granularity for charge and stats IMO makes things more
complicated.

MEMCG_CHARGE_BATCH being the same size in bytes on all platforms just
makes sense IMO.

Thanks!

