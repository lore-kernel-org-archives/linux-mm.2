Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CEE0606A687
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lju/S4jE
Received: by kanga.kvack.org (Postfix)
	id 182DC6B0762; Thu, 17 Dec 2026 21:02:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15A686B0763; Thu, 17 Dec 2026 21:02:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 070F86B0764; Thu, 17 Dec 2026 21:02:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 901366B0762
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:02:24 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D47CD16051D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:02:23 +0000 (UTC)
X-FDA: 85555454166.07.6AF6E9D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 38A048000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:02:22 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="lju/S4jE";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797559342;
	b=qj/PfTE55SOtHiWKn6ZieRZLuNIPzB1Kig0O8RtGIHYjZ6BI3Aa2Q0YhA2n2x2WdS2SRdi
	R5fsmy9XHqEEoXF1YQWLo5qJEjdNqSvcnMBFQ7NeevC5L2cqJCvl9CxIOxmA2RBPmnlOo8
	HzbmHAchHhPHbfaeCGG/lA4g9vOWJco=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797559342;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xxCUQ7d6AUDiKZALJGH72ceTVKmf1wgLbuibFWd+U0A=;
	b=aP8EkIVd6s/P4psLMqY96yhpLlxWi9iFH0Pv/TSAfNEjYFIWNcucaTq/2pYdSfPpOeYsHw
	2UFsWoBTJzAtEXcaCqVpUj9qdPl0BKo3auZquPZdFGWYX/mtsLPnfilWehMf30Ym8ZVdN0
	kYcGTAr0NQoQfKAKWlv+emC25C6Vwj0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="lju/S4jE";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2AE640054;
	Fri, 18 Dec 2026 02:02:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691001F000D9;
	Fri, 18 Dec 2026 02:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559340;
	bh=xxCUQ7d6AUDiKZALJGH72ceTVKmf1wgLbuibFWd+U0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lju/S4jESnZE1XRLRUQv3d/ppuk2yX8l6eEePTygHOnHKOjOz8V3x+vvcEPk9Du3+
	 NOQNHYsssTJ0w39Ti/dF5ctEe/4eqwdcaYrBFX6Gbtk06MEvW/gDSFkrUXb4MfEDUe
	 JjBTuVM3ZHlbgSMbGp54WJy/kwbrlHs102VeCVWnpwI47SFGNXLJAASdOEBlKMThdp
	 oW2NRoMg5Pm9X88pKQ/IPqAvHXsbZwr6FfzSvENfel2AmgKI2F15DbS2LwCNNl9v7A
	 wjd+DcZMXO72nyzL5NUTqv3W34y1gwma65z4bGbqfSsTwM3Efd+3rJtCMDr++lyzxQ
	 uJiiYChq86pAw==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/damon: expose busy report submission count
Date: Thu, 17 Dec 2026 18:02:12 -0800
Message-ID: <20261218020213.182489-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-2-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: etgdsgq94yjo1iyd6pb9ff1zhfx9m64h
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 38A048000D
X-HE-Tag: 1797559342-71835
X-HE-Meta: U2FsdGVkX1+uW19GTTA0+3GgZ5d+Ctn4Md70DgNt+W6pZpm6Q7kJ63TSKNOuegXTOaMESdi/QDXfVhDycoOxWpIUHPLHd8lABlJxV1tycOFAykCsEouLEg42/8EwNsyXcsq0AQNA6CiOgtmNqarUsGLyUPgJTA0FNAKzFYMNReWM+pw29q1GP7WIZc/P97yf2lZmaAhk+9wbdDbd4isgrLbArP+CvKajjr97KxN9WWsNtV674a+q0fJQzap+LqbvqRoE1ch0Fae4US5ZgTNc2NHGYuZf/kVWq1y99WqyII7g0uj1xKjSPSTg2YjHaemHqdr5b7m6is7A6tW1edXr8SnOHvJ1GJiYCNcE++qmY3W4kxrLelFmHrZovJnaht9wcuTckXubJ1AHJXNgbYdilkCrGnxf6BR4EeaP3k9G8WlMHssGiq8x0OAog9i1Voa4ThtWwXSPw5GsZItMywFCRMX20vsXXi0622pR6xNxhKfoXJfDkXV7t/XsNBUToXr0Vz2HByTUTHk1rWARvHzlkYTIF4BrzJV8+qL5K2ym8IwX0aTckDQpSd9YL0OpIj9wH8/b+4MyAsOTaCZq1aIsxsII224UNtayAs3jkHaX7sWF1LdDICwXQpHw11VVMoEqdQDmUz9tYweQPaivM92c3zbVnharjNADcAiqAA0LUMLGh8cG2420CdqkH/lpPjnYCNhQgbXhC1/bKGnTq5vmkrMD4SILIXz0pwvq2XkFfDz4SMEqmEAUkMrmLwDWw9/qdBhg+Zs9YLHsh6+FlUrQs2laD7h4OEiFnIdoky1wPkDLwbu/mE5Tm6mv4CECUiG+DQ1214fSLqDS8TB3/j282Cm2lueRdL14WgcY289DmXbCNpnaZ6N+HHUyg8DoYGBMrM2Pi+6pj+lVboFNSWDnfz2MZs2pkZYm2fxRhHunGCHhIthE+6fSvGrCRgNVTi9fm6HuGY2Jyu5YLWEdqmy
 5oSEpAhO
 zz6LJA48CkBgdF7iQW0xhuCewPNFqQGY9bLDcq5yEhvAzQul5ORSWdceLTXCyP6uwZQbol2r8nj2TlY0mByswYaP0QPgj3eVxNZsvLP6gc/mVaaE89I7Fr0D6i0hnWAAl8LqNcJ6En5YL9AOQfevX3tStWKcRDbwhifyCFOipJ65CIryMK5PkKRvDAwdBXOy01m/NlJS6zzFxy4DmwaJUCBHo3l9/qMiqEA4SMXSC14CRqyXg02+TlAMMtb2yZ3cQFl0Q4yxB0ixTMm3qkAzHNi7140cP8H/q6LOs0f55zcfuJLoWHXyBjEKr/RAHQE3gMgAj2T6RDPTr6rnnjkETBsYkguJUvbFgVtQIPoISVXevffMBTQpRAFeuze5F3Kd2Dn+Wzfy8JCrclzTqaFiyI1YdXCaJsT0Tt3SWMxPp2eOBDdigm5aNsgrvVzwF/V02Gh9xyoP0sXUCahrTQ9lrPaGa+mAP1LdvBrwUzji03bsC7/ylFw8UkWbGJbj2KRWQ9shjThznw8wlEnPd38CNfKgYRdrDmiT25t4VCNajYvOcuy7wqmA0bj+Bfw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 12:58:42 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> Report producers receive -EBUSY if the global report queue is locked,
> but users cannot inspect how often this occurs.

Users also receive -EBUSY in the case.  Hence they can also know how often it
was occurred, isn't it?  If so, I don't feel like we really need this dedicated
ABI.  Am I missing something?


Thanks,
SJ

[...]

