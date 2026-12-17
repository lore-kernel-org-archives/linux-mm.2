Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D56A7606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DozufJu9
Received: by kanga.kvack.org (Postfix)
	id E111E6B05B9; Thu, 17 Dec 2026 09:32:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC21C6B05BA; Thu, 17 Dec 2026 09:32:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD7FD6B05BC; Thu, 17 Dec 2026 09:32:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ACFD46B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:32:00 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 33CE01A031F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:59 +0000 (UTC)
X-FDA: 85553714358.01.C9E8F64
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5EB0F40016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:57 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DozufJu9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797517917;
	b=RCQm8cclq4f19xpbR0RR/GUI+YNumxovtF5fBAmiBtuQbDrm3WjcRYh/K02YeireBAdqt3
	GdrXfTbqqRZganScHgFAa+DH7/kLs0GNdrOEodtEkHPl5RK3P0eWdHm3ecDxUyVnqDBlqO
	uKX3hSdoEuQWsKZfmW+OPqPPPYisvEM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797517917;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5ucTUSX36YA3UCYdCyK4BYyOz0ApeawqxNIHcPI4rfo=;
	b=HrGRm3Ae9BXtOStCSyGZnoO3xEyReqeBmLaIi4wMZq5b2JodnAA33yvAqXgDul2oLxYeII
	bPeKpL/zAQHCmxpQ12phT8cY5+wMPQFuoSZwmNgbhmXJr8ml8oc9wQJ8Osigoi3w3pdJHv
	JWF0Qt08j7JS6V9XjYjVy3EH0FbAgTM=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DozufJu9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 552F06010A;
	Thu, 17 Dec 2026 14:31:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB45A1F01564;
	Thu, 17 Dec 2026 14:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517916;
	bh=5ucTUSX36YA3UCYdCyK4BYyOz0ApeawqxNIHcPI4rfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DozufJu9y1p9KYLn/X8aFaQdO/MyE/AwpUNpNQ+F8BRUSgf65wi34nilWhgFqJbkA
	 1vXOk8R0xjOmWD8zVzygxfGAhcMd8h9JOaygtVacRGa/VRezw9EKRVUc995Mwio2uJ
	 0wco59uaxXO763HeHQJniBlOBBgzafAKhBhblA/GknyNXJD856ULyaYxU916MsKhJx
	 A45LN1SGw/Ra0nenZe01HLyJgSTihn+ceFlw1X4s8Jsnq/5B62Pg2/lcASB70Axbhp
	 gr9gKjpk9Mf1Linr2Ntc+terIipPHhoH4EDv+U9dAwDAoTIm58rN3/EysRxJqDIyUb
	 itn/gZKiha8VA==
From: SJ Park <sj@kernel.org>
To: cecwxf@gmail.com
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
Date: Thu, 17 Dec 2026 06:31:48 -0800
Message-ID: <20261217143149.165686-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5EB0F40016
X-Stat-Signature: 3qs8xyqh3c63xrhxx9zaafq99heu5if5
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797517917-745179
X-HE-Meta: U2FsdGVkX1+ZL36fMiMy8BwxSqiod0fRSVf421NO3XQktdvB4xGY3IcXiGMKYIOuNTNpKCXd/Bata7s5gnX3DovZsSdjrtaEmLZ4WIbrR9Rx0xieR2qoz52/7SuhOfUeE3c3x/m8lTuSNus+uX80pg3Mbmqe4PaGhRUUywhLwSqqvzpx7tgo4ctrKc8S+togzox9W/pPC/TIhoTarETv1vKCMD1kemruAsGkTWeb/clwUF4uCK/kvkdFZ3j4wwRLxhVu/IWvgU6ZwQCO1pzOMKsH4hg2xYRAmKzGem4Pz6MGFURMisdYz3w5o8JVPy+8MdGhGFmShwRNJEzjjHrvtP8kX+BPaADkTwGuoULchkUK/E8HSDT1gVhytsAIZMNWqWChP+yBU36jaKSk53FxjZUi28a2VcdpBHtwiTnlQNSzS0YEiZpnD5Stdhtf3tA8Zut0/vnJX5KSsZfEqMzY8N1FyUG7XGll/iqEpPYzL+8YUInOE0nbvHpsNZPKnlmlr/H7BgAna4n+f+rKw7DnsMI5OrCWeyl2lipO71rMiTzn8k+F3juKhdapb0uZSGyIc9padPJqMzz88g9tMeuNCvBUXz81J9WfYea9ivPR40NUPt6SjFASS5DtisAdaTGI+k7HNfCKSJKLghvw2geqfD4EffLS/r1vZs6+5DDtFywdkg6Pw/2X1UZPzYdU62k1u/U9JcOaC27sKgh/eAAM80aJIG1mqQPlZB2T0uxEfJ2WQ47n6zNuIRnfDHDiRez8ceavwFasnThHdof5JgLzNFXdHuAaFZ35nF09qeHDXTExqW3Em0NMEo18DL2uz2ivA4uyf0PUgwiwQBmItytbvUuJfGQMvTsYOd1KpW3+vcvejeTARN/E7AzOny9yU4/Jc5okAQmxYvzTW9Vd0QyMYA4lybvT+qMxoqbCiT95P/S6SIKwC+K73N1VSOVhiREYAH/WMjNnJg1axN4+eBQ
 s99DFjt5
 lKb4GPrsJbbwLMfOxKCFv9mswqoGM5NP7O+QGvR86TSAymW0oHpsvEvjCy84mnC3a3veKOVJGLjB08TXQH/nMCtOV1q2B3z327QOlPMbpB4cG/as5FWQWHOASkQCOwwgc/ZKE9a6kwN2XHuT1TqeeMp+JPG15/wmiI4v7jClDjW+82SNUKYf+g00h0W4zCdHXr+wipBf86VLrcvKlZfGjb3hb73P+lqrjfdDVCrGkqzjdRIufRY25BX2kzercbPr9JYFzWDHPok2D713ObQp5iUUqr7e/1/suSRrFQhmWFRJkj34n/QPiQ2R6l4BXPMrKe3Z4P2IBVNyZvA+G9OzN9SbMXdrsiuO+MLONRcmQZXE3PrHHaMlOlr2OIX8+MR9+GbpjuAjIpN7GWIc1RE3jAdJaHpByusbhSH3995K23H6vIuPJKulDWKwq54AlXsGbPKx6DcfmBrjMjSQ3UqcYaRH9bWFGVivjYLa+F6/bB37PPHdPIfxgOVAdDgNsAZv70vtdcKZIrmhgVMTjr5PM1UciuGt4hnVmVp08jstMPyhVPBw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello saiph.wang,

On Wed, 16 Dec 2026 21:51:04 -0800 cecwxf@gmail.com wrote:

> From: saiph.wang <cecwxf@gmail.com>
> 
> If access_memory exits early, the test prints results only for the
> scores it checked.  Warn about the remaining scores so that incomplete
> coverage is visible without treating it as a quota goal failure.

Looks good to me.

> 
> Signed-off-by: saiph.wang <cecwxf@gmail.com>

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.  I
might make a few minor commit messges if it looks needed.  So, no action from
your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates

[...]
> diff --git a/tools/testing/selftests/damon/damos_quota_goal.py
> b/tools/testing/selftests/damon/damos_quota_goal.py

The above two lines should be on a same line.  Seems you or your mailing tool
has wrapped it?  It caused 'git am' failure.  Please keep the line as-is from
the next time.


Thanks,
SJ

[...]

