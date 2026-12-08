Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ACF4606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpt4SfW0
Received: by kanga.kvack.org (Postfix)
	id 6E7A66B00EF; Tue,  8 Dec 2026 12:38:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BEA76B05B0; Tue,  8 Dec 2026 12:38:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FC676B05B3; Tue,  8 Dec 2026 12:38:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 442B86B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:38:52 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B2A6B120183
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:38:51 +0000 (UTC)
X-FDA: 85521526062.14.F078809
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 1B698140011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:38:49 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dpt4SfW0;
	spf=pass (imf23.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796751530;
	b=uI2oM1WBuS+kPs0L0ZYB4sUSYe3BvqVclpkVpnEKtj1KJgVVkdusIU7/T0FLBjwWRUHdds
	KDQ0OgyZ0TJtj3RBTFxSKmqkqfRHUiXbK8Y79PO3X8lik6XLHdjyuGlqBa4I/yOvsmXOxb
	mLgRMBsk4cHMFyRC6smZZTOeaOj4n08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796751530;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d6Vi4s4Kipr1PdBuwFhl10TqVaf3OT5oKBP7qTu05G4=;
	b=RiYeH+jYcbxvFaQTzwc3eLXkUDDF99b/X76KJMoJsEr4XkCQwRwiugo/Cf8A2I64Sc+l8Q
	IKJD+uCWxtJnHuO12dD5dFsxVSHTfz4ycUvLKtyn1pE3Hci2PTHlfRKP/mRy9uYbb4vMci
	xqfY5+Gmqj4Gm4toQkdLEhXHXF6UQAw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dpt4SfW0;
	spf=pass (imf23.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B38A6158A;
	Tue,  8 Dec 2026 17:38:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9B81F00936;
	Tue,  8 Dec 2026 17:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751529;
	bh=d6Vi4s4Kipr1PdBuwFhl10TqVaf3OT5oKBP7qTu05G4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Dpt4SfW0e4s2Z/LrGWO2uJ/VzRJdZr+4kqr2Q+CCqWXyf3sa6ncwvIguufLhvLF5M
	 rTekQTezDWw3Zw0V5RUAcHlBq+yP5yL3SAkNJMo1HRzHVQC4zCTgLFXlWpGY3gI8rL
	 5tumHyZYuAoCXNW1BexQl9ofN8aTS6NpXKbLnp+lhiKvMAF51vpaFFFzkp9BGP1JRg
	 L/GrqyHr5Z3xtmlKIbbu1od+GUbLLTpxGRz3j4yflpLUuoqlzaI9CI7So2lnc2GIcF
	 ZGpZOnswu3KmhKp8zbuqU44owPYJPL+rK+0OEZsI3dDVBER7Fnf1eBHUV+03NWEBso
	 yZC8hLOoJwFvw==
Date: Tue, 08 Dec 2026 07:38:48 -1000
Message-ID: <3bc6dac04630403fceea41b26c7b97be@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/12] selftests/cgroup: test cgroup.procs reads across a failed migration
In-Reply-To: <20261204184041.1489976-8-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-8-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Stat-Signature: giicxbp191je81ay7es37ibemkfwhhki
X-Rspam-User:
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1B698140011
X-Rspamd-Server: rspam01
X-HE-Tag: 1796751529-300920
X-HE-Meta: U2FsdGVkX1++Q5bCUTleitRys43ZRoi8chK2I3E81esr4qfhdbCEs2fjJKb2D2USVObwlrjUkY9EmGeJ+MVgPU0RHo2zFY1zxHzbWMtHQ13wXZVNjNng79LHvMof/sRo7VsShy3/2l1ES4qVUqm0QqbCG5Dy6af1gYM//oe7dp65+KmtUhAWsOySW7pBYSBZETFs2/i7xZ507WLWPrxG/ixFhLzK9qAK/rLlSuScBb27ir+rHdPVIT+vYU8KKjEfY4kvmTZAlMgq/E2OwCXaKQPuIrvdbnmjc6CBNjIu5GxhQJno0VrpqouUL6htVf7cLEPROtMKAKE1NO3yp0mrX53peBzglueXn03YEJKT45joBRw23QMUqGNZfIiOI2JJcFVBdRMkNQu8jJWuvKbpzFD+gGCSM+SMbQAcrhDybdyQqmfFpWcMxEe3v6f+SQuO0lY2rWs03qtkMNLe8gpk7llgq2QfIX0H7g5fe7lywippB1CHwghcKbo98CX0rqv3jZtf0AdLV19YmT0MUlvasTA6c/kYDIsBcVdCy9wt/xUY6T34McmjB9LdJdpVf/A1iewGx/SXrpGtpN3tPOBiBblvwv8xAutJJAI56RT5CFZHSw+9wdrzQ+/hMXUnz/LlWdjAg0MeHWj40nGn1kfQHXvRtbY74SOjnq/JKrtlY+7aOoh/LQQZgr5ZTFd+0pkbB3BdazkF5zSqNQ/d4jG+hZVrCiWhdm2Scme5mafsdLWxkwc12XWNYekpIN+ax/xz+eFkDih9vvCWzrmn66rz2s/Te4+Kb1m2dNyalVU/nA461h5E1cJoMvOQVosZURc4MSJmVOyxZn2rrKDVnIEcFlG9rn+0ijXu21nmef4ueav6mb/Vqa5aG59DEew4oCnLwUwwyIAI/8Z5XP8Wa3q3ES4vKe4TDOMTcCJuFaII1gO1Eyy6EFdpcFUoVJjPjFRbFWsojUkn5wetI9Q+tW7
 79yd1EWb
 y6hVo6zaWfYWmMfQscGIQJ7lt/br4vI1CPlMOTKb7H6hJUQW84OaoBUkhbIZhqqLgNm2FdEwZu6HiAzeXM54tPuaTbi1TGXeL1cJs2Pw8tc1ixmNduuZNfZ0D+RH+Z9wShgDkCSZ+Sgn+ojmPegm1RDC78l7Fk5fg+AMYfWZ1utIOuAFYJ7uqC5H+2jfdcY3hAe5g0uLIVFT1Taf0f3w3U0q2XoEMuvie9jTi6iweYRjWONd9DcHBhEKENI75ASnuMTC/sIr+iPH/YZ0pnD9/Rg3IALC2F1x5lB+Dqa2ZGwBPScUfrgBqG8O6Jxvqj706y6LpY1D5Te1G1T3wDIGkvXMzlp+pNKPG1v0PdhtRXprjb0dmiySsz36BhQipBc85sBVCLkLiCnILJwpVAkNKOUqqe//4cSF4bZHMVJoW1lrFor49or7mkCrPDTv/9itjSerEmeAjipihZvwvpi1tBP6dPN0qlyiM7Bc8VL89pwzmOPNTh+jFq8rIR2MEP1mYvrpLpko4IGsgGmc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied 7 to cgroup/for-7.5.

Thanks.

--
tejun

