Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AE37606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 00:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3nOZvk0
Received: by kanga.kvack.org (Postfix)
	id 859606B00EF; Wed, 23 Dec 2026 19:59:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E3D46B05B0; Wed, 23 Dec 2026 19:59:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AAC86B05B2; Wed, 23 Dec 2026 19:59:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 403F76B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:59:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 974104099A
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 00:59:18 +0000 (UTC)
X-FDA: 85577067996.14.8A4ED04
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id C4D5220015
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 00:59:16 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y3nOZvk0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798073956;
	b=OqC+0rrydvALKlBwFf1SRF5FJ8YUOksFPWKm1/BK4E/K0KRPlrzIJo+DXTXrHRcy7XEH0b
	yMNCe02kUCa8y5/kmg3DeIGjJYHXIIgCSx93OU8oY1zdjW3gzAaLWKh7fAiAsBKNC5YwQT
	MRpmEDVEcPVZmwjVysh5D46pkHYmn6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798073956;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OXETrRKicwE1XQmb0kadC/UpKPzxsAwSxFVbecJIZkE=;
	b=rhVWNqcHH0igYbwYwsRW7QWpz7saeQKrvYHLHBBZ7i591Mq0t7rh2n0fEl1G9zReKBvBpI
	Qw5BzrJ2qTh2xIPaSx/4jfzN/gmJvrJQuofABzMc1j0sgpFAP1QYVtQIJ6NsrrZWQxjtfy
	Rre1zFo2k8QvsQyg9E/D/IOrBKoZVIw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y3nOZvk0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 48866609FA;
	Thu, 24 Dec 2026 00:59:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8DC81F000DA;
	Thu, 24 Dec 2026 00:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798073955;
	bh=OXETrRKicwE1XQmb0kadC/UpKPzxsAwSxFVbecJIZkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y3nOZvk0cYsZHCWfvO25zT67B5HZrkZnzJCcAcDwkZzEN0NYX30bjPC8g7tDJdcwr
	 XRofgGf0Ee8QbgR0XV8bAMeU37gp36HDBw2kPIQVODhhAwJHPYhrYF6J1+y1KW41Tq
	 ODh6h3p2yfLadyyQHgWL0vGeiDTstuXEPS2+/PC2VtPTQpTyby8JH3iXEiJmK0S7Ps
	 FclwrGlHAdWb/+FLemeF07bsW4lX+iP5LwT3Jd2vfqzM8Gv420UzzA7ObFAjo0e/Jc
	 uZVlGBfPlCwmTgGwuyCOQchtQ4ZW7qc+l6AWnw9hL3mTxLZN5NrLie9b59lKWDBPw8
	 D1eOQ06AhPQew==
