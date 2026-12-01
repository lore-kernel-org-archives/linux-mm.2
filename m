Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78BB1606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=LA0C+Nzg
Received: by kanga.kvack.org (Postfix)
	id 82E296B05BE; Tue,  1 Dec 2026 09:43:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 805E96B05CE; Tue,  1 Dec 2026 09:43:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71F706B05D5; Tue,  1 Dec 2026 09:43:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 549916B05BE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:43:46 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1E51740ED9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:43:45 +0000 (UTC)
X-FDA: 85495683210.11.6E008CE
Received: from relay.hostedemail.com (unirelay04 [10.200.18.67])
	by imf28.hostedemail.com (Postfix) with ESMTP id 40D85C000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:43:43 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796136223;
	b=SOFIloHgDh9Elya6cESFPgBGikt5VtxIaSjiU4DjGWzHWGMXECR1LeGLbHYIZcNJ9p0QCr
	AiTtT60q+fWSHvpWycTMlVKBdggb+EFoeJbetLIr5cNpMTvpJlg0waOZ7v2N1Hat7rPoGu
	R+Wcg3e7r7Ox6fspsNDZ5cN5THz3lqQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796136223;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mQ+SL6oG21ZNPq1nICQ87BRRRwfaFyWIH/KTA9kwEno=;
	b=EJkRmv6ZUklUoljjODq5bFwoJArW+srNVXS5eLKp7AoFGS0anhUbYN/Bx9cyaAA/x1woby
	+gUetaNtClI7QosCiY4fTxbi3/rndqh/MgC4vYt3kk73mtQJDkRNwFU7LQBh/ILNvX47TF
	MBoCkjKWVOg6WHMOdXKVvqdti/xnjAE=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	none
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EE2971A0DBD;
	Tue,  1 Dec 2026 14:43:40 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id B849720025;
	Tue,  1 Dec 2026 14:43:36 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:43:35 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Christoph Hellwig <hch@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Will Deacon
 <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 Waiman Long <longman@redhat.com>, Dietmar Eggemann
 <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak <kprateek.nayak@amd.com>, John Stultz <jstultz@google.com>, Suren
 Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, David Sterba <dsterba@suse.com>, Chris Mason
 <mason@kernel.org>, linux-btrfs@vger.kernel.org
Subject: Re: [RFC PATCH v2 2/6] btrfs: untrack i_rwsem before io_uring
 encoded read completion
Message-ID: <20261201094335.4d57a022@gandalf.local.home>
In-Reply-To: <aw6IE7NugiMw2-ws@infradead.org>
References: <20261201062738.1047159-1-penghuang@google.com>
	<20261201062738.1047159-3-penghuang@google.com>
	<aw6IE7NugiMw2-ws@infradead.org>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18oLumbvxEOYa8OOu535c7Fa/5qHKkATiQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=mQ+SL6oG21ZNPq1nICQ87BRRRwfaFyWIH/KTA9kwEno=; b=LA0C+NzgBmOIifF1izhkT9y28Ay3I1MdgSLknGRf6usH55K6uqjDU+7XhnIBv7sGXESMPvqDVYqSBUgHYDlkKVmksuyGE1qrl5to5JNR9uLTfXYaJlKrUfmT91u5zgFMDG6aBN6IJ2tuMVokVruqfo13BRTnmLwSJajoZohY0zk=
