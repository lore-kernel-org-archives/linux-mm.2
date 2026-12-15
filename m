Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 000C0606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 22:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcXYHMlG
Received: by kanga.kvack.org (Postfix)
	id DA5DE6B05B1; Tue, 15 Dec 2026 17:11:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7D256B05B2; Tue, 15 Dec 2026 17:11:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C92866B05BC; Tue, 15 Dec 2026 17:11:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 13AFB6B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:11:53 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 44513140631
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:11:48 +0000 (UTC)
X-FDA: 85547615496.30.B03B88A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 9ADEA1C0015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:11:46 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jcXYHMlG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797372706;
	b=04o+DzSP+Rut36tB53JqGzfPGf8UvY8ng5ryY6muMcZDu5+fq59BcB6/pSj0GNCHL/GRy+
	rp1Jy/7pLs4UBmvfQE7AeJAaXn/jMEOA+CnVSHeOlB1BfIzvii33ryDoUSXmdvftGxspSi
	H2Tb2i6PIEHbdy2yPa8jYCiGydg06Ek=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797372706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B8e5HKLQPjiewefcw3UmEbt8O+zGd5jVIMRqzWZmXx4=;
	b=oaYp0TlNLoAPA5qUapY8CFKMIQV6Nqj6IP4vCHI2cwll5srAmLwSTcL/Q4FcD+XRf4SZeh
	m1AXYmgjMHLwFssh1DBg5un5JLNn6JtYwZLPDYkHMCzGS80t8MPzg0VqdTTe3Pf1GExfsn
	RDd3o4qTjFEYcp/l6KbCl6pavHFSdkc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jcXYHMlG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D26560E01;
	Tue, 15 Dec 2026 22:11:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE8B1F00936;
	Tue, 15 Dec 2026 22:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372705;
	bh=B8e5HKLQPjiewefcw3UmEbt8O+zGd5jVIMRqzWZmXx4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jcXYHMlG4NA37ZZxQCPGmG+6rrMvdXm6lwdU2nKj3UdYHRNccJLq9+uRfZ7Bzzufj
	 i0P41nS+Uuc7btBoiC44a15NqQc6OIeg5/W1gzGrBe/M0W0YQIzdyZB2d91YC2YNut
	 a3vkCIaxEidTSrrsNwfIxFX3Oq2SSTlWjhPj7aFaNUj/PrOP+n4p1kqIwVcvnI8m2A
	 oOAT0kXUP3vVXqhhVMxOXvd9BPclNsyKP8QVrmkjoczSYL3A4x2SSTTT3TuMmkRsQQ
	 guxJpkgYcNKYHHwRFhGSZBrFqZD/XLBUIQFEPQsvqGpAOS0a75uQHcCYPn5BnHut+c
	 Yhonzbq5PIKVQ==
Date: Tue, 15 Dec 2026 12:11:44 -1000
Message-ID: <a54825c4ab31bf77e860f807a3142219@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Jin Huang <studyjinhuang@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Dmitry Rokosov <ddrokosov@salutedevices.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] samples/cgroup: fix iterating over inotify events
In-Reply-To: <20261209183508.704693-1-studyjinhuang@gmail.com>
References: <20261209183508.704693-1-studyjinhuang@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wf7a64beiyyw77eqbd8ubj3yxtye44m3
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9ADEA1C0015
X-HE-Tag: 1797372706-906973
X-HE-Meta: U2FsdGVkX19MoYUJmBBg50eQBw6+QTtNh2x1IMrVbhFPQ1xDN1qgqRaUnJC2i1RuzGeh9q/IKqs/lG/fLDMJLvyhwXVdmWzgPuIo3WXcwlFvaTwHrWXAN1qGTfy4USRuRn8xRFjjqbHAFUc5P1RK5tJ50KYOIyFm0wjuexX93oWXYqiyV5qAsn/ga69/mIiYCIGONnvxV4T/ka+liB2ke0aJoPOGIsvIUJEmafK/9EOdw8HYflPGekW0wXOtc+QntnBTDg5ZmUcKCVP8Q5JskkDUYAsfIZMtcnJroZ0sAesI+WX2r6f5ZlyELDbbl2su1++Wddm0qYOJo+I2PIZZ3DfZYH4CYIHBq9PRTJuQVprDVrDg1eYztlWf3FeEWlm2iMZ8ZYTZe0zZFW2Oyyp8VOmGoYXGkgeBL31xFkNWPtS0B2cm2CcqSJ3jQlIs7/LN5nimra1CblxlaGegukwosf/1zKPKOPGpXsdNu5amEAiLfYVYy34Tp4KIX64Wbc+RBG6tB58hQhQFiKdGBRtpeTzKnk469dcyovarAfmCcTQfjxSkXnfpYhcpDZ409rHs3zKDj3HnSI7MAFVFCvmWxfJ3H3P98Q3LAkwRi6tmHjOXVsibUPkV62t63/li+hweX5m38cqWoiCEJfeX0ZWOTF3hAvln28FWn0s4MZGoS7ZeHRq7dGYaKHpn7Jq1RMu1ZqXwZg9D+cHWEUn9TnEzPzWXZn7sUuGP62VuPUixzs/1eQgUfNym4e9HfxVBNRuqxlyO9IDp4gRrv13xY6jqgXMxGDK/iCtdBHlPcGs9psrWjztFWuV1mynYWgfd/vCiukLk23WOWYJ8LvuB2l+/wxSe8VpCh4uNAS0jHyqtTTB1Sqr1zX30jQf8oWYneheXYB6pBRcipbwqirtlLjfoS81ZlnngrPiZkpmRanZ/x+L2OPilVWWWd+qhGMcrV9gqitTgsA9licd/gJvEBs3
 bgvpTuJW
 OoFJ8zfiESa5vv0rtz8FJJU2aADq7GLpMjrN5uMDA2uyYPpPoi087JK2t9vpcIIPQ8nkF825LfpKWDBc9frzu9N3B7jlMvZ+S8XPYngWg8+R8ULN8zUfioTLixoc74SLKAL/zrF/w9d5yXAUUli1d89DRQb0/e84J4rzTFh5sdqJkx21+L/VMiORrwsIdb1Qq9hlVMFKtsNe6hylG0GD2rFIhqDy0igpCZC5sBuNmLODIHayImRBCAmUUutrVRvXKRzlG5mX3sDKVbBT+JAxXwKUFSh4GwwIRU4MQnNW8YLZ6UK1/KR0x07WGK5VW5mdNgIPGQ14Q9h3pYIoiZMb5CpVGfQVlWqVH1e8dniEFvgELukI5IskphosreAS3CHao+WIHwfhmhWNfqNVfBI8t5NHR5faBjltq0GMQDv9atCGTG/SmUrNINREUrd4PuutIQr54o99Lxc6gq3CMNqDX+Mn9I1hA6WodNdnVnvcnICbF4q8TjKA6wmeSqlhj7lrtX/urVZZeRvV+9kA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to cgroup/for-7.5.

Thanks.

--
tejun