From: SJ Park <sj@kernel.org>
To: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Kairui Song <kasong@tencent.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Arijit Desai <arijit.desai@crusoe.ai>
Subject: Re: [PATCH] mm/damon/paddr: keep the workingset classification on pageout
Date: Wed, 23 Dec 2026 16:59:07 -0800
Message-ID: <20261224005907.71126-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223-damon-paddr-ws-v1-1-fd46b02824e1@crusoe.ai>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: C4D5220015
X-Stat-Signature: xrpz58t4twrybd48mgokm4guzy7j3irz
X-Rspam-User:
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798073956-363675
X-HE-Meta: U2FsdGVkX1+3MmERgDuFgQxVJwbb2rpgElU6n2MKxb3g7WE+7caAOYAVwlcJ33AnKICK+djaEtMW0VAWzssF3fUCVRfINL3UGaRnTdN3Ov2YlS4xciQx6tXY1UsAfnXxmuCnGAf4Pz28XOmkhFacYU6IDblrU32oIWPAvcblSn6uINQ19rX9eU9uoE5ZEANI9ORYWcD+rQF6E4qMHfQDBl7lcVLGusxlpeMxrkMpLDw1sJxD1Uq/rUFLXhjmKqGd4aVmwR2D3tZhOdu6cwjoyhz6RvYL2hCWCn2+fg1WQKiys021YUsKwT19imyyfXslIEcDg69Jna94q9lfwiQwloEDtZlYMMd7YBq9lysd8opsy8/kG5Sh3Xod6fse9ooBTLKMgFUcSpXz1xVv9jyJyLqR1y0fyDWSiDTtoad2btqWyGOG9baOQh10UJp2SxU62AXozXWRqJKHsZBKwwn4iiwuVN2o1JIGNIbPd8j/EHEVvrqxlLcnyxHc7LgSRHBaENMv3HM0unRRuCPSIOMe0n5jQqn3AEy5KK+vFGoetp/5L6ASAn4fCvaIh9JezHSrraapEJ1sUp9xXN5z2tX0cdtGZHTbtiXsyQymfRXqmnmm1IK3CPidOEBuTdXPB5O86DnUouA5Eu4iiOCf6i9BgfVI6TCHsLIabMffX7UVGip8hXdkRyL49Emrg1qVPwO2LnfUpWp1Y3AUAmRaaZnwp++K3XHC0Olea/Szf19zRd7UZq2EO8TZ2DbrqEmrV/DJFHovkd2qtqNy5TcHvUb8Ij+/ytCi2WFKW9U706Nu03cgCPn7mld67AbUWK39tWSLkzS8lu/omuGE4zowCwWLcdhoMB39hF0TptznsoL4LVvtu846FPpP70rrr94pOOVPmGMp9Jv82kAKGij1cKYP9yUGIICQH7SPIFv4K+pUU90citXVQ58C/f7lDTEEQEG2t2Wex9XJ1rqDZcHoRcK
 nd9pj3Jq
 /Eu19AxR1UgRxkcV+XmlBCq5JrRYk+WHz0zQgZa3bZ4fI0rCkmqQ/I31spX5DYAcjhH6kdfqMhrF3fBXFea0Xdmmye9/93J4ZP3xAsFTFC6gf6u7LlUedDhWwHKXSc2dtGVNiCLfFwd3rlCmQ367G1UwZR6R+jaclIXSEE/IgBitEuNxXpMDud4gTEvwHW4BTS5qwEp2na15rle4WyYGhRc55HnIkkCO3zQOJa5i1bhPugOKNDgP7ytX9OXDW/0wszUj+rSwJGSpcpjhWH1e98xaXon71TJ9f18zAsHW/OccDI7hv/q8icySs8aO+Qeu0WQ+r+p/rfmWplu8Yi5OfsdBH+RFZ6dtjhQQIYIPZOwh563RSdbLFj71d3lrjFk0ZoeXkqosfuDylXXq1EMLhdQLw0rdgijKLrM+fGfYyvX7ADXPTUZfMaMpWYUZsyR58eY5apzYgdfqUre5cg97XUQsil+AKIiQvBpnsvL4qWnZ/5F359D2LvEWRcNSak+36n7IwHyJ30iLNHr5aWIqqL0/eXxP6toRMoI2k2NJ5s6RaLtgNajqoHmIvSYHdeOrt9f/b/HQy6EZmL92gadeViZ895w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Arijit,

On Wed, 23 Dec 2026 19:33:57 +0000 Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org> wrote:

> From: Arijit Desai <arijit.desai@crusoe.ai>
> 
> Under MGLRU, damon_pa_pageout() clears the workingset classification of
> a folio before paging it out, so memory PSI does not count its next
> swap-in.  Keep it, as MADV_PAGEOUT does: clear the young bit, then cap
> the refs at LRU_REFS_WORKINGSET.  The classic LRU is unchanged.
> 
> Tested with a 256 MiB anon slice made workingset, paged out by DAMOS
> paddr, then read back.  Before, no swap-in was counted in PSI.  After,
> every swap-in was counted, as with MADV_PAGEOUT.

Thank you for this patch.  I will review this after the holiday season [1],
since this doesn't look like urgent.  Let me know if this is urgent.

Otherwise, happy holidays.  Looking forward to your continued Linux kernel
contributions in the next year. :)

[1] https://lore.kernel.org/20261223072347.65676-1-sj@kernel.org


Thanks,
SJ

[...]