X-HE-Meta: U2FsdGVkX18+pmInt5w6/YEYx0ugMZwWHmlZeQFiyi15HDSSV0YcZQfytFjGO5RG/4z7gnvu+0Yb87v77s6dd/kR3/PNOcD6ntcuwVftZMVAcLfPxxu/wCbFOR9+iTwA2hwd0YO/GmotWitUIxeA0ikyepfcMlZ/7wv5/k1RCScr3A5boMYfjALGDa0xobsWxOOIi0R04YED5FCGp34x5cDRe0LT+xb+c1aOnA9BVbyXvp8DaFscRj7NvZoc+IsC8v51gXQgdVAZlPcB0ay/2IUq5YQYvnK2HVCh9pSWRXYNWl1JYI4NiD0hUzKqWkfbnfXPQlzpw/I4kqp6AqBmlh5VBF30DzWIIjw2PpNHyXchJ8y4aHTCf7oOA2PL2/J6
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 40D85C000D
X-HE-Tag-Orig: 1796136216-245768
X-Stat-Signature: w66pmq3diyme7xpm5ef3puhfi4jtg4dx
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796136223-836333
X-HE-Meta: U2FsdGVkX18WEIBcZ4n1S6hDppy8exRZNrA2fb2q/q0s85Mv4SMZ3DgJ5vUCcejNgpSpAphLcFv1R+J8fNH1p+bhKWn59ePBnJJE3f8d9HX0DaUphtLPaU8hr34FztDOGjw0BdvWDPNBIBN33itcxFsPQKxmA5mWYOU+euST7juJQCNF1wnNiiWpAeLJiapawl83bVwEFsR/dGJEh5p3XssTi75ienKAj0CctU4llw0je6f2dkLKiVJkgQTNoDR7ddI7BumjCac4tySYSV1WKDLv8acndZfac91L61gX6XewnXR/QXIjWl7RfzyrVLSD98tejvYLG74+Ngov1yMbDgedTEPdyP+qD7JWPw052nsrKj2h+BqfKVRfCAK93XLFcwV/6EHzWs30M9+2FWwgQgonMQlzfMn+i6xwZPrSZtFI6Lz8YnyBI7ZfktbwjUNMzyGhQtTib77KOy5ssNo4JUjp/+U9bdPIFk/S5PYS4s0MauXMAvgURwd8Rgn689Zc0fQ7orXa2jJvFoaHvi6ycxSPYlps8xYpbg5f+jRO5QI/FKjJSrZRjhT3a+ZYBsQt0+uj6+XpAxcs9gRce4XFBS0gJSGcFWpo8Knbt3gpLMkSgFiwA1D53eKtVMYFuhsspq7wJPuGbpcoSN8sjxu6yjFr1SzgEqRwOy6cVPH4Q1r6aXrmBLyafS0VrMwR3DdeWvfVLnT9WH/awnOSfFTORqv6OiWs8GlI4OKNnK2VMb225ySW2Y5M1AmTr2ciS4OLWeGQwUqFDFeN/9LehCCT/ogHsWxeKl27FVnEQH2Cge+lQ5W7gYKWOq/z/X55bCme6zgycasD5tCK70Y5DIL1wLkssif3XhrlwkwBKnZCpBhLI3R9g8oY4MF9uq+/mLkNOV+jWwsfzmLrrJwAcxJ1HwOg+cqnPAX4AZjod1B+XVB4PZNH4teyVtf+s2CkDZXWGMd/3yiRFv0IgLrJ5gK
 DhD6Tif4
 PPDUcQrqxKgSdGhHmOnVQBVoABM/7AOXFdbw4WYVUD2Q5mJLO3ikYqVm6G4Ak40Y/tDLV3XFXNRaa/Fsz/Rl/dHik6Mpd6ow1ipcOruDBl9w1HJeBFuGqsV6Kemd7k1NQDcV0MIQxZ3AM7BaRiu7NDfHRrA43y/XZFukFl74PGGTeK3f0Y8Al4TY+h6tQyanjHWTR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 00:40:51 -0800
Christoph Hellwig <hch@infradead.org> wrote:

> I only see patch 2 on the btrfs list, so something got really messed up
> in your patch sending.

b4 and lore is your friend ;-)

/me ignores anything where I'm blasted with a patch series where I only
care about the one patch that affect me. I don't have time to read the rest.
If I want to know more, I use b4 and/or lore. It's really simple to use.

-- Steve

