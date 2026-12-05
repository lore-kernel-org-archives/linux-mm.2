Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F996606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 20:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P09KFJQc
Received: by kanga.kvack.org (Postfix)
	id 31E246B00EF; Sat,  5 Dec 2026 15:50:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2CEAF6B05B1; Sat,  5 Dec 2026 15:50:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BD456B05B2; Sat,  5 Dec 2026 15:50:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EA7D36B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:50:36 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 61B72140326
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:50:36 +0000 (UTC)
X-FDA: 85511122872.26.0E9142D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 97233A000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:50:34 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P09KFJQc;
	spf=pass (imf25.hostedemail.com: domain of "SRS0=9WG1=JY=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=9WG1=JY=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796503834;
	b=tSJjR0rvE9o/4OA1HNIY2OglNfybpjtJ1TxVBVZJMFwPoEF6Uj+7p/bd086mGrc7RCGikR
	+LTtKNEK0ikyctyFEWQdPZPmGR4NRuVYjD8XgEzaVbVhIWEQeT46uMF0BdR9xhndHWdMwV
	l208vdp1UwYaEGnhSGvP0RfZWYREn5I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796503834;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B0+ytLyjB5CR/YAodnWO1BBTwJY2n0RCzymzsAqxfgw=;
	b=me7+DrO1g2jeCspeI7hG6gw4Jx9Bo3sC9Pri39AOpwr9SHTA7xp8ghfLQzCDr6+E1HgOhn
	4jA0HxjKxrHtdztbkjSjo3NSCNL83RRgiK+2IihQ2a6Fpskg04wC4PICfjLWPi/YJeZzUj
	NUNxGu2tS2lH1JvFBNfWoe8vUqfAYaE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P09KFJQc;
	spf=pass (imf25.hostedemail.com: domain of "SRS0=9WG1=JY=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=9WG1=JY=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F2CCB4409C;
	Sat,  5 Dec 2026 20:50:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D396A1F0092B;
	Sat,  5 Dec 2026 20:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796503832;
	bh=B0+ytLyjB5CR/YAodnWO1BBTwJY2n0RCzymzsAqxfgw=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=P09KFJQcgC+vlyN9D3p60uicJm/DRbUAVnPl+Ag8GRWbHMtg9NNmrxayD1ynenyT2
	 XzEMmrxbFhWtCE+wy/QwP/3KGi9tS3Ao3da9Xm05mnQsXGj9FKm/lIJAFC6Jobfx+j
	 EawBQHo8lousLCIuI+Qe7wBvHxCim2pDUXVGa6cUGhzMIl/nJwNgntLx3p+oFSE9/V
	 Pbc1FvPpPxW89Bs9r0LrOsn7+J5ZWHvJwV2D/38em6w+tMOGn5IWMLpAhQcN0I6iCO
	 LZcG5YC1u6kmmJB+9GN7pD/cHtkv/6KwnuXq637SRkmYMa2s3W8IdnteJ7hKBXooPY
	 ctkPnTwx+Tvpg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 91D68CE0C57; Sat,  5 Dec 2026 12:50:32 -0800 (PST)
Date: Sat, 5 Dec 2026 12:50:32 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <f5304122-a6a3-419d-b0bb-6ee183a39c19@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
 <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
 <axJ4opmpMaWVsIdc@tiehlicka>
 <0f8b0f83-6b5e-443b-9246-75064f09adc9@paulmck-laptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0f8b0f83-6b5e-443b-9246-75064f09adc9@paulmck-laptop>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 97233A000B
X-Rspam-User:
X-Stat-Signature: 9dsco4uu6i83fkez73qqy4p1nteewsw1
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796503834-403279
X-HE-Meta: U2FsdGVkX19giTS/oyi8xwM384+ZrNtZk9Ti32aDxwDoug+7GhPNwb66RpBQm03+qZGr8mjj/DJSaSCVGMokk8LGl9NojfyAOVGo6/TS7yGXC1spXtMCA7SBNCeU4F1j0DAW+tx0CtlR1olRbT6L6rWHAnNGOItx/1JdAV8qI6J0Ivy7bFgFuURzMxDRWgJIHY+Qmw348l5lipCsrud3ApJKxQJfyWdE26N8ModRLIN5SCvNZQljtMfLKvQPaQ0MsQxxiWAOZ6811WUbT7gqhtSo4UmVLdXQUPBuyCEIe/4laLhRVUN9zOloixNDQ1jrUIwdCPOgSV9H4RUc1tLp34AWViv466y4KzIOWk2IpUimclKmkMF8ow8aorg5pvauuW3lV7WsMwe4Hk1/K36En7ndq76EhWDtlVaTMMppNm9jrAQWszLWS7lYiam/xKOqeiZcBb7gtncmuElL8mnw+f5pbjluRr8jEdAn85xc/6ovRQjbRiVqBvg8HmExolRgsFme8ALlW4I4jhV8K5DRep7I13SZ7OKlzmYTWA5wRwAB1lnRDMYFUjVtLT77BNltKzlV4F0Ntqupt3+XYwZpWmdKIJq0K7WmnICvT4A/A0QsiPcPuBVss6ROxZkettm0XL2IDnoWuREEz/Ot7ySjMHM6G9r88R3yiXk0FdQmEzCcj4EEknXsOZd6VMIcA58jK3D8tToFzxokgyIJrn/IhBT/lf+R+YxqLmIdusz7iAIds0ul4z1es0t0EO9sTte/gqZQG3A9CM36nQVBsi+OehfoGMfIQ2IWTPEv0INiQoQSrh7d4fWMLm7RGFl4L9BgV2QKRACSgZuQunI02rPbaBIUhZS4O9aeLGeGSVVYlfR+WPGmFQQ967j7gQ2jhQjcYMxGpdYJptWCW97Dje/NgnkC9WjPGpY2q1TtHI20H0LfTEo/L1T2uk1iAZsmoeHOiZLPwHr87flJckzFAyI
 l0Hq8TxB
 P/pyPOseEufV0q1AG25aeLUeUwvOqQQdPv+9YvrS5xt2VHck+pTUjoOQcNIGq+du/Jd8seN25tibYcP7P8tNfIx7Flh1GOobiigRhiP1uDBlEroCVYiJVglSrFup2zBCv1e/58QysxizUKrq85Y9jmFW1YAEzFdMuj4ZdH4xQx7VFQk7QTS7w/loiVVkZLk3gW0MJZiJ5Gf+dg3v63aBPBsq5T56AAivbYNOTUZ5oV2fQF6qzWfmWBqCAcd+TbwBXdGqLzRflA59VJU1dkzS1FkHt2ZrxgjJWOl/YjlkqYS1Eg2AbeTbh9Gqk25YubjW834Pmr3bEnTw7hbjPdT1xHX+bPFxcykHVYHyBZQ8u2YCxFV/gl5zrPdZ20/r4JYIgXz1JnZWNq9VLIjpY1TCjuATcqYos0fo4JHvpXikUhCs168MUL3vcZXcxQ5BQcPaEP/g4BBm5Sxk+EcF2L15M4zsNKfBc6QN+QvNU94AfMJ8/Cr1WHdiN8YslMyopR12EtUbZR4tGY5wmgbQYBC9wQqxONRb1c8xTtsPl6+ejLc7UgQFStBwURjxkoDncuMBHEYtEeI8fAFyn64Lyozg3ZwqcRDAjJvy52MaWGhv1tidOQnJoU8fyvMVrKm/apIYaHZgpO5pAigcS/JnBRrTEmCC34LUXFybmNr3Z6bNO9DN1EjyHINGbjeTd4ApNPq9gungQgvhWeZCdkQcTkcK3RzACZCbNC6K0UcYmJJBw80DlVOrTBrYtNBmMei3QF9uhJ/g3TFw+AWgGVycyJa5tfZ/GBo+txFYKI3s3ruHSS1PUzvOwE2fq/UsBJcLVmuoQCuWVFS19TWpNIBt+F/N0o5wW9z2UT02OEtQzOz5GYtVomkdiTQ+BX3l8iv1oNJLYICBlzYgu0rFW6rp4XHvL5mWNJlJNrVXHdgoe7NZMD7/tlX5dttUsj/DCor0Ww2zhhRg9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 08:37:13AM -0800, Paul E. McKenney wrote:
> On Fri, Dec 04, 2026 at 09:24:02AM +0100, Michal Hocko wrote:

[ . . . ]

> > Or pre-allocate so that it doesn't block from inside of the grace
> > period.
> 
> I used to do just that, until we encountered systems whose firmware
> claimed many more CPUs than actually existed, which caused people to
> complain about the resulting useless RCU kthreads.  :-(
> 
> As a result, now many allocations happen when given CPU first comes
> online.
> 
> > Anyway, thanks for the insight. I will drop the barrier from the
> > oom_reaper and also the global memory reclaim 
> > https://lore.kernel.org/all/20261202095450.296675-9-mhocko@kernel.org/T/#u
> 
> Would another approach be to prevent CPU hotplug during reclaim?
> Or at least across the rcu_barrier() call?  No, that just gets us more
> opportunities for deadlock between reclaim and CPU hotplug.  :-(

One thing that can be done with RCU as it exists today is to invoke
start_poll_synchronize_rcu_expedited(), which starts an expedited RCU
grace period.  Given Puranjay Mohan's recent contribution, this will
make RCU callbacks ready to invoke, or at least those that have already
been assigned a grace period.  This function uses queue_work(), but on
a WQ_MEM_RECLAIM workqueue.

If this is useful, it would not be hard to create a function that
assigned all currently queued RCU callbacks to a grace period, and
then invoked start_poll_synchronize_rcu_expedited().  This would
have the effect of an asynchronous counterpart to rcu_barrier().

Would that help?

							Thanx, Paul

